{-# LANGUAGE OverloadedLists #-}
{-# LANGUAGE TemplateHaskell #-}

{-| Converts a rendered image to the format that the encoder takes.

The shader is @shaders/nv12.comp@, compiled with @glslangValidator -V@.
-}
module Vulkan.Video.Utils.Nv12
  ( Nv12
  , allocateNv12
  , allocateSets
  , convert
  ) where

import Control.Monad.IO.Class (MonadIO)
import Control.Monad.IO.Unlift (MonadUnliftIO)
import Control.Monad.Trans.Resource (MonadResource, allocate, release)
import Data.ByteString (ByteString)
import Data.FileEmbed (embedFile, makeRelativeToProject)
import Data.Vector (Vector)
import Data.Vector qualified as V
import Data.Word (Word32)
import Vulkan.CStruct.Extends (SomeStruct (..))
import Vulkan.Core10 qualified as ComputePipelineCreateInfo (ComputePipelineCreateInfo (..))
import Vulkan.Core10 qualified as Vk
import Vulkan.Utils.Barrier (imageBarrier)
import Vulkan.Utils.Descriptors (combinedImageSamplerWrite, imageWrite)
import Vulkan.Utils.Pipeline (Pipeline (..))
import Vulkan.Utils.Pipeline qualified as Pipeline
import Vulkan.Utils.Pipeline.Specialization (withSpecialization)
import Vulkan.Utils.Shader (shaderModuleStage)
import Vulkan.Video.Utils.Encoder (Source (..))
import Vulkan.Zero (zero)

data Nv12 = Nv12
  { device :: Vk.Device
  , pipeline :: Pipeline
  , sampler :: Vk.Sampler
  }

code :: ByteString
code = $(makeRelativeToProject "shaders/nv12.spirv" >>= embedFile)

-- | The visible part of the picture is the same for all conversions.
allocateNv12 :: (MonadResource m, MonadUnliftIO m, MonadFail m) => Vk.Device -> Vk.Extent2D -> m Nv12
allocateNv12 device visible = do
  set <- Pipeline.allocateSetLayout device zero{Vk.bindings}
  layout <- Pipeline.allocateLayout device [(0, set)] []
  pipeline <- withSpecialization @[Word32] [visible.width, visible.height] \sizes -> do
    (stageKey, stage) <- shaderModuleStage device Vk.SHADER_STAGE_COMPUTE_BIT sizes code
    (_, (_, pipelines)) <-
      Vk.withComputePipelines device zero [SomeStruct zero{ComputePipelineCreateInfo.layout = layout.pipelineLayout, ComputePipelineCreateInfo.stage = stage}] Nothing allocate
    release stageKey
    pure Pipeline{pipeline = V.head pipelines, bindPoint = Vk.PIPELINE_BIND_POINT_COMPUTE, layout}
  (_, sampler) <- Vk.withSampler device samplerInfo Nothing allocate
  pure Nv12{..}
  where
    bindings = [binding 0 Vk.DESCRIPTOR_TYPE_COMBINED_IMAGE_SAMPLER, binding 1 Vk.DESCRIPTOR_TYPE_STORAGE_IMAGE, binding 2 Vk.DESCRIPTOR_TYPE_STORAGE_IMAGE]
    binding number descriptorType =
      zero{Vk.binding = number, Vk.descriptorType = descriptorType, Vk.descriptorCount = 1, Vk.stageFlags = Vk.SHADER_STAGE_COMPUTE_BIT}
    samplerInfo =
      zero
        { Vk.magFilter = Vk.FILTER_LINEAR
        , Vk.minFilter = Vk.FILTER_LINEAR
        , Vk.addressModeU = Vk.SAMPLER_ADDRESS_MODE_CLAMP_TO_EDGE
        , Vk.addressModeV = Vk.SAMPLER_ADDRESS_MODE_CLAMP_TO_EDGE
        , Vk.addressModeW = Vk.SAMPLER_ADDRESS_MODE_CLAMP_TO_EDGE
        }

-- | One for each source to write to.
allocateSets :: (MonadResource m, MonadFail m) => Nv12 -> Vector Source -> m (Vector Vk.DescriptorSet)
allocateSets nv12 sources = do
  layout <- Pipeline.set nv12.pipeline.layout 0
  (_, sets) <- Pipeline.allocateDescriptorSets nv12.device layout (length sources)
  Vk.updateDescriptorSets nv12.device (V.concatMap planes (V.zip sets sources)) []
  pure sets
  where
    planes :: (Vk.DescriptorSet, Source) -> Vector (SomeStruct Vk.WriteDescriptorSet)
    planes (set, source) = [storageImage set 1 source.luma, storageImage set 2 source.chroma]
    storageImage set binding = imageWrite set binding Vk.DESCRIPTOR_TYPE_STORAGE_IMAGE Vk.IMAGE_LAYOUT_GENERAL

{- | Record the conversion of an image in the given layout.

The source ends up in @GENERAL@. Its descriptor set must not be in use.
-}
convert :: (MonadIO m) => Nv12 -> Vk.DescriptorSet -> Source -> Vk.Extent2D -> Vk.ImageView -> Vk.ImageLayout -> Vk.CommandBuffer -> m ()
convert nv12 set source coded view layout commands = do
  Vk.updateDescriptorSets nv12.device [combinedImageSamplerWrite set 0 nv12.sampler view layout] []
  Vk.cmdPipelineBarrier
    commands
    Vk.PIPELINE_STAGE_COMPUTE_SHADER_BIT
    Vk.PIPELINE_STAGE_COMPUTE_SHADER_BIT
    zero
    []
    []
    [imageBarrier Vk.IMAGE_ASPECT_COLOR_BIT zero Vk.ACCESS_SHADER_WRITE_BIT Vk.IMAGE_LAYOUT_UNDEFINED Vk.IMAGE_LAYOUT_GENERAL source.image]
  Pipeline.bind commands nv12.pipeline
  Pipeline.bindSet commands nv12.pipeline 0 set
  Vk.cmdDispatch commands (coded.width `div` macroblock) (coded.height `div` macroblock) 1
  where
    macroblock = 16
