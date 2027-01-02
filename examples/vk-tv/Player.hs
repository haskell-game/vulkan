{-# LANGUAGE OverloadedRecordDot #-}
{-# LANGUAGE QuasiQuotes #-}

{-| The TV with a reel in it.

"Video.Decoder" decodes the pictures of the "Video.Reel" as their time comes, and "Tv" draws
the one to show. Where the time comes from and where the room is drawn is up to
the caller.
-}
module Player
  ( appName
  , frameSize
  , Coding (..)
  , codingQueues
  , deviceRequirements
  , Player (..)
  , allocatePlayer
  , watch
  , drawOn
  , submit
  ) where

import Control.Monad (forM_)
import Control.Monad.IO.Class (MonadIO, liftIO)
import Control.Monad.Trans.Resource (MonadResource, ResourceT)
import Data.IORef (IORef, newIORef, readIORef, writeIORef)
import Data.Text (Text)
import qualified Vulkan.Core10 as Vk
import Vulkan.Core11.Promoted_From_VK_KHR_sampler_ycbcr_conversion (PhysicalDeviceSamplerYcbcrConversionFeatures)
import qualified Vulkan.Core13 as Vk
import Vulkan.Requirement (DeviceRequirement)
import Vulkan.Utils.Barrier (transitionColorAttachment)
import Vulkan.Utils.DynamicRendering (dynamicRenderingRequirements)
import Vulkan.Utils.Frame (SubmitExtras, allocatePrimary, noExtras)
import Vulkan.Utils.QueueAssignment (QueueFamilyIndex (..))
import Vulkan.Utils.Queues (ExtraQueue (..), Queues (..))
import Vulkan.Utils.Requirements.TH (reqs)
import Vulkan.Utils.VulkanContext (VulkanContext (..))
import Vulkan.Video.Utils.Queues (decodeH264, encodeH264)
import qualified VulkanMemoryAllocator as VMA

import Tv (Tv)
import qualified Tv
import Tv.Canvas (Canvas (..))
import qualified Tv.Canvas as Canvas
import Video.Decoder (Decoder (..))
import qualified Video.Decoder as Decoder
import Video.Reel (Picture (..), Playhead, Reel, Reference (..))
import qualified Video.Reel as Reel
import Video.Relay (Relay)
import qualified Video.Relay as Relay

appName :: Text
appName = "Vulkan TV"

-- | The size of the recording, and of the window at first.
frameSize :: Vk.Extent2D
frameSize = Vk.Extent2D 1280 720

data Coding a = Coding
  { decode :: a
  , encode :: Maybe a
  }
  deriving (Functor, Foldable, Traversable)

-- | The queues to play a video, and to record it if there is a file for that.
codingQueues :: Maybe FilePath -> Coding ExtraQueue
codingQueues recording = Coding{decode = decodeH264{isRequired = True}, encode = encodeH264{isRequired = True} <$ recording}

deviceRequirements :: [DeviceRequirement]
deviceRequirements = dynamicRenderingRequirements <> [reqs|PhysicalDeviceSamplerYcbcrConversionFeatures.samplerYcbcrConversion|]

data Player = Player
  { device :: Vk.Device
  , decodeQueue :: Vk.Queue
  , drawQueue :: Vk.Queue
  , decoder :: Decoder
  , tv :: Tv
  , relay :: Relay
  , playhead :: IORef Playhead
  }

allocatePlayer :: VulkanContext rr -> VMA.Allocator -> (QueueFamilyIndex, Vk.Queue) -> Vk.Format -> Reel -> ResourceT IO Player
allocatePlayer context allocator (QueueFamilyIndex decodeFamily, decodeQueue) colorFormat reel = do
  decoder <- Decoder.allocateDecoder context.vcPhysicalDevice device allocator decodeFamily drawFamily reel
  tv <- Tv.allocateTv device colorFormat reel decoder.output
  relay <- Relay.allocateRelay device
  playhead <- liftIO $ newIORef (Reel.start reel)
  pure Player{device, decodeQueue, drawQueue, decoder, tv, relay, playhead}
  where
    device = context.vcDevice
    (QueueFamilyIndex drawFamily, drawQueue) = context.vcQueues.qGraphics

-- | Decode what is due at the given time, and return the picture to show.
watch :: (MonadResource m) => Player -> Vk.CommandPool -> Double -> m Picture
watch player pool time = do
  (playhead, pictures, shown) <- liftIO $ Reel.advance time <$> readIORef player.playhead
  forM_ pictures \picture -> do
    commands <- allocatePrimary player.device pool
    Decoder.record player.decoder picture commands
    Vk.endCommandBuffer commands
    liftIO $ Relay.submit player.relay player.decodeQueue Vk.PIPELINE_STAGE_2_VIDEO_DECODE_BIT_KHR noExtras commands
  liftIO $ writeIORef player.playhead playhead
  pure shown

-- | Draw the room showing the picture, ready to be recorded.
drawOn :: (MonadIO m) => Canvas -> Vk.Extent2D -> Player -> Picture -> Double -> Vk.CommandBuffer -> m ()
drawOn canvas extent player picture time commands = do
  transitionColorAttachment commands canvas.image
  Tv.draw player.tv picture.self.slot (realToFrac time) extent canvas.linear commands
  Canvas.finish canvas commands

-- | Submit the commands that draw the TV.
submit :: Player -> SubmitExtras -> Vk.CommandBuffer -> IO ()
submit player = Relay.submit player.relay player.drawQueue Tv.samplingStages
