{-# LANGUAGE DeriveAnyClass #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE DerivingVia #-}
{-# LANGUAGE OverloadedLists #-}
{-# LANGUAGE OverloadedRecordDot #-}
{-# LANGUAGE TemplateHaskell #-}
{-# LANGUAGE TypeFamilies #-}

-- | Converts a rendered image to what the encoder takes ("Recording.Nv12.Shader").
module Recording.Nv12
  ( Framing (..)
  , Nv12
  , allocateNv12
  , allocateSets
  , convert
  ) where

import Control.Monad.IO.Class (MonadIO)
import Control.Monad.Trans.Resource (ReleaseKey, ResourceT)
import Data.Foldable (toList)
import qualified Data.Vector as V
import Graphics.Gl.Block (Std430 (..))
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
import RenderTarget (allocateLinearSampler)

-- Generate the @Framing@ push-constant record.
reflectShaderTypesBytes Shader.code

data Nv12 = Nv12
  { pipeline :: Pipeline
  , sampler :: Vk.Sampler
  }

allocateNv12 :: Vk.Device -> ResourceT IO Nv12
allocateNv12 device = do
  pipeline <- allocateCompute device () Shader.code
  (_, sampler) <- allocateLinearSampler device
  pure Nv12{pipeline, sampler}

-- | These follow the rendered images, which can be replaced during the recording.
allocateSets :: Vk.Device -> Nv12 -> PingPong Vk.ImageView -> PingPong Source -> ResourceT IO (ReleaseKey, PingPong Vk.DescriptorSet)
allocateSets device nv12 rendered sources = do
  layout <- Pipeline.set nv12.pipeline.layout 0
  (key, [ping, pong]) <- Pipeline.allocateDescriptorSets device layout (length sources)
  let sets = PingPong ping pong
  Vk.updateDescriptorSets device (V.concat (toList (bindings <$> sets <*> rendered <*> sources))) []
  pure (key, sets)
  where
    bindings set view source =
      [ combinedImageSamplerWrite set 0 nv12.sampler view Vk.IMAGE_LAYOUT_GENERAL
      , storageImage set 1 source.luma
      , storageImage set 2 source.chroma
      ]
    storageImage set binding view = imageWrite set binding Vk.DESCRIPTOR_TYPE_STORAGE_IMAGE Vk.IMAGE_LAYOUT_GENERAL view

-- | The source ends up in @GENERAL@, where the rendered image has to be all the time.
convert :: (MonadIO m) => Nv12 -> Vk.DescriptorSet -> Source -> Vk.Extent2D -> Vk.Extent2D -> Vk.CommandBuffer -> m ()
convert nv12 set source visible coded cb = do
  Vk.cmdPipelineBarrier
    cb
    Vk.PIPELINE_STAGE_COMPUTE_SHADER_BIT
    Vk.PIPELINE_STAGE_COMPUTE_SHADER_BIT
    zero
    [Vk.MemoryBarrier Vk.ACCESS_SHADER_WRITE_BIT Vk.ACCESS_SHADER_READ_BIT]
    []
    [imageBarrier Vk.IMAGE_ASPECT_COLOR_BIT zero Vk.ACCESS_SHADER_WRITE_BIT Vk.IMAGE_LAYOUT_UNDEFINED Vk.IMAGE_LAYOUT_GENERAL source.image]
  Pipeline.bind cb nv12.pipeline
  Pipeline.bindSet cb nv12.pipeline 0 set
  Pipeline.push cb nv12.pipeline Framing{width = visible.width, height = visible.height}
  Vk.cmdDispatch cb (coded.width `div` macroblock) (coded.height `div` macroblock) 1
  where
    macroblock = 16
