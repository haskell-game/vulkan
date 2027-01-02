{-# LANGUAGE OverloadedLists #-}

{-| Records frames to an MP4 file while the next ones are rendered.

@
recording <- snd \<$\> allocateRecording context allocator queue ('Encoder.defaultConfig' extent) "video.mp4"

shot <- 'tryNext' recording
-- record the frame
'convert' shot view layout commands
-- submit the frame, signalling ('rendered' shot)
'encode' shot time
@

The frame converts its image in its own commands, and the video queue encodes the
result. A thread waits for that and writes the file.

Two pictures can be on their way at once. 'next' waits for a place when there is
none, so that no frame is lost. 'tryNext' lets the caller skip the picture
instead.

There is a shorter way for frame graphs in "Vulkan.Video.Utils.FrameGraph".
-}
module Vulkan.Video.Utils.Recording
  ( Recording
  , allocateRecording
  , Shot
  , next
  , tryNext
  , convert
  , rendered
  , encode
  ) where

import Control.Concurrent.Async (async, link, wait)
import Control.Concurrent.Chan (Chan, newChan, readChan, writeChan)
import Control.Concurrent.MVar (MVar, newMVar, putMVar, takeMVar, tryTakeMVar)
import Control.Exception (onException)
import Control.Monad.IO.Class (MonadIO, liftIO)
import Control.Monad.Trans.Resource (MonadResource, ReleaseKey, ResourceT, allocate, closeInternalState, createInternalState, release, runInternalState)
import Data.Foldable (toList)
import Data.Functor ((<&>))
import Data.IORef (IORef, newIORef, readIORef, writeIORef)
import Data.Vector (Vector)
import Data.Vector qualified as V
import Data.Word (Word64)
import Vulkan.CStruct.Extends (SomeStruct (..))
import Vulkan.Core10 qualified as CommandBufferBeginInfo (CommandBufferBeginInfo (..))
import Vulkan.Core10 qualified as CommandPoolCreateInfo (CommandPoolCreateInfo (..))
import Vulkan.Core10 qualified as Vk
import Vulkan.Core12 qualified as Vk
import Vulkan.Core13 qualified as Vk
import Vulkan.Utils.Frame (allocateTimelineSemaphore)
import Vulkan.Utils.QueueAssignment (QueueFamilyIndex (..))
import Vulkan.Utils.VulkanContext (VulkanContext (..))
import Vulkan.Video.Utils.Encoder (Encoder (..))
import Vulkan.Video.Utils.Encoder qualified as Encoder
import Vulkan.Video.Utils.Mp4 (Movie, Track (..))
import Vulkan.Video.Utils.Mp4 qualified as Mp4
import Vulkan.Video.Utils.Nv12 (Nv12)
import Vulkan.Video.Utils.Nv12 qualified as Nv12
import Vulkan.Zero (zero)
import VulkanMemoryAllocator qualified as VMA

data Recording = Recording
  { device :: Vk.Device
  , queue :: Vk.Queue
  , encoder :: Encoder
  , nv12 :: Nv12
  , places :: Vector Place
  , converted :: Vk.Semaphore
  -- ^ Counts the pictures ready to be encoded.
  , encoded :: Vk.Semaphore
  , jobs :: Chan (Maybe Job)
  , count :: IORef Int
  }

-- | What a picture occupies until it is written to the file.
data Place = Place
  { slot :: Encoder.Slot
  , set :: Vk.DescriptorSet
  , commands :: Vk.CommandBuffer
  , room :: MVar ()
  -- ^ Full when the place is free.
  }

-- | A picture on its way to the file.
data Job = Job
  { shot :: Shot
  , time :: Double
  }

-- | A place in the recording for the next picture.
data Shot = Shot
  { recording :: Recording
  , number :: Int
  , place :: Place
  }

{- | Start recording to the file.

The file is complete when the 'ReleaseKey' is released. That waits for the
pictures that are still on their way.

The queue is the one for 'Vulkan.Video.Utils.Queues.encodeH264'. The frames can
be converted on any queue of the context.
-}
allocateRecording
  :: (MonadResource m)
  => VulkanContext rr
  -> VMA.Allocator
  -> (QueueFamilyIndex, Vk.Queue)
  -> Encoder.Config
  -> FilePath
  -> m (ReleaseKey, Recording)
allocateRecording context allocator queue config path = do
  (key, scope) <- allocate createInternalState closeInternalState
  recording <- liftIO $ runInternalState (start context allocator queue config path) scope `onException` release key
  pure (key, recording)

start :: VulkanContext rr -> VMA.Allocator -> (QueueFamilyIndex, Vk.Queue) -> Encoder.Config -> FilePath -> ResourceT IO Recording
start context allocator (encodeFamily, queue) config path = do
  encoder <- Encoder.allocateEncoder context.vcPhysicalDevice device allocator encodeFamily.unQueueFamilyIndex drawFamilies config
  nv12 <- Nv12.allocateNv12 device encoder.visible
  sets <- Nv12.allocateSets nv12 (encoder.slots <&> (.source))
  (_, pool) <- Vk.withCommandPool device poolInfo Nothing allocate
  (_, buffers) <- Vk.withCommandBuffers device zero{Vk.commandPool = pool, Vk.level = Vk.COMMAND_BUFFER_LEVEL_PRIMARY, Vk.commandBufferCount = fromIntegral (length encoder.slots)} allocate
  places <- V.forM (V.zip3 encoder.slots sets buffers) \(slot, set, commands) -> do
    room <- liftIO $ newMVar ()
    pure Place{..}

  let first = V.head buffers
  oneTime first $ Encoder.prepare encoder first
  submit queue [] first []
  Vk.queueWaitIdle queue

  (_, converted) <- allocateTimelineSemaphore device 0
  (_, encoded) <- allocateTimelineSemaphore device 0
  jobs <- liftIO newChan
  count <- liftIO $ newIORef 0
  let recording = Recording{..}

  let track = Track{width = encoder.visible.width, height = encoder.visible.height, sequenceSet = encoder.sequenceSet, pictureSet = encoder.pictureSet}
  (_, movie) <- allocate (Mp4.create path track) Mp4.close
  (_, writer) <- allocate (async (writeJobs recording movie)) \writer -> writeChan jobs Nothing >> wait writer
  liftIO $ link writer
  pure recording
  where
    device = context.vcDevice
    drawFamilies = [family.unQueueFamilyIndex | (family, _) <- toList context.vcQueues]
    poolInfo =
      zero
        { CommandPoolCreateInfo.flags = Vk.COMMAND_POOL_CREATE_RESET_COMMAND_BUFFER_BIT
        , CommandPoolCreateInfo.queueFamilyIndex = encodeFamily.unQueueFamilyIndex
        }

writeJobs :: Recording -> Movie -> IO ()
writeJobs recording movie =
  readChan recording.jobs >>= \case
    Nothing -> pure ()
    Just Job{shot, time} -> do
      _ <- Vk.waitSemaphoresSafe recording.device zero{Vk.semaphores = [recording.converted, recording.encoded], Vk.values = [turn shot, turn shot]} maxBound
      packet <- Encoder.fetch recording.encoder shot.place.slot shot.number
      putMVar shot.place.room ()
      Mp4.append movie time packet.isKey packet.units
      writeJobs recording movie

-- | The value of the semaphores after the picture.
turn :: Shot -> Word64
turn shot = fromIntegral shot.number + 1

{- | Get a place for the next picture, no matter how long it takes.

After that, everything submitted for the picture before the last one is done.
Frames that are all recorded can take turns with two sets of resources.
-}
next :: (MonadIO m) => Recording -> m Shot
next recording = liftIO do
  shot <- upcoming recording
  takeMVar shot.place.room
  pure shot

-- | Get a place for the next picture if one is free.
tryNext :: (MonadIO m) => Recording -> m (Maybe Shot)
tryNext recording = liftIO do
  shot <- upcoming recording
  fmap (const shot) <$> tryTakeMVar shot.place.room

upcoming :: Recording -> IO Shot
upcoming recording = do
  number <- readIORef recording.count
  pure Shot{recording, number, place = recording.places V.! (number `mod` length recording.places)}

{- | Record the conversion of the frame's image, after the commands that render it.

The image is in the given layout, and compute shaders can see what was written to
it. It needs @SAMPLED@ usage, and its colors have to be ready to be shown. It is
scaled to fit the recording.
-}
convert :: (MonadIO m) => Shot -> Vk.ImageView -> Vk.ImageLayout -> Vk.CommandBuffer -> m ()
convert shot = Nv12.convert recording.nv12 shot.place.set shot.place.slot.source recording.encoder.coded
  where
    recording = shot.recording

-- | The submission with the conversion has to signal this timeline semaphore.
rendered :: Shot -> (Vk.Semaphore, Word64)
rendered shot = (shot.recording.converted, turn shot)

{- | Encode the picture, to be shown from the given time on.

Call this after submitting the frame, once for each 'Shot'. The time is in seconds
since the start of the recording.
-}
encode :: (MonadIO m) => Shot -> Double -> m ()
encode shot time = liftIO do
  oneTime commands $ Encoder.record recording.encoder shot.place.slot shot.number commands
  submit recording.queue [rendered shot] commands [(recording.encoded, turn shot)]
  writeIORef recording.count (shot.number + 1)
  writeChan recording.jobs (Just Job{..})
  where
    recording = shot.recording
    commands = shot.place.commands

oneTime :: (MonadIO m) => Vk.CommandBuffer -> m () -> m ()
oneTime commands = Vk.useCommandBuffer commands zero{CommandBufferBeginInfo.flags = Vk.COMMAND_BUFFER_USAGE_ONE_TIME_SUBMIT_BIT}

submit :: (MonadIO m) => Vk.Queue -> [(Vk.Semaphore, Word64)] -> Vk.CommandBuffer -> [(Vk.Semaphore, Word64)] -> m ()
submit queue waits commands signals =
  Vk.queueSubmit2
    queue
    [ SomeStruct
        zero
          { Vk.waitSemaphoreInfos = V.fromList (at Vk.PIPELINE_STAGE_2_VIDEO_ENCODE_BIT_KHR <$> waits)
          , Vk.commandBufferInfos = [SomeStruct Vk.CommandBufferSubmitInfo{next = (), commandBuffer = Vk.commandBufferHandle commands, deviceMask = 0}]
          , Vk.signalSemaphoreInfos = V.fromList (at Vk.PIPELINE_STAGE_2_ALL_COMMANDS_BIT <$> signals)
          }
    ]
    Vk.NULL_HANDLE
  where
    at stageMask (semaphore, value) = Vk.SemaphoreSubmitInfo{semaphore, value, stageMask, deviceIndex = 0}
