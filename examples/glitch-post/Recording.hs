{-# LANGUAGE OverloadedLists #-}
{-# LANGUAGE OverloadedRecordDot #-}
{-# LANGUAGE QuasiQuotes #-}

{-| Records frames to an MP4 file while the next ones are rendered.

A frame converts its image in its own commands ("Recording.Nv12"), then the
video queue encodes it ("Recording.Encoder"). A thread waits for the result and
writes it to the file ("Recording.Mp4").

Each frame in flight has its own slot in the recording. 'waitForRoom' holds the
caller back until the slot is free, 'hasRoom' lets it skip the picture instead.
-}
module Recording
  ( Recording (..)
  , videoConfig
  , allocateRecording
  , Feed (..)
  , allocateFeed
  , waitForRoom
  , hasRoom
  , convert
  , submit
  ) where

import Control.Concurrent.Async (async, link, wait)
import Control.Concurrent.Chan (Chan, newChan, readChan, writeChan)
import Control.Concurrent.MVar (MVar, newMVar, putMVar, takeMVar, tryTakeMVar)
import Control.Monad.IO.Class (MonadIO, liftIO)
import Control.Monad.Trans.Resource (ReleaseKey, ResourceT, allocate)
import Data.IORef (IORef, newIORef, readIORef, writeIORef)
import Data.Maybe (isJust)
import qualified Data.Vector as V
import Data.Word (Word64)
import VideoBoot (Booted (..), VideoConfig (..))
import Vulkan.CStruct.Extends (SomeStruct (..))
import Vulkan.Core10 (PhysicalDeviceFeatures)
import qualified Vulkan.Core10 as Vk
import qualified Vulkan.Core12 as Vk
import qualified Vulkan.Core13 as Vk
import Vulkan.Utils.DynamicRendering (dynamicRenderingRequirements)
import Vulkan.Utils.Frame (SubmitExtras (..), allocateTimelineSemaphore)
import Vulkan.Utils.QueueAssignment (QueueFamilyIndex (..))
import Vulkan.Utils.Queues (Queues (..))
import Vulkan.Utils.Requirements.TH (reqs)
import Vulkan.Utils.VulkanContext (VulkanContext (..))
import qualified Vulkan.Video as Vk
import Vulkan.Zero (zero)

import qualified Commands
import qualified Demo
import PingPong (PingPong, Slot)
import qualified PingPong
import Recording.Encoder (Encoder (..))
import qualified Recording.Encoder as Encoder
import Recording.H264 (Picture (..))
import qualified Recording.H264 as H264
import Recording.Mp4 (Movie, Track (..))
import qualified Recording.Mp4 as Mp4
import Recording.Nv12 (Nv12)
import qualified Recording.Nv12 as Nv12
import Targets (Target)

data Recording = Recording
  { device :: Vk.Device
  , drawQueue :: Vk.Queue
  , videoQueue :: Vk.Queue
  , encoder :: Encoder
  , nv12 :: Nv12
  , visible :: Vk.Extent2D
  , commands :: PingPong Vk.CommandBuffer
  , rendered :: Vk.Semaphore
  -- ^ Counts the frames ready to be encoded.
  , encoded :: Vk.Semaphore
  , room :: PingPong (MVar ())
  -- ^ Full when the slot is free.
  , jobs :: Chan (Maybe Job)
  , count :: IORef Int
  }

-- | A picture on its way to the file.
data Job = Job
  { number :: Int
  , slot :: Slot
  , time :: Double
  }

videoConfig :: VideoConfig
videoConfig =
  VideoConfig
    { appName = Demo.appName
    , operation = Vk.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR
    , extensions = [Vk.KHR_VIDEO_ENCODE_QUEUE_EXTENSION_NAME, Vk.KHR_VIDEO_ENCODE_H264_EXTENSION_NAME]
    , deviceReqs = dynamicRenderingRequirements <> [reqs|PhysicalDeviceFeatures.shaderStorageImageExtendedFormats|]
    }

-- | The file is complete when the resources are released.
allocateRecording :: Booted rr -> FilePath -> Vk.Extent2D -> ResourceT IO Recording
allocateRecording booted path visible = do
  encoder <- Encoder.allocateEncoder booted.context.vcPhysicalDevice device booted.allocator videoFamily drawFamily visible
  nv12 <- Nv12.allocateNv12 device
  commands <- Commands.allocateCommands device booted.videoFamily
  let first = PingPong.current (PingPong.slot 0) commands
  Commands.oneTime first $ Encoder.prepare encoder first
  liftIO $ submitCommands videoQueue (SubmitExtras [] []) first
  Vk.queueWaitIdle videoQueue

  (_, rendered) <- allocateTimelineSemaphore device 0
  (_, encoded) <- allocateTimelineSemaphore device 0
  room <- liftIO . PingPong.twice $ newMVar ()
  jobs <- liftIO newChan
  count <- liftIO $ newIORef 0
  let recording = Recording{..}

  [sequenceSet, pictureSet] <- pure encoder.headers
  (_, movie) <- allocate (Mp4.create path Track{width = visible.width, height = visible.height, sequenceSet, pictureSet}) Mp4.close
  (_, writer) <- allocate (async (writeJobs recording movie)) \writer -> writeChan jobs Nothing >> wait writer
  liftIO $ link writer
  pure recording
  where
    device = booted.context.vcDevice
    videoQueue = booted.videoQueue
    QueueFamilyIndex videoFamily = booted.videoFamily
    (QueueFamilyIndex drawFamily, drawQueue) = booted.context.vcQueues.qGraphics

writeJobs :: Recording -> Movie -> IO ()
writeJobs recording movie =
  readChan recording.jobs >>= \case
    Nothing -> pure ()
    Just job -> do
      _ <- Vk.waitSemaphoresSafe recording.device zero{Vk.semaphores = [recording.rendered, recording.encoded], Vk.values = [turn job.number, turn job.number]} maxBound
      bytes <- Encoder.fetch recording.device recording.encoder job.slot
      putMVar (PingPong.current job.slot recording.room) ()
      Mp4.append movie job.time (H264.pictureAt job.number).isKey (H264.splitUnits bytes)
      writeJobs recording movie

-- | The value of the semaphores after the picture.
turn :: Int -> Word64
turn number = fromIntegral number + 1

-- | A recording of the images that frames are rendered to.
data Feed = Feed
  { recording :: Recording
  , targets :: PingPong Target
  , sets :: PingPong Vk.DescriptorSet
  }

-- | The 'ReleaseKey' is for when the images are replaced.
allocateFeed :: Recording -> PingPong Target -> ResourceT IO (ReleaseKey, Feed)
allocateFeed recording targets = do
  (key, sets) <- Nv12.allocateSets recording.device recording.nv12 targets recording.encoder.sources
  pure (key, Feed{recording, targets, sets})

-- | Take the slot, no matter how long it takes.
waitForRoom :: Recording -> Slot -> IO ()
waitForRoom recording slot = takeMVar (PingPong.current slot recording.room)

-- | Take the slot if it is free.
hasRoom :: Recording -> Slot -> IO Bool
hasRoom recording slot = isJust <$> tryTakeMVar (PingPong.current slot recording.room)

-- | Record the conversion of the slot's image, after the commands that render it.
convert :: (MonadIO m) => Feed -> Slot -> Vk.CommandBuffer -> m ()
convert feed slot =
  Nv12.convert
    feed.recording.nv12
    (PingPong.current slot feed.sets)
    (PingPong.current slot feed.targets)
    (PingPong.current slot feed.recording.encoder.sources)
    feed.recording.visible
    feed.recording.encoder.coded

-- | Submit a frame with its conversion, then encode it to be shown at the given time.
submit :: Recording -> Slot -> Double -> SubmitExtras -> Vk.CommandBuffer -> IO ()
submit recording slot time extras frame = do
  number <- readIORef recording.count
  submitCommands recording.drawQueue extras{signals = (recording.rendered, turn number) : extras.signals} frame
  Commands.oneTime commands $ Encoder.record recording.encoder slot number commands
  submitCommands
    recording.videoQueue
    SubmitExtras
      { waits = [(recording.rendered, Vk.PIPELINE_STAGE_2_VIDEO_ENCODE_BIT_KHR, turn number)]
      , signals = [(recording.encoded, turn number)]
      }
    commands
  writeIORef recording.count (number + 1)
  writeChan recording.jobs (Just Job{number, slot, time})
  where
    commands = PingPong.current slot recording.commands

submitCommands :: Vk.Queue -> SubmitExtras -> Vk.CommandBuffer -> IO ()
submitCommands queue extras commands = Vk.queueSubmit2 queue [SomeStruct info] Vk.NULL_HANDLE
  where
    info =
      zero
        { Vk.waitSemaphoreInfos = V.fromList [semaphoreInfo semaphore stage value | (semaphore, stage, value) <- extras.waits]
        , Vk.commandBufferInfos = [SomeStruct Vk.CommandBufferSubmitInfo{next = (), commandBuffer = Vk.commandBufferHandle commands, deviceMask = 0}]
        , Vk.signalSemaphoreInfos = V.fromList [semaphoreInfo semaphore Vk.PIPELINE_STAGE_2_ALL_COMMANDS_BIT value | (semaphore, value) <- extras.signals]
        }
    semaphoreInfo semaphore stageMask value = Vk.SemaphoreSubmitInfo{semaphore, value, stageMask, deviceIndex = 0}
