{-# LANGUAGE OverloadedLists #-}
{-# LANGUAGE OverloadedRecordDot #-}
{-# LANGUAGE OverloadedStrings #-}

{-| Compute-glitch demoscene: the whole frame is generated and rendered on the
GPU, then mangled by a compute shader, in time with a synthesized cracktro tune
("Music.Tune") whose playhead drives the scene's knobs ("Tune").

"Demo" renders the frames. They go to the window here, and "Recording" can save
them on the way. "Offline" makes a recording without the window.
-}
module Main where

import Blit (blitImage)
import Control.Monad (filterM, forM, forM_, when)
import Control.Monad.IO.Class (MonadIO, liftIO)
import Control.Monad.Trans.Resource (ReleaseKey, ResourceT, allocate, register, release, runResourceT)
import Data.IORef (IORef, modifyIORef', newIORef, readIORef, writeIORef)
import Data.List (isPrefixOf)
import Data.Maybe (maybeToList)
import qualified Data.Vector as V
import Debug.Trace (traceM)
import GHC.Clock (getMonotonicTime)
import qualified Music.Player as Player
import qualified Music.Tune
import qualified Sound.OpenAL.FFI.AL as AL
import System.Environment (getArgs)
import System.Exit (die)
import Text.Read (readMaybe)
import VideoBoot (Booted (..), bootWindowed)
import qualified Vulkan.Core10 as Vk
import Vulkan.Utils.Barrier (imageBarrier)
import qualified Vulkan.Utils.DynamicRendering as Dynamic
import Vulkan.Utils.Frame (Frame (..), acquireFrameImage, frameSubmitExtras, presentFrameImage, queueSubmitFrame, recordCommands)
import qualified Vulkan.Utils.Init.GLFW.Window as Window
import Vulkan.Utils.Swapchain (Swapchain (..), SwapchainConfig (..), defaultSwapchainConfig, unormEncoding)
import Vulkan.Utils.VulkanContext (VulkanContext (..))
import Vulkan.Utils.WindowLoop (WindowLoop (..), noOnExit, noOnFrame, noRecycledResources, runWindowLoop)
import Vulkan.Zero (zero)
import qualified VulkanMemoryAllocator as VMA
import WindowedBoot (WindowedConfig (..), withWindowedVk)

import Demo (Cue (..), Demo (..))
import qualified Demo
import qualified Offline
import PingPong (PingPong)
import qualified PingPong
import Recording (Feed (..), Recording)
import qualified Recording
import SongClock (SongClock (..))
import qualified SongClock
import Targets (Target (..), Targets (..))
import qualified Targets
import qualified Tune

main :: IO ()
main =
  getArgs >>= \case
    [] -> play Nothing
    ["--live", path] -> play (Just path)
    [path] | isFile path -> Offline.render path (realToFrac Tune.loopLength)
    [path, seconds] | isFile path, Just duration <- readMaybe seconds -> Offline.render path duration
    _ -> die "usage: glitch-post [--live FILE.mp4 | FILE.mp4 [SECONDS]]"
  where
    isFile path = not ("-" `isPrefixOf` path)

-- | Show the demo in a window, and record it to the file if there is one.
play :: Maybe FilePath -> IO ()
play path = runResourceT do
  Window.withGLFW
  window <- Window.createWindow Demo.appName (fromIntegral Demo.frameSize.width) (fromIntegral Demo.frameSize.height)
  Window.showWindow window
  (vc, vma, initialSC, recording) <- case path of
    Nothing -> do
      (vc, vma, swapchain) <- withWindowedVk windowedConfig (Window.glfwAdapter window)
      pure (vc, vma, swapchain, Nothing)
    Just file -> do
      (booted, swapchain) <- bootWindowed Recording.videoConfig blittedSwapchain (Window.glfwAdapter window)
      recording <- Recording.allocateRecording booted file Demo.frameSize
      pure (booted.context, booted.allocator, swapchain, Just recording)
  let dev = vc.vcDevice

  demo <- Demo.allocateDemo vma dev
  tune <- allocateTune
  now <- liftIO getMonotonicTime
  song <- liftIO $ newIORef (SongClock.start now)

  runWindowLoop
    vc
    initialSC
    (Window.drawableSize window)
    (Window.shouldQuit window)
    WindowLoop
      { wlMkState = allocateStage vma dev demo recording
      , wlMkRecycled = noRecycledResources
      , wlRender = drawFrame vc Live{demo, tune, startedAt = now, song}
      , wlOnFrame = noOnFrame
      , wlOnExit = noOnExit
      }

windowedConfig :: WindowedConfig
windowedConfig =
  WindowedConfig
    { appName = Demo.appName
    , instanceReqs = []
    , deviceReqs = Dynamic.dynamicRenderingRequirements
    , vmaFlags = zero
    , swapchainConfig = blittedSwapchain
    }

-- | What follows the size of the window.
data Stage = Stage
  { targets :: PingPong Targets
  , feed :: Maybe Feed
  }

allocateStage :: VMA.Allocator -> Vk.Device -> Demo -> Maybe Recording -> Swapchain -> ResourceT IO (Stage, ReleaseKey)
allocateStage vma dev demo recording swapchain = do
  (targets, targetsKey) <- Targets.allocateTargets vma dev demo.glitch swapchain.sExtent
  feeding <- forM recording \to -> Recording.allocateFeed to ((.post) <$> targets)
  key <- register $ mapM_ (release . fst) feeding >> release targetsKey
  pure (Stage{targets, feed = snd <$> feeding}, key)

{- | The frame arrives by blit rather than by rendering: @TRANSFER_DST@ and the
blit feature, plus @COLOR_ATTACHMENT@ so the swapchain helper can still build
image views. A UNORM surface keeps the post pass's display-referred colours as
they are — an sRGB pick would re-encode them.
-}
blittedSwapchain :: SwapchainConfig
blittedSwapchain =
  defaultSwapchainConfig
    { scRequiredUsageFlags =
        [ Vk.IMAGE_USAGE_TRANSFER_DST_BIT
        , Vk.IMAGE_USAGE_COLOR_ATTACHMENT_BIT
        ]
    , scRequiredFormatFeatures = [Vk.FORMAT_FEATURE_BLIT_DST_BIT]
    , scSurfaceFormatPreferences = [unormEncoding]
    }

{- | The tune, synthesized up front and staged on a looping OpenAL source.

AL copies the samples in 'Player.load', so the synth buffer is freed before the
loop even starts. Playback begins on the first submitted frame ('startTune').
-}
allocateTune :: ResourceT IO AL.Source
allocateTune = do
  _context <- snd <$> allocate Player.open Player.close
  (_buffer, source) <-
    snd
      <$> allocate
        (Music.Tune.withTune (Player.load AL.FORMAT_STEREO16 (fromIntegral Music.Tune.sampleRate)))
        Player.delete
  liftIO $ Player.setLooping source True
  pure source

-- | The demo in time with the tune.
data Live = Live
  { demo :: Demo
  , tune :: AL.Source
  , startedAt :: Double
  -- ^ Monotonic seconds; the scene's motion runs off this.
  , song :: IORef SongClock
  }

{- | The song position follows the source's own playhead, so the knobs cannot
drift from what's audible. A recording shows the frame at that same position,
which keeps it in sync with the tune too.
-}
sample :: Live -> IO (Double, Cue)
sample live = do
  submitted <- readIORef live.demo.submitted
  now <- getMonotonicTime
  when (submitted == 0) $ startTune live now
  playhead <- Player.playTime live.tune
  modifyIORef' live.song (SongClock.follow now playhead)
  song <- readIORef live.song
  cue <- Demo.cueAt live.demo (now - live.startedAt) (realToFrac song.position)
  pure (song.position, cue)

{- | Song zero is the first submitted frame: initialization and the target
prefills are behind us, so the tune starts here.
-}
startTune :: Live -> Double -> IO ()
startTune live now = do
  Player.play live.tune
  writeIORef live.song (SongClock.start now)
  traceM $ "tune zero @ " <> show now

drawFrame :: VulkanContext () -> Live -> Stage -> Frame () -> ResourceT IO ()
drawFrame vc live stage f = do
  (acquireResult, imageIndex) <- acquireFrameImage vc f
  (position, cue) <- liftIO $ sample live
  recorded <- liftIO $ filterM (\feed -> Recording.hasRoom feed.recording cue.slot) (maybeToList stage.feed)
  let
    extent = f.fSwapchain.sExtent
    swapImage = f.fSwapchain.sImages V.! fromIntegral imageIndex
    target = PingPong.current cue.slot stage.targets
  commands <- recordCommands vc f \cb -> do
    Demo.render live.demo cue target extent cb
    forM_ recorded \feed -> Recording.convert feed cue.slot cb
    handGlitchToBlit target swapImage cb
    blitImage extent target.post.image swapImage cb
    handSwapchainToPresent swapImage cb
  case recorded of
    [] -> queueSubmitFrame vc f imageIndex [commands]
    feed : _ -> liftIO do
      Recording.submit feed.recording cue.slot position (frameSubmitExtras f imageIndex) commands
      modifyIORef' f.fGPUWork ((f.fHostTimeline, f.fIndex) :)
  liftIO $ modifyIORef' live.demo.submitted (+ 1)
  presentFrameImage vc f acquireResult imageIndex

-- | The glitched image ready to be blitted from, onto a swapchain image ready to take it.
handGlitchToBlit :: (MonadIO m) => Targets -> Vk.Image -> Vk.CommandBuffer -> m ()
handGlitchToBlit targets swapImage cb =
  Vk.cmdPipelineBarrier
    cb
    Vk.PIPELINE_STAGE_COMPUTE_SHADER_BIT
    Vk.PIPELINE_STAGE_TRANSFER_BIT
    zero
    []
    []
    [ imageBarrier
        Vk.IMAGE_ASPECT_COLOR_BIT
        Vk.ACCESS_SHADER_WRITE_BIT
        Vk.ACCESS_TRANSFER_READ_BIT
        Vk.IMAGE_LAYOUT_GENERAL
        Vk.IMAGE_LAYOUT_TRANSFER_SRC_OPTIMAL
        targets.post.image
    , imageBarrier
        Vk.IMAGE_ASPECT_COLOR_BIT
        zero
        Vk.ACCESS_TRANSFER_WRITE_BIT
        Vk.IMAGE_LAYOUT_UNDEFINED
        Vk.IMAGE_LAYOUT_TRANSFER_DST_OPTIMAL
        swapImage
    ]

handSwapchainToPresent :: (MonadIO m) => Vk.Image -> Vk.CommandBuffer -> m ()
handSwapchainToPresent swapImage cb =
  Vk.cmdPipelineBarrier
    cb
    Vk.PIPELINE_STAGE_TRANSFER_BIT
    Vk.PIPELINE_STAGE_BOTTOM_OF_PIPE_BIT
    zero
    []
    []
    [ imageBarrier
        Vk.IMAGE_ASPECT_COLOR_BIT
        Vk.ACCESS_TRANSFER_WRITE_BIT
        zero
        Vk.IMAGE_LAYOUT_TRANSFER_DST_OPTIMAL
        Vk.IMAGE_LAYOUT_PRESENT_SRC_KHR
        swapImage
    ]
