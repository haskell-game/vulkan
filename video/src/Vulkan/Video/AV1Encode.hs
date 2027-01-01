{-# language CPP #-}
-- No documentation found for Chapter "AV1Encode"
module Vulkan.Video.AV1Encode  ( StdVideoEncodeAV1ExtensionHeader(..)
                               , StdVideoEncodeAV1DecoderModelInfo(..)
                               , StdVideoEncodeAV1OperatingPointInfoFlags(..)
                               , StdVideoEncodeAV1OperatingPointInfo(..)
                               , StdVideoEncodeAV1PictureInfoFlags(..)
                               , StdVideoEncodeAV1PictureInfo(..)
                               , StdVideoEncodeAV1ReferenceInfoFlags(..)
                               , StdVideoEncodeAV1ReferenceInfo(..)
                               , STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_SPEC_VERSION
                               , pattern STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_SPEC_VERSION
                               , STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_EXTENSION_NAME
                               , pattern STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_EXTENSION_NAME
                               , STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_API_VERSION_1_0_0
                               , pattern STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_API_VERSION_1_0_0
                               ) where

import Vulkan.CStruct.Utils (FixedArray)
import Control.Monad (unless)
import Data.Bits ((.|.))
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Utils (fillBytes)
import Foreign.Marshal.Utils (maybePeek)
import GHC.Bits (testBit)
import GHC.IO (throwIO)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import Control.Monad.Trans.Class (lift)
import Control.Monad.Trans.Cont (evalContT)
import Data.Vector (generateM)
import qualified Data.Vector (imapM_)
import qualified Data.Vector (length)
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
import GHC.IO.Exception (IOErrorType(..))
import GHC.IO.Exception (IOException(..))
import Data.Int (Int8)
import Foreign.Ptr (Ptr)
import Data.Word (Word16)
import Data.Word (Word32)
import Data.Word (Word8)
import Data.ByteString (ByteString)
import Data.Kind (Type)
import Control.Monad.Trans.Cont (ContT(..))
import Data.Vector (Vector)
import Vulkan.CStruct.Utils (advancePtrBytes)
import Vulkan.CStruct.Utils (flagBit)
import Vulkan.CStruct.Utils (lowerArrayPtr)
import Vulkan.CStruct.Utils (peekByteStringFromSizedVectorPtr)
import Vulkan.CStruct.Utils (pokeFixedLengthByteString)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_NUM_REF_FRAMES)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_REFS_PER_FRAME)
import Vulkan.Video.AV1 (StdVideoAV1CDEF)
import Vulkan.Video.AV1 (StdVideoAV1FrameType)
import Vulkan.Video.AV1 (StdVideoAV1GlobalMotion)
import Vulkan.Video.AV1 (StdVideoAV1InterpolationFilter)
import Vulkan.Video.AV1 (StdVideoAV1LoopFilter)
import Vulkan.Video.AV1 (StdVideoAV1LoopRestoration)
import Vulkan.Video.AV1 (StdVideoAV1Quantization)
import Vulkan.Video.AV1 (StdVideoAV1Segmentation)
import Vulkan.Video.AV1 (StdVideoAV1TileInfo)
import Vulkan.Video.AV1 (StdVideoAV1TxMode)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_REFS_PER_FRAME)
-- No documentation found for TopLevel "StdVideoEncodeAV1ExtensionHeader"
data StdVideoEncodeAV1ExtensionHeader = StdVideoEncodeAV1ExtensionHeader
  { -- No documentation found for Nested "StdVideoEncodeAV1ExtensionHeader" "temporal_id"
    temporal_id :: Word8
  , -- No documentation found for Nested "StdVideoEncodeAV1ExtensionHeader" "spatial_id"
    spatial_id :: Word8
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeAV1ExtensionHeader)
#endif
deriving instance Show StdVideoEncodeAV1ExtensionHeader

instance ToCStruct StdVideoEncodeAV1ExtensionHeader where
  withCStruct x f = allocaBytes 2 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeAV1ExtensionHeader{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word8)) (temporal_id)
    poke ((p `plusPtr` 1 :: Ptr Word8)) (spatial_id)
    f
  cStructSize = 2
  cStructAlignment = 1
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 1 :: Ptr Word8)) (zero)
    f

instance FromCStruct StdVideoEncodeAV1ExtensionHeader where
  peekCStruct p = do
    temporal_id <- peek @Word8 ((p `plusPtr` 0 :: Ptr Word8))
    spatial_id <- peek @Word8 ((p `plusPtr` 1 :: Ptr Word8))
    pure $ StdVideoEncodeAV1ExtensionHeader
             temporal_id spatial_id

instance Storable StdVideoEncodeAV1ExtensionHeader where
  sizeOf ~_ = 2
  alignment ~_ = 1
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeAV1ExtensionHeader where
  zero = StdVideoEncodeAV1ExtensionHeader
           zero
           zero


-- No documentation found for TopLevel "StdVideoEncodeAV1DecoderModelInfo"
data StdVideoEncodeAV1DecoderModelInfo = StdVideoEncodeAV1DecoderModelInfo
  { -- No documentation found for Nested "StdVideoEncodeAV1DecoderModelInfo" "buffer_delay_length_minus_1"
    buffer_delay_length_minus_1 :: Word8
  , -- No documentation found for Nested "StdVideoEncodeAV1DecoderModelInfo" "buffer_removal_time_length_minus_1"
    buffer_removal_time_length_minus_1 :: Word8
  , -- No documentation found for Nested "StdVideoEncodeAV1DecoderModelInfo" "frame_presentation_time_length_minus_1"
    frame_presentation_time_length_minus_1 :: Word8
  , -- No documentation found for Nested "StdVideoEncodeAV1DecoderModelInfo" "num_units_in_decoding_tick"
    num_units_in_decoding_tick :: Word32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeAV1DecoderModelInfo)
#endif
deriving instance Show StdVideoEncodeAV1DecoderModelInfo

instance ToCStruct StdVideoEncodeAV1DecoderModelInfo where
  withCStruct x f = allocaBytes 8 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeAV1DecoderModelInfo{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word8)) (buffer_delay_length_minus_1)
    poke ((p `plusPtr` 1 :: Ptr Word8)) (buffer_removal_time_length_minus_1)
    poke ((p `plusPtr` 2 :: Ptr Word8)) (frame_presentation_time_length_minus_1)
    poke ((p `plusPtr` 3 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 4 :: Ptr Word32)) (num_units_in_decoding_tick)
    f
  cStructSize = 8
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 1 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 2 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 3 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 4 :: Ptr Word32)) (zero)
    f

instance FromCStruct StdVideoEncodeAV1DecoderModelInfo where
  peekCStruct p = do
    buffer_delay_length_minus_1 <- peek @Word8 ((p `plusPtr` 0 :: Ptr Word8))
    buffer_removal_time_length_minus_1 <- peek @Word8 ((p `plusPtr` 1 :: Ptr Word8))
    frame_presentation_time_length_minus_1 <- peek @Word8 ((p `plusPtr` 2 :: Ptr Word8))
    num_units_in_decoding_tick <- peek @Word32 ((p `plusPtr` 4 :: Ptr Word32))
    pure $ StdVideoEncodeAV1DecoderModelInfo
             buffer_delay_length_minus_1
             buffer_removal_time_length_minus_1
             frame_presentation_time_length_minus_1
             num_units_in_decoding_tick

instance Storable StdVideoEncodeAV1DecoderModelInfo where
  sizeOf ~_ = 8
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeAV1DecoderModelInfo where
  zero = StdVideoEncodeAV1DecoderModelInfo
           zero
           zero
           zero
           zero


-- No documentation found for TopLevel "StdVideoEncodeAV1OperatingPointInfoFlags"
data StdVideoEncodeAV1OperatingPointInfoFlags = StdVideoEncodeAV1OperatingPointInfoFlags
  { -- No documentation found for Nested "StdVideoEncodeAV1OperatingPointInfoFlags" "decoder_model_present_for_this_op"
    decoder_model_present_for_this_op :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1OperatingPointInfoFlags" "low_delay_mode_flag"
    low_delay_mode_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1OperatingPointInfoFlags" "initial_display_delay_present_for_this_op"
    initial_display_delay_present_for_this_op :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeAV1OperatingPointInfoFlags)
#endif
deriving instance Show StdVideoEncodeAV1OperatingPointInfoFlags

instance ToCStruct StdVideoEncodeAV1OperatingPointInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeAV1OperatingPointInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (decoder_model_present_for_this_op)) .|.
                                           (flagBit 1 (low_delay_mode_flag)) .|.
                                           (flagBit 2 (initial_display_delay_present_for_this_op))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoEncodeAV1OperatingPointInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let decoder_model_present_for_this_op = testBit bits 0
    let low_delay_mode_flag = testBit bits 1
    let initial_display_delay_present_for_this_op = testBit bits 2
    pure $ StdVideoEncodeAV1OperatingPointInfoFlags
             decoder_model_present_for_this_op
             low_delay_mode_flag
             initial_display_delay_present_for_this_op

instance Storable StdVideoEncodeAV1OperatingPointInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeAV1OperatingPointInfoFlags where
  zero = StdVideoEncodeAV1OperatingPointInfoFlags
           False
           False
           False


-- No documentation found for TopLevel "StdVideoEncodeAV1OperatingPointInfo"
data StdVideoEncodeAV1OperatingPointInfo = StdVideoEncodeAV1OperatingPointInfo
  { -- No documentation found for Nested "StdVideoEncodeAV1OperatingPointInfo" "flags"
    flags :: StdVideoEncodeAV1OperatingPointInfoFlags
  , -- No documentation found for Nested "StdVideoEncodeAV1OperatingPointInfo" "operating_point_idc"
    operating_point_idc :: Word16
  , -- No documentation found for Nested "StdVideoEncodeAV1OperatingPointInfo" "seq_level_idx"
    seq_level_idx :: Word8
  , -- No documentation found for Nested "StdVideoEncodeAV1OperatingPointInfo" "seq_tier"
    seq_tier :: Word8
  , -- No documentation found for Nested "StdVideoEncodeAV1OperatingPointInfo" "decoder_buffer_delay"
    decoder_buffer_delay :: Word32
  , -- No documentation found for Nested "StdVideoEncodeAV1OperatingPointInfo" "encoder_buffer_delay"
    encoder_buffer_delay :: Word32
  , -- No documentation found for Nested "StdVideoEncodeAV1OperatingPointInfo" "initial_display_delay_minus_1"
    initial_display_delay_minus_1 :: Word8
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeAV1OperatingPointInfo)
#endif
deriving instance Show StdVideoEncodeAV1OperatingPointInfo

instance ToCStruct StdVideoEncodeAV1OperatingPointInfo where
  withCStruct x f = allocaBytes 20 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeAV1OperatingPointInfo{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeAV1OperatingPointInfoFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr Word16)) (operating_point_idc)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (seq_level_idx)
    poke ((p `plusPtr` 7 :: Ptr Word8)) (seq_tier)
    poke ((p `plusPtr` 8 :: Ptr Word32)) (decoder_buffer_delay)
    poke ((p `plusPtr` 12 :: Ptr Word32)) (encoder_buffer_delay)
    poke ((p `plusPtr` 16 :: Ptr Word8)) (initial_display_delay_minus_1)
    f
  cStructSize = 20
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeAV1OperatingPointInfoFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 7 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 16 :: Ptr Word8)) (zero)
    f

instance FromCStruct StdVideoEncodeAV1OperatingPointInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoEncodeAV1OperatingPointInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoEncodeAV1OperatingPointInfoFlags))
    operating_point_idc <- peek @Word16 ((p `plusPtr` 4 :: Ptr Word16))
    seq_level_idx <- peek @Word8 ((p `plusPtr` 6 :: Ptr Word8))
    seq_tier <- peek @Word8 ((p `plusPtr` 7 :: Ptr Word8))
    decoder_buffer_delay <- peek @Word32 ((p `plusPtr` 8 :: Ptr Word32))
    encoder_buffer_delay <- peek @Word32 ((p `plusPtr` 12 :: Ptr Word32))
    initial_display_delay_minus_1 <- peek @Word8 ((p `plusPtr` 16 :: Ptr Word8))
    pure $ StdVideoEncodeAV1OperatingPointInfo
             flags
             operating_point_idc
             seq_level_idx
             seq_tier
             decoder_buffer_delay
             encoder_buffer_delay
             initial_display_delay_minus_1

instance Storable StdVideoEncodeAV1OperatingPointInfo where
  sizeOf ~_ = 20
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeAV1OperatingPointInfo where
  zero = StdVideoEncodeAV1OperatingPointInfo
           zero
           zero
           zero
           zero
           zero
           zero
           zero


-- No documentation found for TopLevel "StdVideoEncodeAV1PictureInfoFlags"
data StdVideoEncodeAV1PictureInfoFlags = StdVideoEncodeAV1PictureInfoFlags
  { -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "error_resilient_mode"
    error_resilient_mode :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "disable_cdf_update"
    disable_cdf_update :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "use_superres"
    use_superres :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "render_and_frame_size_different"
    render_and_frame_size_different :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "allow_screen_content_tools"
    allow_screen_content_tools :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "is_filter_switchable"
    is_filter_switchable :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "force_integer_mv"
    force_integer_mv :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "frame_size_override_flag"
    frame_size_override_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "buffer_removal_time_present_flag"
    buffer_removal_time_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "allow_intrabc"
    allow_intrabc :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "frame_refs_short_signaling"
    frame_refs_short_signaling :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "allow_high_precision_mv"
    allow_high_precision_mv :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "is_motion_mode_switchable"
    is_motion_mode_switchable :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "use_ref_frame_mvs"
    use_ref_frame_mvs :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "disable_frame_end_update_cdf"
    disable_frame_end_update_cdf :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "allow_warped_motion"
    allow_warped_motion :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "reduced_tx_set"
    reduced_tx_set :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "skip_mode_present"
    skip_mode_present :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "delta_q_present"
    delta_q_present :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "delta_lf_present"
    delta_lf_present :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "delta_lf_multi"
    delta_lf_multi :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "segmentation_enabled"
    segmentation_enabled :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "segmentation_update_map"
    segmentation_update_map :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "segmentation_temporal_update"
    segmentation_temporal_update :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "segmentation_update_data"
    segmentation_update_data :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "UsesLr"
    usesLr :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "usesChromaLr"
    usesChromaLr :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "show_frame"
    show_frame :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfoFlags" "showable_frame"
    showable_frame :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeAV1PictureInfoFlags)
#endif
deriving instance Show StdVideoEncodeAV1PictureInfoFlags

instance ToCStruct StdVideoEncodeAV1PictureInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeAV1PictureInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (error_resilient_mode)) .|.
                                           (flagBit 1 (disable_cdf_update)) .|.
                                           (flagBit 2 (use_superres)) .|.
                                           (flagBit 3 (render_and_frame_size_different)) .|.
                                           (flagBit 4 (allow_screen_content_tools)) .|.
                                           (flagBit 5 (is_filter_switchable)) .|.
                                           (flagBit 6 (force_integer_mv)) .|.
                                           (flagBit 7 (frame_size_override_flag)) .|.
                                           (flagBit 8 (buffer_removal_time_present_flag)) .|.
                                           (flagBit 9 (allow_intrabc)) .|.
                                           (flagBit 10 (frame_refs_short_signaling)) .|.
                                           (flagBit 11 (allow_high_precision_mv)) .|.
                                           (flagBit 12 (is_motion_mode_switchable)) .|.
                                           (flagBit 13 (use_ref_frame_mvs)) .|.
                                           (flagBit 14 (disable_frame_end_update_cdf)) .|.
                                           (flagBit 15 (allow_warped_motion)) .|.
                                           (flagBit 16 (reduced_tx_set)) .|.
                                           (flagBit 17 (skip_mode_present)) .|.
                                           (flagBit 18 (delta_q_present)) .|.
                                           (flagBit 19 (delta_lf_present)) .|.
                                           (flagBit 20 (delta_lf_multi)) .|.
                                           (flagBit 21 (segmentation_enabled)) .|.
                                           (flagBit 22 (segmentation_update_map)) .|.
                                           (flagBit 23 (segmentation_temporal_update)) .|.
                                           (flagBit 24 (segmentation_update_data)) .|.
                                           (flagBit 25 (usesLr)) .|.
                                           (flagBit 26 (usesChromaLr)) .|.
                                           (flagBit 27 (show_frame)) .|.
                                           (flagBit 28 (showable_frame))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoEncodeAV1PictureInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let error_resilient_mode = testBit bits 0
    let disable_cdf_update = testBit bits 1
    let use_superres = testBit bits 2
    let render_and_frame_size_different = testBit bits 3
    let allow_screen_content_tools = testBit bits 4
    let is_filter_switchable = testBit bits 5
    let force_integer_mv = testBit bits 6
    let frame_size_override_flag = testBit bits 7
    let buffer_removal_time_present_flag = testBit bits 8
    let allow_intrabc = testBit bits 9
    let frame_refs_short_signaling = testBit bits 10
    let allow_high_precision_mv = testBit bits 11
    let is_motion_mode_switchable = testBit bits 12
    let use_ref_frame_mvs = testBit bits 13
    let disable_frame_end_update_cdf = testBit bits 14
    let allow_warped_motion = testBit bits 15
    let reduced_tx_set = testBit bits 16
    let skip_mode_present = testBit bits 17
    let delta_q_present = testBit bits 18
    let delta_lf_present = testBit bits 19
    let delta_lf_multi = testBit bits 20
    let segmentation_enabled = testBit bits 21
    let segmentation_update_map = testBit bits 22
    let segmentation_temporal_update = testBit bits 23
    let segmentation_update_data = testBit bits 24
    let usesLr = testBit bits 25
    let usesChromaLr = testBit bits 26
    let show_frame = testBit bits 27
    let showable_frame = testBit bits 28
    pure $ StdVideoEncodeAV1PictureInfoFlags
             error_resilient_mode
             disable_cdf_update
             use_superres
             render_and_frame_size_different
             allow_screen_content_tools
             is_filter_switchable
             force_integer_mv
             frame_size_override_flag
             buffer_removal_time_present_flag
             allow_intrabc
             frame_refs_short_signaling
             allow_high_precision_mv
             is_motion_mode_switchable
             use_ref_frame_mvs
             disable_frame_end_update_cdf
             allow_warped_motion
             reduced_tx_set
             skip_mode_present
             delta_q_present
             delta_lf_present
             delta_lf_multi
             segmentation_enabled
             segmentation_update_map
             segmentation_temporal_update
             segmentation_update_data
             usesLr
             usesChromaLr
             show_frame
             showable_frame

instance Storable StdVideoEncodeAV1PictureInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeAV1PictureInfoFlags where
  zero = StdVideoEncodeAV1PictureInfoFlags
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False


-- No documentation found for TopLevel "StdVideoEncodeAV1PictureInfo"
data StdVideoEncodeAV1PictureInfo = StdVideoEncodeAV1PictureInfo
  { -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "flags"
    flags :: StdVideoEncodeAV1PictureInfoFlags
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "frame_type"
    frame_type :: StdVideoAV1FrameType
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "frame_presentation_time"
    frame_presentation_time :: Word32
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "current_frame_id"
    current_frame_id :: Word32
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "order_hint"
    order_hint :: Word8
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "primary_ref_frame"
    primary_ref_frame :: Word8
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "refresh_frame_flags"
    refresh_frame_flags :: Word8
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "coded_denom"
    coded_denom :: Word8
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "render_width_minus_1"
    render_width_minus_1 :: Word16
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "render_height_minus_1"
    render_height_minus_1 :: Word16
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "interpolation_filter"
    interpolation_filter :: StdVideoAV1InterpolationFilter
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "TxMode"
    txMode :: StdVideoAV1TxMode
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "delta_q_res"
    delta_q_res :: Word8
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "delta_lf_res"
    delta_lf_res :: Word8
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "ref_order_hint"
    ref_order_hint :: ByteString
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "ref_frame_idx"
    ref_frame_idx :: Vector Int8
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "delta_frame_id_minus_1"
    delta_frame_id_minus_1 :: Vector Word32
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "pTileInfo"
    tileInfo :: Maybe StdVideoAV1TileInfo
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "pQuantization"
    quantization :: StdVideoAV1Quantization
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "pSegmentation"
    segmentation :: Maybe StdVideoAV1Segmentation
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "pLoopFilter"
    loopFilter :: StdVideoAV1LoopFilter
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "pCDEF"
    cDEF :: Maybe StdVideoAV1CDEF
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "pLoopRestoration"
    loopRestoration :: Maybe StdVideoAV1LoopRestoration
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "pGlobalMotion"
    globalMotion :: StdVideoAV1GlobalMotion
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "pExtensionHeader"
    extensionHeader :: Maybe StdVideoEncodeAV1ExtensionHeader
  , -- No documentation found for Nested "StdVideoEncodeAV1PictureInfo" "pBufferRemovalTimes"
    bufferRemovalTimes :: Ptr Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeAV1PictureInfo)
#endif
deriving instance Show StdVideoEncodeAV1PictureInfo

instance ToCStruct StdVideoEncodeAV1PictureInfo where
  withCStruct x f = allocaBytes 152 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeAV1PictureInfo{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeAV1PictureInfoFlags)) (flags)
    lift $ poke ((p `plusPtr` 4 :: Ptr StdVideoAV1FrameType)) (frame_type)
    lift $ poke ((p `plusPtr` 8 :: Ptr Word32)) (frame_presentation_time)
    lift $ poke ((p `plusPtr` 12 :: Ptr Word32)) (current_frame_id)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word8)) (order_hint)
    lift $ poke ((p `plusPtr` 17 :: Ptr Word8)) (primary_ref_frame)
    lift $ poke ((p `plusPtr` 18 :: Ptr Word8)) (refresh_frame_flags)
    lift $ poke ((p `plusPtr` 19 :: Ptr Word8)) (coded_denom)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word16)) (render_width_minus_1)
    lift $ poke ((p `plusPtr` 22 :: Ptr Word16)) (render_height_minus_1)
    lift $ poke ((p `plusPtr` 24 :: Ptr StdVideoAV1InterpolationFilter)) (interpolation_filter)
    lift $ poke ((p `plusPtr` 28 :: Ptr StdVideoAV1TxMode)) (txMode)
    lift $ poke ((p `plusPtr` 32 :: Ptr Word8)) (delta_q_res)
    lift $ poke ((p `plusPtr` 33 :: Ptr Word8)) (delta_lf_res)
    lift $ pokeFixedLengthByteString ((p `plusPtr` 34 :: Ptr (FixedArray STD_VIDEO_AV1_NUM_REF_FRAMES Word8))) (ref_order_hint)
    let pRef_frame_idx = (p `plusPtr` 42 :: Ptr (FixedArray STD_VIDEO_AV1_REFS_PER_FRAME Int8))
    lift $ fillBytes pRef_frame_idx 0 7
    lift $ unless ((Data.Vector.length $ (ref_frame_idx)) <= STD_VIDEO_AV1_REFS_PER_FRAME) $
      throwIO $ IOError Nothing InvalidArgument "" "ref_frame_idx is too long, a maximum of STD_VIDEO_AV1_REFS_PER_FRAME elements are allowed" Nothing Nothing
    lift $ Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pRef_frame_idx) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (ref_frame_idx)
    lift $ poke ((p `plusPtr` 49 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 50 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 51 :: Ptr Word8)) (0)
    let pDelta_frame_id_minus_1 = (p `plusPtr` 52 :: Ptr (FixedArray STD_VIDEO_AV1_REFS_PER_FRAME Word32))
    lift $ fillBytes pDelta_frame_id_minus_1 0 28
    lift $ unless ((Data.Vector.length $ (delta_frame_id_minus_1)) <= STD_VIDEO_AV1_REFS_PER_FRAME) $
      throwIO $ IOError Nothing InvalidArgument "" "delta_frame_id_minus_1 is too long, a maximum of STD_VIDEO_AV1_REFS_PER_FRAME elements are allowed" Nothing Nothing
    lift $ Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pDelta_frame_id_minus_1) `plusPtr` (4 * (i)) :: Ptr Word32) (e)) (delta_frame_id_minus_1)
    pTileInfo'' <- case (tileInfo) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 80 :: Ptr (Ptr StdVideoAV1TileInfo))) pTileInfo''
    pQuantization'' <- ContT $ withCStruct (quantization)
    lift $ poke ((p `plusPtr` 88 :: Ptr (Ptr StdVideoAV1Quantization))) pQuantization''
    pSegmentation'' <- case (segmentation) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 96 :: Ptr (Ptr StdVideoAV1Segmentation))) pSegmentation''
    pLoopFilter'' <- ContT $ withCStruct (loopFilter)
    lift $ poke ((p `plusPtr` 104 :: Ptr (Ptr StdVideoAV1LoopFilter))) pLoopFilter''
    pCDEF'' <- case (cDEF) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 112 :: Ptr (Ptr StdVideoAV1CDEF))) pCDEF''
    pLoopRestoration'' <- case (loopRestoration) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 120 :: Ptr (Ptr StdVideoAV1LoopRestoration))) pLoopRestoration''
    pGlobalMotion'' <- ContT $ withCStruct (globalMotion)
    lift $ poke ((p `plusPtr` 128 :: Ptr (Ptr StdVideoAV1GlobalMotion))) pGlobalMotion''
    pExtensionHeader'' <- case (extensionHeader) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 136 :: Ptr (Ptr StdVideoEncodeAV1ExtensionHeader))) pExtensionHeader''
    lift $ poke ((p `plusPtr` 144 :: Ptr (Ptr Word32))) (bufferRemovalTimes)
    lift $ f
  cStructSize = 152
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeAV1PictureInfoFlags)) (zero)
    lift $ poke ((p `plusPtr` 4 :: Ptr StdVideoAV1FrameType)) (zero)
    lift $ poke ((p `plusPtr` 8 :: Ptr Word32)) (zero)
    lift $ poke ((p `plusPtr` 12 :: Ptr Word32)) (zero)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 17 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 18 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 19 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word16)) (zero)
    lift $ poke ((p `plusPtr` 22 :: Ptr Word16)) (zero)
    lift $ poke ((p `plusPtr` 24 :: Ptr StdVideoAV1InterpolationFilter)) (zero)
    lift $ poke ((p `plusPtr` 28 :: Ptr StdVideoAV1TxMode)) (zero)
    lift $ poke ((p `plusPtr` 32 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 33 :: Ptr Word8)) (zero)
    lift $ pokeFixedLengthByteString ((p `plusPtr` 34 :: Ptr (FixedArray STD_VIDEO_AV1_NUM_REF_FRAMES Word8))) (mempty)
    lift $ poke ((p `plusPtr` 49 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 50 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 51 :: Ptr Word8)) (0)
    pQuantization'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 88 :: Ptr (Ptr StdVideoAV1Quantization))) pQuantization''
    pLoopFilter'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 104 :: Ptr (Ptr StdVideoAV1LoopFilter))) pLoopFilter''
    pGlobalMotion'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 128 :: Ptr (Ptr StdVideoAV1GlobalMotion))) pGlobalMotion''
    lift $ f

instance FromCStruct StdVideoEncodeAV1PictureInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoEncodeAV1PictureInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoEncodeAV1PictureInfoFlags))
    frame_type <- peek @StdVideoAV1FrameType ((p `plusPtr` 4 :: Ptr StdVideoAV1FrameType))
    frame_presentation_time <- peek @Word32 ((p `plusPtr` 8 :: Ptr Word32))
    current_frame_id <- peek @Word32 ((p `plusPtr` 12 :: Ptr Word32))
    order_hint <- peek @Word8 ((p `plusPtr` 16 :: Ptr Word8))
    primary_ref_frame <- peek @Word8 ((p `plusPtr` 17 :: Ptr Word8))
    refresh_frame_flags <- peek @Word8 ((p `plusPtr` 18 :: Ptr Word8))
    coded_denom <- peek @Word8 ((p `plusPtr` 19 :: Ptr Word8))
    render_width_minus_1 <- peek @Word16 ((p `plusPtr` 20 :: Ptr Word16))
    render_height_minus_1 <- peek @Word16 ((p `plusPtr` 22 :: Ptr Word16))
    interpolation_filter <- peek @StdVideoAV1InterpolationFilter ((p `plusPtr` 24 :: Ptr StdVideoAV1InterpolationFilter))
    txMode <- peek @StdVideoAV1TxMode ((p `plusPtr` 28 :: Ptr StdVideoAV1TxMode))
    delta_q_res <- peek @Word8 ((p `plusPtr` 32 :: Ptr Word8))
    delta_lf_res <- peek @Word8 ((p `plusPtr` 33 :: Ptr Word8))
    ref_order_hint <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 34 :: Ptr (FixedArray STD_VIDEO_AV1_NUM_REF_FRAMES Word8)))
    ref_frame_idx <- generateM (STD_VIDEO_AV1_REFS_PER_FRAME) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 42 :: Ptr (FixedArray STD_VIDEO_AV1_REFS_PER_FRAME Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    delta_frame_id_minus_1 <- generateM (STD_VIDEO_AV1_REFS_PER_FRAME) (\i -> peek @Word32 (((lowerArrayPtr @Word32 ((p `plusPtr` 52 :: Ptr (FixedArray STD_VIDEO_AV1_REFS_PER_FRAME Word32)))) `advancePtrBytes` (4 * (i)) :: Ptr Word32)))
    pTileInfo <- peek @(Ptr StdVideoAV1TileInfo) ((p `plusPtr` 80 :: Ptr (Ptr StdVideoAV1TileInfo)))
    pTileInfo' <- maybePeek (\j -> peekCStruct @StdVideoAV1TileInfo (j)) pTileInfo
    pQuantization <- peekCStruct @StdVideoAV1Quantization =<< peek ((p `plusPtr` 88 :: Ptr (Ptr StdVideoAV1Quantization)))
    pSegmentation <- peek @(Ptr StdVideoAV1Segmentation) ((p `plusPtr` 96 :: Ptr (Ptr StdVideoAV1Segmentation)))
    pSegmentation' <- maybePeek (\j -> peekCStruct @StdVideoAV1Segmentation (j)) pSegmentation
    pLoopFilter <- peekCStruct @StdVideoAV1LoopFilter =<< peek ((p `plusPtr` 104 :: Ptr (Ptr StdVideoAV1LoopFilter)))
    pCDEF <- peek @(Ptr StdVideoAV1CDEF) ((p `plusPtr` 112 :: Ptr (Ptr StdVideoAV1CDEF)))
    pCDEF' <- maybePeek (\j -> peekCStruct @StdVideoAV1CDEF (j)) pCDEF
    pLoopRestoration <- peek @(Ptr StdVideoAV1LoopRestoration) ((p `plusPtr` 120 :: Ptr (Ptr StdVideoAV1LoopRestoration)))
    pLoopRestoration' <- maybePeek (\j -> peekCStruct @StdVideoAV1LoopRestoration (j)) pLoopRestoration
    pGlobalMotion <- peekCStruct @StdVideoAV1GlobalMotion =<< peek ((p `plusPtr` 128 :: Ptr (Ptr StdVideoAV1GlobalMotion)))
    pExtensionHeader <- peek @(Ptr StdVideoEncodeAV1ExtensionHeader) ((p `plusPtr` 136 :: Ptr (Ptr StdVideoEncodeAV1ExtensionHeader)))
    pExtensionHeader' <- maybePeek (\j -> peekCStruct @StdVideoEncodeAV1ExtensionHeader (j)) pExtensionHeader
    pBufferRemovalTimes <- peek @(Ptr Word32) ((p `plusPtr` 144 :: Ptr (Ptr Word32)))
    pure $ StdVideoEncodeAV1PictureInfo
             flags
             frame_type
             frame_presentation_time
             current_frame_id
             order_hint
             primary_ref_frame
             refresh_frame_flags
             coded_denom
             render_width_minus_1
             render_height_minus_1
             interpolation_filter
             txMode
             delta_q_res
             delta_lf_res
             ref_order_hint
             ref_frame_idx
             delta_frame_id_minus_1
             pTileInfo'
             pQuantization
             pSegmentation'
             pLoopFilter
             pCDEF'
             pLoopRestoration'
             pGlobalMotion
             pExtensionHeader'
             pBufferRemovalTimes

instance Zero StdVideoEncodeAV1PictureInfo where
  zero = StdVideoEncodeAV1PictureInfo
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
           mempty
           mempty
           mempty
           Nothing
           zero
           Nothing
           zero
           Nothing
           Nothing
           zero
           Nothing
           zero


-- No documentation found for TopLevel "StdVideoEncodeAV1ReferenceInfoFlags"
data StdVideoEncodeAV1ReferenceInfoFlags = StdVideoEncodeAV1ReferenceInfoFlags
  { -- No documentation found for Nested "StdVideoEncodeAV1ReferenceInfoFlags" "disable_frame_end_update_cdf"
    disable_frame_end_update_cdf :: Bool
  , -- No documentation found for Nested "StdVideoEncodeAV1ReferenceInfoFlags" "segmentation_enabled"
    segmentation_enabled :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeAV1ReferenceInfoFlags)
#endif
deriving instance Show StdVideoEncodeAV1ReferenceInfoFlags

instance ToCStruct StdVideoEncodeAV1ReferenceInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeAV1ReferenceInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (disable_frame_end_update_cdf)) .|.
                                           (flagBit 1 (segmentation_enabled))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoEncodeAV1ReferenceInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let disable_frame_end_update_cdf = testBit bits 0
    let segmentation_enabled = testBit bits 1
    pure $ StdVideoEncodeAV1ReferenceInfoFlags
             disable_frame_end_update_cdf segmentation_enabled

instance Storable StdVideoEncodeAV1ReferenceInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeAV1ReferenceInfoFlags where
  zero = StdVideoEncodeAV1ReferenceInfoFlags
           False
           False


-- No documentation found for TopLevel "StdVideoEncodeAV1ReferenceInfo"
data StdVideoEncodeAV1ReferenceInfo = StdVideoEncodeAV1ReferenceInfo
  { -- No documentation found for Nested "StdVideoEncodeAV1ReferenceInfo" "flags"
    flags :: StdVideoEncodeAV1ReferenceInfoFlags
  , -- No documentation found for Nested "StdVideoEncodeAV1ReferenceInfo" "RefFrameId"
    refFrameId :: Word32
  , -- No documentation found for Nested "StdVideoEncodeAV1ReferenceInfo" "frame_type"
    frame_type :: StdVideoAV1FrameType
  , -- No documentation found for Nested "StdVideoEncodeAV1ReferenceInfo" "OrderHint"
    orderHint :: Word8
  , -- No documentation found for Nested "StdVideoEncodeAV1ReferenceInfo" "pExtensionHeader"
    extensionHeader :: Maybe StdVideoEncodeAV1ExtensionHeader
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeAV1ReferenceInfo)
#endif
deriving instance Show StdVideoEncodeAV1ReferenceInfo

instance ToCStruct StdVideoEncodeAV1ReferenceInfo where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeAV1ReferenceInfo{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeAV1ReferenceInfoFlags)) (flags)
    lift $ poke ((p `plusPtr` 4 :: Ptr Word32)) (refFrameId)
    lift $ poke ((p `plusPtr` 8 :: Ptr StdVideoAV1FrameType)) (frame_type)
    lift $ poke ((p `plusPtr` 12 :: Ptr Word8)) (orderHint)
    lift $ poke ((p `plusPtr` 13 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 14 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 15 :: Ptr Word8)) (0)
    pExtensionHeader'' <- case (extensionHeader) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoEncodeAV1ExtensionHeader))) pExtensionHeader''
    lift $ f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeAV1ReferenceInfoFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 8 :: Ptr StdVideoAV1FrameType)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 13 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 14 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 15 :: Ptr Word8)) (0)
    f

instance FromCStruct StdVideoEncodeAV1ReferenceInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoEncodeAV1ReferenceInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoEncodeAV1ReferenceInfoFlags))
    refFrameId <- peek @Word32 ((p `plusPtr` 4 :: Ptr Word32))
    frame_type <- peek @StdVideoAV1FrameType ((p `plusPtr` 8 :: Ptr StdVideoAV1FrameType))
    orderHint <- peek @Word8 ((p `plusPtr` 12 :: Ptr Word8))
    pExtensionHeader <- peek @(Ptr StdVideoEncodeAV1ExtensionHeader) ((p `plusPtr` 16 :: Ptr (Ptr StdVideoEncodeAV1ExtensionHeader)))
    pExtensionHeader' <- maybePeek (\j -> peekCStruct @StdVideoEncodeAV1ExtensionHeader (j)) pExtensionHeader
    pure $ StdVideoEncodeAV1ReferenceInfo
             flags refFrameId frame_type orderHint pExtensionHeader'

instance Zero StdVideoEncodeAV1ReferenceInfo where
  zero = StdVideoEncodeAV1ReferenceInfo
           zero
           zero
           zero
           zero
           Nothing


type STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_SPEC_VERSION = 0x400000

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_SPEC_VERSION"
pattern STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_SPEC_VERSION :: Word32
pattern STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_SPEC_VERSION = 0x400000


type STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_av1_encode"

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_EXTENSION_NAME"
pattern STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_av1_encode"


type STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_API_VERSION_1_0_0 = 0x400000

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_API_VERSION_1_0_0"
pattern STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_API_VERSION_1_0_0 :: Word32
pattern STD_VULKAN_VIDEO_CODEC_AV1_ENCODE_API_VERSION_1_0_0 = 0x400000

