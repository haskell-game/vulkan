{-# LANGUAGE OverloadedLists #-}
{-# LANGUAGE OverloadedRecordDot #-}

{-| Plays the H.264 video of an MP4 file on a tiny TV set.

"Mp4" and "H264" read the file, "Reel" plans what to decode and when, "Decoder"
decodes it with @vulkan-video@, and "Tv" draws it.

What the window shows can be recorded. "Offline" makes a recording without the
window.
-}
module Main where

import Blit (blitToPresent)
import Control.Monad (forM, forM_)
import Control.Monad.IO.Class (liftIO)
import Control.Monad.Trans.Resource (ReleaseKey, ResourceT, register, runResourceT)
import qualified Data.ByteString as B
import Data.IORef (IORef, modifyIORef', newIORef, readIORef)
import Data.List (isPrefixOf)
import qualified Data.Vector as V
import GHC.Clock (getMonotonicTime)
import PingPong (PingPong)
import qualified PingPong
import System.Environment (getArgs)
import System.Exit (die)
import qualified Vulkan.Core10 as Vk
import Vulkan.Extensions.VK_KHR_surface (SurfaceFormatKHR (..))
import Vulkan.Utils.Barrier (transitionColorAttachment, transitionPresent)
import Vulkan.Utils.Frame (Frame (..), SubmitExtras (..), acquireFrameImage, allocateCommandPool, frameSubmitExtras, presentFrameImage, recordCommands)
import qualified Vulkan.Utils.Init.GLFW.Window as Window
import Vulkan.Utils.QueueAssignment (QueueFamilyIndex (..))
import Vulkan.Utils.Swapchain (Swapchain (..), SwapchainConfig (..), defaultSwapchainConfig, srgbEncoding)
import Vulkan.Utils.VulkanContext (RecycledResources (..), VulkanContext (..))
import Vulkan.Utils.WindowLoop (WindowLoop (..), noOnExit, noOnFrame, runWindowLoop)
import qualified Vulkan.Video.Utils.Encoder as Encoder
import Vulkan.Video.Utils.Recording (Recording)
import qualified Vulkan.Video.Utils.Recording as Recording
import Vulkan.Zero (zero)
import qualified VulkanMemoryAllocator as VMA
import WindowedBoot (WindowedConfig (..), withWindowedVkExtra)

import Canvas (Canvas (..))
import qualified Canvas
import qualified Mp4
import qualified Offline
import Player (Coding (..), Player (..))
import qualified Player
import Reel (Picture (..), Reel, Reference (..))
import qualified Reel
import qualified Tv

main :: IO ()
main =
  getArgs >>= \case
    [path] -> play Nothing =<< load path
    [path, "--live", copy] | copy /= path -> play (Just copy) =<< load path
    [path, copy] | copy /= path, not ("-" `isPrefixOf` copy) -> Offline.render copy =<< load path
    _ -> die "usage: tiny-tv FILE.mp4 [[--live] RECORDING.mp4]"

load :: FilePath -> IO Reel
load path = do
  file <- B.readFile path
  either die pure (Mp4.parse file >>= Reel.fromMovie)

-- | Show the TV in a window, and record it to the file if there is one.
play :: Maybe FilePath -> Reel -> IO ()
play path reel = runResourceT do
  Window.withGLFW
  window <- Window.createWindow Player.appName (fromIntegral Player.frameSize.width) (fromIntegral Player.frameSize.height)
  Window.showWindow window
  (context, allocator, swapchain, queues) <- withWindowedVkExtra (Player.codingQueues path) (windowConfig path) (Window.glfwAdapter window)
  Just Coding{decode, encode} <- pure (sequenceA queues)
  recording <- forM ((,) <$> path <*> encode) \(file, queue) ->
    snd <$> Recording.allocateRecording context allocator queue (Encoder.defaultConfig Player.frameSize) file
  let
    device = context.vcDevice
    QueueFamilyIndex decodeFamily = fst decode
    colorFormat = maybe swapchain.sFormat.format (const Canvas.format) recording

  player <- Player.allocatePlayer context allocator decode colorFormat reel
  now <- liftIO getMonotonicTime
  clock <- liftIO $ newIORef Clock{position = 0, readAt = now}
  submitted <- liftIO $ newIORef 0

  runWindowLoop
    context
    swapchain
    (Window.drawableSize window)
    (Window.shouldQuit window)
    WindowLoop
      { wlMkState = allocateStage allocator device recording
      , wlMkRecycled = \_ _ _ -> allocateCommandPool device decodeFamily
      , wlRender = drawFrame context Live{player, clock, submitted}
      , wlOnFrame = noOnFrame
      , wlOnExit = noOnExit
      }

-- | A recorded frame is drawn on a 'Canvas' first, and then copied to the window.
windowConfig :: Maybe FilePath -> WindowedConfig
windowConfig recording =
  WindowedConfig
    { appName = Player.appName
    , instanceReqs = []
    , deviceReqs = Player.deviceRequirements
    , vmaFlags = zero
    , swapchainConfig = case recording of
        Nothing -> direct
        Just _ ->
          direct
            { scRequiredUsageFlags = [Vk.IMAGE_USAGE_TRANSFER_DST_BIT, Vk.IMAGE_USAGE_COLOR_ATTACHMENT_BIT]
            , scRequiredFormatFeatures = [Vk.FORMAT_FEATURE_BLIT_DST_BIT]
            }
    }
  where
    direct = defaultSwapchainConfig{scSurfaceFormatPreferences = [srgbEncoding]}

-- | What a recorded frame is drawn on. It follows the size of the window.
data Stage = Stage
  { canvases :: PingPong Canvas
  , recording :: Recording
  }

allocateStage :: VMA.Allocator -> Vk.Device -> Maybe Recording -> Swapchain -> ResourceT IO (Maybe Stage, ReleaseKey)
allocateStage allocator device recording swapchain = case recording of
  Nothing -> (Nothing,) <$> register (pure ())
  Just to -> do
    (canvases, key) <- Canvas.allocateCanvases allocator device swapchain.sExtent
    pure (Just Stage{canvases, recording = to}, key)

data Live = Live
  { player :: Player
  , clock :: IORef Clock
  , submitted :: IORef Int
  -- ^ Frames whose commands reached the queue.
  }

data Clock = Clock
  { position :: Double
  , readAt :: Double
  }

-- | The position in the movie. It pauses while no frames are drawn.
tick :: IORef Clock -> IO Double
tick clock = do
  now <- getMonotonicTime
  modifyIORef' clock \before ->
    Clock{position = before.position + min longestStep (now - before.readAt), readAt = now}
  (.position) <$> readIORef clock
  where
    longestStep = 0.1

drawFrame :: VulkanContext Vk.CommandPool -> Live -> Maybe Stage -> Frame Vk.CommandPool -> ResourceT IO ()
drawFrame context live stage frame = do
  (acquired, imageIndex) <- acquireFrameImage context frame
  now <- liftIO $ tick live.clock
  shown <- Player.watch player frame.fRecycled.rrData now
  let
    swapchain = frame.fSwapchain
    extent = swapchain.sExtent
    image = swapchain.sImages V.! fromIntegral imageIndex
    view = swapchain.sImageViews V.! fromIntegral imageIndex
    extras = frameSubmitExtras frame imageIndex
  case stage of
    Nothing -> do
      commands <- recordCommands context frame \commands -> do
        transitionColorAttachment commands image
        Tv.draw player.tv shown.self.slot (realToFrac now) extent view commands
        transitionPresent commands image
      liftIO $ Player.submit player extras commands
    Just Stage{canvases, recording} -> do
      slot <- liftIO $ PingPong.slot <$> readIORef live.submitted
      shot <- Recording.tryNext recording
      let canvas = PingPong.current slot canvases
      commands <- recordCommands context frame \commands -> do
        Player.drawOn canvas extent player shown now commands
        forM_ shot \to -> Recording.convert to canvas.shown Vk.IMAGE_LAYOUT_GENERAL commands
        blitToPresent extent canvas.image image commands
      liftIO $ Player.submit player extras{signals = foldMap (pure . Recording.rendered) shot <> extras.signals} commands
      forM_ shot \to -> Recording.encode to now
  liftIO do
    modifyIORef' live.submitted (+ 1)
    modifyIORef' frame.fGPUWork ((frame.fHostTimeline, frame.fIndex) :)
  presentFrameImage context frame acquired imageIndex
  where
    player = live.player
