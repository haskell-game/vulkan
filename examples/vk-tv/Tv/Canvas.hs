{-# LANGUAGE OverloadedLists #-}
{-# LANGUAGE OverloadedRecordDot #-}

{-| The images a recorded room is drawn on, one for each frame in flight.

The TV is drawn in linear light, but a recording takes the colors as they are
shown. Two views of the same image convert between them.
-}
module Tv.Canvas
  ( Canvas (..)
  , format
  , allocateCanvases
  , finish
  ) where

import Control.Monad.IO.Class (MonadIO)
import Control.Monad.Trans.Resource (ReleaseKey, ResourceT, allocate, register, release)
import Data.Bits ((.|.))
import Data.Foldable (for_)
import PingPong (PingPong)
import qualified PingPong
import Vulkan.CStruct.Extends (pattern (:&), pattern (::&))
import qualified Vulkan.Core10 as Vk
import qualified Vulkan.Core12 as Vk
import Vulkan.Utils.Barrier (imageBarrier)
import Vulkan.Zero (zero)
import qualified VulkanMemoryAllocator as AllocationCreateInfo (AllocationCreateInfo (..))
import qualified VulkanMemoryAllocator as VMA

data Canvas = Canvas
  { image :: Vk.Image
  , linear :: Vk.ImageView
  -- ^ To draw on.
  , shown :: Vk.ImageView
  -- ^ To record from.
  }

format :: Vk.Format
format = Vk.FORMAT_R8G8B8A8_SRGB

-- | The 'ReleaseKey' frees both.
allocateCanvases :: VMA.Allocator -> Vk.Device -> Vk.Extent2D -> ResourceT IO (PingPong Canvas, ReleaseKey)
allocateCanvases allocator device (Vk.Extent2D width height) = do
  canvases <- PingPong.twice do
    (imageKey, (image, _, _)) <- VMA.withImage allocator imageInfo zero{AllocationCreateInfo.usage = VMA.MEMORY_USAGE_GPU_ONLY} allocate
    (linearKey, linear) <- Vk.withImageView device (viewInfo image format) Nothing allocate
    (shownKey, shown) <- Vk.withImageView device (viewInfo image shownFormat) Nothing allocate
    pure ([shownKey, linearKey, imageKey] :: [ReleaseKey], Canvas{image, linear, shown})
  key <- register $ for_ canvases \(keys, _) -> mapM_ release keys
  pure (snd <$> canvases, key)
  where
    shownFormat = Vk.FORMAT_R8G8B8A8_UNORM
    imageInfo =
      zero
        { Vk.flags = Vk.IMAGE_CREATE_MUTABLE_FORMAT_BIT
        , Vk.imageType = Vk.IMAGE_TYPE_2D
        , Vk.format = format
        , Vk.extent = Vk.Extent3D width height 1
        , Vk.mipLevels = 1
        , Vk.arrayLayers = 1
        , Vk.samples = Vk.SAMPLE_COUNT_1_BIT
        , Vk.tiling = Vk.IMAGE_TILING_OPTIMAL
        , Vk.usage = Vk.IMAGE_USAGE_COLOR_ATTACHMENT_BIT .|. Vk.IMAGE_USAGE_SAMPLED_BIT .|. Vk.IMAGE_USAGE_TRANSFER_SRC_BIT
        , Vk.initialLayout = Vk.IMAGE_LAYOUT_UNDEFINED
        }
        ::& Vk.ImageFormatListCreateInfo{viewFormats = [format, shownFormat]}
          :& ()
    viewInfo image viewFormat =
      zero
        { Vk.image = image
        , Vk.viewType = Vk.IMAGE_VIEW_TYPE_2D
        , Vk.format = viewFormat
        , Vk.subresourceRange = Vk.ImageSubresourceRange Vk.IMAGE_ASPECT_COLOR_BIT 0 1 0 1
        }

-- | Hand the drawn image over to compute shaders, in @GENERAL@.
finish :: (MonadIO m) => Canvas -> Vk.CommandBuffer -> m ()
finish canvas commands =
  Vk.cmdPipelineBarrier
    commands
    Vk.PIPELINE_STAGE_COLOR_ATTACHMENT_OUTPUT_BIT
    Vk.PIPELINE_STAGE_COMPUTE_SHADER_BIT
    zero
    []
    []
    [ imageBarrier
        Vk.IMAGE_ASPECT_COLOR_BIT
        Vk.ACCESS_COLOR_ATTACHMENT_WRITE_BIT
        Vk.ACCESS_SHADER_READ_BIT
        Vk.IMAGE_LAYOUT_COLOR_ATTACHMENT_OPTIMAL
        Vk.IMAGE_LAYOUT_GENERAL
        canvas.image
    ]
