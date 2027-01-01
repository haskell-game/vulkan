{-# LANGUAGE OverloadedRecordDot #-}

{-| Renders the demo to a file at its own pace, without a window.

The time comes from the frame number. However long the frames take, the recording
stays in sync with the tune.
-}
module Offline
  ( render
  ) where

import Control.Monad (forM_)
import Control.Monad.IO.Class (liftIO)
import Control.Monad.Trans.Resource (register, runResourceT)
import Data.IORef (modifyIORef')
import qualified Data.Vector as V
import VideoBoot (Booted (..), bootHeadless)
import qualified Vulkan.Core10 as Vk
import Vulkan.Utils.Frame (SubmitExtras (..), noExtras)
import Vulkan.Utils.QueueAssignment (QueueFamilyIndex (..))
import Vulkan.Utils.Queues (Queues (..))
import Vulkan.Utils.VulkanContext (VulkanContext (..))

import qualified Commands
import Demo (Demo (..), Encoding (..))
import qualified Demo
import qualified PingPong
import qualified Recording
import Targets (Target (..), Targets (..))
import qualified Targets

framesPerSecond :: (Num a) => a
framesPerSecond = 60

-- | Record this many seconds from the start of the tune.
render :: FilePath -> Double -> IO ()
render path seconds = runResourceT do
  booted <- bootHeadless Demo.recordingConfig
  let
    device = booted.context.vcDevice
    (QueueFamilyIndex drawFamily, drawQueue) = booted.context.vcQueues.qGraphics
  demo <- Demo.allocateDemo booted.allocator device
  (targets, _) <- Targets.allocateTargets booted.allocator device demo.glitch Demo.frameSize
  commands <- Commands.allocateCommands device drawFamily
  recording <- Recording.allocateRecording booted.context booted.allocator booted.video.encode path Demo.frameSize
  (_, feed) <- Recording.allocateFeed recording ((.post.view) <$> targets)
  _ <- register (Vk.deviceWaitIdle device)

  liftIO $ forM_ (V.enumFromN 0 (round (seconds * framesPerSecond))) \number -> do
    let
      slot = PingPong.slot number
      target = PingPong.current slot targets
      frame = PingPong.current slot commands
      time = fromIntegral number / framesPerSecond
    Recording.waitForRoom recording slot
    cue <- Demo.cueAt demo time (realToFrac time)
    Commands.oneTime frame do
      Demo.render demo cue target Demo.frameSize frame
      Recording.convert feed slot frame
    Recording.submit recording slot time \rendered ->
      Commands.submit drawQueue noExtras{signals = [rendered]} frame
    modifyIORef' demo.submitted (+ 1)
