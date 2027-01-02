{-# LANGUAGE DeriveAnyClass #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE DerivingVia #-}
{-# LANGUAGE OverloadedLists #-}
{-# LANGUAGE OverloadedRecordDot #-}
{-# LANGUAGE TemplateHaskell #-}
{-# LANGUAGE TypeFamilies #-}

{-| The television set ("Tv.Shader").

Decoded pictures are stored as Y′CbCr with the color at half the resolution. The
conversion to RGB is a part of the sampler, which has to be known to the
descriptor set layout and the image views.
-}
module Tv
  ( Tv
  , Scene (..)
  , allocateTv
  , draw
  , samplingStages
  ) where

import Control.Monad.IO.Class (MonadIO)
import Control.Monad.Trans.Resource (ResourceT, allocate)
import Data.Bits ((.|.))
import Data.Vector (Vector)
import qualified Data.Vector as V
import Data.Word (Word32)
import qualified Geomancy
import Graphics.Gl.Block (Std430 (..))
import Vulkan.CStruct.Extends (SomeStruct (..), pattern (:&), pattern (::&))
import qualified Vulkan.Core10 as SamplerCreateInfo (SamplerCreateInfo (..))
import qualified Vulkan.Core10 as Vk
import qualified Vulkan.Core11 as Vk
import qualified Vulkan.Core13 as Vk
import Vulkan.Utils.Descriptors (combinedImageSamplerWrite)
import qualified Vulkan.Utils.DynamicRendering as Dynamic
import Vulkan.Utils.DynamicState (allDynamicStates, applyDynamicStates, dynamicStateFor, fullScissor)
import Vulkan.Utils.Pipeline (Pipeline)
import qualified Vulkan.Utils.Pipeline as Pipeline
import Vulkan.Utils.SpirV.Descriptors (mergedDescriptorSetLayoutInfos, mergedPushConstantRanges)
import Vulkan.Utils.SpirV.Pipeline (allocateGraphicsPipeline)
import Vulkan.Utils.SpirV.Reflect (reflectBytes)
import Vulkan.Utils.SpirV.TH (reflectShaderTypesBytes)
import qualified Vulkan.Video.Utils.Session as Session
import Vulkan.Zero (zero)

import qualified Tv.Shader as Shader
import Video.Decoder (Target (..))
import Video.H264 (Color (..))
import Video.Reel (Reel (..), codedExtent, visibleExtent)

reflectShaderTypesBytes Shader.fragCode

data Tv = Tv
  { pipeline :: Pipeline
  , sets :: Vector Vk.DescriptorSet
  , source :: Target
  , visible :: Geomancy.Vec2
  , aspect :: Float
  }

allocateTv :: Vk.Device -> Vk.Format -> Reel -> Target -> ResourceT IO Tv
allocateTv device colorFormat reel source = do
  (_, conversion) <- Vk.withSamplerYcbcrConversion device (conversionInfo reel) Nothing allocate
  (_, sampler) <- Vk.withSampler device (samplerInfo ::& Vk.SamplerYcbcrConversionInfo{conversion} :& ()) Nothing allocate
  views <- V.forM [0 .. fromIntegral reel.slots - 1] \slot ->
    snd <$> Vk.withImageView device (viewInfo source.image slot ::& Vk.SamplerYcbcrConversionInfo{conversion} :& ()) Nothing allocate

  shaders <- traverse (\code -> (,code) <$> reflectBytes code) [Shader.vertCode, Shader.fragCode]
  setInfos <- either fail pure (mergedDescriptorSetLayoutInfos (map fst shaders))
  pushRanges <- either fail pure (mergedPushConstantRanges (map fst shaders))
  setLayouts <- traverse (traverse (Pipeline.allocateSetLayout device . withSampler sampler)) setInfos
  layout <- Pipeline.allocateLayout device setLayouts pushRanges
  pipeline <- allocateGraphicsPipeline device layout zero{Dynamic.colorFormats = [colorFormat]} () shaders

  sets <- allocateSets device pipeline sampler views
  pure
    Tv
      { pipeline
      , sets
      , source
      , visible = Geomancy.vec2 (inset visibleWidth codedWidth) (inset visibleHeight codedHeight)
      , aspect = fromIntegral visibleWidth / fromIntegral visibleHeight
      }
  where
    Vk.Extent2D codedWidth codedHeight = codedExtent reel
    Vk.Extent2D visibleWidth visibleHeight = visibleExtent reel
    inset size total = (fromIntegral size - 1) / fromIntegral total

conversionInfo :: Reel -> Vk.SamplerYcbcrConversionCreateInfo '[]
conversionInfo reel =
  Vk.SamplerYcbcrConversionCreateInfo
    { next = ()
    , format = Session.pictureFormat
    , ycbcrModel = case reel.color.matrix of
        1 -> Vk.SAMPLER_YCBCR_MODEL_CONVERSION_YCBCR_709
        2 | height >= highDefinition -> Vk.SAMPLER_YCBCR_MODEL_CONVERSION_YCBCR_709
        9 -> Vk.SAMPLER_YCBCR_MODEL_CONVERSION_YCBCR_2020
        _ -> Vk.SAMPLER_YCBCR_MODEL_CONVERSION_YCBCR_601
    , ycbcrRange = if reel.color.fullRange then Vk.SAMPLER_YCBCR_RANGE_ITU_FULL else Vk.SAMPLER_YCBCR_RANGE_ITU_NARROW
    , components = zero
    , xChromaOffset = Vk.CHROMA_LOCATION_COSITED_EVEN
    , yChromaOffset = Vk.CHROMA_LOCATION_MIDPOINT
    , chromaFilter = Vk.FILTER_LINEAR
    , forceExplicitReconstruction = False
    }
  where
    Vk.Extent2D _ height = visibleExtent reel
    highDefinition = 720

samplerInfo :: Vk.SamplerCreateInfo '[]
samplerInfo =
  zero
    { SamplerCreateInfo.magFilter = Vk.FILTER_LINEAR
    , SamplerCreateInfo.minFilter = Vk.FILTER_LINEAR
    , SamplerCreateInfo.addressModeU = Vk.SAMPLER_ADDRESS_MODE_CLAMP_TO_EDGE
    , SamplerCreateInfo.addressModeV = Vk.SAMPLER_ADDRESS_MODE_CLAMP_TO_EDGE
    , SamplerCreateInfo.addressModeW = Vk.SAMPLER_ADDRESS_MODE_CLAMP_TO_EDGE
    }

viewInfo :: Vk.Image -> Word32 -> Vk.ImageViewCreateInfo '[]
viewInfo image layer =
  zero
    { Vk.image = image
    , Vk.viewType = Vk.IMAGE_VIEW_TYPE_2D
    , Vk.format = Session.pictureFormat
    , Vk.subresourceRange = Vk.ImageSubresourceRange Vk.IMAGE_ASPECT_COLOR_BIT 0 1 layer 1
    }

withSampler :: Vk.Sampler -> Vk.DescriptorSetLayoutCreateInfo '[] -> Vk.DescriptorSetLayoutCreateInfo '[]
withSampler sampler info = info{Vk.bindings = V.map immutable info.bindings}
  where
    immutable binding = binding{Vk.immutableSamplers = [sampler]}

allocateSets :: Vk.Device -> Pipeline -> Vk.Sampler -> Vector Vk.ImageView -> ResourceT IO (Vector Vk.DescriptorSet)
allocateSets device pipeline sampler views = do
  set <- Pipeline.set pipeline.layout 0
  (_, pool) <-
    Vk.withDescriptorPool
      device
      zero
        { Vk.maxSets = count
        , Vk.poolSizes = [Vk.DescriptorPoolSize Vk.DESCRIPTOR_TYPE_COMBINED_IMAGE_SAMPLER (count * mostPlanes)]
        }
      Nothing
      allocate
  sets <- Vk.allocateDescriptorSets device zero{Vk.descriptorPool = pool, Vk.setLayouts = V.map (const set.layout) views}
  Vk.updateDescriptorSets
    device
    (V.zipWith (\target view -> combinedImageSamplerWrite target 0 sampler view Vk.IMAGE_LAYOUT_SHADER_READ_ONLY_OPTIMAL) sets views)
    []
  pure sets
  where
    count = fromIntegral (V.length views)
    mostPlanes = 3

-- | Draw the set showing the picture in the given slot.
draw :: (MonadIO m) => Tv -> Int -> Float -> Vk.Extent2D -> Vk.ImageView -> Vk.CommandBuffer -> m ()
draw tv slot time extent@(Vk.Extent2D width height) view commands = do
  borrow source.layout Vk.IMAGE_LAYOUT_SHADER_READ_ONLY_OPTIMAL
  Vk.cmdUseRendering commands (Dynamic.renderingInfo (fullScissor extent) [(view, Vk.Float32 0 0 0 1)] Nothing) do
    Pipeline.bind commands tv.pipeline
    applyDynamicStates allDynamicStates commands (dynamicStateFor extent)
    Pipeline.bindSet commands tv.pipeline 0 (tv.sets V.! slot)
    Pipeline.push
      commands
      tv.pipeline
      Scene
        { resolution = Geomancy.vec2 (fromIntegral width) (fromIntegral height)
        , visible = tv.visible
        , aspect = tv.aspect
        , time
        }
    Vk.cmdDraw commands 3 1 0 0
  borrow Vk.IMAGE_LAYOUT_SHADER_READ_ONLY_OPTIMAL source.layout
  where
    source = tv.source
    borrow from to =
      Vk.cmdPipelineBarrier2
        commands
        zero
          { Vk.imageMemoryBarriers =
              [ SomeStruct
                  Vk.ImageMemoryBarrier2
                    { next = ()
                    , srcStageMask = samplingStages
                    , srcAccessMask = zero
                    , dstStageMask = samplingStages
                    , dstAccessMask = Vk.ACCESS_2_SHADER_SAMPLED_READ_BIT
                    , oldLayout = from
                    , newLayout = to
                    , srcQueueFamilyIndex = Vk.QUEUE_FAMILY_IGNORED
                    , dstQueueFamilyIndex = Vk.QUEUE_FAMILY_IGNORED
                    , image = source.image
                    , subresourceRange = Vk.ImageSubresourceRange Vk.IMAGE_ASPECT_COLOR_BIT 0 1 (fromIntegral slot) 1
                    }
              ]
          }

-- | The stages that read the decoded picture.
samplingStages :: Vk.PipelineStageFlags2
samplingStages = Vk.PIPELINE_STAGE_2_VERTEX_SHADER_BIT .|. Vk.PIPELINE_STAGE_2_FRAGMENT_SHADER_BIT
