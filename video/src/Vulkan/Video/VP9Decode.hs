{-# language CPP #-}
-- No documentation found for Chapter "VP9Decode"
module Vulkan.Video.VP9Decode  ( StdVideoDecodeVP9PictureInfoFlags(..)
                               , StdVideoDecodeVP9PictureInfo(..)
                               , STD_VULKAN_VIDEO_CODEC_VP9_DECODE_SPEC_VERSION
                               , pattern STD_VULKAN_VIDEO_CODEC_VP9_DECODE_SPEC_VERSION
                               , STD_VULKAN_VIDEO_CODEC_VP9_DECODE_EXTENSION_NAME
                               , pattern STD_VULKAN_VIDEO_CODEC_VP9_DECODE_EXTENSION_NAME
                               , STD_VULKAN_VIDEO_CODEC_VP9_DECODE_API_VERSION_1_0_0
                               , pattern STD_VULKAN_VIDEO_CODEC_VP9_DECODE_API_VERSION_1_0_0
                               ) where

import Data.Bits ((.|.))
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Utils (maybePeek)
import GHC.Bits (testBit)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import Control.Monad.Trans.Class (lift)
import Control.Monad.Trans.Cont (evalContT)
import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (FromCStruct(..))
import Vulkan.CStruct (ToCStruct)
import Vulkan.CStruct (ToCStruct(..))
import Vulkan.Zero (Zero(..))
import Data.String (IsString)
import Data.Typeable (Typeable)
import Foreign.Storable (Storable)
import Foreign.Storable (Storable(peek))
import Foreign.Storable (Storable(poke))
import qualified Foreign.Storable (Storable(..))
import GHC.Generics (Generic)
import Data.Int (Int8)
import Foreign.Ptr (Ptr)
import Data.Word (Word16)
import Data.Word (Word32)
import Data.Word (Word8)
import Data.Kind (Type)
import Control.Monad.Trans.Cont (ContT(..))
import Vulkan.CStruct.Utils (flagBit)
import Vulkan.Video.VP9 (StdVideoVP9ColorConfig)
import Vulkan.Video.VP9 (StdVideoVP9FrameType)
import Vulkan.Video.VP9 (StdVideoVP9InterpolationFilter)
import Vulkan.Video.VP9 (StdVideoVP9LoopFilter)
import Vulkan.Video.VP9 (StdVideoVP9Profile)
import Vulkan.Video.VP9 (StdVideoVP9Segmentation)
-- No documentation found for TopLevel "StdVideoDecodeVP9PictureInfoFlags"
data StdVideoDecodeVP9PictureInfoFlags = StdVideoDecodeVP9PictureInfoFlags
  { -- No documentation found for Nested "StdVideoDecodeVP9PictureInfoFlags" "error_resilient_mode"
    error_resilient_mode :: Bool
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfoFlags" "intra_only"
    intra_only :: Bool
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfoFlags" "allow_high_precision_mv"
    allow_high_precision_mv :: Bool
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfoFlags" "refresh_frame_context"
    refresh_frame_context :: Bool
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfoFlags" "frame_parallel_decoding_mode"
    frame_parallel_decoding_mode :: Bool
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfoFlags" "segmentation_enabled"
    segmentation_enabled :: Bool
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfoFlags" "show_frame"
    show_frame :: Bool
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfoFlags" "UsePrevFrameMvs"
    usePrevFrameMvs :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoDecodeVP9PictureInfoFlags)
#endif
deriving instance Show StdVideoDecodeVP9PictureInfoFlags

instance ToCStruct StdVideoDecodeVP9PictureInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoDecodeVP9PictureInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (error_resilient_mode)) .|.
                                           (flagBit 1 (intra_only)) .|.
                                           (flagBit 2 (allow_high_precision_mv)) .|.
                                           (flagBit 3 (refresh_frame_context)) .|.
                                           (flagBit 4 (frame_parallel_decoding_mode)) .|.
                                           (flagBit 5 (segmentation_enabled)) .|.
                                           (flagBit 6 (show_frame)) .|.
                                           (flagBit 7 (usePrevFrameMvs))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoDecodeVP9PictureInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let error_resilient_mode = testBit bits 0
    let intra_only = testBit bits 1
    let allow_high_precision_mv = testBit bits 2
    let refresh_frame_context = testBit bits 3
    let frame_parallel_decoding_mode = testBit bits 4
    let segmentation_enabled = testBit bits 5
    let show_frame = testBit bits 6
    let usePrevFrameMvs = testBit bits 7
    pure $ StdVideoDecodeVP9PictureInfoFlags
             error_resilient_mode
             intra_only
             allow_high_precision_mv
             refresh_frame_context
             frame_parallel_decoding_mode
             segmentation_enabled
             show_frame
             usePrevFrameMvs

instance Storable StdVideoDecodeVP9PictureInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoDecodeVP9PictureInfoFlags where
  zero = StdVideoDecodeVP9PictureInfoFlags
           False
           False
           False
           False
           False
           False
           False
           False


-- No documentation found for TopLevel "StdVideoDecodeVP9PictureInfo"
data StdVideoDecodeVP9PictureInfo = StdVideoDecodeVP9PictureInfo
  { -- No documentation found for Nested "StdVideoDecodeVP9PictureInfo" "flags"
    flags :: StdVideoDecodeVP9PictureInfoFlags
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfo" "profile"
    profile :: StdVideoVP9Profile
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfo" "frame_type"
    frame_type :: StdVideoVP9FrameType
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfo" "frame_context_idx"
    frame_context_idx :: Word8
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfo" "reset_frame_context"
    reset_frame_context :: Word8
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfo" "refresh_frame_flags"
    refresh_frame_flags :: Word8
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfo" "ref_frame_sign_bias_mask"
    ref_frame_sign_bias_mask :: Word8
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfo" "interpolation_filter"
    interpolation_filter :: StdVideoVP9InterpolationFilter
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfo" "base_q_idx"
    base_q_idx :: Word8
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfo" "delta_q_y_dc"
    delta_q_y_dc :: Int8
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfo" "delta_q_uv_dc"
    delta_q_uv_dc :: Int8
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfo" "delta_q_uv_ac"
    delta_q_uv_ac :: Int8
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfo" "tile_cols_log2"
    tile_cols_log2 :: Word8
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfo" "tile_rows_log2"
    tile_rows_log2 :: Word8
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfo" "pColorConfig"
    colorConfig :: StdVideoVP9ColorConfig
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfo" "pLoopFilter"
    loopFilter :: StdVideoVP9LoopFilter
  , -- No documentation found for Nested "StdVideoDecodeVP9PictureInfo" "pSegmentation"
    segmentation :: Maybe StdVideoVP9Segmentation
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoDecodeVP9PictureInfo)
#endif
deriving instance Show StdVideoDecodeVP9PictureInfo

instance ToCStruct StdVideoDecodeVP9PictureInfo where
  withCStruct x f = allocaBytes 56 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoDecodeVP9PictureInfo{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoDecodeVP9PictureInfoFlags)) (flags)
    lift $ poke ((p `plusPtr` 4 :: Ptr StdVideoVP9Profile)) (profile)
    lift $ poke ((p `plusPtr` 8 :: Ptr StdVideoVP9FrameType)) (frame_type)
    lift $ poke ((p `plusPtr` 12 :: Ptr Word8)) (frame_context_idx)
    lift $ poke ((p `plusPtr` 13 :: Ptr Word8)) (reset_frame_context)
    lift $ poke ((p `plusPtr` 14 :: Ptr Word8)) (refresh_frame_flags)
    lift $ poke ((p `plusPtr` 15 :: Ptr Word8)) (ref_frame_sign_bias_mask)
    lift $ poke ((p `plusPtr` 16 :: Ptr StdVideoVP9InterpolationFilter)) (interpolation_filter)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word8)) (base_q_idx)
    lift $ poke ((p `plusPtr` 21 :: Ptr Int8)) (delta_q_y_dc)
    lift $ poke ((p `plusPtr` 22 :: Ptr Int8)) (delta_q_uv_dc)
    lift $ poke ((p `plusPtr` 23 :: Ptr Int8)) (delta_q_uv_ac)
    lift $ poke ((p `plusPtr` 24 :: Ptr Word8)) (tile_cols_log2)
    lift $ poke ((p `plusPtr` 25 :: Ptr Word8)) (tile_rows_log2)
    lift $ poke ((p `plusPtr` 26 :: Ptr Word16)) (0)
    lift $ poke ((p `plusPtr` 28 :: Ptr Word16)) (0)
    lift $ poke ((p `plusPtr` 30 :: Ptr Word16)) (0)
    pColorConfig'' <- ContT $ withCStruct (colorConfig)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr StdVideoVP9ColorConfig))) pColorConfig''
    pLoopFilter'' <- ContT $ withCStruct (loopFilter)
    lift $ poke ((p `plusPtr` 40 :: Ptr (Ptr StdVideoVP9LoopFilter))) pLoopFilter''
    pSegmentation'' <- case (segmentation) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 48 :: Ptr (Ptr StdVideoVP9Segmentation))) pSegmentation''
    lift $ f
  cStructSize = 56
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoDecodeVP9PictureInfoFlags)) (zero)
    lift $ poke ((p `plusPtr` 4 :: Ptr StdVideoVP9Profile)) (zero)
    lift $ poke ((p `plusPtr` 8 :: Ptr StdVideoVP9FrameType)) (zero)
    lift $ poke ((p `plusPtr` 12 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 13 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 14 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 15 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 16 :: Ptr StdVideoVP9InterpolationFilter)) (zero)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 21 :: Ptr Int8)) (zero)
    lift $ poke ((p `plusPtr` 22 :: Ptr Int8)) (zero)
    lift $ poke ((p `plusPtr` 23 :: Ptr Int8)) (zero)
    lift $ poke ((p `plusPtr` 24 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 25 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 26 :: Ptr Word16)) (0)
    lift $ poke ((p `plusPtr` 28 :: Ptr Word16)) (0)
    lift $ poke ((p `plusPtr` 30 :: Ptr Word16)) (0)
    pColorConfig'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr StdVideoVP9ColorConfig))) pColorConfig''
    pLoopFilter'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 40 :: Ptr (Ptr StdVideoVP9LoopFilter))) pLoopFilter''
    lift $ f

instance FromCStruct StdVideoDecodeVP9PictureInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoDecodeVP9PictureInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoDecodeVP9PictureInfoFlags))
    profile <- peek @StdVideoVP9Profile ((p `plusPtr` 4 :: Ptr StdVideoVP9Profile))
    frame_type <- peek @StdVideoVP9FrameType ((p `plusPtr` 8 :: Ptr StdVideoVP9FrameType))
    frame_context_idx <- peek @Word8 ((p `plusPtr` 12 :: Ptr Word8))
    reset_frame_context <- peek @Word8 ((p `plusPtr` 13 :: Ptr Word8))
    refresh_frame_flags <- peek @Word8 ((p `plusPtr` 14 :: Ptr Word8))
    ref_frame_sign_bias_mask <- peek @Word8 ((p `plusPtr` 15 :: Ptr Word8))
    interpolation_filter <- peek @StdVideoVP9InterpolationFilter ((p `plusPtr` 16 :: Ptr StdVideoVP9InterpolationFilter))
    base_q_idx <- peek @Word8 ((p `plusPtr` 20 :: Ptr Word8))
    delta_q_y_dc <- peek @Int8 ((p `plusPtr` 21 :: Ptr Int8))
    delta_q_uv_dc <- peek @Int8 ((p `plusPtr` 22 :: Ptr Int8))
    delta_q_uv_ac <- peek @Int8 ((p `plusPtr` 23 :: Ptr Int8))
    tile_cols_log2 <- peek @Word8 ((p `plusPtr` 24 :: Ptr Word8))
    tile_rows_log2 <- peek @Word8 ((p `plusPtr` 25 :: Ptr Word8))
    pColorConfig <- peekCStruct @StdVideoVP9ColorConfig =<< peek ((p `plusPtr` 32 :: Ptr (Ptr StdVideoVP9ColorConfig)))
    pLoopFilter <- peekCStruct @StdVideoVP9LoopFilter =<< peek ((p `plusPtr` 40 :: Ptr (Ptr StdVideoVP9LoopFilter)))
    pSegmentation <- peek @(Ptr StdVideoVP9Segmentation) ((p `plusPtr` 48 :: Ptr (Ptr StdVideoVP9Segmentation)))
    pSegmentation' <- maybePeek (\j -> peekCStruct @StdVideoVP9Segmentation (j)) pSegmentation
    pure $ StdVideoDecodeVP9PictureInfo
             flags
             profile
             frame_type
             frame_context_idx
             reset_frame_context
             refresh_frame_flags
             ref_frame_sign_bias_mask
             interpolation_filter
             base_q_idx
             delta_q_y_dc
             delta_q_uv_dc
             delta_q_uv_ac
             tile_cols_log2
             tile_rows_log2
             pColorConfig
             pLoopFilter
             pSegmentation'

instance Zero StdVideoDecodeVP9PictureInfo where
  zero = StdVideoDecodeVP9PictureInfo
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           Nothing


type STD_VULKAN_VIDEO_CODEC_VP9_DECODE_SPEC_VERSION = 0x400000

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_VP9_DECODE_SPEC_VERSION"
pattern STD_VULKAN_VIDEO_CODEC_VP9_DECODE_SPEC_VERSION :: Word32
pattern STD_VULKAN_VIDEO_CODEC_VP9_DECODE_SPEC_VERSION = 0x400000


type STD_VULKAN_VIDEO_CODEC_VP9_DECODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_vp9_decode"

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_VP9_DECODE_EXTENSION_NAME"
pattern STD_VULKAN_VIDEO_CODEC_VP9_DECODE_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern STD_VULKAN_VIDEO_CODEC_VP9_DECODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_vp9_decode"


type STD_VULKAN_VIDEO_CODEC_VP9_DECODE_API_VERSION_1_0_0 = 0x400000

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_VP9_DECODE_API_VERSION_1_0_0"
pattern STD_VULKAN_VIDEO_CODEC_VP9_DECODE_API_VERSION_1_0_0 :: Word32
pattern STD_VULKAN_VIDEO_CODEC_VP9_DECODE_API_VERSION_1_0_0 = 0x400000

