{-# LANGUAGE OverloadedLists #-}
{-# LANGUAGE OverloadedRecordDot #-}
{-# LANGUAGE OverloadedStrings #-}

{-| Compute-glitch demoscene: the whole frame is generated and rendered on the
GPU, then mangled by a compute shader, in time with a synthesized cracktro tune
("Music.Tune") whose playhead drives the scene's knobs ("Tune").

"Demo" renders the frames. They go to the window here, and can be recorded on the
way. "Offline" makes a recording without the window.
-}
module Main where

import Blit (blitToPresent)
import qualified Commands
import Control.Monad (forM, forM_, join, when)
import Control.Monad.IO.Class (liftIO)
import Control.Monad.Trans.Resource (ResourceT, allocate, runResourceT)
import Data.IORef (IORef, modifyIORef', newIORef, readIORef, writeIORef)
import Data.List (isPrefixOf)
import qualified Data.Vector as V
import Debug.Trace (traceM)
import GHC.Clock (getMonotonicTime)
import qualified Music.Player as Player
import qualified Music.Tune
import qualified Sound.OpenAL.FFI.AL as AL
import System.Environment (getArgs)
import System.Exit (die)
import Text.Read (readMaybe)
import qualified Vulkan.Core10 as Vk
import qualified Vulkan.Utils.DynamicRendering as Dynamic
import Vulkan.Utils.Frame (Frame (..), SubmitExtras (..), acquireFrameImage, frameSubmitExtras, presentFrameImage, recordCommands)
import qualified Vulkan.Utils.Init.GLFW.Window as Window
import Vulkan.Utils.Queues (ExtraQueue (..), Queues (..))
import Vulkan.Utils.Swapchain (Swapchain (..), SwapchainConfig (..), defaultSwapchainConfig, unormEncoding)
import Vulkan.Utils.VulkanContext (VulkanContext (..))
import Vulkan.Utils.WindowLoop (WindowLoop (..), noOnExit, noOnFrame, noRecycledResources, runWindowLoop)
import qualified Vulkan.Video.Utils.Encoder as Encoder
import Vulkan.Video.Utils.Queues (encodeH264)
import Vulkan.Video.Utils.Recording (Recording)
import qualified Vulkan.Video.Utils.Recording as Recording
import Vulkan.Zero (zero)
import WindowedBoot (WindowedConfig (..), withWindowedVkExtra)

import Demo (Cue (..), Demo (..))
import qualified Demo
import qualified Offline
import PingPong (PingPong)
import qualified PingPong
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
  (vc, vma, initialSC, encoding) <- withWindowedVkExtra (encodeH264{isRequired = True} <$ path) windowConfig (Window.glfwAdapter window)
  recording <- forM ((,) <$> path <*> join encoding) \(file, queue) ->
    snd <$> Recording.allocateRecording vc vma queue (Encoder.defaultConfig Demo.frameSize) file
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
      { wlMkState = \swapchain -> Targets.allocateTargets vma dev demo.glitch swapchain.sExtent
      , wlMkRecycled = noRecycledResources
      , wlRender = drawFrame vc Live{demo, recording, tune, startedAt = now, song}
      , wlOnFrame = noOnFrame
      , wlOnExit = noOnExit
      }

{- | The frame arrives by blit rather than by rendering: @TRANSFER_DST@ and the
blit feature, plus @COLOR_ATTACHMENT@ so the swapchain helper can still build
image views. A UNORM surface keeps the post pass's display-referred colours as
they are — an sRGB pick would re-encode them.
-}
windowConfig :: WindowedConfig
windowConfig =
  WindowedConfig
    { appName = Demo.appName
    , instanceReqs = []
    , deviceReqs = Dynamic.dynamicRenderingRequirements
    , vmaFlags = zero
    , swapchainConfig =
        defaultSwapchainConfig
          { scRequiredUsageFlags =
              [ Vk.IMAGE_USAGE_TRANSFER_DST_BIT
              , Vk.IMAGE_USAGE_COLOR_ATTACHMENT_BIT
              ]
          , scRequiredFormatFeatures = [Vk.FORMAT_FEATURE_BLIT_DST_BIT]
          , scSurfaceFormatPreferences = [unormEncoding]
          }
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
  , recording :: Maybe Recording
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

drawFrame :: VulkanContext () -> Live -> PingPong Targets -> Frame () -> ResourceT IO ()
drawFrame vc live targets f = do
  (acquireResult, imageIndex) <- acquireFrameImage vc f
  (position, cue) <- liftIO $ sample live
  shot <- join <$> traverse Recording.tryNext live.recording
  let
    extent = f.fSwapchain.sExtent
    swapImage = f.fSwapchain.sImages V.! fromIntegral imageIndex
    target = PingPong.current cue.slot targets
    extras = frameSubmitExtras f imageIndex
  commands <- recordCommands vc f \cb -> do
    Demo.render live.demo cue target extent cb
    forM_ shot \to -> Demo.record to target cb
    blitToPresent extent target.post.image swapImage cb
  liftIO do
    Commands.submit (snd vc.vcQueues.qGraphics) extras{signals = foldMap (pure . Recording.rendered) shot <> extras.signals} commands
    modifyIORef' f.fGPUWork ((f.fHostTimeline, f.fIndex) :)
    forM_ shot \to -> Recording.encode to position
    modifyIORef' live.demo.submitted (+ 1)
  presentFrameImage vc f acquireResult imageIndex
