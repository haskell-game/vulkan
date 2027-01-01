{-# LANGUAGE OverloadedRecordDot #-}
{-# LANGUAGE QuasiQuotes #-}

{-| Plays the H.264 video of an MP4 file on a tiny TV set.

"Mp4" and "H264" read the file, "Reel" plans what to decode and when, "Decoder"
decodes it with @vulkan-video@, and "Tv" draws it.
-}
module Main where

import Control.Monad (forM_)
import Control.Monad.IO.Class (liftIO)
import Control.Monad.Trans.Resource (ResourceT, runResourceT)
import qualified Data.ByteString as B
import Data.IORef (IORef, modifyIORef', newIORef, readIORef, writeIORef)
import Data.Text (Text)
import qualified Data.Vector as V
import GHC.Clock (getMonotonicTime)
import System.Environment (getArgs)
import System.Exit (die)
import VideoBoot (Booted (..), VideoConfig (..), bootWindowed)
import qualified Vulkan.Core10 as Vk
import Vulkan.Core11.Promoted_From_VK_KHR_sampler_ycbcr_conversion (PhysicalDeviceSamplerYcbcrConversionFeatures)
import qualified Vulkan.Core13 as Vk
import Vulkan.Extensions.VK_KHR_surface (SurfaceFormatKHR (..))
import Vulkan.Utils.Barrier (transitionColorAttachment, transitionPresent)
import Vulkan.Utils.DynamicRendering (dynamicRenderingRequirements)
import Vulkan.Utils.Frame (Frame (..), acquireFrameImage, allocateCommandPool, allocatePrimary, frameSubmitExtras, noExtras, presentFrameImage, recordCommands)
import qualified Vulkan.Utils.Init.GLFW.Window as Window
import Vulkan.Utils.QueueAssignment (QueueFamilyIndex (..))
import Vulkan.Utils.Queues (Queues (..))
import Vulkan.Utils.Requirements.TH (reqs)
import Vulkan.Utils.Swapchain (Swapchain (..), SwapchainConfig (..), defaultSwapchainConfig, srgbEncoding)
import Vulkan.Utils.VulkanContext (RecycledResources (..), VulkanContext (..))
import Vulkan.Utils.WindowLoop (WindowLoop (..), noOnExit, noOnFrame, noWindowState, runWindowLoop)
import qualified Vulkan.Video as Vk

import Decoder (Decoder (..))
import qualified Decoder
import qualified Mp4
import Reel (Picture (..), Playhead, Reel, Reference (..))
import qualified Reel
import Relay (Relay)
import qualified Relay
import Tv (Tv)
import qualified Tv

main :: IO ()
main =
  getArgs >>= \case
    [path] -> do
      file <- B.readFile path
      either die play (Mp4.parse file >>= Reel.fromMovie)
    _ -> die "usage: tiny-tv FILE.mp4"

appName :: Text
appName = "Tiny TV"

play :: Reel -> IO ()
play reel = runResourceT do
  Window.withGLFW
  window <- Window.createWindow appName 1280 720
  Window.showWindow window
  (booted, swapchain) <- bootWindowed videoConfig swapchainConfig (Window.glfwAdapter window)
  let
    device = booted.context.vcDevice
    physical = booted.context.vcPhysicalDevice
    QueueFamilyIndex decodeFamily = booted.videoFamily
    QueueFamilyIndex drawFamily = fst booted.context.vcQueues.qGraphics

  decoder <- Decoder.allocateDecoder physical device booted.allocator decodeFamily drawFamily reel
  tv <- Tv.allocateTv device swapchain.sFormat.format reel decoder.output
  relay <- Relay.allocateRelay device
  now <- liftIO getMonotonicTime
  clock <- liftIO $ newIORef Clock{position = 0, readAt = now}
  playhead <- liftIO $ newIORef (Reel.start reel)

  runWindowLoop
    booted.context
    swapchain
    (Window.drawableSize window)
    (Window.shouldQuit window)
    WindowLoop
      { wlMkState = noWindowState
      , wlMkRecycled = \_ _ _ -> allocateCommandPool device decodeFamily
      , wlRender = \() -> drawFrame booted Player{decoder, tv, relay, clock, playhead}
      , wlOnFrame = noOnFrame
      , wlOnExit = noOnExit
      }

videoConfig :: VideoConfig
videoConfig =
  VideoConfig
    { appName = appName
    , operation = Vk.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR
    , extensions = [Vk.KHR_VIDEO_DECODE_QUEUE_EXTENSION_NAME, Vk.KHR_VIDEO_DECODE_H264_EXTENSION_NAME]
    , deviceReqs = dynamicRenderingRequirements <> [reqs|PhysicalDeviceSamplerYcbcrConversionFeatures.samplerYcbcrConversion|]
    }

swapchainConfig :: SwapchainConfig
swapchainConfig = defaultSwapchainConfig{scSurfaceFormatPreferences = [srgbEncoding]}

data Player = Player
  { decoder :: Decoder
  , tv :: Tv
  , relay :: Relay
  , clock :: IORef Clock
  , playhead :: IORef Playhead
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

drawFrame :: Booted Vk.CommandPool -> Player -> Frame Vk.CommandPool -> ResourceT IO ()
drawFrame booted player frame = do
  (acquired, imageIndex) <- acquireFrameImage context frame
  now <- liftIO $ tick player.clock
  (playhead, pictures, shown) <- liftIO $ Reel.advance now <$> readIORef player.playhead

  forM_ pictures \picture -> do
    commands <- allocatePrimary context.vcDevice frame.fRecycled.rrData
    Decoder.record player.decoder picture commands
    Vk.endCommandBuffer commands
    liftIO $ Relay.submit player.relay booted.videoQueue Vk.PIPELINE_STAGE_2_VIDEO_DECODE_BIT_KHR noExtras commands
  liftIO $ writeIORef player.playhead playhead

  let
    swapchain = frame.fSwapchain
    image = swapchain.sImages V.! fromIntegral imageIndex
    view = swapchain.sImageViews V.! fromIntegral imageIndex
  commands <- recordCommands context frame \commands -> do
    transitionColorAttachment commands image
    Tv.draw player.tv shown.self.slot (realToFrac now) swapchain.sExtent view commands
    transitionPresent commands image
  liftIO do
    Relay.submit player.relay (snd context.vcQueues.qGraphics) Tv.samplingStages (frameSubmitExtras frame imageIndex) commands
    modifyIORef' frame.fGPUWork ((frame.fHostTimeline, frame.fIndex) :)
  presentFrameImage context frame acquired imageIndex
  where
    context = booted.context
