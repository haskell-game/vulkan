{-# LANGUAGE OverloadedLists #-}

-- | Image blits shared by the examples.
module Blit
  ( blitImage
  , blitToPresent
  ) where

import Control.Monad.IO.Class (MonadIO)
import qualified Vulkan.Core10 as Vk
import Vulkan.Utils.Barrier (imageBarrier)
import Vulkan.Zero (zero)

{- | Blit a whole colour image onto another of the same extent, source in
@TRANSFER_SRC_OPTIMAL@ and destination in @TRANSFER_DST_OPTIMAL@ (nearest
filter; handles the RGBA→BGRA swapchain conversion).
-}
blitImage :: (MonadIO m) => Vk.Extent2D -> Vk.Image -> Vk.Image -> Vk.CommandBuffer -> m ()
blitImage extent src dst cb =
  Vk.cmdBlitImage
    cb
    src
    Vk.IMAGE_LAYOUT_TRANSFER_SRC_OPTIMAL
    dst
    Vk.IMAGE_LAYOUT_TRANSFER_DST_OPTIMAL
    [ Vk.ImageBlit
        { Vk.srcSubresource = layers
        , Vk.srcOffsets = offsets
        , Vk.dstSubresource = layers
        , Vk.dstOffsets = offsets
        }
    ]
    Vk.FILTER_NEAREST
  where
    layers = Vk.ImageSubresourceLayers Vk.IMAGE_ASPECT_COLOR_BIT 0 0 1
    offsets = case extent of
      Vk.Extent2D w h -> (Vk.Offset3D 0 0 0, Vk.Offset3D (fromIntegral w) (fromIntegral h) 1)

{- | Blit a finished frame onto a swapchain image of the same extent, and leave it
ready to present.

The frame is in @GENERAL@, last used by a compute shader.
-}
blitToPresent :: (MonadIO m) => Vk.Extent2D -> Vk.Image -> Vk.Image -> Vk.CommandBuffer -> m ()
blitToPresent extent frame swapImage cb = do
  Vk.cmdPipelineBarrier
    cb
    Vk.PIPELINE_STAGE_COMPUTE_SHADER_BIT
    Vk.PIPELINE_STAGE_TRANSFER_BIT
    zero
    []
    []
    [ imageBarrier
        Vk.IMAGE_ASPECT_COLOR_BIT
        Vk.ACCESS_SHADER_WRITE_BIT
        Vk.ACCESS_TRANSFER_READ_BIT
        Vk.IMAGE_LAYOUT_GENERAL
        Vk.IMAGE_LAYOUT_TRANSFER_SRC_OPTIMAL
        frame
    , imageBarrier
        Vk.IMAGE_ASPECT_COLOR_BIT
        zero
        Vk.ACCESS_TRANSFER_WRITE_BIT
        Vk.IMAGE_LAYOUT_UNDEFINED
        Vk.IMAGE_LAYOUT_TRANSFER_DST_OPTIMAL
        swapImage
    ]
  blitImage extent frame swapImage cb
  Vk.cmdPipelineBarrier
    cb
    Vk.PIPELINE_STAGE_TRANSFER_BIT
    Vk.PIPELINE_STAGE_BOTTOM_OF_PIPE_BIT
    zero
    []
    []
    [ imageBarrier
        Vk.IMAGE_ASPECT_COLOR_BIT
        Vk.ACCESS_TRANSFER_WRITE_BIT
        zero
        Vk.IMAGE_LAYOUT_TRANSFER_DST_OPTIMAL
        Vk.IMAGE_LAYOUT_PRESENT_SRC_KHR
        swapImage
    ]
