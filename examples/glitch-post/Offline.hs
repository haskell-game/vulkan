{-# LANGUAGE OverloadedRecordDot #-}

{-| Renders the demo to a file at its own pace, without a window.

The time comes from the frame number. However long the frames take, the recording
stays in sync with the tune.
-}
module Offline
  ( render
  ) where

import Control.Monad (forM_, join)
import Control.Monad.IO.Class (liftIO)
import Control.Monad.Trans.Resource (register, runResourceT)
import Data.IORef (modifyIORef')
import qualified Data.Vector as V
import HeadlessBoot (HeadlessConfig (..), HeadlessVk (..), withHeadlessVkExtra)
import qualified Vulkan.Core10 as Vk
import qualified Vulkan.Utils.DynamicRendering as Dynamic
import Vulkan.Utils.Frame (SubmitExtras (..), noExtras)
import Vulkan.Utils.QueueAssignment (QueueFamilyIndex (..))
import Vulkan.Utils.Queues (ExtraQueue (..), Queues (..))
import Vulkan.Utils.VulkanContext (mkVulkanContext)
import qualified Vulkan.Video.Utils.Encoder as Encoder
import Vulkan.Video.Utils.Queues (encodeH264)
import qualified Vulkan.Video.Utils.Recording as Recording
import Vulkan.Zero (zero)

import qualified Commands
import Demo (Demo (..))
import qualified Demo
import qualified PingPong
import qualified Targets

framesPerSecond :: (Num a) => a
framesPerSecond = 60

-- | Record this many seconds from the start of the tune.
render :: FilePath -> Double -> IO ()
render path seconds = runResourceT do
  (vk, encoding) <- withHeadlessVkExtra (Just encodeH264{isRequired = True}) headlessConfig
  Just queue <- pure (join encoding)
  context <- liftIO $ mkVulkanContext vk.inst vk.physicalDevice vk.device vk.queues
  let (QueueFamilyIndex drawFamily, drawQueue) = vk.queues.qGraphics
  demo <- Demo.allocateDemo vk.allocator vk.device
  (targets, _) <- Targets.allocateTargets vk.allocator vk.device demo.glitch Demo.frameSize
  commands <- Commands.allocateCommands vk.device drawFamily
  (_, recording) <- Recording.allocateRecording context vk.allocator queue (Encoder.defaultConfig Demo.frameSize) path
  _ <- register (Vk.deviceWaitIdle vk.device)

  liftIO $ forM_ (V.enumFromN 0 (round (seconds * framesPerSecond))) \number -> do
    let
      slot = PingPong.slot number
      target = PingPong.current slot targets
      frame = PingPong.current slot commands
      time = fromIntegral number / framesPerSecond
    shot <- Recording.next recording
    cue <- Demo.cueAt demo time (realToFrac time)
    Commands.oneTime frame do
      Demo.render demo cue target Demo.frameSize frame
      Demo.record shot target frame
    Commands.submit drawQueue noExtras{signals = [Recording.rendered shot]} frame
    Recording.encode shot time
    modifyIORef' demo.submitted (+ 1)

headlessConfig :: HeadlessConfig
headlessConfig =
  HeadlessConfig
    { appName = Demo.appName
    , instanceReqs = []
    , deviceReqs = Dynamic.dynamicRenderingRequirements
    , vmaFlags = zero
    }
