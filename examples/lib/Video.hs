{-# LANGUAGE OverloadedLists #-}
{-# LANGUAGE OverloadedRecordDot #-}

-- | What decoding and encoding have in common.
module Video
  ( pictureFormat
  , allocatePictures
  , allocateSession
  ) where

import Control.Monad (unless)
import Control.Monad.Trans.Resource (ResourceT, allocate)
import Data.Bits (complement, (.&.))
import Data.Vector (Vector)
import qualified Data.Vector as V
import Data.Word (Word32)
import Vulkan.CStruct.Extends (SomeStruct (..), pattern (:&), pattern (::&))
import qualified Vulkan.Core10 as Vk
import qualified Vulkan.Core11 as Vk
import qualified Vulkan.Video as Vk
import Vulkan.Zero (zero)
import qualified VulkanMemoryAllocator as AllocationCreateInfo (AllocationCreateInfo (..))
import qualified VulkanMemoryAllocator as VMA

pictureFormat :: Vk.Format
pictureFormat = Vk.FORMAT_G8_B8R8_2PLANE_420_UNORM

-- | An image with one layer per picture, and the views for the video commands.
allocatePictures
  :: Vk.Device
  -> VMA.Allocator
  -> SomeStruct Vk.VideoProfileInfoKHR
  -> Vk.Extent2D
  -> Word32
  -> Vector Word32
  -- ^ Queue families to share the image between.
  -> Vk.ImageUsageFlags
  -> ResourceT IO (Vk.Image, Vector Vk.ImageView)
allocatePictures device allocator profile (Vk.Extent2D width height) count families usage = do
  (_, (image, _, _)) <-
    VMA.withImage
      allocator
      ( zero
          { Vk.imageType = Vk.IMAGE_TYPE_2D
          , Vk.format = pictureFormat
          , Vk.extent = Vk.Extent3D width height 1
          , Vk.mipLevels = 1
          , Vk.arrayLayers = count
          , Vk.samples = Vk.SAMPLE_COUNT_1_BIT
          , Vk.tiling = Vk.IMAGE_TILING_OPTIMAL
          , Vk.usage = usage
          , Vk.sharingMode = if V.null families then Vk.SHARING_MODE_EXCLUSIVE else Vk.SHARING_MODE_CONCURRENT
          , Vk.queueFamilyIndices = families
          , Vk.initialLayout = Vk.IMAGE_LAYOUT_UNDEFINED
          }
          ::& Vk.VideoProfileListInfoKHR{profiles = [profile]}
            :& ()
      )
      zero{AllocationCreateInfo.usage = VMA.MEMORY_USAGE_GPU_ONLY}
      allocate
  views <- V.generateM (fromIntegral count) \layer ->
    snd <$> Vk.withImageView device (layerView image (fromIntegral layer) ::& Vk.ImageViewUsageCreateInfo{usage = videoUsage} :& ()) Nothing allocate
  pure (image, views)
  where
    videoUsage = usage .&. complement Vk.IMAGE_USAGE_SAMPLED_BIT
    layerView image layer =
      zero
        { Vk.image = image
        , Vk.viewType = Vk.IMAGE_VIEW_TYPE_2D
        , Vk.format = pictureFormat
        , Vk.subresourceRange = Vk.ImageSubresourceRange Vk.IMAGE_ASPECT_COLOR_BIT 0 1 layer 1
        }

-- | A session with its memory bound, if it needs any.
allocateSession :: Vk.Device -> VMA.Allocator -> Vk.VideoSessionCreateInfoKHR '[] -> ResourceT IO Vk.VideoSessionKHR
allocateSession device allocator info = do
  (_, session) <- Vk.withVideoSessionKHR device info Nothing allocate
  (_, requirements) <- Vk.getVideoSessionMemoryRequirementsKHR device session
  binds <- V.forM requirements \requirement -> do
    (_, (_, allocation)) <- VMA.withMemory allocator requirement.memoryRequirements zero allocate
    pure
      Vk.BindVideoSessionMemoryInfoKHR
        { memoryBindIndex = requirement.memoryBindIndex
        , memory = allocation.deviceMemory
        , memoryOffset = allocation.offset
        , memorySize = requirement.memoryRequirements.size
        }
  unless (V.null binds) $ Vk.bindVideoSessionMemoryKHR device session binds
  pure session
