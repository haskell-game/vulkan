{-# LANGUAGE DeriveAnyClass #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE DerivingVia #-}
{-# LANGUAGE OverloadedLists #-}
{-# LANGUAGE OverloadedRecordDot #-}
{-# LANGUAGE TemplateHaskell #-}
{-# LANGUAGE TypeFamilies #-}

-- | Converts the glitched image to what the encoder takes ("Recording.Nv12.Shader").
module Recording.Nv12
  ( Framing (..)
  , Nv12
  , allocateNv12
  , allocateSets
  , convert
  ) where

import Control.Monad.IO.Class (MonadIO)
import Control.Monad.Trans.Resource (ReleaseKey, ResourceT, allocate)
import Data.Foldable (toList)
import qualified Data.Vector as V
import Graphics.Gl.Block (Std430 (..))
import qualified Vulkan.Core10 as SamplerCreateInfo (SamplerCreateInfo (..))
import qualified Vulkan.Core10 as Vk
import Vulkan.Utils.Barrier (imageBarrier)
import Vulkan.Utils.Descriptors (combinedImageSamplerWrite, imageWrite)
import Vulkan.Utils.Pipeline (Pipeline)
import qualified Vulkan.Utils.Pipeline as Pipeline
import Vulkan.Utils.SpirV.Pipeline (allocateCompute)
import Vulkan.Utils.SpirV.TH (reflectShaderTypesBytes)
import Vulkan.Zero (zero)

import PingPong (PingPong (..))
import Recording.Encoder (Source (..))
import qualified Recording.Nv12.Shader as Shader
import Targets (Target (..))

-- Generate the @Framing@ push-constant record.
reflectShaderTypesBytes Shader.code

data Nv12 = Nv12
  { pipeline :: Pipeline
  , sampler :: Vk.Sampler
  }

allocateNv12 :: Vk.Device -> ResourceT IO Nv12
allocateNv12 device = do
  pipeline <- allocateCompute device () Shader.code
  (_, sampler) <- Vk.withSampler device samplerInfo Nothing allocate
  pure Nv12{pipeline, sampler}
  where
    samplerInfo =
      zero
        { SamplerCreateInfo.magFilter = Vk.FILTER_LINEAR
        , SamplerCreateInfo.minFilter = Vk.FILTER_LINEAR
        , SamplerCreateInfo.addressModeU = Vk.SAMPLER_ADDRESS_MODE_CLAMP_TO_EDGE
        , SamplerCreateInfo.addressModeV = Vk.SAMPLER_ADDRESS_MODE_CLAMP_TO_EDGE
        }

-- | These follow the targets, like the ones in "Glitch".
allocateSets :: Vk.Device -> Nv12 -> PingPong Target -> PingPong Source -> ResourceT IO (ReleaseKey, PingPong Vk.DescriptorSet)
allocateSets device nv12 glitched sources = do
  layout <- Pipeline.set nv12.pipeline.layout 0
  (key, [ping, pong]) <- Pipeline.allocateDescriptorSets device layout (length sources)
  let sets = PingPong ping pong
  Vk.updateDescriptorSets device (V.concat (toList (bindings <$> sets <*> glitched <*> sources))) []
  pure (key, sets)
  where
    bindings set target source =
      [ combinedImageSamplerWrite set 0 nv12.sampler target.view Vk.IMAGE_LAYOUT_GENERAL
      , storageImage set 1 source.luma
      , storageImage set 2 source.chroma
      ]
    storageImage set binding view = imageWrite set binding Vk.DESCRIPTOR_TYPE_STORAGE_IMAGE Vk.IMAGE_LAYOUT_GENERAL view

-- | Both images are in @GENERAL@ after that, just like the glitched one is before.
convert :: (MonadIO m) => Nv12 -> Vk.DescriptorSet -> Target -> Source -> Vk.Extent2D -> Vk.Extent2D -> Vk.CommandBuffer -> m ()
convert nv12 set glitched source visible coded cb = do
  Vk.cmdPipelineBarrier
    cb
    Vk.PIPELINE_STAGE_COMPUTE_SHADER_BIT
    Vk.PIPELINE_STAGE_COMPUTE_SHADER_BIT
    zero
    []
    []
    [ barrier Vk.ACCESS_SHADER_WRITE_BIT Vk.ACCESS_SHADER_READ_BIT Vk.IMAGE_LAYOUT_GENERAL glitched.image
    , barrier zero Vk.ACCESS_SHADER_WRITE_BIT Vk.IMAGE_LAYOUT_UNDEFINED source.image
    ]
  Pipeline.bind cb nv12.pipeline
  Pipeline.bindSet cb nv12.pipeline 0 set
  Pipeline.push cb nv12.pipeline Framing{width = visible.width, height = visible.height}
  Vk.cmdDispatch cb (coded.width `div` macroblock) (coded.height `div` macroblock) 1
  where
    macroblock = 16
    barrier from to layout = imageBarrier Vk.IMAGE_ASPECT_COLOR_BIT from to layout Vk.IMAGE_LAYOUT_GENERAL
