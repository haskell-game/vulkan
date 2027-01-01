{-# language CPP #-}
-- No documentation found for Chapter "H264"
module Vulkan.Video.H264  ( StdVideoH264SpsVuiFlags(..)
                          , StdVideoH264HrdParameters(..)
                          , StdVideoH264SequenceParameterSetVui(..)
                          , StdVideoH264SpsFlags(..)
                          , StdVideoH264ScalingLists(..)
                          , StdVideoH264SequenceParameterSet(..)
                          , StdVideoH264PpsFlags(..)
                          , StdVideoH264PictureParameterSet(..)
                          , StdVideoH264ChromaFormatIdc( STD_VIDEO_H264_CHROMA_FORMAT_IDC_MONOCHROME
                                                       , STD_VIDEO_H264_CHROMA_FORMAT_IDC_420
                                                       , STD_VIDEO_H264_CHROMA_FORMAT_IDC_422
                                                       , STD_VIDEO_H264_CHROMA_FORMAT_IDC_444
                                                       , STD_VIDEO_H264_CHROMA_FORMAT_IDC_INVALID
                                                       , ..
                                                       )
                          , StdVideoH264ProfileIdc( STD_VIDEO_H264_PROFILE_IDC_BASELINE
                                                  , STD_VIDEO_H264_PROFILE_IDC_MAIN
                                                  , STD_VIDEO_H264_PROFILE_IDC_HIGH
                                                  , STD_VIDEO_H264_PROFILE_IDC_HIGH_10
                                                  , STD_VIDEO_H264_PROFILE_IDC_HIGH_422
                                                  , STD_VIDEO_H264_PROFILE_IDC_HIGH_444_PREDICTIVE
                                                  , STD_VIDEO_H264_PROFILE_IDC_INVALID
                                                  , ..
                                                  )
                          , StdVideoH264LevelIdc( STD_VIDEO_H264_LEVEL_IDC_1_0
                                                , STD_VIDEO_H264_LEVEL_IDC_1_1
                                                , STD_VIDEO_H264_LEVEL_IDC_1_2
                                                , STD_VIDEO_H264_LEVEL_IDC_1_3
                                                , STD_VIDEO_H264_LEVEL_IDC_2_0
                                                , STD_VIDEO_H264_LEVEL_IDC_2_1
                                                , STD_VIDEO_H264_LEVEL_IDC_2_2
                                                , STD_VIDEO_H264_LEVEL_IDC_3_0
                                                , STD_VIDEO_H264_LEVEL_IDC_3_1
                                                , STD_VIDEO_H264_LEVEL_IDC_3_2
                                                , STD_VIDEO_H264_LEVEL_IDC_4_0
                                                , STD_VIDEO_H264_LEVEL_IDC_4_1
                                                , STD_VIDEO_H264_LEVEL_IDC_4_2
                                                , STD_VIDEO_H264_LEVEL_IDC_5_0
                                                , STD_VIDEO_H264_LEVEL_IDC_5_1
                                                , STD_VIDEO_H264_LEVEL_IDC_5_2
                                                , STD_VIDEO_H264_LEVEL_IDC_6_0
                                                , STD_VIDEO_H264_LEVEL_IDC_6_1
                                                , STD_VIDEO_H264_LEVEL_IDC_6_2
                                                , STD_VIDEO_H264_LEVEL_IDC_INVALID
                                                , ..
                                                )
                          , StdVideoH264PocType( STD_VIDEO_H264_POC_TYPE_0
                                               , STD_VIDEO_H264_POC_TYPE_1
                                               , STD_VIDEO_H264_POC_TYPE_2
                                               , STD_VIDEO_H264_POC_TYPE_INVALID
                                               , ..
                                               )
                          , StdVideoH264AspectRatioIdc( STD_VIDEO_H264_ASPECT_RATIO_IDC_UNSPECIFIED
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_SQUARE
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_12_11
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_10_11
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_16_11
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_40_33
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_24_11
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_20_11
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_32_11
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_80_33
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_18_11
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_15_11
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_64_33
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_160_99
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_4_3
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_3_2
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_2_1
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_EXTENDED_SAR
                                                      , STD_VIDEO_H264_ASPECT_RATIO_IDC_INVALID
                                                      , ..
                                                      )
                          , StdVideoH264WeightedBipredIdc( STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_DEFAULT
                                                         , STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_EXPLICIT
                                                         , STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_IMPLICIT
                                                         , STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_INVALID
                                                         , ..
                                                         )
                          , StdVideoH264ModificationOfPicNumsIdc( STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_SHORT_TERM_SUBTRACT
                                                                , STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_SHORT_TERM_ADD
                                                                , STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_LONG_TERM
                                                                , STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_END
                                                                , STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_INVALID
                                                                , ..
                                                                )
                          , StdVideoH264MemMgmtControlOp( STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_END
                                                        , STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_SHORT_TERM
                                                        , STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_LONG_TERM
                                                        , STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_MARK_LONG_TERM
                                                        , STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_SET_MAX_LONG_TERM_INDEX
                                                        , STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_ALL
                                                        , STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_MARK_CURRENT_AS_LONG_TERM
                                                        , STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_INVALID
                                                        , ..
                                                        )
                          , StdVideoH264CabacInitIdc( STD_VIDEO_H264_CABAC_INIT_IDC_0
                                                    , STD_VIDEO_H264_CABAC_INIT_IDC_1
                                                    , STD_VIDEO_H264_CABAC_INIT_IDC_2
                                                    , STD_VIDEO_H264_CABAC_INIT_IDC_INVALID
                                                    , ..
                                                    )
                          , StdVideoH264DisableDeblockingFilterIdc( STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_DISABLED
                                                                  , STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_ENABLED
                                                                  , STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_PARTIAL
                                                                  , STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_INVALID
                                                                  , ..
                                                                  )
                          , StdVideoH264SliceType( STD_VIDEO_H264_SLICE_TYPE_P
                                                 , STD_VIDEO_H264_SLICE_TYPE_B
                                                 , STD_VIDEO_H264_SLICE_TYPE_I
                                                 , STD_VIDEO_H264_SLICE_TYPE_INVALID
                                                 , ..
                                                 )
                          , StdVideoH264PictureType( STD_VIDEO_H264_PICTURE_TYPE_P
                                                   , STD_VIDEO_H264_PICTURE_TYPE_B
                                                   , STD_VIDEO_H264_PICTURE_TYPE_I
                                                   , STD_VIDEO_H264_PICTURE_TYPE_IDR
                                                   , STD_VIDEO_H264_PICTURE_TYPE_INVALID
                                                   , ..
                                                   )
                          , StdVideoH264NonVclNaluType( STD_VIDEO_H264_NON_VCL_NALU_TYPE_SPS
                                                      , STD_VIDEO_H264_NON_VCL_NALU_TYPE_PPS
                                                      , STD_VIDEO_H264_NON_VCL_NALU_TYPE_AUD
                                                      , STD_VIDEO_H264_NON_VCL_NALU_TYPE_PREFIX
                                                      , STD_VIDEO_H264_NON_VCL_NALU_TYPE_END_OF_SEQUENCE
                                                      , STD_VIDEO_H264_NON_VCL_NALU_TYPE_END_OF_STREAM
                                                      , STD_VIDEO_H264_NON_VCL_NALU_TYPE_PRECODED
                                                      , STD_VIDEO_H264_NON_VCL_NALU_TYPE_INVALID
                                                      , ..
                                                      )
                          , STD_VIDEO_H264_CPB_CNT_LIST_SIZE
                          , pattern STD_VIDEO_H264_CPB_CNT_LIST_SIZE
                          , STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS
                          , pattern STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS
                          , STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS
                          , pattern STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS
                          , STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS
                          , pattern STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS
                          , STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS
                          , pattern STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS
                          , STD_VIDEO_H264_MAX_NUM_LIST_REF
                          , pattern STD_VIDEO_H264_MAX_NUM_LIST_REF
                          , STD_VIDEO_H264_MAX_CHROMA_PLANES
                          , pattern STD_VIDEO_H264_MAX_CHROMA_PLANES
                          , STD_VIDEO_H264_NO_REFERENCE_PICTURE
                          , pattern STD_VIDEO_H264_NO_REFERENCE_PICTURE
                          ) where

import Vulkan.CStruct.Utils (FixedArray)
import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import Control.Monad (unless)
import Data.Bits ((.|.))
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Utils (fillBytes)
import Foreign.Marshal.Utils (maybePeek)
import GHC.Bits (testBit)
import GHC.IO (throwIO)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import GHC.Show (showsPrec)
import Control.Monad.Trans.Class (lift)
import Control.Monad.Trans.Cont (evalContT)
import Data.Vector (generateM)
import qualified Data.Vector (imapM_)
import qualified Data.Vector (length)
import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (FromCStruct(..))
import Vulkan.CStruct (ToCStruct)
import Vulkan.CStruct (ToCStruct(..))
import Vulkan.Zero (Zero)
import Vulkan.Zero (Zero(..))
import Data.Typeable (Typeable)
import Foreign.Storable (Storable)
import Foreign.Storable (Storable(peek))
import Foreign.Storable (Storable(poke))
import qualified Foreign.Storable (Storable(..))
import GHC.Generics (Generic)
import GHC.IO.Exception (IOErrorType(..))
import GHC.IO.Exception (IOException(..))
import Data.Int (Int32)
import Data.Int (Int8)
import Foreign.Ptr (Ptr)
import GHC.Read (Read(readPrec))
import GHC.Show (Show(showsPrec))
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
-- No documentation found for TopLevel "StdVideoH264SpsVuiFlags"
data StdVideoH264SpsVuiFlags = StdVideoH264SpsVuiFlags
  { -- No documentation found for Nested "StdVideoH264SpsVuiFlags" "aspect_ratio_info_present_flag"
    aspect_ratio_info_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsVuiFlags" "overscan_info_present_flag"
    overscan_info_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsVuiFlags" "overscan_appropriate_flag"
    overscan_appropriate_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsVuiFlags" "video_signal_type_present_flag"
    video_signal_type_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsVuiFlags" "video_full_range_flag"
    video_full_range_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsVuiFlags" "color_description_present_flag"
    color_description_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsVuiFlags" "chroma_loc_info_present_flag"
    chroma_loc_info_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsVuiFlags" "timing_info_present_flag"
    timing_info_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsVuiFlags" "fixed_frame_rate_flag"
    fixed_frame_rate_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsVuiFlags" "bitstream_restriction_flag"
    bitstream_restriction_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsVuiFlags" "nal_hrd_parameters_present_flag"
    nal_hrd_parameters_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsVuiFlags" "vcl_hrd_parameters_present_flag"
    vcl_hrd_parameters_present_flag :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH264SpsVuiFlags)
#endif
deriving instance Show StdVideoH264SpsVuiFlags

instance ToCStruct StdVideoH264SpsVuiFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH264SpsVuiFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (aspect_ratio_info_present_flag)) .|.
                                           (flagBit 1 (overscan_info_present_flag)) .|.
                                           (flagBit 2 (overscan_appropriate_flag)) .|.
                                           (flagBit 3 (video_signal_type_present_flag)) .|.
                                           (flagBit 4 (video_full_range_flag)) .|.
                                           (flagBit 5 (color_description_present_flag)) .|.
                                           (flagBit 6 (chroma_loc_info_present_flag)) .|.
                                           (flagBit 7 (timing_info_present_flag)) .|.
                                           (flagBit 8 (fixed_frame_rate_flag)) .|.
                                           (flagBit 9 (bitstream_restriction_flag)) .|.
                                           (flagBit 10 (nal_hrd_parameters_present_flag)) .|.
                                           (flagBit 11 (vcl_hrd_parameters_present_flag))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoH264SpsVuiFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let aspect_ratio_info_present_flag = testBit bits 0
    let overscan_info_present_flag = testBit bits 1
    let overscan_appropriate_flag = testBit bits 2
    let video_signal_type_present_flag = testBit bits 3
    let video_full_range_flag = testBit bits 4
    let color_description_present_flag = testBit bits 5
    let chroma_loc_info_present_flag = testBit bits 6
    let timing_info_present_flag = testBit bits 7
    let fixed_frame_rate_flag = testBit bits 8
    let bitstream_restriction_flag = testBit bits 9
    let nal_hrd_parameters_present_flag = testBit bits 10
    let vcl_hrd_parameters_present_flag = testBit bits 11
    pure $ StdVideoH264SpsVuiFlags
             aspect_ratio_info_present_flag
             overscan_info_present_flag
             overscan_appropriate_flag
             video_signal_type_present_flag
             video_full_range_flag
             color_description_present_flag
             chroma_loc_info_present_flag
             timing_info_present_flag
             fixed_frame_rate_flag
             bitstream_restriction_flag
             nal_hrd_parameters_present_flag
             vcl_hrd_parameters_present_flag

instance Storable StdVideoH264SpsVuiFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH264SpsVuiFlags where
  zero = StdVideoH264SpsVuiFlags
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


-- No documentation found for TopLevel "StdVideoH264HrdParameters"
data StdVideoH264HrdParameters = StdVideoH264HrdParameters
  { -- No documentation found for Nested "StdVideoH264HrdParameters" "cpb_cnt_minus1"
    cpb_cnt_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH264HrdParameters" "bit_rate_scale"
    bit_rate_scale :: Word8
  , -- No documentation found for Nested "StdVideoH264HrdParameters" "cpb_size_scale"
    cpb_size_scale :: Word8
  , -- No documentation found for Nested "StdVideoH264HrdParameters" "bit_rate_value_minus1"
    bit_rate_value_minus1 :: Vector Word32
  , -- No documentation found for Nested "StdVideoH264HrdParameters" "cpb_size_value_minus1"
    cpb_size_value_minus1 :: Vector Word32
  , -- No documentation found for Nested "StdVideoH264HrdParameters" "cbr_flag"
    cbr_flag :: ByteString
  , -- No documentation found for Nested "StdVideoH264HrdParameters" "initial_cpb_removal_delay_length_minus1"
    initial_cpb_removal_delay_length_minus1 :: Word32
  , -- No documentation found for Nested "StdVideoH264HrdParameters" "cpb_removal_delay_length_minus1"
    cpb_removal_delay_length_minus1 :: Word32
  , -- No documentation found for Nested "StdVideoH264HrdParameters" "dpb_output_delay_length_minus1"
    dpb_output_delay_length_minus1 :: Word32
  , -- No documentation found for Nested "StdVideoH264HrdParameters" "time_offset_length"
    time_offset_length :: Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH264HrdParameters)
#endif
deriving instance Show StdVideoH264HrdParameters

instance ToCStruct StdVideoH264HrdParameters where
  withCStruct x f = allocaBytes 308 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH264HrdParameters{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word8)) (cpb_cnt_minus1)
    poke ((p `plusPtr` 1 :: Ptr Word8)) (bit_rate_scale)
    poke ((p `plusPtr` 2 :: Ptr Word8)) (cpb_size_scale)
    poke ((p `plusPtr` 3 :: Ptr Word8)) (0)
    let pBit_rate_value_minus1 = (p `plusPtr` 4 :: Ptr (FixedArray STD_VIDEO_H264_CPB_CNT_LIST_SIZE Word32))
    fillBytes pBit_rate_value_minus1 0 128
    unless ((Data.Vector.length $ (bit_rate_value_minus1)) <= STD_VIDEO_H264_CPB_CNT_LIST_SIZE) $
      throwIO $ IOError Nothing InvalidArgument "" "bit_rate_value_minus1 is too long, a maximum of STD_VIDEO_H264_CPB_CNT_LIST_SIZE elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pBit_rate_value_minus1) `plusPtr` (4 * (i)) :: Ptr Word32) (e)) (bit_rate_value_minus1)
    let pCpb_size_value_minus1 = (p `plusPtr` 132 :: Ptr (FixedArray STD_VIDEO_H264_CPB_CNT_LIST_SIZE Word32))
    fillBytes pCpb_size_value_minus1 0 128
    unless ((Data.Vector.length $ (cpb_size_value_minus1)) <= STD_VIDEO_H264_CPB_CNT_LIST_SIZE) $
      throwIO $ IOError Nothing InvalidArgument "" "cpb_size_value_minus1 is too long, a maximum of STD_VIDEO_H264_CPB_CNT_LIST_SIZE elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pCpb_size_value_minus1) `plusPtr` (4 * (i)) :: Ptr Word32) (e)) (cpb_size_value_minus1)
    pokeFixedLengthByteString ((p `plusPtr` 260 :: Ptr (FixedArray STD_VIDEO_H264_CPB_CNT_LIST_SIZE Word8))) (cbr_flag)
    poke ((p `plusPtr` 292 :: Ptr Word32)) (initial_cpb_removal_delay_length_minus1)
    poke ((p `plusPtr` 296 :: Ptr Word32)) (cpb_removal_delay_length_minus1)
    poke ((p `plusPtr` 300 :: Ptr Word32)) (dpb_output_delay_length_minus1)
    poke ((p `plusPtr` 304 :: Ptr Word32)) (time_offset_length)
    f
  cStructSize = 308
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 1 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 2 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 3 :: Ptr Word8)) (0)
    pokeFixedLengthByteString ((p `plusPtr` 260 :: Ptr (FixedArray STD_VIDEO_H264_CPB_CNT_LIST_SIZE Word8))) (mempty)
    poke ((p `plusPtr` 292 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 296 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 300 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 304 :: Ptr Word32)) (zero)
    f

instance FromCStruct StdVideoH264HrdParameters where
  peekCStruct p = do
    cpb_cnt_minus1 <- peek @Word8 ((p `plusPtr` 0 :: Ptr Word8))
    bit_rate_scale <- peek @Word8 ((p `plusPtr` 1 :: Ptr Word8))
    cpb_size_scale <- peek @Word8 ((p `plusPtr` 2 :: Ptr Word8))
    bit_rate_value_minus1 <- generateM (STD_VIDEO_H264_CPB_CNT_LIST_SIZE) (\i -> peek @Word32 (((lowerArrayPtr @Word32 ((p `plusPtr` 4 :: Ptr (FixedArray STD_VIDEO_H264_CPB_CNT_LIST_SIZE Word32)))) `advancePtrBytes` (4 * (i)) :: Ptr Word32)))
    cpb_size_value_minus1 <- generateM (STD_VIDEO_H264_CPB_CNT_LIST_SIZE) (\i -> peek @Word32 (((lowerArrayPtr @Word32 ((p `plusPtr` 132 :: Ptr (FixedArray STD_VIDEO_H264_CPB_CNT_LIST_SIZE Word32)))) `advancePtrBytes` (4 * (i)) :: Ptr Word32)))
    cbr_flag <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 260 :: Ptr (FixedArray STD_VIDEO_H264_CPB_CNT_LIST_SIZE Word8)))
    initial_cpb_removal_delay_length_minus1 <- peek @Word32 ((p `plusPtr` 292 :: Ptr Word32))
    cpb_removal_delay_length_minus1 <- peek @Word32 ((p `plusPtr` 296 :: Ptr Word32))
    dpb_output_delay_length_minus1 <- peek @Word32 ((p `plusPtr` 300 :: Ptr Word32))
    time_offset_length <- peek @Word32 ((p `plusPtr` 304 :: Ptr Word32))
    pure $ StdVideoH264HrdParameters
             cpb_cnt_minus1
             bit_rate_scale
             cpb_size_scale
             bit_rate_value_minus1
             cpb_size_value_minus1
             cbr_flag
             initial_cpb_removal_delay_length_minus1
             cpb_removal_delay_length_minus1
             dpb_output_delay_length_minus1
             time_offset_length

instance Storable StdVideoH264HrdParameters where
  sizeOf ~_ = 308
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH264HrdParameters where
  zero = StdVideoH264HrdParameters
           zero
           zero
           zero
           mempty
           mempty
           mempty
           zero
           zero
           zero
           zero


-- No documentation found for TopLevel "StdVideoH264SequenceParameterSetVui"
data StdVideoH264SequenceParameterSetVui = StdVideoH264SequenceParameterSetVui
  { -- No documentation found for Nested "StdVideoH264SequenceParameterSetVui" "flags"
    flags :: StdVideoH264SpsVuiFlags
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSetVui" "aspect_ratio_idc"
    aspect_ratio_idc :: StdVideoH264AspectRatioIdc
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSetVui" "sar_width"
    sar_width :: Word16
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSetVui" "sar_height"
    sar_height :: Word16
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSetVui" "video_format"
    video_format :: Word8
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSetVui" "colour_primaries"
    colour_primaries :: Word8
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSetVui" "transfer_characteristics"
    transfer_characteristics :: Word8
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSetVui" "matrix_coefficients"
    matrix_coefficients :: Word8
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSetVui" "num_units_in_tick"
    num_units_in_tick :: Word32
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSetVui" "time_scale"
    time_scale :: Word32
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSetVui" "max_num_reorder_frames"
    max_num_reorder_frames :: Word8
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSetVui" "max_dec_frame_buffering"
    max_dec_frame_buffering :: Word8
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSetVui" "chroma_sample_loc_type_top_field"
    chroma_sample_loc_type_top_field :: Word8
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSetVui" "chroma_sample_loc_type_bottom_field"
    chroma_sample_loc_type_bottom_field :: Word8
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSetVui" "pHrdParameters"
    hrdParameters :: Maybe StdVideoH264HrdParameters
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH264SequenceParameterSetVui)
#endif
deriving instance Show StdVideoH264SequenceParameterSetVui

instance ToCStruct StdVideoH264SequenceParameterSetVui where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH264SequenceParameterSetVui{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoH264SpsVuiFlags)) (flags)
    lift $ poke ((p `plusPtr` 4 :: Ptr StdVideoH264AspectRatioIdc)) (aspect_ratio_idc)
    lift $ poke ((p `plusPtr` 8 :: Ptr Word16)) (sar_width)
    lift $ poke ((p `plusPtr` 10 :: Ptr Word16)) (sar_height)
    lift $ poke ((p `plusPtr` 12 :: Ptr Word8)) (video_format)
    lift $ poke ((p `plusPtr` 13 :: Ptr Word8)) (colour_primaries)
    lift $ poke ((p `plusPtr` 14 :: Ptr Word8)) (transfer_characteristics)
    lift $ poke ((p `plusPtr` 15 :: Ptr Word8)) (matrix_coefficients)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word32)) (num_units_in_tick)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word32)) (time_scale)
    lift $ poke ((p `plusPtr` 24 :: Ptr Word8)) (max_num_reorder_frames)
    lift $ poke ((p `plusPtr` 25 :: Ptr Word8)) (max_dec_frame_buffering)
    lift $ poke ((p `plusPtr` 26 :: Ptr Word8)) (chroma_sample_loc_type_top_field)
    lift $ poke ((p `plusPtr` 27 :: Ptr Word8)) (chroma_sample_loc_type_bottom_field)
    lift $ poke ((p `plusPtr` 28 :: Ptr Word32)) (0)
    pHrdParameters'' <- case (hrdParameters) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr StdVideoH264HrdParameters))) pHrdParameters''
    lift $ f
  cStructSize = 40
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoH264SpsVuiFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr StdVideoH264AspectRatioIdc)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 10 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 13 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 14 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 15 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 25 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 26 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 27 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (0)
    f

instance FromCStruct StdVideoH264SequenceParameterSetVui where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoH264SpsVuiFlags ((p `plusPtr` 0 :: Ptr StdVideoH264SpsVuiFlags))
    aspect_ratio_idc <- peek @StdVideoH264AspectRatioIdc ((p `plusPtr` 4 :: Ptr StdVideoH264AspectRatioIdc))
    sar_width <- peek @Word16 ((p `plusPtr` 8 :: Ptr Word16))
    sar_height <- peek @Word16 ((p `plusPtr` 10 :: Ptr Word16))
    video_format <- peek @Word8 ((p `plusPtr` 12 :: Ptr Word8))
    colour_primaries <- peek @Word8 ((p `plusPtr` 13 :: Ptr Word8))
    transfer_characteristics <- peek @Word8 ((p `plusPtr` 14 :: Ptr Word8))
    matrix_coefficients <- peek @Word8 ((p `plusPtr` 15 :: Ptr Word8))
    num_units_in_tick <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    time_scale <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    max_num_reorder_frames <- peek @Word8 ((p `plusPtr` 24 :: Ptr Word8))
    max_dec_frame_buffering <- peek @Word8 ((p `plusPtr` 25 :: Ptr Word8))
    chroma_sample_loc_type_top_field <- peek @Word8 ((p `plusPtr` 26 :: Ptr Word8))
    chroma_sample_loc_type_bottom_field <- peek @Word8 ((p `plusPtr` 27 :: Ptr Word8))
    pHrdParameters <- peek @(Ptr StdVideoH264HrdParameters) ((p `plusPtr` 32 :: Ptr (Ptr StdVideoH264HrdParameters)))
    pHrdParameters' <- maybePeek (\j -> peekCStruct @StdVideoH264HrdParameters (j)) pHrdParameters
    pure $ StdVideoH264SequenceParameterSetVui
             flags
             aspect_ratio_idc
             sar_width
             sar_height
             video_format
             colour_primaries
             transfer_characteristics
             matrix_coefficients
             num_units_in_tick
             time_scale
             max_num_reorder_frames
             max_dec_frame_buffering
             chroma_sample_loc_type_top_field
             chroma_sample_loc_type_bottom_field
             pHrdParameters'

instance Zero StdVideoH264SequenceParameterSetVui where
  zero = StdVideoH264SequenceParameterSetVui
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


-- No documentation found for TopLevel "StdVideoH264SpsFlags"
data StdVideoH264SpsFlags = StdVideoH264SpsFlags
  { -- No documentation found for Nested "StdVideoH264SpsFlags" "constraint_set0_flag"
    constraint_set0_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsFlags" "constraint_set1_flag"
    constraint_set1_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsFlags" "constraint_set2_flag"
    constraint_set2_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsFlags" "constraint_set3_flag"
    constraint_set3_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsFlags" "constraint_set4_flag"
    constraint_set4_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsFlags" "constraint_set5_flag"
    constraint_set5_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsFlags" "direct_8x8_inference_flag"
    direct_8x8_inference_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsFlags" "mb_adaptive_frame_field_flag"
    mb_adaptive_frame_field_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsFlags" "frame_mbs_only_flag"
    frame_mbs_only_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsFlags" "delta_pic_order_always_zero_flag"
    delta_pic_order_always_zero_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsFlags" "separate_colour_plane_flag"
    separate_colour_plane_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsFlags" "gaps_in_frame_num_value_allowed_flag"
    gaps_in_frame_num_value_allowed_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsFlags" "qpprime_y_zero_transform_bypass_flag"
    qpprime_y_zero_transform_bypass_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsFlags" "frame_cropping_flag"
    frame_cropping_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsFlags" "seq_scaling_matrix_present_flag"
    seq_scaling_matrix_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264SpsFlags" "vui_parameters_present_flag"
    vui_parameters_present_flag :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH264SpsFlags)
#endif
deriving instance Show StdVideoH264SpsFlags

instance ToCStruct StdVideoH264SpsFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH264SpsFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (constraint_set0_flag)) .|.
                                           (flagBit 1 (constraint_set1_flag)) .|.
                                           (flagBit 2 (constraint_set2_flag)) .|.
                                           (flagBit 3 (constraint_set3_flag)) .|.
                                           (flagBit 4 (constraint_set4_flag)) .|.
                                           (flagBit 5 (constraint_set5_flag)) .|.
                                           (flagBit 6 (direct_8x8_inference_flag)) .|.
                                           (flagBit 7 (mb_adaptive_frame_field_flag)) .|.
                                           (flagBit 8 (frame_mbs_only_flag)) .|.
                                           (flagBit 9 (delta_pic_order_always_zero_flag)) .|.
                                           (flagBit 10 (separate_colour_plane_flag)) .|.
                                           (flagBit 11 (gaps_in_frame_num_value_allowed_flag)) .|.
                                           (flagBit 12 (qpprime_y_zero_transform_bypass_flag)) .|.
                                           (flagBit 13 (frame_cropping_flag)) .|.
                                           (flagBit 14 (seq_scaling_matrix_present_flag)) .|.
                                           (flagBit 15 (vui_parameters_present_flag))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoH264SpsFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let constraint_set0_flag = testBit bits 0
    let constraint_set1_flag = testBit bits 1
    let constraint_set2_flag = testBit bits 2
    let constraint_set3_flag = testBit bits 3
    let constraint_set4_flag = testBit bits 4
    let constraint_set5_flag = testBit bits 5
    let direct_8x8_inference_flag = testBit bits 6
    let mb_adaptive_frame_field_flag = testBit bits 7
    let frame_mbs_only_flag = testBit bits 8
    let delta_pic_order_always_zero_flag = testBit bits 9
    let separate_colour_plane_flag = testBit bits 10
    let gaps_in_frame_num_value_allowed_flag = testBit bits 11
    let qpprime_y_zero_transform_bypass_flag = testBit bits 12
    let frame_cropping_flag = testBit bits 13
    let seq_scaling_matrix_present_flag = testBit bits 14
    let vui_parameters_present_flag = testBit bits 15
    pure $ StdVideoH264SpsFlags
             constraint_set0_flag
             constraint_set1_flag
             constraint_set2_flag
             constraint_set3_flag
             constraint_set4_flag
             constraint_set5_flag
             direct_8x8_inference_flag
             mb_adaptive_frame_field_flag
             frame_mbs_only_flag
             delta_pic_order_always_zero_flag
             separate_colour_plane_flag
             gaps_in_frame_num_value_allowed_flag
             qpprime_y_zero_transform_bypass_flag
             frame_cropping_flag
             seq_scaling_matrix_present_flag
             vui_parameters_present_flag

instance Storable StdVideoH264SpsFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH264SpsFlags where
  zero = StdVideoH264SpsFlags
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


-- No documentation found for TopLevel "StdVideoH264ScalingLists"
data StdVideoH264ScalingLists = StdVideoH264ScalingLists
  { -- No documentation found for Nested "StdVideoH264ScalingLists" "scaling_list_present_mask"
    scaling_list_present_mask :: Word16
  , -- No documentation found for Nested "StdVideoH264ScalingLists" "use_default_scaling_matrix_mask"
    use_default_scaling_matrix_mask :: Word16
  , -- No documentation found for Nested "StdVideoH264ScalingLists" "ScalingList4x4"
    scalingList4x4 :: Vector ByteString
  , -- No documentation found for Nested "StdVideoH264ScalingLists" "ScalingList8x8"
    scalingList8x8 :: Vector ByteString
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH264ScalingLists)
#endif
deriving instance Show StdVideoH264ScalingLists

instance ToCStruct StdVideoH264ScalingLists where
  withCStruct x f = allocaBytes 484 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH264ScalingLists{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word16)) (scaling_list_present_mask)
    poke ((p `plusPtr` 2 :: Ptr Word16)) (use_default_scaling_matrix_mask)
    let pScalingList4x4 = (p `plusPtr` 4 :: Ptr (FixedArray STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS (FixedArray STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS Word8)))
    fillBytes pScalingList4x4 0 96
    unless ((Data.Vector.length $ (scalingList4x4)) <= STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS) $
      throwIO $ IOError Nothing InvalidArgument "" "ScalingList4x4 is too long, a maximum of STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> pokeFixedLengthByteString ((lowerArrayPtr pScalingList4x4) `plusPtr` (16 * (i)) :: Ptr (FixedArray STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS Word8)) (e)) (scalingList4x4)
    let pScalingList8x8 = (p `plusPtr` 100 :: Ptr (FixedArray STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS (FixedArray STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS Word8)))
    fillBytes pScalingList8x8 0 384
    unless ((Data.Vector.length $ (scalingList8x8)) <= STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS) $
      throwIO $ IOError Nothing InvalidArgument "" "ScalingList8x8 is too long, a maximum of STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> pokeFixedLengthByteString ((lowerArrayPtr pScalingList8x8) `plusPtr` (64 * (i)) :: Ptr (FixedArray STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS Word8)) (e)) (scalingList8x8)
    f
  cStructSize = 484
  cStructAlignment = 2
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 2 :: Ptr Word16)) (zero)
    f

instance FromCStruct StdVideoH264ScalingLists where
  peekCStruct p = do
    scaling_list_present_mask <- peek @Word16 ((p `plusPtr` 0 :: Ptr Word16))
    use_default_scaling_matrix_mask <- peek @Word16 ((p `plusPtr` 2 :: Ptr Word16))
    scalingList4x4 <- generateM (STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS) (\i -> peekByteStringFromSizedVectorPtr (((lowerArrayPtr @(FixedArray STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS Word8) ((p `plusPtr` 4 :: Ptr (FixedArray STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS (FixedArray STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS Word8))))) `advancePtrBytes` (16 * (i)) :: Ptr (FixedArray STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS Word8))))
    scalingList8x8 <- generateM (STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS) (\i -> peekByteStringFromSizedVectorPtr (((lowerArrayPtr @(FixedArray STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS Word8) ((p `plusPtr` 100 :: Ptr (FixedArray STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS (FixedArray STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS Word8))))) `advancePtrBytes` (64 * (i)) :: Ptr (FixedArray STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS Word8))))
    pure $ StdVideoH264ScalingLists
             scaling_list_present_mask
             use_default_scaling_matrix_mask
             scalingList4x4
             scalingList8x8

instance Storable StdVideoH264ScalingLists where
  sizeOf ~_ = 484
  alignment ~_ = 2
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH264ScalingLists where
  zero = StdVideoH264ScalingLists
           zero
           zero
           mempty
           mempty


-- No documentation found for TopLevel "StdVideoH264SequenceParameterSet"
data StdVideoH264SequenceParameterSet = StdVideoH264SequenceParameterSet
  { -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "flags"
    flags :: StdVideoH264SpsFlags
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "profile_idc"
    profile_idc :: StdVideoH264ProfileIdc
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "level_idc"
    level_idc :: StdVideoH264LevelIdc
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "chroma_format_idc"
    chroma_format_idc :: StdVideoH264ChromaFormatIdc
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "seq_parameter_set_id"
    seq_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "bit_depth_luma_minus8"
    bit_depth_luma_minus8 :: Word8
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "bit_depth_chroma_minus8"
    bit_depth_chroma_minus8 :: Word8
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "log2_max_frame_num_minus4"
    log2_max_frame_num_minus4 :: Word8
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "pic_order_cnt_type"
    pic_order_cnt_type :: StdVideoH264PocType
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "offset_for_non_ref_pic"
    offset_for_non_ref_pic :: Int32
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "offset_for_top_to_bottom_field"
    offset_for_top_to_bottom_field :: Int32
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "log2_max_pic_order_cnt_lsb_minus4"
    log2_max_pic_order_cnt_lsb_minus4 :: Word8
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "max_num_ref_frames"
    max_num_ref_frames :: Word8
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "pic_width_in_mbs_minus1"
    pic_width_in_mbs_minus1 :: Word32
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "pic_height_in_map_units_minus1"
    pic_height_in_map_units_minus1 :: Word32
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "frame_crop_left_offset"
    frame_crop_left_offset :: Word32
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "frame_crop_right_offset"
    frame_crop_right_offset :: Word32
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "frame_crop_top_offset"
    frame_crop_top_offset :: Word32
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "frame_crop_bottom_offset"
    frame_crop_bottom_offset :: Word32
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "pOffsetForRefFrame"
    offsetForRefFrame :: Vector Int32
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "pScalingLists"
    scalingLists :: Maybe StdVideoH264ScalingLists
  , -- No documentation found for Nested "StdVideoH264SequenceParameterSet" "pSequenceParameterSetVui"
    sequenceParameterSetVui :: Maybe StdVideoH264SequenceParameterSetVui
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH264SequenceParameterSet)
#endif
deriving instance Show StdVideoH264SequenceParameterSet

instance ToCStruct StdVideoH264SequenceParameterSet where
  withCStruct x f = allocaBytes 88 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH264SequenceParameterSet{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoH264SpsFlags)) (flags)
    lift $ poke ((p `plusPtr` 4 :: Ptr StdVideoH264ProfileIdc)) (profile_idc)
    lift $ poke ((p `plusPtr` 8 :: Ptr StdVideoH264LevelIdc)) (level_idc)
    lift $ poke ((p `plusPtr` 12 :: Ptr StdVideoH264ChromaFormatIdc)) (chroma_format_idc)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word8)) (seq_parameter_set_id)
    lift $ poke ((p `plusPtr` 17 :: Ptr Word8)) (bit_depth_luma_minus8)
    lift $ poke ((p `plusPtr` 18 :: Ptr Word8)) (bit_depth_chroma_minus8)
    lift $ poke ((p `plusPtr` 19 :: Ptr Word8)) (log2_max_frame_num_minus4)
    lift $ poke ((p `plusPtr` 20 :: Ptr StdVideoH264PocType)) (pic_order_cnt_type)
    lift $ poke ((p `plusPtr` 24 :: Ptr Int32)) (offset_for_non_ref_pic)
    lift $ poke ((p `plusPtr` 28 :: Ptr Int32)) (offset_for_top_to_bottom_field)
    lift $ poke ((p `plusPtr` 32 :: Ptr Word8)) (log2_max_pic_order_cnt_lsb_minus4)
    lift $ poke ((p `plusPtr` 33 :: Ptr Word8)) ((fromIntegral (Data.Vector.length $ (offsetForRefFrame)) :: Word8))
    lift $ poke ((p `plusPtr` 34 :: Ptr Word8)) (max_num_ref_frames)
    lift $ poke ((p `plusPtr` 35 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 36 :: Ptr Word32)) (pic_width_in_mbs_minus1)
    lift $ poke ((p `plusPtr` 40 :: Ptr Word32)) (pic_height_in_map_units_minus1)
    lift $ poke ((p `plusPtr` 44 :: Ptr Word32)) (frame_crop_left_offset)
    lift $ poke ((p `plusPtr` 48 :: Ptr Word32)) (frame_crop_right_offset)
    lift $ poke ((p `plusPtr` 52 :: Ptr Word32)) (frame_crop_top_offset)
    lift $ poke ((p `plusPtr` 56 :: Ptr Word32)) (frame_crop_bottom_offset)
    lift $ poke ((p `plusPtr` 60 :: Ptr Word32)) (0)
    pPOffsetForRefFrame' <- ContT $ allocaBytes @Int32 ((Data.Vector.length (offsetForRefFrame)) * 4)
    lift $ Data.Vector.imapM_ (\i e -> poke (pPOffsetForRefFrame' `plusPtr` (4 * (i)) :: Ptr Int32) (e)) (offsetForRefFrame)
    lift $ poke ((p `plusPtr` 64 :: Ptr (Ptr Int32))) (pPOffsetForRefFrame')
    pScalingLists'' <- case (scalingLists) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 72 :: Ptr (Ptr StdVideoH264ScalingLists))) pScalingLists''
    pSequenceParameterSetVui'' <- case (sequenceParameterSetVui) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 80 :: Ptr (Ptr StdVideoH264SequenceParameterSetVui))) pSequenceParameterSetVui''
    lift $ f
  cStructSize = 88
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoH264SpsFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr StdVideoH264ProfileIdc)) (zero)
    poke ((p `plusPtr` 8 :: Ptr StdVideoH264LevelIdc)) (zero)
    poke ((p `plusPtr` 12 :: Ptr StdVideoH264ChromaFormatIdc)) (zero)
    poke ((p `plusPtr` 16 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 17 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 18 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 19 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 20 :: Ptr StdVideoH264PocType)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Int32)) (zero)
    poke ((p `plusPtr` 28 :: Ptr Int32)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 34 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 35 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 36 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 40 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 44 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 48 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 52 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 56 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 60 :: Ptr Word32)) (0)
    f

instance FromCStruct StdVideoH264SequenceParameterSet where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoH264SpsFlags ((p `plusPtr` 0 :: Ptr StdVideoH264SpsFlags))
    profile_idc <- peek @StdVideoH264ProfileIdc ((p `plusPtr` 4 :: Ptr StdVideoH264ProfileIdc))
    level_idc <- peek @StdVideoH264LevelIdc ((p `plusPtr` 8 :: Ptr StdVideoH264LevelIdc))
    chroma_format_idc <- peek @StdVideoH264ChromaFormatIdc ((p `plusPtr` 12 :: Ptr StdVideoH264ChromaFormatIdc))
    seq_parameter_set_id <- peek @Word8 ((p `plusPtr` 16 :: Ptr Word8))
    bit_depth_luma_minus8 <- peek @Word8 ((p `plusPtr` 17 :: Ptr Word8))
    bit_depth_chroma_minus8 <- peek @Word8 ((p `plusPtr` 18 :: Ptr Word8))
    log2_max_frame_num_minus4 <- peek @Word8 ((p `plusPtr` 19 :: Ptr Word8))
    pic_order_cnt_type <- peek @StdVideoH264PocType ((p `plusPtr` 20 :: Ptr StdVideoH264PocType))
    offset_for_non_ref_pic <- peek @Int32 ((p `plusPtr` 24 :: Ptr Int32))
    offset_for_top_to_bottom_field <- peek @Int32 ((p `plusPtr` 28 :: Ptr Int32))
    log2_max_pic_order_cnt_lsb_minus4 <- peek @Word8 ((p `plusPtr` 32 :: Ptr Word8))
    max_num_ref_frames <- peek @Word8 ((p `plusPtr` 34 :: Ptr Word8))
    pic_width_in_mbs_minus1 <- peek @Word32 ((p `plusPtr` 36 :: Ptr Word32))
    pic_height_in_map_units_minus1 <- peek @Word32 ((p `plusPtr` 40 :: Ptr Word32))
    frame_crop_left_offset <- peek @Word32 ((p `plusPtr` 44 :: Ptr Word32))
    frame_crop_right_offset <- peek @Word32 ((p `plusPtr` 48 :: Ptr Word32))
    frame_crop_top_offset <- peek @Word32 ((p `plusPtr` 52 :: Ptr Word32))
    frame_crop_bottom_offset <- peek @Word32 ((p `plusPtr` 56 :: Ptr Word32))
    num_ref_frames_in_pic_order_cnt_cycle <- peek @Word8 ((p `plusPtr` 33 :: Ptr Word8))
    pOffsetForRefFrame <- peek @(Ptr Int32) ((p `plusPtr` 64 :: Ptr (Ptr Int32)))
    pOffsetForRefFrame' <- generateM (fromIntegral num_ref_frames_in_pic_order_cnt_cycle) (\i -> peek @Int32 ((pOffsetForRefFrame `advancePtrBytes` (4 * (i)) :: Ptr Int32)))
    pScalingLists <- peek @(Ptr StdVideoH264ScalingLists) ((p `plusPtr` 72 :: Ptr (Ptr StdVideoH264ScalingLists)))
    pScalingLists' <- maybePeek (\j -> peekCStruct @StdVideoH264ScalingLists (j)) pScalingLists
    pSequenceParameterSetVui <- peek @(Ptr StdVideoH264SequenceParameterSetVui) ((p `plusPtr` 80 :: Ptr (Ptr StdVideoH264SequenceParameterSetVui)))
    pSequenceParameterSetVui' <- maybePeek (\j -> peekCStruct @StdVideoH264SequenceParameterSetVui (j)) pSequenceParameterSetVui
    pure $ StdVideoH264SequenceParameterSet
             flags
             profile_idc
             level_idc
             chroma_format_idc
             seq_parameter_set_id
             bit_depth_luma_minus8
             bit_depth_chroma_minus8
             log2_max_frame_num_minus4
             pic_order_cnt_type
             offset_for_non_ref_pic
             offset_for_top_to_bottom_field
             log2_max_pic_order_cnt_lsb_minus4
             max_num_ref_frames
             pic_width_in_mbs_minus1
             pic_height_in_map_units_minus1
             frame_crop_left_offset
             frame_crop_right_offset
             frame_crop_top_offset
             frame_crop_bottom_offset
             pOffsetForRefFrame'
             pScalingLists'
             pSequenceParameterSetVui'

instance Zero StdVideoH264SequenceParameterSet where
  zero = StdVideoH264SequenceParameterSet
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
           zero
           zero
           zero
           mempty
           Nothing
           Nothing


-- No documentation found for TopLevel "StdVideoH264PpsFlags"
data StdVideoH264PpsFlags = StdVideoH264PpsFlags
  { -- No documentation found for Nested "StdVideoH264PpsFlags" "transform_8x8_mode_flag"
    transform_8x8_mode_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264PpsFlags" "redundant_pic_cnt_present_flag"
    redundant_pic_cnt_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264PpsFlags" "constrained_intra_pred_flag"
    constrained_intra_pred_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264PpsFlags" "deblocking_filter_control_present_flag"
    deblocking_filter_control_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264PpsFlags" "weighted_pred_flag"
    weighted_pred_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264PpsFlags" "bottom_field_pic_order_in_frame_present_flag"
    bottom_field_pic_order_in_frame_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264PpsFlags" "entropy_coding_mode_flag"
    entropy_coding_mode_flag :: Bool
  , -- No documentation found for Nested "StdVideoH264PpsFlags" "pic_scaling_matrix_present_flag"
    pic_scaling_matrix_present_flag :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH264PpsFlags)
#endif
deriving instance Show StdVideoH264PpsFlags

instance ToCStruct StdVideoH264PpsFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH264PpsFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (transform_8x8_mode_flag)) .|.
                                           (flagBit 1 (redundant_pic_cnt_present_flag)) .|.
                                           (flagBit 2 (constrained_intra_pred_flag)) .|.
                                           (flagBit 3 (deblocking_filter_control_present_flag)) .|.
                                           (flagBit 4 (weighted_pred_flag)) .|.
                                           (flagBit 5 (bottom_field_pic_order_in_frame_present_flag)) .|.
                                           (flagBit 6 (entropy_coding_mode_flag)) .|.
                                           (flagBit 7 (pic_scaling_matrix_present_flag))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoH264PpsFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let transform_8x8_mode_flag = testBit bits 0
    let redundant_pic_cnt_present_flag = testBit bits 1
    let constrained_intra_pred_flag = testBit bits 2
    let deblocking_filter_control_present_flag = testBit bits 3
    let weighted_pred_flag = testBit bits 4
    let bottom_field_pic_order_in_frame_present_flag = testBit bits 5
    let entropy_coding_mode_flag = testBit bits 6
    let pic_scaling_matrix_present_flag = testBit bits 7
    pure $ StdVideoH264PpsFlags
             transform_8x8_mode_flag
             redundant_pic_cnt_present_flag
             constrained_intra_pred_flag
             deblocking_filter_control_present_flag
             weighted_pred_flag
             bottom_field_pic_order_in_frame_present_flag
             entropy_coding_mode_flag
             pic_scaling_matrix_present_flag

instance Storable StdVideoH264PpsFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH264PpsFlags where
  zero = StdVideoH264PpsFlags
           False
           False
           False
           False
           False
           False
           False
           False


-- No documentation found for TopLevel "StdVideoH264PictureParameterSet"
data StdVideoH264PictureParameterSet = StdVideoH264PictureParameterSet
  { -- No documentation found for Nested "StdVideoH264PictureParameterSet" "flags"
    flags :: StdVideoH264PpsFlags
  , -- No documentation found for Nested "StdVideoH264PictureParameterSet" "seq_parameter_set_id"
    seq_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoH264PictureParameterSet" "pic_parameter_set_id"
    pic_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoH264PictureParameterSet" "num_ref_idx_l0_default_active_minus1"
    num_ref_idx_l0_default_active_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH264PictureParameterSet" "num_ref_idx_l1_default_active_minus1"
    num_ref_idx_l1_default_active_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH264PictureParameterSet" "weighted_bipred_idc"
    weighted_bipred_idc :: StdVideoH264WeightedBipredIdc
  , -- No documentation found for Nested "StdVideoH264PictureParameterSet" "pic_init_qp_minus26"
    pic_init_qp_minus26 :: Int8
  , -- No documentation found for Nested "StdVideoH264PictureParameterSet" "pic_init_qs_minus26"
    pic_init_qs_minus26 :: Int8
  , -- No documentation found for Nested "StdVideoH264PictureParameterSet" "chroma_qp_index_offset"
    chroma_qp_index_offset :: Int8
  , -- No documentation found for Nested "StdVideoH264PictureParameterSet" "second_chroma_qp_index_offset"
    second_chroma_qp_index_offset :: Int8
  , -- No documentation found for Nested "StdVideoH264PictureParameterSet" "pScalingLists"
    scalingLists :: Maybe StdVideoH264ScalingLists
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH264PictureParameterSet)
#endif
deriving instance Show StdVideoH264PictureParameterSet

instance ToCStruct StdVideoH264PictureParameterSet where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH264PictureParameterSet{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoH264PpsFlags)) (flags)
    lift $ poke ((p `plusPtr` 4 :: Ptr Word8)) (seq_parameter_set_id)
    lift $ poke ((p `plusPtr` 5 :: Ptr Word8)) (pic_parameter_set_id)
    lift $ poke ((p `plusPtr` 6 :: Ptr Word8)) (num_ref_idx_l0_default_active_minus1)
    lift $ poke ((p `plusPtr` 7 :: Ptr Word8)) (num_ref_idx_l1_default_active_minus1)
    lift $ poke ((p `plusPtr` 8 :: Ptr StdVideoH264WeightedBipredIdc)) (weighted_bipred_idc)
    lift $ poke ((p `plusPtr` 12 :: Ptr Int8)) (pic_init_qp_minus26)
    lift $ poke ((p `plusPtr` 13 :: Ptr Int8)) (pic_init_qs_minus26)
    lift $ poke ((p `plusPtr` 14 :: Ptr Int8)) (chroma_qp_index_offset)
    lift $ poke ((p `plusPtr` 15 :: Ptr Int8)) (second_chroma_qp_index_offset)
    pScalingLists'' <- case (scalingLists) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoH264ScalingLists))) pScalingLists''
    lift $ f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoH264PpsFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 7 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 8 :: Ptr StdVideoH264WeightedBipredIdc)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 13 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 14 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 15 :: Ptr Int8)) (zero)
    f

instance FromCStruct StdVideoH264PictureParameterSet where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoH264PpsFlags ((p `plusPtr` 0 :: Ptr StdVideoH264PpsFlags))
    seq_parameter_set_id <- peek @Word8 ((p `plusPtr` 4 :: Ptr Word8))
    pic_parameter_set_id <- peek @Word8 ((p `plusPtr` 5 :: Ptr Word8))
    num_ref_idx_l0_default_active_minus1 <- peek @Word8 ((p `plusPtr` 6 :: Ptr Word8))
    num_ref_idx_l1_default_active_minus1 <- peek @Word8 ((p `plusPtr` 7 :: Ptr Word8))
    weighted_bipred_idc <- peek @StdVideoH264WeightedBipredIdc ((p `plusPtr` 8 :: Ptr StdVideoH264WeightedBipredIdc))
    pic_init_qp_minus26 <- peek @Int8 ((p `plusPtr` 12 :: Ptr Int8))
    pic_init_qs_minus26 <- peek @Int8 ((p `plusPtr` 13 :: Ptr Int8))
    chroma_qp_index_offset <- peek @Int8 ((p `plusPtr` 14 :: Ptr Int8))
    second_chroma_qp_index_offset <- peek @Int8 ((p `plusPtr` 15 :: Ptr Int8))
    pScalingLists <- peek @(Ptr StdVideoH264ScalingLists) ((p `plusPtr` 16 :: Ptr (Ptr StdVideoH264ScalingLists)))
    pScalingLists' <- maybePeek (\j -> peekCStruct @StdVideoH264ScalingLists (j)) pScalingLists
    pure $ StdVideoH264PictureParameterSet
             flags
             seq_parameter_set_id
             pic_parameter_set_id
             num_ref_idx_l0_default_active_minus1
             num_ref_idx_l1_default_active_minus1
             weighted_bipred_idc
             pic_init_qp_minus26
             pic_init_qs_minus26
             chroma_qp_index_offset
             second_chroma_qp_index_offset
             pScalingLists'

instance Zero StdVideoH264PictureParameterSet where
  zero = StdVideoH264PictureParameterSet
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


-- No documentation found for TopLevel "StdVideoH264ChromaFormatIdc"
newtype StdVideoH264ChromaFormatIdc = StdVideoH264ChromaFormatIdc Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoH264ChromaFormatIdc" "STD_VIDEO_H264_CHROMA_FORMAT_IDC_MONOCHROME"
pattern STD_VIDEO_H264_CHROMA_FORMAT_IDC_MONOCHROME = StdVideoH264ChromaFormatIdc 0

-- No documentation found for Nested "StdVideoH264ChromaFormatIdc" "STD_VIDEO_H264_CHROMA_FORMAT_IDC_420"
pattern STD_VIDEO_H264_CHROMA_FORMAT_IDC_420 = StdVideoH264ChromaFormatIdc 1

-- No documentation found for Nested "StdVideoH264ChromaFormatIdc" "STD_VIDEO_H264_CHROMA_FORMAT_IDC_422"
pattern STD_VIDEO_H264_CHROMA_FORMAT_IDC_422 = StdVideoH264ChromaFormatIdc 2

-- No documentation found for Nested "StdVideoH264ChromaFormatIdc" "STD_VIDEO_H264_CHROMA_FORMAT_IDC_444"
pattern STD_VIDEO_H264_CHROMA_FORMAT_IDC_444 = StdVideoH264ChromaFormatIdc 3

-- No documentation found for Nested "StdVideoH264ChromaFormatIdc" "STD_VIDEO_H264_CHROMA_FORMAT_IDC_INVALID"
pattern STD_VIDEO_H264_CHROMA_FORMAT_IDC_INVALID = StdVideoH264ChromaFormatIdc 2147483647

{-# COMPLETE
  STD_VIDEO_H264_CHROMA_FORMAT_IDC_MONOCHROME
  , STD_VIDEO_H264_CHROMA_FORMAT_IDC_420
  , STD_VIDEO_H264_CHROMA_FORMAT_IDC_422
  , STD_VIDEO_H264_CHROMA_FORMAT_IDC_444
  , STD_VIDEO_H264_CHROMA_FORMAT_IDC_INVALID ::
    StdVideoH264ChromaFormatIdc
  #-}

conNameStdVideoH264ChromaFormatIdc :: String
conNameStdVideoH264ChromaFormatIdc = "StdVideoH264ChromaFormatIdc"

enumPrefixStdVideoH264ChromaFormatIdc :: String
enumPrefixStdVideoH264ChromaFormatIdc = "STD_VIDEO_H264_CHROMA_FORMAT_IDC_"

showTableStdVideoH264ChromaFormatIdc :: [(StdVideoH264ChromaFormatIdc, String)]
showTableStdVideoH264ChromaFormatIdc =
  [
    ( STD_VIDEO_H264_CHROMA_FORMAT_IDC_MONOCHROME
    , "MONOCHROME"
    )
  ,
    ( STD_VIDEO_H264_CHROMA_FORMAT_IDC_420
    , "420"
    )
  ,
    ( STD_VIDEO_H264_CHROMA_FORMAT_IDC_422
    , "422"
    )
  ,
    ( STD_VIDEO_H264_CHROMA_FORMAT_IDC_444
    , "444"
    )
  ,
    ( STD_VIDEO_H264_CHROMA_FORMAT_IDC_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH264ChromaFormatIdc where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH264ChromaFormatIdc
      showTableStdVideoH264ChromaFormatIdc
      conNameStdVideoH264ChromaFormatIdc
      (\(StdVideoH264ChromaFormatIdc x) -> x)
      (showsPrec 11)

instance Read StdVideoH264ChromaFormatIdc where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH264ChromaFormatIdc
      showTableStdVideoH264ChromaFormatIdc
      conNameStdVideoH264ChromaFormatIdc
      StdVideoH264ChromaFormatIdc

-- No documentation found for TopLevel "StdVideoH264ProfileIdc"
newtype StdVideoH264ProfileIdc = StdVideoH264ProfileIdc Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- Note that the zero instance does not produce a valid value, passing 'zero' to Vulkan will result in an error

-- No documentation found for Nested "StdVideoH264ProfileIdc" "STD_VIDEO_H264_PROFILE_IDC_BASELINE"
pattern STD_VIDEO_H264_PROFILE_IDC_BASELINE = StdVideoH264ProfileIdc 66

-- No documentation found for Nested "StdVideoH264ProfileIdc" "STD_VIDEO_H264_PROFILE_IDC_MAIN"
pattern STD_VIDEO_H264_PROFILE_IDC_MAIN = StdVideoH264ProfileIdc 77

-- No documentation found for Nested "StdVideoH264ProfileIdc" "STD_VIDEO_H264_PROFILE_IDC_HIGH"
pattern STD_VIDEO_H264_PROFILE_IDC_HIGH = StdVideoH264ProfileIdc 100

-- No documentation found for Nested "StdVideoH264ProfileIdc" "STD_VIDEO_H264_PROFILE_IDC_HIGH_10"
pattern STD_VIDEO_H264_PROFILE_IDC_HIGH_10 = StdVideoH264ProfileIdc 110

-- No documentation found for Nested "StdVideoH264ProfileIdc" "STD_VIDEO_H264_PROFILE_IDC_HIGH_422"
pattern STD_VIDEO_H264_PROFILE_IDC_HIGH_422 = StdVideoH264ProfileIdc 122

-- No documentation found for Nested "StdVideoH264ProfileIdc" "STD_VIDEO_H264_PROFILE_IDC_HIGH_444_PREDICTIVE"
pattern STD_VIDEO_H264_PROFILE_IDC_HIGH_444_PREDICTIVE = StdVideoH264ProfileIdc 244

-- No documentation found for Nested "StdVideoH264ProfileIdc" "STD_VIDEO_H264_PROFILE_IDC_INVALID"
pattern STD_VIDEO_H264_PROFILE_IDC_INVALID = StdVideoH264ProfileIdc 2147483647

{-# COMPLETE
  STD_VIDEO_H264_PROFILE_IDC_BASELINE
  , STD_VIDEO_H264_PROFILE_IDC_MAIN
  , STD_VIDEO_H264_PROFILE_IDC_HIGH
  , STD_VIDEO_H264_PROFILE_IDC_HIGH_10
  , STD_VIDEO_H264_PROFILE_IDC_HIGH_422
  , STD_VIDEO_H264_PROFILE_IDC_HIGH_444_PREDICTIVE
  , STD_VIDEO_H264_PROFILE_IDC_INVALID ::
    StdVideoH264ProfileIdc
  #-}

conNameStdVideoH264ProfileIdc :: String
conNameStdVideoH264ProfileIdc = "StdVideoH264ProfileIdc"

enumPrefixStdVideoH264ProfileIdc :: String
enumPrefixStdVideoH264ProfileIdc = "STD_VIDEO_H264_PROFILE_IDC_"

showTableStdVideoH264ProfileIdc :: [(StdVideoH264ProfileIdc, String)]
showTableStdVideoH264ProfileIdc =
  [
    ( STD_VIDEO_H264_PROFILE_IDC_BASELINE
    , "BASELINE"
    )
  , (STD_VIDEO_H264_PROFILE_IDC_MAIN, "MAIN")
  , (STD_VIDEO_H264_PROFILE_IDC_HIGH, "HIGH")
  ,
    ( STD_VIDEO_H264_PROFILE_IDC_HIGH_10
    , "HIGH_10"
    )
  ,
    ( STD_VIDEO_H264_PROFILE_IDC_HIGH_422
    , "HIGH_422"
    )
  ,
    ( STD_VIDEO_H264_PROFILE_IDC_HIGH_444_PREDICTIVE
    , "HIGH_444_PREDICTIVE"
    )
  ,
    ( STD_VIDEO_H264_PROFILE_IDC_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH264ProfileIdc where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH264ProfileIdc
      showTableStdVideoH264ProfileIdc
      conNameStdVideoH264ProfileIdc
      (\(StdVideoH264ProfileIdc x) -> x)
      (showsPrec 11)

instance Read StdVideoH264ProfileIdc where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH264ProfileIdc
      showTableStdVideoH264ProfileIdc
      conNameStdVideoH264ProfileIdc
      StdVideoH264ProfileIdc

-- No documentation found for TopLevel "StdVideoH264LevelIdc"
newtype StdVideoH264LevelIdc = StdVideoH264LevelIdc Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_1_0"
pattern STD_VIDEO_H264_LEVEL_IDC_1_0 = StdVideoH264LevelIdc 0

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_1_1"
pattern STD_VIDEO_H264_LEVEL_IDC_1_1 = StdVideoH264LevelIdc 1

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_1_2"
pattern STD_VIDEO_H264_LEVEL_IDC_1_2 = StdVideoH264LevelIdc 2

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_1_3"
pattern STD_VIDEO_H264_LEVEL_IDC_1_3 = StdVideoH264LevelIdc 3

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_2_0"
pattern STD_VIDEO_H264_LEVEL_IDC_2_0 = StdVideoH264LevelIdc 4

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_2_1"
pattern STD_VIDEO_H264_LEVEL_IDC_2_1 = StdVideoH264LevelIdc 5

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_2_2"
pattern STD_VIDEO_H264_LEVEL_IDC_2_2 = StdVideoH264LevelIdc 6

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_3_0"
pattern STD_VIDEO_H264_LEVEL_IDC_3_0 = StdVideoH264LevelIdc 7

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_3_1"
pattern STD_VIDEO_H264_LEVEL_IDC_3_1 = StdVideoH264LevelIdc 8

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_3_2"
pattern STD_VIDEO_H264_LEVEL_IDC_3_2 = StdVideoH264LevelIdc 9

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_4_0"
pattern STD_VIDEO_H264_LEVEL_IDC_4_0 = StdVideoH264LevelIdc 10

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_4_1"
pattern STD_VIDEO_H264_LEVEL_IDC_4_1 = StdVideoH264LevelIdc 11

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_4_2"
pattern STD_VIDEO_H264_LEVEL_IDC_4_2 = StdVideoH264LevelIdc 12

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_5_0"
pattern STD_VIDEO_H264_LEVEL_IDC_5_0 = StdVideoH264LevelIdc 13

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_5_1"
pattern STD_VIDEO_H264_LEVEL_IDC_5_1 = StdVideoH264LevelIdc 14

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_5_2"
pattern STD_VIDEO_H264_LEVEL_IDC_5_2 = StdVideoH264LevelIdc 15

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_6_0"
pattern STD_VIDEO_H264_LEVEL_IDC_6_0 = StdVideoH264LevelIdc 16

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_6_1"
pattern STD_VIDEO_H264_LEVEL_IDC_6_1 = StdVideoH264LevelIdc 17

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_6_2"
pattern STD_VIDEO_H264_LEVEL_IDC_6_2 = StdVideoH264LevelIdc 18

-- No documentation found for Nested "StdVideoH264LevelIdc" "STD_VIDEO_H264_LEVEL_IDC_INVALID"
pattern STD_VIDEO_H264_LEVEL_IDC_INVALID = StdVideoH264LevelIdc 2147483647

{-# COMPLETE
  STD_VIDEO_H264_LEVEL_IDC_1_0
  , STD_VIDEO_H264_LEVEL_IDC_1_1
  , STD_VIDEO_H264_LEVEL_IDC_1_2
  , STD_VIDEO_H264_LEVEL_IDC_1_3
  , STD_VIDEO_H264_LEVEL_IDC_2_0
  , STD_VIDEO_H264_LEVEL_IDC_2_1
  , STD_VIDEO_H264_LEVEL_IDC_2_2
  , STD_VIDEO_H264_LEVEL_IDC_3_0
  , STD_VIDEO_H264_LEVEL_IDC_3_1
  , STD_VIDEO_H264_LEVEL_IDC_3_2
  , STD_VIDEO_H264_LEVEL_IDC_4_0
  , STD_VIDEO_H264_LEVEL_IDC_4_1
  , STD_VIDEO_H264_LEVEL_IDC_4_2
  , STD_VIDEO_H264_LEVEL_IDC_5_0
  , STD_VIDEO_H264_LEVEL_IDC_5_1
  , STD_VIDEO_H264_LEVEL_IDC_5_2
  , STD_VIDEO_H264_LEVEL_IDC_6_0
  , STD_VIDEO_H264_LEVEL_IDC_6_1
  , STD_VIDEO_H264_LEVEL_IDC_6_2
  , STD_VIDEO_H264_LEVEL_IDC_INVALID ::
    StdVideoH264LevelIdc
  #-}

conNameStdVideoH264LevelIdc :: String
conNameStdVideoH264LevelIdc = "StdVideoH264LevelIdc"

enumPrefixStdVideoH264LevelIdc :: String
enumPrefixStdVideoH264LevelIdc = "STD_VIDEO_H264_LEVEL_IDC_"

showTableStdVideoH264LevelIdc :: [(StdVideoH264LevelIdc, String)]
showTableStdVideoH264LevelIdc =
  [ (STD_VIDEO_H264_LEVEL_IDC_1_0, "1_0")
  , (STD_VIDEO_H264_LEVEL_IDC_1_1, "1_1")
  , (STD_VIDEO_H264_LEVEL_IDC_1_2, "1_2")
  , (STD_VIDEO_H264_LEVEL_IDC_1_3, "1_3")
  , (STD_VIDEO_H264_LEVEL_IDC_2_0, "2_0")
  , (STD_VIDEO_H264_LEVEL_IDC_2_1, "2_1")
  , (STD_VIDEO_H264_LEVEL_IDC_2_2, "2_2")
  , (STD_VIDEO_H264_LEVEL_IDC_3_0, "3_0")
  , (STD_VIDEO_H264_LEVEL_IDC_3_1, "3_1")
  , (STD_VIDEO_H264_LEVEL_IDC_3_2, "3_2")
  , (STD_VIDEO_H264_LEVEL_IDC_4_0, "4_0")
  , (STD_VIDEO_H264_LEVEL_IDC_4_1, "4_1")
  , (STD_VIDEO_H264_LEVEL_IDC_4_2, "4_2")
  , (STD_VIDEO_H264_LEVEL_IDC_5_0, "5_0")
  , (STD_VIDEO_H264_LEVEL_IDC_5_1, "5_1")
  , (STD_VIDEO_H264_LEVEL_IDC_5_2, "5_2")
  , (STD_VIDEO_H264_LEVEL_IDC_6_0, "6_0")
  , (STD_VIDEO_H264_LEVEL_IDC_6_1, "6_1")
  , (STD_VIDEO_H264_LEVEL_IDC_6_2, "6_2")
  ,
    ( STD_VIDEO_H264_LEVEL_IDC_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH264LevelIdc where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH264LevelIdc
      showTableStdVideoH264LevelIdc
      conNameStdVideoH264LevelIdc
      (\(StdVideoH264LevelIdc x) -> x)
      (showsPrec 11)

instance Read StdVideoH264LevelIdc where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH264LevelIdc
      showTableStdVideoH264LevelIdc
      conNameStdVideoH264LevelIdc
      StdVideoH264LevelIdc

-- No documentation found for TopLevel "StdVideoH264PocType"
newtype StdVideoH264PocType = StdVideoH264PocType Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoH264PocType" "STD_VIDEO_H264_POC_TYPE_0"
pattern STD_VIDEO_H264_POC_TYPE_0 = StdVideoH264PocType 0

-- No documentation found for Nested "StdVideoH264PocType" "STD_VIDEO_H264_POC_TYPE_1"
pattern STD_VIDEO_H264_POC_TYPE_1 = StdVideoH264PocType 1

-- No documentation found for Nested "StdVideoH264PocType" "STD_VIDEO_H264_POC_TYPE_2"
pattern STD_VIDEO_H264_POC_TYPE_2 = StdVideoH264PocType 2

-- No documentation found for Nested "StdVideoH264PocType" "STD_VIDEO_H264_POC_TYPE_INVALID"
pattern STD_VIDEO_H264_POC_TYPE_INVALID = StdVideoH264PocType 2147483647

{-# COMPLETE
  STD_VIDEO_H264_POC_TYPE_0
  , STD_VIDEO_H264_POC_TYPE_1
  , STD_VIDEO_H264_POC_TYPE_2
  , STD_VIDEO_H264_POC_TYPE_INVALID ::
    StdVideoH264PocType
  #-}

conNameStdVideoH264PocType :: String
conNameStdVideoH264PocType = "StdVideoH264PocType"

enumPrefixStdVideoH264PocType :: String
enumPrefixStdVideoH264PocType = "STD_VIDEO_H264_POC_TYPE_"

showTableStdVideoH264PocType :: [(StdVideoH264PocType, String)]
showTableStdVideoH264PocType =
  [ (STD_VIDEO_H264_POC_TYPE_0, "0")
  , (STD_VIDEO_H264_POC_TYPE_1, "1")
  , (STD_VIDEO_H264_POC_TYPE_2, "2")
  , (STD_VIDEO_H264_POC_TYPE_INVALID, "INVALID")
  ]

instance Show StdVideoH264PocType where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH264PocType
      showTableStdVideoH264PocType
      conNameStdVideoH264PocType
      (\(StdVideoH264PocType x) -> x)
      (showsPrec 11)

instance Read StdVideoH264PocType where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH264PocType
      showTableStdVideoH264PocType
      conNameStdVideoH264PocType
      StdVideoH264PocType

-- No documentation found for TopLevel "StdVideoH264AspectRatioIdc"
newtype StdVideoH264AspectRatioIdc = StdVideoH264AspectRatioIdc Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_UNSPECIFIED"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_UNSPECIFIED = StdVideoH264AspectRatioIdc 0

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_SQUARE"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_SQUARE = StdVideoH264AspectRatioIdc 1

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_12_11"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_12_11 = StdVideoH264AspectRatioIdc 2

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_10_11"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_10_11 = StdVideoH264AspectRatioIdc 3

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_16_11"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_16_11 = StdVideoH264AspectRatioIdc 4

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_40_33"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_40_33 = StdVideoH264AspectRatioIdc 5

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_24_11"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_24_11 = StdVideoH264AspectRatioIdc 6

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_20_11"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_20_11 = StdVideoH264AspectRatioIdc 7

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_32_11"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_32_11 = StdVideoH264AspectRatioIdc 8

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_80_33"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_80_33 = StdVideoH264AspectRatioIdc 9

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_18_11"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_18_11 = StdVideoH264AspectRatioIdc 10

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_15_11"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_15_11 = StdVideoH264AspectRatioIdc 11

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_64_33"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_64_33 = StdVideoH264AspectRatioIdc 12

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_160_99"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_160_99 = StdVideoH264AspectRatioIdc 13

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_4_3"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_4_3 = StdVideoH264AspectRatioIdc 14

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_3_2"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_3_2 = StdVideoH264AspectRatioIdc 15

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_2_1"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_2_1 = StdVideoH264AspectRatioIdc 16

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_EXTENDED_SAR"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_EXTENDED_SAR = StdVideoH264AspectRatioIdc 255

-- No documentation found for Nested "StdVideoH264AspectRatioIdc" "STD_VIDEO_H264_ASPECT_RATIO_IDC_INVALID"
pattern STD_VIDEO_H264_ASPECT_RATIO_IDC_INVALID = StdVideoH264AspectRatioIdc 2147483647

{-# COMPLETE
  STD_VIDEO_H264_ASPECT_RATIO_IDC_UNSPECIFIED
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_SQUARE
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_12_11
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_10_11
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_16_11
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_40_33
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_24_11
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_20_11
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_32_11
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_80_33
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_18_11
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_15_11
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_64_33
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_160_99
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_4_3
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_3_2
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_2_1
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_EXTENDED_SAR
  , STD_VIDEO_H264_ASPECT_RATIO_IDC_INVALID ::
    StdVideoH264AspectRatioIdc
  #-}

conNameStdVideoH264AspectRatioIdc :: String
conNameStdVideoH264AspectRatioIdc = "StdVideoH264AspectRatioIdc"

enumPrefixStdVideoH264AspectRatioIdc :: String
enumPrefixStdVideoH264AspectRatioIdc = "STD_VIDEO_H264_ASPECT_RATIO_IDC_"

showTableStdVideoH264AspectRatioIdc :: [(StdVideoH264AspectRatioIdc, String)]
showTableStdVideoH264AspectRatioIdc =
  [
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_UNSPECIFIED
    , "UNSPECIFIED"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_SQUARE
    , "SQUARE"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_12_11
    , "12_11"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_10_11
    , "10_11"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_16_11
    , "16_11"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_40_33
    , "40_33"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_24_11
    , "24_11"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_20_11
    , "20_11"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_32_11
    , "32_11"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_80_33
    , "80_33"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_18_11
    , "18_11"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_15_11
    , "15_11"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_64_33
    , "64_33"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_160_99
    , "160_99"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_4_3
    , "4_3"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_3_2
    , "3_2"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_2_1
    , "2_1"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_EXTENDED_SAR
    , "EXTENDED_SAR"
    )
  ,
    ( STD_VIDEO_H264_ASPECT_RATIO_IDC_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH264AspectRatioIdc where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH264AspectRatioIdc
      showTableStdVideoH264AspectRatioIdc
      conNameStdVideoH264AspectRatioIdc
      (\(StdVideoH264AspectRatioIdc x) -> x)
      (showsPrec 11)

instance Read StdVideoH264AspectRatioIdc where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH264AspectRatioIdc
      showTableStdVideoH264AspectRatioIdc
      conNameStdVideoH264AspectRatioIdc
      StdVideoH264AspectRatioIdc

-- No documentation found for TopLevel "StdVideoH264WeightedBipredIdc"
newtype StdVideoH264WeightedBipredIdc = StdVideoH264WeightedBipredIdc Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoH264WeightedBipredIdc" "STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_DEFAULT"
pattern STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_DEFAULT = StdVideoH264WeightedBipredIdc 0

-- No documentation found for Nested "StdVideoH264WeightedBipredIdc" "STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_EXPLICIT"
pattern STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_EXPLICIT = StdVideoH264WeightedBipredIdc 1

-- No documentation found for Nested "StdVideoH264WeightedBipredIdc" "STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_IMPLICIT"
pattern STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_IMPLICIT = StdVideoH264WeightedBipredIdc 2

-- No documentation found for Nested "StdVideoH264WeightedBipredIdc" "STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_INVALID"
pattern STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_INVALID = StdVideoH264WeightedBipredIdc 2147483647

{-# COMPLETE
  STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_DEFAULT
  , STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_EXPLICIT
  , STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_IMPLICIT
  , STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_INVALID ::
    StdVideoH264WeightedBipredIdc
  #-}

conNameStdVideoH264WeightedBipredIdc :: String
conNameStdVideoH264WeightedBipredIdc = "StdVideoH264WeightedBipredIdc"

enumPrefixStdVideoH264WeightedBipredIdc :: String
enumPrefixStdVideoH264WeightedBipredIdc = "STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_"

showTableStdVideoH264WeightedBipredIdc :: [(StdVideoH264WeightedBipredIdc, String)]
showTableStdVideoH264WeightedBipredIdc =
  [
    ( STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_DEFAULT
    , "DEFAULT"
    )
  ,
    ( STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_EXPLICIT
    , "EXPLICIT"
    )
  ,
    ( STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_IMPLICIT
    , "IMPLICIT"
    )
  ,
    ( STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH264WeightedBipredIdc where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH264WeightedBipredIdc
      showTableStdVideoH264WeightedBipredIdc
      conNameStdVideoH264WeightedBipredIdc
      (\(StdVideoH264WeightedBipredIdc x) -> x)
      (showsPrec 11)

instance Read StdVideoH264WeightedBipredIdc where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH264WeightedBipredIdc
      showTableStdVideoH264WeightedBipredIdc
      conNameStdVideoH264WeightedBipredIdc
      StdVideoH264WeightedBipredIdc

-- No documentation found for TopLevel "StdVideoH264ModificationOfPicNumsIdc"
newtype StdVideoH264ModificationOfPicNumsIdc = StdVideoH264ModificationOfPicNumsIdc Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoH264ModificationOfPicNumsIdc" "STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_SHORT_TERM_SUBTRACT"
pattern STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_SHORT_TERM_SUBTRACT = StdVideoH264ModificationOfPicNumsIdc 0

-- No documentation found for Nested "StdVideoH264ModificationOfPicNumsIdc" "STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_SHORT_TERM_ADD"
pattern STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_SHORT_TERM_ADD = StdVideoH264ModificationOfPicNumsIdc 1

-- No documentation found for Nested "StdVideoH264ModificationOfPicNumsIdc" "STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_LONG_TERM"
pattern STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_LONG_TERM = StdVideoH264ModificationOfPicNumsIdc 2

-- No documentation found for Nested "StdVideoH264ModificationOfPicNumsIdc" "STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_END"
pattern STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_END = StdVideoH264ModificationOfPicNumsIdc 3

-- No documentation found for Nested "StdVideoH264ModificationOfPicNumsIdc" "STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_INVALID"
pattern STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_INVALID = StdVideoH264ModificationOfPicNumsIdc 2147483647

{-# COMPLETE
  STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_SHORT_TERM_SUBTRACT
  , STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_SHORT_TERM_ADD
  , STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_LONG_TERM
  , STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_END
  , STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_INVALID ::
    StdVideoH264ModificationOfPicNumsIdc
  #-}

conNameStdVideoH264ModificationOfPicNumsIdc :: String
conNameStdVideoH264ModificationOfPicNumsIdc = "StdVideoH264ModificationOfPicNumsIdc"

enumPrefixStdVideoH264ModificationOfPicNumsIdc :: String
enumPrefixStdVideoH264ModificationOfPicNumsIdc = "STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_"

showTableStdVideoH264ModificationOfPicNumsIdc :: [(StdVideoH264ModificationOfPicNumsIdc, String)]
showTableStdVideoH264ModificationOfPicNumsIdc =
  [
    ( STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_SHORT_TERM_SUBTRACT
    , "SHORT_TERM_SUBTRACT"
    )
  ,
    ( STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_SHORT_TERM_ADD
    , "SHORT_TERM_ADD"
    )
  ,
    ( STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_LONG_TERM
    , "LONG_TERM"
    )
  ,
    ( STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_END
    , "END"
    )
  ,
    ( STD_VIDEO_H264_MODIFICATION_OF_PIC_NUMS_IDC_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH264ModificationOfPicNumsIdc where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH264ModificationOfPicNumsIdc
      showTableStdVideoH264ModificationOfPicNumsIdc
      conNameStdVideoH264ModificationOfPicNumsIdc
      (\(StdVideoH264ModificationOfPicNumsIdc x) -> x)
      (showsPrec 11)

instance Read StdVideoH264ModificationOfPicNumsIdc where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH264ModificationOfPicNumsIdc
      showTableStdVideoH264ModificationOfPicNumsIdc
      conNameStdVideoH264ModificationOfPicNumsIdc
      StdVideoH264ModificationOfPicNumsIdc

-- No documentation found for TopLevel "StdVideoH264MemMgmtControlOp"
newtype StdVideoH264MemMgmtControlOp = StdVideoH264MemMgmtControlOp Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoH264MemMgmtControlOp" "STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_END"
pattern STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_END = StdVideoH264MemMgmtControlOp 0

-- No documentation found for Nested "StdVideoH264MemMgmtControlOp" "STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_SHORT_TERM"
pattern STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_SHORT_TERM = StdVideoH264MemMgmtControlOp 1

-- No documentation found for Nested "StdVideoH264MemMgmtControlOp" "STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_LONG_TERM"
pattern STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_LONG_TERM = StdVideoH264MemMgmtControlOp 2

-- No documentation found for Nested "StdVideoH264MemMgmtControlOp" "STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_MARK_LONG_TERM"
pattern STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_MARK_LONG_TERM = StdVideoH264MemMgmtControlOp 3

-- No documentation found for Nested "StdVideoH264MemMgmtControlOp" "STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_SET_MAX_LONG_TERM_INDEX"
pattern STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_SET_MAX_LONG_TERM_INDEX = StdVideoH264MemMgmtControlOp 4

-- No documentation found for Nested "StdVideoH264MemMgmtControlOp" "STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_ALL"
pattern STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_ALL = StdVideoH264MemMgmtControlOp 5

-- No documentation found for Nested "StdVideoH264MemMgmtControlOp" "STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_MARK_CURRENT_AS_LONG_TERM"
pattern STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_MARK_CURRENT_AS_LONG_TERM = StdVideoH264MemMgmtControlOp 6

-- No documentation found for Nested "StdVideoH264MemMgmtControlOp" "STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_INVALID"
pattern STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_INVALID = StdVideoH264MemMgmtControlOp 2147483647

{-# COMPLETE
  STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_END
  , STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_SHORT_TERM
  , STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_LONG_TERM
  , STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_MARK_LONG_TERM
  , STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_SET_MAX_LONG_TERM_INDEX
  , STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_ALL
  , STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_MARK_CURRENT_AS_LONG_TERM
  , STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_INVALID ::
    StdVideoH264MemMgmtControlOp
  #-}

conNameStdVideoH264MemMgmtControlOp :: String
conNameStdVideoH264MemMgmtControlOp = "StdVideoH264MemMgmtControlOp"

enumPrefixStdVideoH264MemMgmtControlOp :: String
enumPrefixStdVideoH264MemMgmtControlOp = "STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_"

showTableStdVideoH264MemMgmtControlOp :: [(StdVideoH264MemMgmtControlOp, String)]
showTableStdVideoH264MemMgmtControlOp =
  [
    ( STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_END
    , "END"
    )
  ,
    ( STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_SHORT_TERM
    , "UNMARK_SHORT_TERM"
    )
  ,
    ( STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_LONG_TERM
    , "UNMARK_LONG_TERM"
    )
  ,
    ( STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_MARK_LONG_TERM
    , "MARK_LONG_TERM"
    )
  ,
    ( STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_SET_MAX_LONG_TERM_INDEX
    , "SET_MAX_LONG_TERM_INDEX"
    )
  ,
    ( STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_UNMARK_ALL
    , "UNMARK_ALL"
    )
  ,
    ( STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_MARK_CURRENT_AS_LONG_TERM
    , "MARK_CURRENT_AS_LONG_TERM"
    )
  ,
    ( STD_VIDEO_H264_MEM_MGMT_CONTROL_OP_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH264MemMgmtControlOp where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH264MemMgmtControlOp
      showTableStdVideoH264MemMgmtControlOp
      conNameStdVideoH264MemMgmtControlOp
      (\(StdVideoH264MemMgmtControlOp x) -> x)
      (showsPrec 11)

instance Read StdVideoH264MemMgmtControlOp where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH264MemMgmtControlOp
      showTableStdVideoH264MemMgmtControlOp
      conNameStdVideoH264MemMgmtControlOp
      StdVideoH264MemMgmtControlOp

-- No documentation found for TopLevel "StdVideoH264CabacInitIdc"
newtype StdVideoH264CabacInitIdc = StdVideoH264CabacInitIdc Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoH264CabacInitIdc" "STD_VIDEO_H264_CABAC_INIT_IDC_0"
pattern STD_VIDEO_H264_CABAC_INIT_IDC_0 = StdVideoH264CabacInitIdc 0

-- No documentation found for Nested "StdVideoH264CabacInitIdc" "STD_VIDEO_H264_CABAC_INIT_IDC_1"
pattern STD_VIDEO_H264_CABAC_INIT_IDC_1 = StdVideoH264CabacInitIdc 1

-- No documentation found for Nested "StdVideoH264CabacInitIdc" "STD_VIDEO_H264_CABAC_INIT_IDC_2"
pattern STD_VIDEO_H264_CABAC_INIT_IDC_2 = StdVideoH264CabacInitIdc 2

-- No documentation found for Nested "StdVideoH264CabacInitIdc" "STD_VIDEO_H264_CABAC_INIT_IDC_INVALID"
pattern STD_VIDEO_H264_CABAC_INIT_IDC_INVALID = StdVideoH264CabacInitIdc 2147483647

{-# COMPLETE
  STD_VIDEO_H264_CABAC_INIT_IDC_0
  , STD_VIDEO_H264_CABAC_INIT_IDC_1
  , STD_VIDEO_H264_CABAC_INIT_IDC_2
  , STD_VIDEO_H264_CABAC_INIT_IDC_INVALID ::
    StdVideoH264CabacInitIdc
  #-}

conNameStdVideoH264CabacInitIdc :: String
conNameStdVideoH264CabacInitIdc = "StdVideoH264CabacInitIdc"

enumPrefixStdVideoH264CabacInitIdc :: String
enumPrefixStdVideoH264CabacInitIdc = "STD_VIDEO_H264_CABAC_INIT_IDC_"

showTableStdVideoH264CabacInitIdc :: [(StdVideoH264CabacInitIdc, String)]
showTableStdVideoH264CabacInitIdc =
  [ (STD_VIDEO_H264_CABAC_INIT_IDC_0, "0")
  , (STD_VIDEO_H264_CABAC_INIT_IDC_1, "1")
  , (STD_VIDEO_H264_CABAC_INIT_IDC_2, "2")
  ,
    ( STD_VIDEO_H264_CABAC_INIT_IDC_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH264CabacInitIdc where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH264CabacInitIdc
      showTableStdVideoH264CabacInitIdc
      conNameStdVideoH264CabacInitIdc
      (\(StdVideoH264CabacInitIdc x) -> x)
      (showsPrec 11)

instance Read StdVideoH264CabacInitIdc where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH264CabacInitIdc
      showTableStdVideoH264CabacInitIdc
      conNameStdVideoH264CabacInitIdc
      StdVideoH264CabacInitIdc

-- No documentation found for TopLevel "StdVideoH264DisableDeblockingFilterIdc"
newtype StdVideoH264DisableDeblockingFilterIdc = StdVideoH264DisableDeblockingFilterIdc Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoH264DisableDeblockingFilterIdc" "STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_DISABLED"
pattern STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_DISABLED = StdVideoH264DisableDeblockingFilterIdc 0

-- No documentation found for Nested "StdVideoH264DisableDeblockingFilterIdc" "STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_ENABLED"
pattern STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_ENABLED = StdVideoH264DisableDeblockingFilterIdc 1

-- No documentation found for Nested "StdVideoH264DisableDeblockingFilterIdc" "STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_PARTIAL"
pattern STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_PARTIAL = StdVideoH264DisableDeblockingFilterIdc 2

-- No documentation found for Nested "StdVideoH264DisableDeblockingFilterIdc" "STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_INVALID"
pattern STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_INVALID = StdVideoH264DisableDeblockingFilterIdc 2147483647

{-# COMPLETE
  STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_DISABLED
  , STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_ENABLED
  , STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_PARTIAL
  , STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_INVALID ::
    StdVideoH264DisableDeblockingFilterIdc
  #-}

conNameStdVideoH264DisableDeblockingFilterIdc :: String
conNameStdVideoH264DisableDeblockingFilterIdc = "StdVideoH264DisableDeblockingFilterIdc"

enumPrefixStdVideoH264DisableDeblockingFilterIdc :: String
enumPrefixStdVideoH264DisableDeblockingFilterIdc = "STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_"

showTableStdVideoH264DisableDeblockingFilterIdc :: [(StdVideoH264DisableDeblockingFilterIdc, String)]
showTableStdVideoH264DisableDeblockingFilterIdc =
  [
    ( STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_DISABLED
    , "DISABLED"
    )
  ,
    ( STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_ENABLED
    , "ENABLED"
    )
  ,
    ( STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_PARTIAL
    , "PARTIAL"
    )
  ,
    ( STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH264DisableDeblockingFilterIdc where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH264DisableDeblockingFilterIdc
      showTableStdVideoH264DisableDeblockingFilterIdc
      conNameStdVideoH264DisableDeblockingFilterIdc
      (\(StdVideoH264DisableDeblockingFilterIdc x) -> x)
      (showsPrec 11)

instance Read StdVideoH264DisableDeblockingFilterIdc where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH264DisableDeblockingFilterIdc
      showTableStdVideoH264DisableDeblockingFilterIdc
      conNameStdVideoH264DisableDeblockingFilterIdc
      StdVideoH264DisableDeblockingFilterIdc

-- No documentation found for TopLevel "StdVideoH264SliceType"
newtype StdVideoH264SliceType = StdVideoH264SliceType Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoH264SliceType" "STD_VIDEO_H264_SLICE_TYPE_P"
pattern STD_VIDEO_H264_SLICE_TYPE_P = StdVideoH264SliceType 0

-- No documentation found for Nested "StdVideoH264SliceType" "STD_VIDEO_H264_SLICE_TYPE_B"
pattern STD_VIDEO_H264_SLICE_TYPE_B = StdVideoH264SliceType 1

-- No documentation found for Nested "StdVideoH264SliceType" "STD_VIDEO_H264_SLICE_TYPE_I"
pattern STD_VIDEO_H264_SLICE_TYPE_I = StdVideoH264SliceType 2

-- No documentation found for Nested "StdVideoH264SliceType" "STD_VIDEO_H264_SLICE_TYPE_INVALID"
pattern STD_VIDEO_H264_SLICE_TYPE_INVALID = StdVideoH264SliceType 2147483647

{-# COMPLETE
  STD_VIDEO_H264_SLICE_TYPE_P
  , STD_VIDEO_H264_SLICE_TYPE_B
  , STD_VIDEO_H264_SLICE_TYPE_I
  , STD_VIDEO_H264_SLICE_TYPE_INVALID ::
    StdVideoH264SliceType
  #-}

conNameStdVideoH264SliceType :: String
conNameStdVideoH264SliceType = "StdVideoH264SliceType"

enumPrefixStdVideoH264SliceType :: String
enumPrefixStdVideoH264SliceType = "STD_VIDEO_H264_SLICE_TYPE_"

showTableStdVideoH264SliceType :: [(StdVideoH264SliceType, String)]
showTableStdVideoH264SliceType =
  [ (STD_VIDEO_H264_SLICE_TYPE_P, "P")
  , (STD_VIDEO_H264_SLICE_TYPE_B, "B")
  , (STD_VIDEO_H264_SLICE_TYPE_I, "I")
  ,
    ( STD_VIDEO_H264_SLICE_TYPE_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH264SliceType where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH264SliceType
      showTableStdVideoH264SliceType
      conNameStdVideoH264SliceType
      (\(StdVideoH264SliceType x) -> x)
      (showsPrec 11)

instance Read StdVideoH264SliceType where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH264SliceType
      showTableStdVideoH264SliceType
      conNameStdVideoH264SliceType
      StdVideoH264SliceType

-- No documentation found for TopLevel "StdVideoH264PictureType"
newtype StdVideoH264PictureType = StdVideoH264PictureType Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoH264PictureType" "STD_VIDEO_H264_PICTURE_TYPE_P"
pattern STD_VIDEO_H264_PICTURE_TYPE_P = StdVideoH264PictureType 0

-- No documentation found for Nested "StdVideoH264PictureType" "STD_VIDEO_H264_PICTURE_TYPE_B"
pattern STD_VIDEO_H264_PICTURE_TYPE_B = StdVideoH264PictureType 1

-- No documentation found for Nested "StdVideoH264PictureType" "STD_VIDEO_H264_PICTURE_TYPE_I"
pattern STD_VIDEO_H264_PICTURE_TYPE_I = StdVideoH264PictureType 2

-- No documentation found for Nested "StdVideoH264PictureType" "STD_VIDEO_H264_PICTURE_TYPE_IDR"
pattern STD_VIDEO_H264_PICTURE_TYPE_IDR = StdVideoH264PictureType 5

-- No documentation found for Nested "StdVideoH264PictureType" "STD_VIDEO_H264_PICTURE_TYPE_INVALID"
pattern STD_VIDEO_H264_PICTURE_TYPE_INVALID = StdVideoH264PictureType 2147483647

{-# COMPLETE
  STD_VIDEO_H264_PICTURE_TYPE_P
  , STD_VIDEO_H264_PICTURE_TYPE_B
  , STD_VIDEO_H264_PICTURE_TYPE_I
  , STD_VIDEO_H264_PICTURE_TYPE_IDR
  , STD_VIDEO_H264_PICTURE_TYPE_INVALID ::
    StdVideoH264PictureType
  #-}

conNameStdVideoH264PictureType :: String
conNameStdVideoH264PictureType = "StdVideoH264PictureType"

enumPrefixStdVideoH264PictureType :: String
enumPrefixStdVideoH264PictureType = "STD_VIDEO_H264_PICTURE_TYPE_"

showTableStdVideoH264PictureType :: [(StdVideoH264PictureType, String)]
showTableStdVideoH264PictureType =
  [ (STD_VIDEO_H264_PICTURE_TYPE_P, "P")
  , (STD_VIDEO_H264_PICTURE_TYPE_B, "B")
  , (STD_VIDEO_H264_PICTURE_TYPE_I, "I")
  , (STD_VIDEO_H264_PICTURE_TYPE_IDR, "IDR")
  ,
    ( STD_VIDEO_H264_PICTURE_TYPE_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH264PictureType where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH264PictureType
      showTableStdVideoH264PictureType
      conNameStdVideoH264PictureType
      (\(StdVideoH264PictureType x) -> x)
      (showsPrec 11)

instance Read StdVideoH264PictureType where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH264PictureType
      showTableStdVideoH264PictureType
      conNameStdVideoH264PictureType
      StdVideoH264PictureType

-- No documentation found for TopLevel "StdVideoH264NonVclNaluType"
newtype StdVideoH264NonVclNaluType = StdVideoH264NonVclNaluType Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoH264NonVclNaluType" "STD_VIDEO_H264_NON_VCL_NALU_TYPE_SPS"
pattern STD_VIDEO_H264_NON_VCL_NALU_TYPE_SPS = StdVideoH264NonVclNaluType 0

-- No documentation found for Nested "StdVideoH264NonVclNaluType" "STD_VIDEO_H264_NON_VCL_NALU_TYPE_PPS"
pattern STD_VIDEO_H264_NON_VCL_NALU_TYPE_PPS = StdVideoH264NonVclNaluType 1

-- No documentation found for Nested "StdVideoH264NonVclNaluType" "STD_VIDEO_H264_NON_VCL_NALU_TYPE_AUD"
pattern STD_VIDEO_H264_NON_VCL_NALU_TYPE_AUD = StdVideoH264NonVclNaluType 2

-- No documentation found for Nested "StdVideoH264NonVclNaluType" "STD_VIDEO_H264_NON_VCL_NALU_TYPE_PREFIX"
pattern STD_VIDEO_H264_NON_VCL_NALU_TYPE_PREFIX = StdVideoH264NonVclNaluType 3

-- No documentation found for Nested "StdVideoH264NonVclNaluType" "STD_VIDEO_H264_NON_VCL_NALU_TYPE_END_OF_SEQUENCE"
pattern STD_VIDEO_H264_NON_VCL_NALU_TYPE_END_OF_SEQUENCE = StdVideoH264NonVclNaluType 4

-- No documentation found for Nested "StdVideoH264NonVclNaluType" "STD_VIDEO_H264_NON_VCL_NALU_TYPE_END_OF_STREAM"
pattern STD_VIDEO_H264_NON_VCL_NALU_TYPE_END_OF_STREAM = StdVideoH264NonVclNaluType 5

-- No documentation found for Nested "StdVideoH264NonVclNaluType" "STD_VIDEO_H264_NON_VCL_NALU_TYPE_PRECODED"
pattern STD_VIDEO_H264_NON_VCL_NALU_TYPE_PRECODED = StdVideoH264NonVclNaluType 6

-- No documentation found for Nested "StdVideoH264NonVclNaluType" "STD_VIDEO_H264_NON_VCL_NALU_TYPE_INVALID"
pattern STD_VIDEO_H264_NON_VCL_NALU_TYPE_INVALID = StdVideoH264NonVclNaluType 2147483647

{-# COMPLETE
  STD_VIDEO_H264_NON_VCL_NALU_TYPE_SPS
  , STD_VIDEO_H264_NON_VCL_NALU_TYPE_PPS
  , STD_VIDEO_H264_NON_VCL_NALU_TYPE_AUD
  , STD_VIDEO_H264_NON_VCL_NALU_TYPE_PREFIX
  , STD_VIDEO_H264_NON_VCL_NALU_TYPE_END_OF_SEQUENCE
  , STD_VIDEO_H264_NON_VCL_NALU_TYPE_END_OF_STREAM
  , STD_VIDEO_H264_NON_VCL_NALU_TYPE_PRECODED
  , STD_VIDEO_H264_NON_VCL_NALU_TYPE_INVALID ::
    StdVideoH264NonVclNaluType
  #-}

conNameStdVideoH264NonVclNaluType :: String
conNameStdVideoH264NonVclNaluType = "StdVideoH264NonVclNaluType"

enumPrefixStdVideoH264NonVclNaluType :: String
enumPrefixStdVideoH264NonVclNaluType = "STD_VIDEO_H264_NON_VCL_NALU_TYPE_"

showTableStdVideoH264NonVclNaluType :: [(StdVideoH264NonVclNaluType, String)]
showTableStdVideoH264NonVclNaluType =
  [
    ( STD_VIDEO_H264_NON_VCL_NALU_TYPE_SPS
    , "SPS"
    )
  ,
    ( STD_VIDEO_H264_NON_VCL_NALU_TYPE_PPS
    , "PPS"
    )
  ,
    ( STD_VIDEO_H264_NON_VCL_NALU_TYPE_AUD
    , "AUD"
    )
  ,
    ( STD_VIDEO_H264_NON_VCL_NALU_TYPE_PREFIX
    , "PREFIX"
    )
  ,
    ( STD_VIDEO_H264_NON_VCL_NALU_TYPE_END_OF_SEQUENCE
    , "END_OF_SEQUENCE"
    )
  ,
    ( STD_VIDEO_H264_NON_VCL_NALU_TYPE_END_OF_STREAM
    , "END_OF_STREAM"
    )
  ,
    ( STD_VIDEO_H264_NON_VCL_NALU_TYPE_PRECODED
    , "PRECODED"
    )
  ,
    ( STD_VIDEO_H264_NON_VCL_NALU_TYPE_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH264NonVclNaluType where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH264NonVclNaluType
      showTableStdVideoH264NonVclNaluType
      conNameStdVideoH264NonVclNaluType
      (\(StdVideoH264NonVclNaluType x) -> x)
      (showsPrec 11)

instance Read StdVideoH264NonVclNaluType where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH264NonVclNaluType
      showTableStdVideoH264NonVclNaluType
      conNameStdVideoH264NonVclNaluType
      StdVideoH264NonVclNaluType

type STD_VIDEO_H264_CPB_CNT_LIST_SIZE = 32

-- No documentation found for TopLevel "STD_VIDEO_H264_CPB_CNT_LIST_SIZE"
pattern STD_VIDEO_H264_CPB_CNT_LIST_SIZE :: forall a . Integral a => a
pattern STD_VIDEO_H264_CPB_CNT_LIST_SIZE = 32


type STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS = 6

-- No documentation found for TopLevel "STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS"
pattern STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS :: forall a . Integral a => a
pattern STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS = 6


type STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS = 16

-- No documentation found for TopLevel "STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS"
pattern STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS :: forall a . Integral a => a
pattern STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS = 16


type STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS = 6

-- No documentation found for TopLevel "STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS"
pattern STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS :: forall a . Integral a => a
pattern STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS = 6


type STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS = 64

-- No documentation found for TopLevel "STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS"
pattern STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS :: forall a . Integral a => a
pattern STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS = 64


type STD_VIDEO_H264_MAX_NUM_LIST_REF = 32

-- No documentation found for TopLevel "STD_VIDEO_H264_MAX_NUM_LIST_REF"
pattern STD_VIDEO_H264_MAX_NUM_LIST_REF :: forall a . Integral a => a
pattern STD_VIDEO_H264_MAX_NUM_LIST_REF = 32


type STD_VIDEO_H264_MAX_CHROMA_PLANES = 2

-- No documentation found for TopLevel "STD_VIDEO_H264_MAX_CHROMA_PLANES"
pattern STD_VIDEO_H264_MAX_CHROMA_PLANES :: forall a . Integral a => a
pattern STD_VIDEO_H264_MAX_CHROMA_PLANES = 2


type STD_VIDEO_H264_NO_REFERENCE_PICTURE = 255

-- No documentation found for TopLevel "STD_VIDEO_H264_NO_REFERENCE_PICTURE"
pattern STD_VIDEO_H264_NO_REFERENCE_PICTURE :: forall a . Integral a => a
pattern STD_VIDEO_H264_NO_REFERENCE_PICTURE = 255

