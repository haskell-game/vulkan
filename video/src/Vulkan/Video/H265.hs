{-# language CPP #-}
-- No documentation found for Chapter "H265"
module Vulkan.Video.H265  ( StdVideoH265ProfileTierLevelFlags(..)
                          , StdVideoH265ProfileTierLevel(..)
                          , StdVideoH265DecPicBufMgr(..)
                          , StdVideoH265SubLayerHrdParameters(..)
                          , StdVideoH265HrdFlags(..)
                          , StdVideoH265HrdParameters(..)
                          , StdVideoH265VpsFlags(..)
                          , StdVideoH265VideoParameterSet(..)
                          , StdVideoH265ScalingLists(..)
                          , StdVideoH265ShortTermRefPicSetFlags(..)
                          , StdVideoH265ShortTermRefPicSet(..)
                          , StdVideoH265LongTermRefPicsSps(..)
                          , StdVideoH265SpsVuiFlags(..)
                          , StdVideoH265SequenceParameterSetVui(..)
                          , StdVideoH265PredictorPaletteEntries(..)
                          , StdVideoH265SpsFlags(..)
                          , StdVideoH265SequenceParameterSet(..)
                          , StdVideoH265PpsFlags(..)
                          , StdVideoH265PictureParameterSet(..)
                          , StdVideoH265ChromaFormatIdc( STD_VIDEO_H265_CHROMA_FORMAT_IDC_MONOCHROME
                                                       , STD_VIDEO_H265_CHROMA_FORMAT_IDC_420
                                                       , STD_VIDEO_H265_CHROMA_FORMAT_IDC_422
                                                       , STD_VIDEO_H265_CHROMA_FORMAT_IDC_444
                                                       , STD_VIDEO_H265_CHROMA_FORMAT_IDC_INVALID
                                                       , ..
                                                       )
                          , StdVideoH265ProfileIdc( STD_VIDEO_H265_PROFILE_IDC_MAIN
                                                  , STD_VIDEO_H265_PROFILE_IDC_MAIN_10
                                                  , STD_VIDEO_H265_PROFILE_IDC_MAIN_STILL_PICTURE
                                                  , STD_VIDEO_H265_PROFILE_IDC_FORMAT_RANGE_EXTENSIONS
                                                  , STD_VIDEO_H265_PROFILE_IDC_SCC_EXTENSIONS
                                                  , STD_VIDEO_H265_PROFILE_IDC_INVALID
                                                  , ..
                                                  )
                          , StdVideoH265LevelIdc( STD_VIDEO_H265_LEVEL_IDC_1_0
                                                , STD_VIDEO_H265_LEVEL_IDC_2_0
                                                , STD_VIDEO_H265_LEVEL_IDC_2_1
                                                , STD_VIDEO_H265_LEVEL_IDC_3_0
                                                , STD_VIDEO_H265_LEVEL_IDC_3_1
                                                , STD_VIDEO_H265_LEVEL_IDC_4_0
                                                , STD_VIDEO_H265_LEVEL_IDC_4_1
                                                , STD_VIDEO_H265_LEVEL_IDC_5_0
                                                , STD_VIDEO_H265_LEVEL_IDC_5_1
                                                , STD_VIDEO_H265_LEVEL_IDC_5_2
                                                , STD_VIDEO_H265_LEVEL_IDC_6_0
                                                , STD_VIDEO_H265_LEVEL_IDC_6_1
                                                , STD_VIDEO_H265_LEVEL_IDC_6_2
                                                , STD_VIDEO_H265_LEVEL_IDC_INVALID
                                                , ..
                                                )
                          , StdVideoH265SliceType( STD_VIDEO_H265_SLICE_TYPE_B
                                                 , STD_VIDEO_H265_SLICE_TYPE_P
                                                 , STD_VIDEO_H265_SLICE_TYPE_I
                                                 , STD_VIDEO_H265_SLICE_TYPE_INVALID
                                                 , ..
                                                 )
                          , StdVideoH265PictureType( STD_VIDEO_H265_PICTURE_TYPE_P
                                                   , STD_VIDEO_H265_PICTURE_TYPE_B
                                                   , STD_VIDEO_H265_PICTURE_TYPE_I
                                                   , STD_VIDEO_H265_PICTURE_TYPE_IDR
                                                   , STD_VIDEO_H265_PICTURE_TYPE_INVALID
                                                   , ..
                                                   )
                          , StdVideoH265AspectRatioIdc( STD_VIDEO_H265_ASPECT_RATIO_IDC_UNSPECIFIED
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_SQUARE
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_12_11
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_10_11
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_16_11
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_40_33
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_24_11
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_20_11
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_32_11
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_80_33
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_18_11
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_15_11
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_64_33
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_160_99
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_4_3
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_3_2
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_2_1
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_EXTENDED_SAR
                                                      , STD_VIDEO_H265_ASPECT_RATIO_IDC_INVALID
                                                      , ..
                                                      )
                          , STD_VIDEO_H265_CPB_CNT_LIST_SIZE
                          , pattern STD_VIDEO_H265_CPB_CNT_LIST_SIZE
                          , STD_VIDEO_H265_SUBLAYERS_LIST_SIZE
                          , pattern STD_VIDEO_H265_SUBLAYERS_LIST_SIZE
                          , STD_VIDEO_H265_SCALING_LIST_4X4_NUM_LISTS
                          , pattern STD_VIDEO_H265_SCALING_LIST_4X4_NUM_LISTS
                          , STD_VIDEO_H265_SCALING_LIST_4X4_NUM_ELEMENTS
                          , pattern STD_VIDEO_H265_SCALING_LIST_4X4_NUM_ELEMENTS
                          , STD_VIDEO_H265_SCALING_LIST_8X8_NUM_LISTS
                          , pattern STD_VIDEO_H265_SCALING_LIST_8X8_NUM_LISTS
                          , STD_VIDEO_H265_SCALING_LIST_8X8_NUM_ELEMENTS
                          , pattern STD_VIDEO_H265_SCALING_LIST_8X8_NUM_ELEMENTS
                          , STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS
                          , pattern STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS
                          , STD_VIDEO_H265_SCALING_LIST_16X16_NUM_ELEMENTS
                          , pattern STD_VIDEO_H265_SCALING_LIST_16X16_NUM_ELEMENTS
                          , STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS
                          , pattern STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS
                          , STD_VIDEO_H265_SCALING_LIST_32X32_NUM_ELEMENTS
                          , pattern STD_VIDEO_H265_SCALING_LIST_32X32_NUM_ELEMENTS
                          , STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE
                          , pattern STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE
                          , STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_COLS_LIST_SIZE
                          , pattern STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_COLS_LIST_SIZE
                          , STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_ROWS_LIST_SIZE
                          , pattern STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_ROWS_LIST_SIZE
                          , STD_VIDEO_H265_PREDICTOR_PALETTE_COMPONENTS_LIST_SIZE
                          , pattern STD_VIDEO_H265_PREDICTOR_PALETTE_COMPONENTS_LIST_SIZE
                          , STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE
                          , pattern STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE
                          , STD_VIDEO_H265_MAX_NUM_LIST_REF
                          , pattern STD_VIDEO_H265_MAX_NUM_LIST_REF
                          , STD_VIDEO_H265_MAX_CHROMA_PLANES
                          , pattern STD_VIDEO_H265_MAX_CHROMA_PLANES
                          , STD_VIDEO_H265_MAX_SHORT_TERM_REF_PIC_SETS
                          , pattern STD_VIDEO_H265_MAX_SHORT_TERM_REF_PIC_SETS
                          , STD_VIDEO_H265_MAX_DPB_SIZE
                          , pattern STD_VIDEO_H265_MAX_DPB_SIZE
                          , STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS
                          , pattern STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS
                          , STD_VIDEO_H265_MAX_LONG_TERM_PICS
                          , pattern STD_VIDEO_H265_MAX_LONG_TERM_PICS
                          , STD_VIDEO_H265_MAX_DELTA_POC
                          , pattern STD_VIDEO_H265_MAX_DELTA_POC
                          , STD_VIDEO_H265_NO_REFERENCE_PICTURE
                          , pattern STD_VIDEO_H265_NO_REFERENCE_PICTURE
                          ) where

import Vulkan.CStruct.Utils (FixedArray)
import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import Control.Monad (unless)
import Data.Bits ((.&.))
import Data.Bits ((.|.))
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Utils (fillBytes)
import Foreign.Marshal.Utils (maybePeek)
import GHC.Bits (shiftL)
import GHC.Bits (shiftR)
import GHC.Bits (testBit)
import GHC.IO (throwIO)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import GHC.Show (showsPrec)
import Data.Coerce (coerce)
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
-- No documentation found for TopLevel "StdVideoH265ProfileTierLevelFlags"
data StdVideoH265ProfileTierLevelFlags = StdVideoH265ProfileTierLevelFlags
  { -- No documentation found for Nested "StdVideoH265ProfileTierLevelFlags" "general_tier_flag"
    general_tier_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265ProfileTierLevelFlags" "general_progressive_source_flag"
    general_progressive_source_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265ProfileTierLevelFlags" "general_interlaced_source_flag"
    general_interlaced_source_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265ProfileTierLevelFlags" "general_non_packed_constraint_flag"
    general_non_packed_constraint_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265ProfileTierLevelFlags" "general_frame_only_constraint_flag"
    general_frame_only_constraint_flag :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265ProfileTierLevelFlags)
#endif
deriving instance Show StdVideoH265ProfileTierLevelFlags

instance ToCStruct StdVideoH265ProfileTierLevelFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265ProfileTierLevelFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (general_tier_flag)) .|.
                                           (flagBit 1 (general_progressive_source_flag)) .|.
                                           (flagBit 2 (general_interlaced_source_flag)) .|.
                                           (flagBit 3 (general_non_packed_constraint_flag)) .|.
                                           (flagBit 4 (general_frame_only_constraint_flag))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoH265ProfileTierLevelFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let general_tier_flag = testBit bits 0
    let general_progressive_source_flag = testBit bits 1
    let general_interlaced_source_flag = testBit bits 2
    let general_non_packed_constraint_flag = testBit bits 3
    let general_frame_only_constraint_flag = testBit bits 4
    pure $ StdVideoH265ProfileTierLevelFlags
             general_tier_flag
             general_progressive_source_flag
             general_interlaced_source_flag
             general_non_packed_constraint_flag
             general_frame_only_constraint_flag

instance Storable StdVideoH265ProfileTierLevelFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH265ProfileTierLevelFlags where
  zero = StdVideoH265ProfileTierLevelFlags
           False
           False
           False
           False
           False


-- No documentation found for TopLevel "StdVideoH265ProfileTierLevel"
data StdVideoH265ProfileTierLevel = StdVideoH265ProfileTierLevel
  { -- No documentation found for Nested "StdVideoH265ProfileTierLevel" "flags"
    flags :: StdVideoH265ProfileTierLevelFlags
  , -- No documentation found for Nested "StdVideoH265ProfileTierLevel" "general_profile_idc"
    general_profile_idc :: StdVideoH265ProfileIdc
  , -- No documentation found for Nested "StdVideoH265ProfileTierLevel" "general_level_idc"
    general_level_idc :: StdVideoH265LevelIdc
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265ProfileTierLevel)
#endif
deriving instance Show StdVideoH265ProfileTierLevel

instance ToCStruct StdVideoH265ProfileTierLevel where
  withCStruct x f = allocaBytes 12 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265ProfileTierLevel{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoH265ProfileTierLevelFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr StdVideoH265ProfileIdc)) (general_profile_idc)
    poke ((p `plusPtr` 8 :: Ptr StdVideoH265LevelIdc)) (general_level_idc)
    f
  cStructSize = 12
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoH265ProfileTierLevelFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr StdVideoH265ProfileIdc)) (zero)
    poke ((p `plusPtr` 8 :: Ptr StdVideoH265LevelIdc)) (zero)
    f

instance FromCStruct StdVideoH265ProfileTierLevel where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoH265ProfileTierLevelFlags ((p `plusPtr` 0 :: Ptr StdVideoH265ProfileTierLevelFlags))
    general_profile_idc <- peek @StdVideoH265ProfileIdc ((p `plusPtr` 4 :: Ptr StdVideoH265ProfileIdc))
    general_level_idc <- peek @StdVideoH265LevelIdc ((p `plusPtr` 8 :: Ptr StdVideoH265LevelIdc))
    pure $ StdVideoH265ProfileTierLevel
             flags general_profile_idc general_level_idc

instance Storable StdVideoH265ProfileTierLevel where
  sizeOf ~_ = 12
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH265ProfileTierLevel where
  zero = StdVideoH265ProfileTierLevel
           zero
           zero
           zero


-- No documentation found for TopLevel "StdVideoH265DecPicBufMgr"
data StdVideoH265DecPicBufMgr = StdVideoH265DecPicBufMgr
  { -- No documentation found for Nested "StdVideoH265DecPicBufMgr" "max_latency_increase_plus1"
    max_latency_increase_plus1 :: Vector Word32
  , -- No documentation found for Nested "StdVideoH265DecPicBufMgr" "max_dec_pic_buffering_minus1"
    max_dec_pic_buffering_minus1 :: ByteString
  , -- No documentation found for Nested "StdVideoH265DecPicBufMgr" "max_num_reorder_pics"
    max_num_reorder_pics :: ByteString
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265DecPicBufMgr)
#endif
deriving instance Show StdVideoH265DecPicBufMgr

instance ToCStruct StdVideoH265DecPicBufMgr where
  withCStruct x f = allocaBytes 44 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265DecPicBufMgr{..} f = do
    let pMax_latency_increase_plus1 = (p `plusPtr` 0 :: Ptr (FixedArray STD_VIDEO_H265_SUBLAYERS_LIST_SIZE Word32))
    fillBytes pMax_latency_increase_plus1 0 28
    unless ((Data.Vector.length $ (max_latency_increase_plus1)) <= STD_VIDEO_H265_SUBLAYERS_LIST_SIZE) $
      throwIO $ IOError Nothing InvalidArgument "" "max_latency_increase_plus1 is too long, a maximum of STD_VIDEO_H265_SUBLAYERS_LIST_SIZE elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pMax_latency_increase_plus1) `plusPtr` (4 * (i)) :: Ptr Word32) (e)) (max_latency_increase_plus1)
    pokeFixedLengthByteString ((p `plusPtr` 28 :: Ptr (FixedArray STD_VIDEO_H265_SUBLAYERS_LIST_SIZE Word8))) (max_dec_pic_buffering_minus1)
    pokeFixedLengthByteString ((p `plusPtr` 35 :: Ptr (FixedArray STD_VIDEO_H265_SUBLAYERS_LIST_SIZE Word8))) (max_num_reorder_pics)
    f
  cStructSize = 44
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    pokeFixedLengthByteString ((p `plusPtr` 28 :: Ptr (FixedArray STD_VIDEO_H265_SUBLAYERS_LIST_SIZE Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 35 :: Ptr (FixedArray STD_VIDEO_H265_SUBLAYERS_LIST_SIZE Word8))) (mempty)
    f

instance FromCStruct StdVideoH265DecPicBufMgr where
  peekCStruct p = do
    max_latency_increase_plus1 <- generateM (STD_VIDEO_H265_SUBLAYERS_LIST_SIZE) (\i -> peek @Word32 (((lowerArrayPtr @Word32 ((p `plusPtr` 0 :: Ptr (FixedArray STD_VIDEO_H265_SUBLAYERS_LIST_SIZE Word32)))) `advancePtrBytes` (4 * (i)) :: Ptr Word32)))
    max_dec_pic_buffering_minus1 <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 28 :: Ptr (FixedArray STD_VIDEO_H265_SUBLAYERS_LIST_SIZE Word8)))
    max_num_reorder_pics <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 35 :: Ptr (FixedArray STD_VIDEO_H265_SUBLAYERS_LIST_SIZE Word8)))
    pure $ StdVideoH265DecPicBufMgr
             max_latency_increase_plus1
             max_dec_pic_buffering_minus1
             max_num_reorder_pics

instance Storable StdVideoH265DecPicBufMgr where
  sizeOf ~_ = 44
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH265DecPicBufMgr where
  zero = StdVideoH265DecPicBufMgr
           mempty
           mempty
           mempty


-- No documentation found for TopLevel "StdVideoH265SubLayerHrdParameters"
data StdVideoH265SubLayerHrdParameters = StdVideoH265SubLayerHrdParameters
  { -- No documentation found for Nested "StdVideoH265SubLayerHrdParameters" "bit_rate_value_minus1"
    bit_rate_value_minus1 :: Vector Word32
  , -- No documentation found for Nested "StdVideoH265SubLayerHrdParameters" "cpb_size_value_minus1"
    cpb_size_value_minus1 :: Vector Word32
  , -- No documentation found for Nested "StdVideoH265SubLayerHrdParameters" "cpb_size_du_value_minus1"
    cpb_size_du_value_minus1 :: Vector Word32
  , -- No documentation found for Nested "StdVideoH265SubLayerHrdParameters" "bit_rate_du_value_minus1"
    bit_rate_du_value_minus1 :: Vector Word32
  , -- No documentation found for Nested "StdVideoH265SubLayerHrdParameters" "cbr_flag"
    cbr_flag :: Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265SubLayerHrdParameters)
#endif
deriving instance Show StdVideoH265SubLayerHrdParameters

instance ToCStruct StdVideoH265SubLayerHrdParameters where
  withCStruct x f = allocaBytes 516 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265SubLayerHrdParameters{..} f = do
    let pBit_rate_value_minus1 = (p `plusPtr` 0 :: Ptr (FixedArray STD_VIDEO_H265_CPB_CNT_LIST_SIZE Word32))
    fillBytes pBit_rate_value_minus1 0 128
    unless ((Data.Vector.length $ (bit_rate_value_minus1)) <= STD_VIDEO_H265_CPB_CNT_LIST_SIZE) $
      throwIO $ IOError Nothing InvalidArgument "" "bit_rate_value_minus1 is too long, a maximum of STD_VIDEO_H265_CPB_CNT_LIST_SIZE elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pBit_rate_value_minus1) `plusPtr` (4 * (i)) :: Ptr Word32) (e)) (bit_rate_value_minus1)
    let pCpb_size_value_minus1 = (p `plusPtr` 128 :: Ptr (FixedArray STD_VIDEO_H265_CPB_CNT_LIST_SIZE Word32))
    fillBytes pCpb_size_value_minus1 0 128
    unless ((Data.Vector.length $ (cpb_size_value_minus1)) <= STD_VIDEO_H265_CPB_CNT_LIST_SIZE) $
      throwIO $ IOError Nothing InvalidArgument "" "cpb_size_value_minus1 is too long, a maximum of STD_VIDEO_H265_CPB_CNT_LIST_SIZE elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pCpb_size_value_minus1) `plusPtr` (4 * (i)) :: Ptr Word32) (e)) (cpb_size_value_minus1)
    let pCpb_size_du_value_minus1 = (p `plusPtr` 256 :: Ptr (FixedArray STD_VIDEO_H265_CPB_CNT_LIST_SIZE Word32))
    fillBytes pCpb_size_du_value_minus1 0 128
    unless ((Data.Vector.length $ (cpb_size_du_value_minus1)) <= STD_VIDEO_H265_CPB_CNT_LIST_SIZE) $
      throwIO $ IOError Nothing InvalidArgument "" "cpb_size_du_value_minus1 is too long, a maximum of STD_VIDEO_H265_CPB_CNT_LIST_SIZE elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pCpb_size_du_value_minus1) `plusPtr` (4 * (i)) :: Ptr Word32) (e)) (cpb_size_du_value_minus1)
    let pBit_rate_du_value_minus1 = (p `plusPtr` 384 :: Ptr (FixedArray STD_VIDEO_H265_CPB_CNT_LIST_SIZE Word32))
    fillBytes pBit_rate_du_value_minus1 0 128
    unless ((Data.Vector.length $ (bit_rate_du_value_minus1)) <= STD_VIDEO_H265_CPB_CNT_LIST_SIZE) $
      throwIO $ IOError Nothing InvalidArgument "" "bit_rate_du_value_minus1 is too long, a maximum of STD_VIDEO_H265_CPB_CNT_LIST_SIZE elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pBit_rate_du_value_minus1) `plusPtr` (4 * (i)) :: Ptr Word32) (e)) (bit_rate_du_value_minus1)
    poke ((p `plusPtr` 512 :: Ptr Word32)) (cbr_flag)
    f
  cStructSize = 516
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 512 :: Ptr Word32)) (zero)
    f

instance FromCStruct StdVideoH265SubLayerHrdParameters where
  peekCStruct p = do
    bit_rate_value_minus1 <- generateM (STD_VIDEO_H265_CPB_CNT_LIST_SIZE) (\i -> peek @Word32 (((lowerArrayPtr @Word32 ((p `plusPtr` 0 :: Ptr (FixedArray STD_VIDEO_H265_CPB_CNT_LIST_SIZE Word32)))) `advancePtrBytes` (4 * (i)) :: Ptr Word32)))
    cpb_size_value_minus1 <- generateM (STD_VIDEO_H265_CPB_CNT_LIST_SIZE) (\i -> peek @Word32 (((lowerArrayPtr @Word32 ((p `plusPtr` 128 :: Ptr (FixedArray STD_VIDEO_H265_CPB_CNT_LIST_SIZE Word32)))) `advancePtrBytes` (4 * (i)) :: Ptr Word32)))
    cpb_size_du_value_minus1 <- generateM (STD_VIDEO_H265_CPB_CNT_LIST_SIZE) (\i -> peek @Word32 (((lowerArrayPtr @Word32 ((p `plusPtr` 256 :: Ptr (FixedArray STD_VIDEO_H265_CPB_CNT_LIST_SIZE Word32)))) `advancePtrBytes` (4 * (i)) :: Ptr Word32)))
    bit_rate_du_value_minus1 <- generateM (STD_VIDEO_H265_CPB_CNT_LIST_SIZE) (\i -> peek @Word32 (((lowerArrayPtr @Word32 ((p `plusPtr` 384 :: Ptr (FixedArray STD_VIDEO_H265_CPB_CNT_LIST_SIZE Word32)))) `advancePtrBytes` (4 * (i)) :: Ptr Word32)))
    cbr_flag <- peek @Word32 ((p `plusPtr` 512 :: Ptr Word32))
    pure $ StdVideoH265SubLayerHrdParameters
             bit_rate_value_minus1
             cpb_size_value_minus1
             cpb_size_du_value_minus1
             bit_rate_du_value_minus1
             cbr_flag

instance Storable StdVideoH265SubLayerHrdParameters where
  sizeOf ~_ = 516
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH265SubLayerHrdParameters where
  zero = StdVideoH265SubLayerHrdParameters
           mempty
           mempty
           mempty
           mempty
           zero


-- No documentation found for TopLevel "StdVideoH265HrdFlags"
data StdVideoH265HrdFlags = StdVideoH265HrdFlags
  { -- No documentation found for Nested "StdVideoH265HrdFlags" "nal_hrd_parameters_present_flag"
    nal_hrd_parameters_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265HrdFlags" "vcl_hrd_parameters_present_flag"
    vcl_hrd_parameters_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265HrdFlags" "sub_pic_hrd_params_present_flag"
    sub_pic_hrd_params_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265HrdFlags" "sub_pic_cpb_params_in_pic_timing_sei_flag"
    sub_pic_cpb_params_in_pic_timing_sei_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265HrdFlags" "fixed_pic_rate_general_flag"
    fixed_pic_rate_general_flag :: Word32
  , -- No documentation found for Nested "StdVideoH265HrdFlags" "fixed_pic_rate_within_cvs_flag"
    fixed_pic_rate_within_cvs_flag :: Word32
  , -- No documentation found for Nested "StdVideoH265HrdFlags" "low_delay_hrd_flag"
    low_delay_hrd_flag :: Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265HrdFlags)
#endif
deriving instance Show StdVideoH265HrdFlags

instance ToCStruct StdVideoH265HrdFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265HrdFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (nal_hrd_parameters_present_flag)) .|.
                                           (flagBit 1 (vcl_hrd_parameters_present_flag)) .|.
                                           (flagBit 2 (sub_pic_hrd_params_present_flag)) .|.
                                           (flagBit 3 (sub_pic_cpb_params_in_pic_timing_sei_flag)) .|.
                                           ((coerce @_ @Word32 (fixed_pic_rate_general_flag)) `shiftL` 4) .|.
                                           ((coerce @_ @Word32 (fixed_pic_rate_within_cvs_flag)) `shiftL` 12) .|.
                                           ((coerce @_ @Word32 (low_delay_hrd_flag)) `shiftL` 20)))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoH265HrdFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let nal_hrd_parameters_present_flag = testBit bits 0
    let vcl_hrd_parameters_present_flag = testBit bits 1
    let sub_pic_hrd_params_present_flag = testBit bits 2
    let sub_pic_cpb_params_in_pic_timing_sei_flag = testBit bits 3
    let fixed_pic_rate_general_flag = (bits `shiftR` 4) .&. coerce @Word32 0xff
    let fixed_pic_rate_within_cvs_flag = (bits `shiftR` 12) .&. coerce @Word32 0xff
    let low_delay_hrd_flag = (bits `shiftR` 20) .&. coerce @Word32 0xff
    pure $ StdVideoH265HrdFlags
             nal_hrd_parameters_present_flag
             vcl_hrd_parameters_present_flag
             sub_pic_hrd_params_present_flag
             sub_pic_cpb_params_in_pic_timing_sei_flag
             fixed_pic_rate_general_flag
             fixed_pic_rate_within_cvs_flag
             low_delay_hrd_flag

instance Storable StdVideoH265HrdFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH265HrdFlags where
  zero = StdVideoH265HrdFlags
           False
           False
           False
           False
           zero
           zero
           zero


-- No documentation found for TopLevel "StdVideoH265HrdParameters"
data StdVideoH265HrdParameters = StdVideoH265HrdParameters
  { -- No documentation found for Nested "StdVideoH265HrdParameters" "flags"
    flags :: StdVideoH265HrdFlags
  , -- No documentation found for Nested "StdVideoH265HrdParameters" "tick_divisor_minus2"
    tick_divisor_minus2 :: Word8
  , -- No documentation found for Nested "StdVideoH265HrdParameters" "du_cpb_removal_delay_increment_length_minus1"
    du_cpb_removal_delay_increment_length_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH265HrdParameters" "dpb_output_delay_du_length_minus1"
    dpb_output_delay_du_length_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH265HrdParameters" "bit_rate_scale"
    bit_rate_scale :: Word8
  , -- No documentation found for Nested "StdVideoH265HrdParameters" "cpb_size_scale"
    cpb_size_scale :: Word8
  , -- No documentation found for Nested "StdVideoH265HrdParameters" "cpb_size_du_scale"
    cpb_size_du_scale :: Word8
  , -- No documentation found for Nested "StdVideoH265HrdParameters" "initial_cpb_removal_delay_length_minus1"
    initial_cpb_removal_delay_length_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH265HrdParameters" "au_cpb_removal_delay_length_minus1"
    au_cpb_removal_delay_length_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH265HrdParameters" "dpb_output_delay_length_minus1"
    dpb_output_delay_length_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH265HrdParameters" "cpb_cnt_minus1"
    cpb_cnt_minus1 :: ByteString
  , -- No documentation found for Nested "StdVideoH265HrdParameters" "elemental_duration_in_tc_minus1"
    elemental_duration_in_tc_minus1 :: Vector Word16
  , -- No documentation found for Nested "StdVideoH265HrdParameters" "pSubLayerHrdParametersNal"
    subLayerHrdParametersNal :: Ptr StdVideoH265SubLayerHrdParameters
  , -- No documentation found for Nested "StdVideoH265HrdParameters" "pSubLayerHrdParametersVcl"
    subLayerHrdParametersVcl :: Ptr StdVideoH265SubLayerHrdParameters
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265HrdParameters)
#endif
deriving instance Show StdVideoH265HrdParameters

instance ToCStruct StdVideoH265HrdParameters where
  withCStruct x f = allocaBytes 56 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265HrdParameters{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoH265HrdFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (tick_divisor_minus2)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (du_cpb_removal_delay_increment_length_minus1)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (dpb_output_delay_du_length_minus1)
    poke ((p `plusPtr` 7 :: Ptr Word8)) (bit_rate_scale)
    poke ((p `plusPtr` 8 :: Ptr Word8)) (cpb_size_scale)
    poke ((p `plusPtr` 9 :: Ptr Word8)) (cpb_size_du_scale)
    poke ((p `plusPtr` 10 :: Ptr Word8)) (initial_cpb_removal_delay_length_minus1)
    poke ((p `plusPtr` 11 :: Ptr Word8)) (au_cpb_removal_delay_length_minus1)
    poke ((p `plusPtr` 12 :: Ptr Word8)) (dpb_output_delay_length_minus1)
    pokeFixedLengthByteString ((p `plusPtr` 13 :: Ptr (FixedArray STD_VIDEO_H265_SUBLAYERS_LIST_SIZE Word8))) (cpb_cnt_minus1)
    let pElemental_duration_in_tc_minus1 = (p `plusPtr` 20 :: Ptr (FixedArray STD_VIDEO_H265_SUBLAYERS_LIST_SIZE Word16))
    fillBytes pElemental_duration_in_tc_minus1 0 14
    unless ((Data.Vector.length $ (elemental_duration_in_tc_minus1)) <= STD_VIDEO_H265_SUBLAYERS_LIST_SIZE) $
      throwIO $ IOError Nothing InvalidArgument "" "elemental_duration_in_tc_minus1 is too long, a maximum of STD_VIDEO_H265_SUBLAYERS_LIST_SIZE elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pElemental_duration_in_tc_minus1) `plusPtr` (2 * (i)) :: Ptr Word16) (e)) (elemental_duration_in_tc_minus1)
    poke ((p `plusPtr` 34 :: Ptr Word16)) (0)
    poke ((p `plusPtr` 36 :: Ptr Word16)) (0)
    poke ((p `plusPtr` 38 :: Ptr Word16)) (0)
    poke ((p `plusPtr` 40 :: Ptr (Ptr StdVideoH265SubLayerHrdParameters))) (subLayerHrdParametersNal)
    poke ((p `plusPtr` 48 :: Ptr (Ptr StdVideoH265SubLayerHrdParameters))) (subLayerHrdParametersVcl)
    f
  cStructSize = 56
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoH265HrdFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 7 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 9 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 10 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 11 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Word8)) (zero)
    pokeFixedLengthByteString ((p `plusPtr` 13 :: Ptr (FixedArray STD_VIDEO_H265_SUBLAYERS_LIST_SIZE Word8))) (mempty)
    poke ((p `plusPtr` 34 :: Ptr Word16)) (0)
    poke ((p `plusPtr` 36 :: Ptr Word16)) (0)
    poke ((p `plusPtr` 38 :: Ptr Word16)) (0)
    f

instance FromCStruct StdVideoH265HrdParameters where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoH265HrdFlags ((p `plusPtr` 0 :: Ptr StdVideoH265HrdFlags))
    tick_divisor_minus2 <- peek @Word8 ((p `plusPtr` 4 :: Ptr Word8))
    du_cpb_removal_delay_increment_length_minus1 <- peek @Word8 ((p `plusPtr` 5 :: Ptr Word8))
    dpb_output_delay_du_length_minus1 <- peek @Word8 ((p `plusPtr` 6 :: Ptr Word8))
    bit_rate_scale <- peek @Word8 ((p `plusPtr` 7 :: Ptr Word8))
    cpb_size_scale <- peek @Word8 ((p `plusPtr` 8 :: Ptr Word8))
    cpb_size_du_scale <- peek @Word8 ((p `plusPtr` 9 :: Ptr Word8))
    initial_cpb_removal_delay_length_minus1 <- peek @Word8 ((p `plusPtr` 10 :: Ptr Word8))
    au_cpb_removal_delay_length_minus1 <- peek @Word8 ((p `plusPtr` 11 :: Ptr Word8))
    dpb_output_delay_length_minus1 <- peek @Word8 ((p `plusPtr` 12 :: Ptr Word8))
    cpb_cnt_minus1 <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 13 :: Ptr (FixedArray STD_VIDEO_H265_SUBLAYERS_LIST_SIZE Word8)))
    elemental_duration_in_tc_minus1 <- generateM (STD_VIDEO_H265_SUBLAYERS_LIST_SIZE) (\i -> peek @Word16 (((lowerArrayPtr @Word16 ((p `plusPtr` 20 :: Ptr (FixedArray STD_VIDEO_H265_SUBLAYERS_LIST_SIZE Word16)))) `advancePtrBytes` (2 * (i)) :: Ptr Word16)))
    pSubLayerHrdParametersNal <- peek @(Ptr StdVideoH265SubLayerHrdParameters) ((p `plusPtr` 40 :: Ptr (Ptr StdVideoH265SubLayerHrdParameters)))
    pSubLayerHrdParametersVcl <- peek @(Ptr StdVideoH265SubLayerHrdParameters) ((p `plusPtr` 48 :: Ptr (Ptr StdVideoH265SubLayerHrdParameters)))
    pure $ StdVideoH265HrdParameters
             flags
             tick_divisor_minus2
             du_cpb_removal_delay_increment_length_minus1
             dpb_output_delay_du_length_minus1
             bit_rate_scale
             cpb_size_scale
             cpb_size_du_scale
             initial_cpb_removal_delay_length_minus1
             au_cpb_removal_delay_length_minus1
             dpb_output_delay_length_minus1
             cpb_cnt_minus1
             elemental_duration_in_tc_minus1
             pSubLayerHrdParametersNal
             pSubLayerHrdParametersVcl

instance Storable StdVideoH265HrdParameters where
  sizeOf ~_ = 56
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH265HrdParameters where
  zero = StdVideoH265HrdParameters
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
           zero
           zero


-- No documentation found for TopLevel "StdVideoH265VpsFlags"
data StdVideoH265VpsFlags = StdVideoH265VpsFlags
  { -- No documentation found for Nested "StdVideoH265VpsFlags" "vps_temporal_id_nesting_flag"
    vps_temporal_id_nesting_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265VpsFlags" "vps_sub_layer_ordering_info_present_flag"
    vps_sub_layer_ordering_info_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265VpsFlags" "vps_timing_info_present_flag"
    vps_timing_info_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265VpsFlags" "vps_poc_proportional_to_timing_flag"
    vps_poc_proportional_to_timing_flag :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265VpsFlags)
#endif
deriving instance Show StdVideoH265VpsFlags

instance ToCStruct StdVideoH265VpsFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265VpsFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (vps_temporal_id_nesting_flag)) .|.
                                           (flagBit 1 (vps_sub_layer_ordering_info_present_flag)) .|.
                                           (flagBit 2 (vps_timing_info_present_flag)) .|.
                                           (flagBit 3 (vps_poc_proportional_to_timing_flag))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoH265VpsFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let vps_temporal_id_nesting_flag = testBit bits 0
    let vps_sub_layer_ordering_info_present_flag = testBit bits 1
    let vps_timing_info_present_flag = testBit bits 2
    let vps_poc_proportional_to_timing_flag = testBit bits 3
    pure $ StdVideoH265VpsFlags
             vps_temporal_id_nesting_flag
             vps_sub_layer_ordering_info_present_flag
             vps_timing_info_present_flag
             vps_poc_proportional_to_timing_flag

instance Storable StdVideoH265VpsFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH265VpsFlags where
  zero = StdVideoH265VpsFlags
           False
           False
           False
           False


-- No documentation found for TopLevel "StdVideoH265VideoParameterSet"
data StdVideoH265VideoParameterSet = StdVideoH265VideoParameterSet
  { -- No documentation found for Nested "StdVideoH265VideoParameterSet" "flags"
    flags :: StdVideoH265VpsFlags
  , -- No documentation found for Nested "StdVideoH265VideoParameterSet" "vps_video_parameter_set_id"
    vps_video_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoH265VideoParameterSet" "vps_max_sub_layers_minus1"
    vps_max_sub_layers_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH265VideoParameterSet" "vps_num_units_in_tick"
    vps_num_units_in_tick :: Word32
  , -- No documentation found for Nested "StdVideoH265VideoParameterSet" "vps_time_scale"
    vps_time_scale :: Word32
  , -- No documentation found for Nested "StdVideoH265VideoParameterSet" "vps_num_ticks_poc_diff_one_minus1"
    vps_num_ticks_poc_diff_one_minus1 :: Word32
  , -- No documentation found for Nested "StdVideoH265VideoParameterSet" "pDecPicBufMgr"
    decPicBufMgr :: Maybe StdVideoH265DecPicBufMgr
  , -- No documentation found for Nested "StdVideoH265VideoParameterSet" "pHrdParameters"
    hrdParameters :: Maybe StdVideoH265HrdParameters
  , -- No documentation found for Nested "StdVideoH265VideoParameterSet" "pProfileTierLevel"
    profileTierLevel :: Maybe StdVideoH265ProfileTierLevel
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265VideoParameterSet)
#endif
deriving instance Show StdVideoH265VideoParameterSet

instance ToCStruct StdVideoH265VideoParameterSet where
  withCStruct x f = allocaBytes 48 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265VideoParameterSet{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoH265VpsFlags)) (flags)
    lift $ poke ((p `plusPtr` 4 :: Ptr Word8)) (vps_video_parameter_set_id)
    lift $ poke ((p `plusPtr` 5 :: Ptr Word8)) (vps_max_sub_layers_minus1)
    lift $ poke ((p `plusPtr` 6 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 7 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 8 :: Ptr Word32)) (vps_num_units_in_tick)
    lift $ poke ((p `plusPtr` 12 :: Ptr Word32)) (vps_time_scale)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word32)) (vps_num_ticks_poc_diff_one_minus1)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word32)) (0)
    pDecPicBufMgr'' <- case (decPicBufMgr) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoH265DecPicBufMgr))) pDecPicBufMgr''
    pHrdParameters'' <- case (hrdParameters) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr StdVideoH265HrdParameters))) pHrdParameters''
    pProfileTierLevel'' <- case (profileTierLevel) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 40 :: Ptr (Ptr StdVideoH265ProfileTierLevel))) pProfileTierLevel''
    lift $ f
  cStructSize = 48
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoH265VpsFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 7 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 8 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (0)
    f

instance FromCStruct StdVideoH265VideoParameterSet where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoH265VpsFlags ((p `plusPtr` 0 :: Ptr StdVideoH265VpsFlags))
    vps_video_parameter_set_id <- peek @Word8 ((p `plusPtr` 4 :: Ptr Word8))
    vps_max_sub_layers_minus1 <- peek @Word8 ((p `plusPtr` 5 :: Ptr Word8))
    vps_num_units_in_tick <- peek @Word32 ((p `plusPtr` 8 :: Ptr Word32))
    vps_time_scale <- peek @Word32 ((p `plusPtr` 12 :: Ptr Word32))
    vps_num_ticks_poc_diff_one_minus1 <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    pDecPicBufMgr <- peek @(Ptr StdVideoH265DecPicBufMgr) ((p `plusPtr` 24 :: Ptr (Ptr StdVideoH265DecPicBufMgr)))
    pDecPicBufMgr' <- maybePeek (\j -> peekCStruct @StdVideoH265DecPicBufMgr (j)) pDecPicBufMgr
    pHrdParameters <- peek @(Ptr StdVideoH265HrdParameters) ((p `plusPtr` 32 :: Ptr (Ptr StdVideoH265HrdParameters)))
    pHrdParameters' <- maybePeek (\j -> peekCStruct @StdVideoH265HrdParameters (j)) pHrdParameters
    pProfileTierLevel <- peek @(Ptr StdVideoH265ProfileTierLevel) ((p `plusPtr` 40 :: Ptr (Ptr StdVideoH265ProfileTierLevel)))
    pProfileTierLevel' <- maybePeek (\j -> peekCStruct @StdVideoH265ProfileTierLevel (j)) pProfileTierLevel
    pure $ StdVideoH265VideoParameterSet
             flags
             vps_video_parameter_set_id
             vps_max_sub_layers_minus1
             vps_num_units_in_tick
             vps_time_scale
             vps_num_ticks_poc_diff_one_minus1
             pDecPicBufMgr'
             pHrdParameters'
             pProfileTierLevel'

instance Zero StdVideoH265VideoParameterSet where
  zero = StdVideoH265VideoParameterSet
           zero
           zero
           zero
           zero
           zero
           zero
           Nothing
           Nothing
           Nothing


-- No documentation found for TopLevel "StdVideoH265ScalingLists"
data StdVideoH265ScalingLists = StdVideoH265ScalingLists
  { -- No documentation found for Nested "StdVideoH265ScalingLists" "ScalingList4x4"
    scalingList4x4 :: Vector ByteString
  , -- No documentation found for Nested "StdVideoH265ScalingLists" "ScalingList8x8"
    scalingList8x8 :: Vector ByteString
  , -- No documentation found for Nested "StdVideoH265ScalingLists" "ScalingList16x16"
    scalingList16x16 :: Vector ByteString
  , -- No documentation found for Nested "StdVideoH265ScalingLists" "ScalingList32x32"
    scalingList32x32 :: Vector ByteString
  , -- No documentation found for Nested "StdVideoH265ScalingLists" "ScalingListDCCoef16x16"
    scalingListDCCoef16x16 :: ByteString
  , -- No documentation found for Nested "StdVideoH265ScalingLists" "ScalingListDCCoef32x32"
    scalingListDCCoef32x32 :: ByteString
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265ScalingLists)
#endif
deriving instance Show StdVideoH265ScalingLists

instance ToCStruct StdVideoH265ScalingLists where
  withCStruct x f = allocaBytes 1000 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265ScalingLists{..} f = do
    let pScalingList4x4 = (p `plusPtr` 0 :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_4X4_NUM_LISTS (FixedArray STD_VIDEO_H265_SCALING_LIST_4X4_NUM_ELEMENTS Word8)))
    fillBytes pScalingList4x4 0 96
    unless ((Data.Vector.length $ (scalingList4x4)) <= STD_VIDEO_H265_SCALING_LIST_4X4_NUM_LISTS) $
      throwIO $ IOError Nothing InvalidArgument "" "ScalingList4x4 is too long, a maximum of STD_VIDEO_H265_SCALING_LIST_4X4_NUM_LISTS elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> pokeFixedLengthByteString ((lowerArrayPtr pScalingList4x4) `plusPtr` (16 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_4X4_NUM_ELEMENTS Word8)) (e)) (scalingList4x4)
    let pScalingList8x8 = (p `plusPtr` 96 :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_8X8_NUM_LISTS (FixedArray STD_VIDEO_H265_SCALING_LIST_8X8_NUM_ELEMENTS Word8)))
    fillBytes pScalingList8x8 0 384
    unless ((Data.Vector.length $ (scalingList8x8)) <= STD_VIDEO_H265_SCALING_LIST_8X8_NUM_LISTS) $
      throwIO $ IOError Nothing InvalidArgument "" "ScalingList8x8 is too long, a maximum of STD_VIDEO_H265_SCALING_LIST_8X8_NUM_LISTS elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> pokeFixedLengthByteString ((lowerArrayPtr pScalingList8x8) `plusPtr` (64 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_8X8_NUM_ELEMENTS Word8)) (e)) (scalingList8x8)
    let pScalingList16x16 = (p `plusPtr` 480 :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS (FixedArray STD_VIDEO_H265_SCALING_LIST_16X16_NUM_ELEMENTS Word8)))
    fillBytes pScalingList16x16 0 384
    unless ((Data.Vector.length $ (scalingList16x16)) <= STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS) $
      throwIO $ IOError Nothing InvalidArgument "" "ScalingList16x16 is too long, a maximum of STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> pokeFixedLengthByteString ((lowerArrayPtr pScalingList16x16) `plusPtr` (64 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_16X16_NUM_ELEMENTS Word8)) (e)) (scalingList16x16)
    let pScalingList32x32 = (p `plusPtr` 864 :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS (FixedArray STD_VIDEO_H265_SCALING_LIST_32X32_NUM_ELEMENTS Word8)))
    fillBytes pScalingList32x32 0 128
    unless ((Data.Vector.length $ (scalingList32x32)) <= STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS) $
      throwIO $ IOError Nothing InvalidArgument "" "ScalingList32x32 is too long, a maximum of STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> pokeFixedLengthByteString ((lowerArrayPtr pScalingList32x32) `plusPtr` (64 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_32X32_NUM_ELEMENTS Word8)) (e)) (scalingList32x32)
    pokeFixedLengthByteString ((p `plusPtr` 992 :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS Word8))) (scalingListDCCoef16x16)
    pokeFixedLengthByteString ((p `plusPtr` 998 :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS Word8))) (scalingListDCCoef32x32)
    f
  cStructSize = 1000
  cStructAlignment = 1
  pokeZeroCStruct p f = do
    pokeFixedLengthByteString ((p `plusPtr` 992 :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 998 :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS Word8))) (mempty)
    f

instance FromCStruct StdVideoH265ScalingLists where
  peekCStruct p = do
    scalingList4x4 <- generateM (STD_VIDEO_H265_SCALING_LIST_4X4_NUM_LISTS) (\i -> peekByteStringFromSizedVectorPtr (((lowerArrayPtr @(FixedArray STD_VIDEO_H265_SCALING_LIST_4X4_NUM_ELEMENTS Word8) ((p `plusPtr` 0 :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_4X4_NUM_LISTS (FixedArray STD_VIDEO_H265_SCALING_LIST_4X4_NUM_ELEMENTS Word8))))) `advancePtrBytes` (16 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_4X4_NUM_ELEMENTS Word8))))
    scalingList8x8 <- generateM (STD_VIDEO_H265_SCALING_LIST_8X8_NUM_LISTS) (\i -> peekByteStringFromSizedVectorPtr (((lowerArrayPtr @(FixedArray STD_VIDEO_H265_SCALING_LIST_8X8_NUM_ELEMENTS Word8) ((p `plusPtr` 96 :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_8X8_NUM_LISTS (FixedArray STD_VIDEO_H265_SCALING_LIST_8X8_NUM_ELEMENTS Word8))))) `advancePtrBytes` (64 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_8X8_NUM_ELEMENTS Word8))))
    scalingList16x16 <- generateM (STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS) (\i -> peekByteStringFromSizedVectorPtr (((lowerArrayPtr @(FixedArray STD_VIDEO_H265_SCALING_LIST_16X16_NUM_ELEMENTS Word8) ((p `plusPtr` 480 :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS (FixedArray STD_VIDEO_H265_SCALING_LIST_16X16_NUM_ELEMENTS Word8))))) `advancePtrBytes` (64 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_16X16_NUM_ELEMENTS Word8))))
    scalingList32x32 <- generateM (STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS) (\i -> peekByteStringFromSizedVectorPtr (((lowerArrayPtr @(FixedArray STD_VIDEO_H265_SCALING_LIST_32X32_NUM_ELEMENTS Word8) ((p `plusPtr` 864 :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS (FixedArray STD_VIDEO_H265_SCALING_LIST_32X32_NUM_ELEMENTS Word8))))) `advancePtrBytes` (64 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_32X32_NUM_ELEMENTS Word8))))
    scalingListDCCoef16x16 <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 992 :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS Word8)))
    scalingListDCCoef32x32 <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 998 :: Ptr (FixedArray STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS Word8)))
    pure $ StdVideoH265ScalingLists
             scalingList4x4
             scalingList8x8
             scalingList16x16
             scalingList32x32
             scalingListDCCoef16x16
             scalingListDCCoef32x32

instance Storable StdVideoH265ScalingLists where
  sizeOf ~_ = 1000
  alignment ~_ = 1
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH265ScalingLists where
  zero = StdVideoH265ScalingLists
           mempty
           mempty
           mempty
           mempty
           mempty
           mempty


-- No documentation found for TopLevel "StdVideoH265ShortTermRefPicSetFlags"
data StdVideoH265ShortTermRefPicSetFlags = StdVideoH265ShortTermRefPicSetFlags
  { -- No documentation found for Nested "StdVideoH265ShortTermRefPicSetFlags" "inter_ref_pic_set_prediction_flag"
    inter_ref_pic_set_prediction_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265ShortTermRefPicSetFlags" "delta_rps_sign"
    delta_rps_sign :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265ShortTermRefPicSetFlags)
#endif
deriving instance Show StdVideoH265ShortTermRefPicSetFlags

instance ToCStruct StdVideoH265ShortTermRefPicSetFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265ShortTermRefPicSetFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (inter_ref_pic_set_prediction_flag)) .|.
                                           (flagBit 1 (delta_rps_sign))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoH265ShortTermRefPicSetFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let inter_ref_pic_set_prediction_flag = testBit bits 0
    let delta_rps_sign = testBit bits 1
    pure $ StdVideoH265ShortTermRefPicSetFlags
             inter_ref_pic_set_prediction_flag delta_rps_sign

instance Storable StdVideoH265ShortTermRefPicSetFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH265ShortTermRefPicSetFlags where
  zero = StdVideoH265ShortTermRefPicSetFlags
           False
           False


-- No documentation found for TopLevel "StdVideoH265ShortTermRefPicSet"
data StdVideoH265ShortTermRefPicSet = StdVideoH265ShortTermRefPicSet
  { -- No documentation found for Nested "StdVideoH265ShortTermRefPicSet" "flags"
    flags :: StdVideoH265ShortTermRefPicSetFlags
  , -- No documentation found for Nested "StdVideoH265ShortTermRefPicSet" "delta_idx_minus1"
    delta_idx_minus1 :: Word32
  , -- No documentation found for Nested "StdVideoH265ShortTermRefPicSet" "use_delta_flag"
    use_delta_flag :: Word16
  , -- No documentation found for Nested "StdVideoH265ShortTermRefPicSet" "abs_delta_rps_minus1"
    abs_delta_rps_minus1 :: Word16
  , -- No documentation found for Nested "StdVideoH265ShortTermRefPicSet" "used_by_curr_pic_flag"
    used_by_curr_pic_flag :: Word16
  , -- No documentation found for Nested "StdVideoH265ShortTermRefPicSet" "used_by_curr_pic_s0_flag"
    used_by_curr_pic_s0_flag :: Word16
  , -- No documentation found for Nested "StdVideoH265ShortTermRefPicSet" "used_by_curr_pic_s1_flag"
    used_by_curr_pic_s1_flag :: Word16
  , -- No documentation found for Nested "StdVideoH265ShortTermRefPicSet" "num_negative_pics"
    num_negative_pics :: Word8
  , -- No documentation found for Nested "StdVideoH265ShortTermRefPicSet" "num_positive_pics"
    num_positive_pics :: Word8
  , -- No documentation found for Nested "StdVideoH265ShortTermRefPicSet" "delta_poc_s0_minus1"
    delta_poc_s0_minus1 :: Vector Word16
  , -- No documentation found for Nested "StdVideoH265ShortTermRefPicSet" "delta_poc_s1_minus1"
    delta_poc_s1_minus1 :: Vector Word16
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265ShortTermRefPicSet)
#endif
deriving instance Show StdVideoH265ShortTermRefPicSet

instance ToCStruct StdVideoH265ShortTermRefPicSet where
  withCStruct x f = allocaBytes 88 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265ShortTermRefPicSet{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoH265ShortTermRefPicSetFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr Word32)) (delta_idx_minus1)
    poke ((p `plusPtr` 8 :: Ptr Word16)) (use_delta_flag)
    poke ((p `plusPtr` 10 :: Ptr Word16)) (abs_delta_rps_minus1)
    poke ((p `plusPtr` 12 :: Ptr Word16)) (used_by_curr_pic_flag)
    poke ((p `plusPtr` 14 :: Ptr Word16)) (used_by_curr_pic_s0_flag)
    poke ((p `plusPtr` 16 :: Ptr Word16)) (used_by_curr_pic_s1_flag)
    poke ((p `plusPtr` 18 :: Ptr Word16)) (0)
    poke ((p `plusPtr` 20 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 21 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 22 :: Ptr Word8)) (num_negative_pics)
    poke ((p `plusPtr` 23 :: Ptr Word8)) (num_positive_pics)
    let pDelta_poc_s0_minus1 = (p `plusPtr` 24 :: Ptr (FixedArray STD_VIDEO_H265_MAX_DPB_SIZE Word16))
    fillBytes pDelta_poc_s0_minus1 0 32
    unless ((Data.Vector.length $ (delta_poc_s0_minus1)) <= STD_VIDEO_H265_MAX_DPB_SIZE) $
      throwIO $ IOError Nothing InvalidArgument "" "delta_poc_s0_minus1 is too long, a maximum of STD_VIDEO_H265_MAX_DPB_SIZE elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pDelta_poc_s0_minus1) `plusPtr` (2 * (i)) :: Ptr Word16) (e)) (delta_poc_s0_minus1)
    let pDelta_poc_s1_minus1 = (p `plusPtr` 56 :: Ptr (FixedArray STD_VIDEO_H265_MAX_DPB_SIZE Word16))
    fillBytes pDelta_poc_s1_minus1 0 32
    unless ((Data.Vector.length $ (delta_poc_s1_minus1)) <= STD_VIDEO_H265_MAX_DPB_SIZE) $
      throwIO $ IOError Nothing InvalidArgument "" "delta_poc_s1_minus1 is too long, a maximum of STD_VIDEO_H265_MAX_DPB_SIZE elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pDelta_poc_s1_minus1) `plusPtr` (2 * (i)) :: Ptr Word16) (e)) (delta_poc_s1_minus1)
    f
  cStructSize = 88
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoH265ShortTermRefPicSetFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 10 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 14 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 16 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 18 :: Ptr Word16)) (0)
    poke ((p `plusPtr` 20 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 21 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 22 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 23 :: Ptr Word8)) (zero)
    f

instance FromCStruct StdVideoH265ShortTermRefPicSet where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoH265ShortTermRefPicSetFlags ((p `plusPtr` 0 :: Ptr StdVideoH265ShortTermRefPicSetFlags))
    delta_idx_minus1 <- peek @Word32 ((p `plusPtr` 4 :: Ptr Word32))
    use_delta_flag <- peek @Word16 ((p `plusPtr` 8 :: Ptr Word16))
    abs_delta_rps_minus1 <- peek @Word16 ((p `plusPtr` 10 :: Ptr Word16))
    used_by_curr_pic_flag <- peek @Word16 ((p `plusPtr` 12 :: Ptr Word16))
    used_by_curr_pic_s0_flag <- peek @Word16 ((p `plusPtr` 14 :: Ptr Word16))
    used_by_curr_pic_s1_flag <- peek @Word16 ((p `plusPtr` 16 :: Ptr Word16))
    num_negative_pics <- peek @Word8 ((p `plusPtr` 22 :: Ptr Word8))
    num_positive_pics <- peek @Word8 ((p `plusPtr` 23 :: Ptr Word8))
    delta_poc_s0_minus1 <- generateM (STD_VIDEO_H265_MAX_DPB_SIZE) (\i -> peek @Word16 (((lowerArrayPtr @Word16 ((p `plusPtr` 24 :: Ptr (FixedArray STD_VIDEO_H265_MAX_DPB_SIZE Word16)))) `advancePtrBytes` (2 * (i)) :: Ptr Word16)))
    delta_poc_s1_minus1 <- generateM (STD_VIDEO_H265_MAX_DPB_SIZE) (\i -> peek @Word16 (((lowerArrayPtr @Word16 ((p `plusPtr` 56 :: Ptr (FixedArray STD_VIDEO_H265_MAX_DPB_SIZE Word16)))) `advancePtrBytes` (2 * (i)) :: Ptr Word16)))
    pure $ StdVideoH265ShortTermRefPicSet
             flags
             delta_idx_minus1
             use_delta_flag
             abs_delta_rps_minus1
             used_by_curr_pic_flag
             used_by_curr_pic_s0_flag
             used_by_curr_pic_s1_flag
             num_negative_pics
             num_positive_pics
             delta_poc_s0_minus1
             delta_poc_s1_minus1

instance Storable StdVideoH265ShortTermRefPicSet where
  sizeOf ~_ = 88
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH265ShortTermRefPicSet where
  zero = StdVideoH265ShortTermRefPicSet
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


-- No documentation found for TopLevel "StdVideoH265LongTermRefPicsSps"
data StdVideoH265LongTermRefPicsSps = StdVideoH265LongTermRefPicsSps
  { -- No documentation found for Nested "StdVideoH265LongTermRefPicsSps" "used_by_curr_pic_lt_sps_flag"
    used_by_curr_pic_lt_sps_flag :: Word32
  , -- No documentation found for Nested "StdVideoH265LongTermRefPicsSps" "lt_ref_pic_poc_lsb_sps"
    lt_ref_pic_poc_lsb_sps :: Vector Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265LongTermRefPicsSps)
#endif
deriving instance Show StdVideoH265LongTermRefPicsSps

instance ToCStruct StdVideoH265LongTermRefPicsSps where
  withCStruct x f = allocaBytes 132 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265LongTermRefPicsSps{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (used_by_curr_pic_lt_sps_flag)
    let pLt_ref_pic_poc_lsb_sps = (p `plusPtr` 4 :: Ptr (FixedArray STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS Word32))
    fillBytes pLt_ref_pic_poc_lsb_sps 0 128
    unless ((Data.Vector.length $ (lt_ref_pic_poc_lsb_sps)) <= STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS) $
      throwIO $ IOError Nothing InvalidArgument "" "lt_ref_pic_poc_lsb_sps is too long, a maximum of STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pLt_ref_pic_poc_lsb_sps) `plusPtr` (4 * (i)) :: Ptr Word32) (e)) (lt_ref_pic_poc_lsb_sps)
    f
  cStructSize = 132
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (zero)
    f

instance FromCStruct StdVideoH265LongTermRefPicsSps where
  peekCStruct p = do
    used_by_curr_pic_lt_sps_flag <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    lt_ref_pic_poc_lsb_sps <- generateM (STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS) (\i -> peek @Word32 (((lowerArrayPtr @Word32 ((p `plusPtr` 4 :: Ptr (FixedArray STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS Word32)))) `advancePtrBytes` (4 * (i)) :: Ptr Word32)))
    pure $ StdVideoH265LongTermRefPicsSps
             used_by_curr_pic_lt_sps_flag lt_ref_pic_poc_lsb_sps

instance Storable StdVideoH265LongTermRefPicsSps where
  sizeOf ~_ = 132
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH265LongTermRefPicsSps where
  zero = StdVideoH265LongTermRefPicsSps
           zero
           mempty


-- No documentation found for TopLevel "StdVideoH265SpsVuiFlags"
data StdVideoH265SpsVuiFlags = StdVideoH265SpsVuiFlags
  { -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "aspect_ratio_info_present_flag"
    aspect_ratio_info_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "overscan_info_present_flag"
    overscan_info_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "overscan_appropriate_flag"
    overscan_appropriate_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "video_signal_type_present_flag"
    video_signal_type_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "video_full_range_flag"
    video_full_range_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "colour_description_present_flag"
    colour_description_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "chroma_loc_info_present_flag"
    chroma_loc_info_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "neutral_chroma_indication_flag"
    neutral_chroma_indication_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "field_seq_flag"
    field_seq_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "frame_field_info_present_flag"
    frame_field_info_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "default_display_window_flag"
    default_display_window_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "vui_timing_info_present_flag"
    vui_timing_info_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "vui_poc_proportional_to_timing_flag"
    vui_poc_proportional_to_timing_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "vui_hrd_parameters_present_flag"
    vui_hrd_parameters_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "bitstream_restriction_flag"
    bitstream_restriction_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "tiles_fixed_structure_flag"
    tiles_fixed_structure_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "motion_vectors_over_pic_boundaries_flag"
    motion_vectors_over_pic_boundaries_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsVuiFlags" "restricted_ref_pic_lists_flag"
    restricted_ref_pic_lists_flag :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265SpsVuiFlags)
#endif
deriving instance Show StdVideoH265SpsVuiFlags

instance ToCStruct StdVideoH265SpsVuiFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265SpsVuiFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (aspect_ratio_info_present_flag)) .|.
                                           (flagBit 1 (overscan_info_present_flag)) .|.
                                           (flagBit 2 (overscan_appropriate_flag)) .|.
                                           (flagBit 3 (video_signal_type_present_flag)) .|.
                                           (flagBit 4 (video_full_range_flag)) .|.
                                           (flagBit 5 (colour_description_present_flag)) .|.
                                           (flagBit 6 (chroma_loc_info_present_flag)) .|.
                                           (flagBit 7 (neutral_chroma_indication_flag)) .|.
                                           (flagBit 8 (field_seq_flag)) .|.
                                           (flagBit 9 (frame_field_info_present_flag)) .|.
                                           (flagBit 10 (default_display_window_flag)) .|.
                                           (flagBit 11 (vui_timing_info_present_flag)) .|.
                                           (flagBit 12 (vui_poc_proportional_to_timing_flag)) .|.
                                           (flagBit 13 (vui_hrd_parameters_present_flag)) .|.
                                           (flagBit 14 (bitstream_restriction_flag)) .|.
                                           (flagBit 15 (tiles_fixed_structure_flag)) .|.
                                           (flagBit 16 (motion_vectors_over_pic_boundaries_flag)) .|.
                                           (flagBit 17 (restricted_ref_pic_lists_flag))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoH265SpsVuiFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let aspect_ratio_info_present_flag = testBit bits 0
    let overscan_info_present_flag = testBit bits 1
    let overscan_appropriate_flag = testBit bits 2
    let video_signal_type_present_flag = testBit bits 3
    let video_full_range_flag = testBit bits 4
    let colour_description_present_flag = testBit bits 5
    let chroma_loc_info_present_flag = testBit bits 6
    let neutral_chroma_indication_flag = testBit bits 7
    let field_seq_flag = testBit bits 8
    let frame_field_info_present_flag = testBit bits 9
    let default_display_window_flag = testBit bits 10
    let vui_timing_info_present_flag = testBit bits 11
    let vui_poc_proportional_to_timing_flag = testBit bits 12
    let vui_hrd_parameters_present_flag = testBit bits 13
    let bitstream_restriction_flag = testBit bits 14
    let tiles_fixed_structure_flag = testBit bits 15
    let motion_vectors_over_pic_boundaries_flag = testBit bits 16
    let restricted_ref_pic_lists_flag = testBit bits 17
    pure $ StdVideoH265SpsVuiFlags
             aspect_ratio_info_present_flag
             overscan_info_present_flag
             overscan_appropriate_flag
             video_signal_type_present_flag
             video_full_range_flag
             colour_description_present_flag
             chroma_loc_info_present_flag
             neutral_chroma_indication_flag
             field_seq_flag
             frame_field_info_present_flag
             default_display_window_flag
             vui_timing_info_present_flag
             vui_poc_proportional_to_timing_flag
             vui_hrd_parameters_present_flag
             bitstream_restriction_flag
             tiles_fixed_structure_flag
             motion_vectors_over_pic_boundaries_flag
             restricted_ref_pic_lists_flag

instance Storable StdVideoH265SpsVuiFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH265SpsVuiFlags where
  zero = StdVideoH265SpsVuiFlags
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


-- No documentation found for TopLevel "StdVideoH265SequenceParameterSetVui"
data StdVideoH265SequenceParameterSetVui = StdVideoH265SequenceParameterSetVui
  { -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "flags"
    flags :: StdVideoH265SpsVuiFlags
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "aspect_ratio_idc"
    aspect_ratio_idc :: StdVideoH265AspectRatioIdc
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "sar_width"
    sar_width :: Word16
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "sar_height"
    sar_height :: Word16
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "video_format"
    video_format :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "colour_primaries"
    colour_primaries :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "transfer_characteristics"
    transfer_characteristics :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "matrix_coeffs"
    matrix_coeffs :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "chroma_sample_loc_type_top_field"
    chroma_sample_loc_type_top_field :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "chroma_sample_loc_type_bottom_field"
    chroma_sample_loc_type_bottom_field :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "def_disp_win_left_offset"
    def_disp_win_left_offset :: Word16
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "def_disp_win_right_offset"
    def_disp_win_right_offset :: Word16
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "def_disp_win_top_offset"
    def_disp_win_top_offset :: Word16
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "def_disp_win_bottom_offset"
    def_disp_win_bottom_offset :: Word16
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "vui_num_units_in_tick"
    vui_num_units_in_tick :: Word32
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "vui_time_scale"
    vui_time_scale :: Word32
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "vui_num_ticks_poc_diff_one_minus1"
    vui_num_ticks_poc_diff_one_minus1 :: Word32
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "min_spatial_segmentation_idc"
    min_spatial_segmentation_idc :: Word16
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "max_bytes_per_pic_denom"
    max_bytes_per_pic_denom :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "max_bits_per_min_cu_denom"
    max_bits_per_min_cu_denom :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "log2_max_mv_length_horizontal"
    log2_max_mv_length_horizontal :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "log2_max_mv_length_vertical"
    log2_max_mv_length_vertical :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSetVui" "pHrdParameters"
    hrdParameters :: Maybe StdVideoH265HrdParameters
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265SequenceParameterSetVui)
#endif
deriving instance Show StdVideoH265SequenceParameterSetVui

instance ToCStruct StdVideoH265SequenceParameterSetVui where
  withCStruct x f = allocaBytes 56 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265SequenceParameterSetVui{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoH265SpsVuiFlags)) (flags)
    lift $ poke ((p `plusPtr` 4 :: Ptr StdVideoH265AspectRatioIdc)) (aspect_ratio_idc)
    lift $ poke ((p `plusPtr` 8 :: Ptr Word16)) (sar_width)
    lift $ poke ((p `plusPtr` 10 :: Ptr Word16)) (sar_height)
    lift $ poke ((p `plusPtr` 12 :: Ptr Word8)) (video_format)
    lift $ poke ((p `plusPtr` 13 :: Ptr Word8)) (colour_primaries)
    lift $ poke ((p `plusPtr` 14 :: Ptr Word8)) (transfer_characteristics)
    lift $ poke ((p `plusPtr` 15 :: Ptr Word8)) (matrix_coeffs)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word8)) (chroma_sample_loc_type_top_field)
    lift $ poke ((p `plusPtr` 17 :: Ptr Word8)) (chroma_sample_loc_type_bottom_field)
    lift $ poke ((p `plusPtr` 18 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 19 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word16)) (def_disp_win_left_offset)
    lift $ poke ((p `plusPtr` 22 :: Ptr Word16)) (def_disp_win_right_offset)
    lift $ poke ((p `plusPtr` 24 :: Ptr Word16)) (def_disp_win_top_offset)
    lift $ poke ((p `plusPtr` 26 :: Ptr Word16)) (def_disp_win_bottom_offset)
    lift $ poke ((p `plusPtr` 28 :: Ptr Word32)) (vui_num_units_in_tick)
    lift $ poke ((p `plusPtr` 32 :: Ptr Word32)) (vui_time_scale)
    lift $ poke ((p `plusPtr` 36 :: Ptr Word32)) (vui_num_ticks_poc_diff_one_minus1)
    lift $ poke ((p `plusPtr` 40 :: Ptr Word16)) (min_spatial_segmentation_idc)
    lift $ poke ((p `plusPtr` 42 :: Ptr Word16)) (0)
    lift $ poke ((p `plusPtr` 44 :: Ptr Word8)) (max_bytes_per_pic_denom)
    lift $ poke ((p `plusPtr` 45 :: Ptr Word8)) (max_bits_per_min_cu_denom)
    lift $ poke ((p `plusPtr` 46 :: Ptr Word8)) (log2_max_mv_length_horizontal)
    lift $ poke ((p `plusPtr` 47 :: Ptr Word8)) (log2_max_mv_length_vertical)
    pHrdParameters'' <- case (hrdParameters) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 48 :: Ptr (Ptr StdVideoH265HrdParameters))) pHrdParameters''
    lift $ f
  cStructSize = 56
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoH265SpsVuiFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr StdVideoH265AspectRatioIdc)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 10 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 13 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 14 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 15 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 16 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 17 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 18 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 19 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 20 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 22 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 26 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 36 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 40 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 42 :: Ptr Word16)) (0)
    poke ((p `plusPtr` 44 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 45 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 46 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 47 :: Ptr Word8)) (zero)
    f

instance FromCStruct StdVideoH265SequenceParameterSetVui where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoH265SpsVuiFlags ((p `plusPtr` 0 :: Ptr StdVideoH265SpsVuiFlags))
    aspect_ratio_idc <- peek @StdVideoH265AspectRatioIdc ((p `plusPtr` 4 :: Ptr StdVideoH265AspectRatioIdc))
    sar_width <- peek @Word16 ((p `plusPtr` 8 :: Ptr Word16))
    sar_height <- peek @Word16 ((p `plusPtr` 10 :: Ptr Word16))
    video_format <- peek @Word8 ((p `plusPtr` 12 :: Ptr Word8))
    colour_primaries <- peek @Word8 ((p `plusPtr` 13 :: Ptr Word8))
    transfer_characteristics <- peek @Word8 ((p `plusPtr` 14 :: Ptr Word8))
    matrix_coeffs <- peek @Word8 ((p `plusPtr` 15 :: Ptr Word8))
    chroma_sample_loc_type_top_field <- peek @Word8 ((p `plusPtr` 16 :: Ptr Word8))
    chroma_sample_loc_type_bottom_field <- peek @Word8 ((p `plusPtr` 17 :: Ptr Word8))
    def_disp_win_left_offset <- peek @Word16 ((p `plusPtr` 20 :: Ptr Word16))
    def_disp_win_right_offset <- peek @Word16 ((p `plusPtr` 22 :: Ptr Word16))
    def_disp_win_top_offset <- peek @Word16 ((p `plusPtr` 24 :: Ptr Word16))
    def_disp_win_bottom_offset <- peek @Word16 ((p `plusPtr` 26 :: Ptr Word16))
    vui_num_units_in_tick <- peek @Word32 ((p `plusPtr` 28 :: Ptr Word32))
    vui_time_scale <- peek @Word32 ((p `plusPtr` 32 :: Ptr Word32))
    vui_num_ticks_poc_diff_one_minus1 <- peek @Word32 ((p `plusPtr` 36 :: Ptr Word32))
    min_spatial_segmentation_idc <- peek @Word16 ((p `plusPtr` 40 :: Ptr Word16))
    max_bytes_per_pic_denom <- peek @Word8 ((p `plusPtr` 44 :: Ptr Word8))
    max_bits_per_min_cu_denom <- peek @Word8 ((p `plusPtr` 45 :: Ptr Word8))
    log2_max_mv_length_horizontal <- peek @Word8 ((p `plusPtr` 46 :: Ptr Word8))
    log2_max_mv_length_vertical <- peek @Word8 ((p `plusPtr` 47 :: Ptr Word8))
    pHrdParameters <- peek @(Ptr StdVideoH265HrdParameters) ((p `plusPtr` 48 :: Ptr (Ptr StdVideoH265HrdParameters)))
    pHrdParameters' <- maybePeek (\j -> peekCStruct @StdVideoH265HrdParameters (j)) pHrdParameters
    pure $ StdVideoH265SequenceParameterSetVui
             flags
             aspect_ratio_idc
             sar_width
             sar_height
             video_format
             colour_primaries
             transfer_characteristics
             matrix_coeffs
             chroma_sample_loc_type_top_field
             chroma_sample_loc_type_bottom_field
             def_disp_win_left_offset
             def_disp_win_right_offset
             def_disp_win_top_offset
             def_disp_win_bottom_offset
             vui_num_units_in_tick
             vui_time_scale
             vui_num_ticks_poc_diff_one_minus1
             min_spatial_segmentation_idc
             max_bytes_per_pic_denom
             max_bits_per_min_cu_denom
             log2_max_mv_length_horizontal
             log2_max_mv_length_vertical
             pHrdParameters'

instance Zero StdVideoH265SequenceParameterSetVui where
  zero = StdVideoH265SequenceParameterSetVui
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
           zero
           zero
           zero
           Nothing


-- No documentation found for TopLevel "StdVideoH265PredictorPaletteEntries"
data StdVideoH265PredictorPaletteEntries = StdVideoH265PredictorPaletteEntries
  { -- No documentation found for Nested "StdVideoH265PredictorPaletteEntries" "PredictorPaletteEntries"
    predictorPaletteEntries :: Vector (Vector Word16) }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265PredictorPaletteEntries)
#endif
deriving instance Show StdVideoH265PredictorPaletteEntries

instance ToCStruct StdVideoH265PredictorPaletteEntries where
  withCStruct x f = allocaBytes 768 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265PredictorPaletteEntries{..} f = do
    let pPredictorPaletteEntries = (p `plusPtr` 0 :: Ptr (FixedArray STD_VIDEO_H265_PREDICTOR_PALETTE_COMPONENTS_LIST_SIZE (FixedArray STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE Word16)))
    fillBytes pPredictorPaletteEntries 0 768
    unless ((Data.Vector.length $ (predictorPaletteEntries)) <= STD_VIDEO_H265_PREDICTOR_PALETTE_COMPONENTS_LIST_SIZE) $
      throwIO $ IOError Nothing InvalidArgument "" "PredictorPaletteEntries is too long, a maximum of STD_VIDEO_H265_PREDICTOR_PALETTE_COMPONENTS_LIST_SIZE elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> do
      unless ((Data.Vector.length $ (e)) <= STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE) $
        throwIO $ IOError Nothing InvalidArgument "" "PredictorPaletteEntries is too long, a maximum of STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE elements are allowed" Nothing Nothing
      Data.Vector.imapM_ (\i' e' -> poke ((lowerArrayPtr ((lowerArrayPtr pPredictorPaletteEntries) `plusPtr` (256 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE Word16))) `plusPtr` (2 * (i')) :: Ptr Word16) (e')) (e)) (predictorPaletteEntries)
    f
  cStructSize = 768
  cStructAlignment = 2
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoH265PredictorPaletteEntries where
  peekCStruct p = do
    predictorPaletteEntries <- generateM (STD_VIDEO_H265_PREDICTOR_PALETTE_COMPONENTS_LIST_SIZE) (\i -> generateM (STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE) (\i' -> peek @Word16 (((lowerArrayPtr @Word16 (((lowerArrayPtr @(FixedArray STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE Word16) ((p `plusPtr` 0 :: Ptr (FixedArray STD_VIDEO_H265_PREDICTOR_PALETTE_COMPONENTS_LIST_SIZE (FixedArray STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE Word16))))) `advancePtrBytes` (256 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE Word16)))) `advancePtrBytes` (2 * (i')) :: Ptr Word16))))
    pure $ StdVideoH265PredictorPaletteEntries
             predictorPaletteEntries

instance Storable StdVideoH265PredictorPaletteEntries where
  sizeOf ~_ = 768
  alignment ~_ = 2
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH265PredictorPaletteEntries where
  zero = StdVideoH265PredictorPaletteEntries
           mempty


-- No documentation found for TopLevel "StdVideoH265SpsFlags"
data StdVideoH265SpsFlags = StdVideoH265SpsFlags
  { -- No documentation found for Nested "StdVideoH265SpsFlags" "sps_temporal_id_nesting_flag"
    sps_temporal_id_nesting_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "separate_colour_plane_flag"
    separate_colour_plane_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "conformance_window_flag"
    conformance_window_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "sps_sub_layer_ordering_info_present_flag"
    sps_sub_layer_ordering_info_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "scaling_list_enabled_flag"
    scaling_list_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "sps_scaling_list_data_present_flag"
    sps_scaling_list_data_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "amp_enabled_flag"
    amp_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "sample_adaptive_offset_enabled_flag"
    sample_adaptive_offset_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "pcm_enabled_flag"
    pcm_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "pcm_loop_filter_disabled_flag"
    pcm_loop_filter_disabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "long_term_ref_pics_present_flag"
    long_term_ref_pics_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "sps_temporal_mvp_enabled_flag"
    sps_temporal_mvp_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "strong_intra_smoothing_enabled_flag"
    strong_intra_smoothing_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "vui_parameters_present_flag"
    vui_parameters_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "sps_extension_present_flag"
    sps_extension_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "sps_range_extension_flag"
    sps_range_extension_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "transform_skip_rotation_enabled_flag"
    transform_skip_rotation_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "transform_skip_context_enabled_flag"
    transform_skip_context_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "implicit_rdpcm_enabled_flag"
    implicit_rdpcm_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "explicit_rdpcm_enabled_flag"
    explicit_rdpcm_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "extended_precision_processing_flag"
    extended_precision_processing_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "intra_smoothing_disabled_flag"
    intra_smoothing_disabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "high_precision_offsets_enabled_flag"
    high_precision_offsets_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "persistent_rice_adaptation_enabled_flag"
    persistent_rice_adaptation_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "cabac_bypass_alignment_enabled_flag"
    cabac_bypass_alignment_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "sps_scc_extension_flag"
    sps_scc_extension_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "sps_curr_pic_ref_enabled_flag"
    sps_curr_pic_ref_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "palette_mode_enabled_flag"
    palette_mode_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "sps_palette_predictor_initializers_present_flag"
    sps_palette_predictor_initializers_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265SpsFlags" "intra_boundary_filtering_disabled_flag"
    intra_boundary_filtering_disabled_flag :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265SpsFlags)
#endif
deriving instance Show StdVideoH265SpsFlags

instance ToCStruct StdVideoH265SpsFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265SpsFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (sps_temporal_id_nesting_flag)) .|.
                                           (flagBit 1 (separate_colour_plane_flag)) .|.
                                           (flagBit 2 (conformance_window_flag)) .|.
                                           (flagBit 3 (sps_sub_layer_ordering_info_present_flag)) .|.
                                           (flagBit 4 (scaling_list_enabled_flag)) .|.
                                           (flagBit 5 (sps_scaling_list_data_present_flag)) .|.
                                           (flagBit 6 (amp_enabled_flag)) .|.
                                           (flagBit 7 (sample_adaptive_offset_enabled_flag)) .|.
                                           (flagBit 8 (pcm_enabled_flag)) .|.
                                           (flagBit 9 (pcm_loop_filter_disabled_flag)) .|.
                                           (flagBit 10 (long_term_ref_pics_present_flag)) .|.
                                           (flagBit 11 (sps_temporal_mvp_enabled_flag)) .|.
                                           (flagBit 12 (strong_intra_smoothing_enabled_flag)) .|.
                                           (flagBit 13 (vui_parameters_present_flag)) .|.
                                           (flagBit 14 (sps_extension_present_flag)) .|.
                                           (flagBit 15 (sps_range_extension_flag)) .|.
                                           (flagBit 16 (transform_skip_rotation_enabled_flag)) .|.
                                           (flagBit 17 (transform_skip_context_enabled_flag)) .|.
                                           (flagBit 18 (implicit_rdpcm_enabled_flag)) .|.
                                           (flagBit 19 (explicit_rdpcm_enabled_flag)) .|.
                                           (flagBit 20 (extended_precision_processing_flag)) .|.
                                           (flagBit 21 (intra_smoothing_disabled_flag)) .|.
                                           (flagBit 22 (high_precision_offsets_enabled_flag)) .|.
                                           (flagBit 23 (persistent_rice_adaptation_enabled_flag)) .|.
                                           (flagBit 24 (cabac_bypass_alignment_enabled_flag)) .|.
                                           (flagBit 25 (sps_scc_extension_flag)) .|.
                                           (flagBit 26 (sps_curr_pic_ref_enabled_flag)) .|.
                                           (flagBit 27 (palette_mode_enabled_flag)) .|.
                                           (flagBit 28 (sps_palette_predictor_initializers_present_flag)) .|.
                                           (flagBit 29 (intra_boundary_filtering_disabled_flag))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoH265SpsFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let sps_temporal_id_nesting_flag = testBit bits 0
    let separate_colour_plane_flag = testBit bits 1
    let conformance_window_flag = testBit bits 2
    let sps_sub_layer_ordering_info_present_flag = testBit bits 3
    let scaling_list_enabled_flag = testBit bits 4
    let sps_scaling_list_data_present_flag = testBit bits 5
    let amp_enabled_flag = testBit bits 6
    let sample_adaptive_offset_enabled_flag = testBit bits 7
    let pcm_enabled_flag = testBit bits 8
    let pcm_loop_filter_disabled_flag = testBit bits 9
    let long_term_ref_pics_present_flag = testBit bits 10
    let sps_temporal_mvp_enabled_flag = testBit bits 11
    let strong_intra_smoothing_enabled_flag = testBit bits 12
    let vui_parameters_present_flag = testBit bits 13
    let sps_extension_present_flag = testBit bits 14
    let sps_range_extension_flag = testBit bits 15
    let transform_skip_rotation_enabled_flag = testBit bits 16
    let transform_skip_context_enabled_flag = testBit bits 17
    let implicit_rdpcm_enabled_flag = testBit bits 18
    let explicit_rdpcm_enabled_flag = testBit bits 19
    let extended_precision_processing_flag = testBit bits 20
    let intra_smoothing_disabled_flag = testBit bits 21
    let high_precision_offsets_enabled_flag = testBit bits 22
    let persistent_rice_adaptation_enabled_flag = testBit bits 23
    let cabac_bypass_alignment_enabled_flag = testBit bits 24
    let sps_scc_extension_flag = testBit bits 25
    let sps_curr_pic_ref_enabled_flag = testBit bits 26
    let palette_mode_enabled_flag = testBit bits 27
    let sps_palette_predictor_initializers_present_flag = testBit bits 28
    let intra_boundary_filtering_disabled_flag = testBit bits 29
    pure $ StdVideoH265SpsFlags
             sps_temporal_id_nesting_flag
             separate_colour_plane_flag
             conformance_window_flag
             sps_sub_layer_ordering_info_present_flag
             scaling_list_enabled_flag
             sps_scaling_list_data_present_flag
             amp_enabled_flag
             sample_adaptive_offset_enabled_flag
             pcm_enabled_flag
             pcm_loop_filter_disabled_flag
             long_term_ref_pics_present_flag
             sps_temporal_mvp_enabled_flag
             strong_intra_smoothing_enabled_flag
             vui_parameters_present_flag
             sps_extension_present_flag
             sps_range_extension_flag
             transform_skip_rotation_enabled_flag
             transform_skip_context_enabled_flag
             implicit_rdpcm_enabled_flag
             explicit_rdpcm_enabled_flag
             extended_precision_processing_flag
             intra_smoothing_disabled_flag
             high_precision_offsets_enabled_flag
             persistent_rice_adaptation_enabled_flag
             cabac_bypass_alignment_enabled_flag
             sps_scc_extension_flag
             sps_curr_pic_ref_enabled_flag
             palette_mode_enabled_flag
             sps_palette_predictor_initializers_present_flag
             intra_boundary_filtering_disabled_flag

instance Storable StdVideoH265SpsFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH265SpsFlags where
  zero = StdVideoH265SpsFlags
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
           False


-- No documentation found for TopLevel "StdVideoH265SequenceParameterSet"
data StdVideoH265SequenceParameterSet = StdVideoH265SequenceParameterSet
  { -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "flags"
    flags :: StdVideoH265SpsFlags
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "chroma_format_idc"
    chroma_format_idc :: StdVideoH265ChromaFormatIdc
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "pic_width_in_luma_samples"
    pic_width_in_luma_samples :: Word32
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "pic_height_in_luma_samples"
    pic_height_in_luma_samples :: Word32
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "sps_video_parameter_set_id"
    sps_video_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "sps_max_sub_layers_minus1"
    sps_max_sub_layers_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "sps_seq_parameter_set_id"
    sps_seq_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "bit_depth_luma_minus8"
    bit_depth_luma_minus8 :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "bit_depth_chroma_minus8"
    bit_depth_chroma_minus8 :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "log2_max_pic_order_cnt_lsb_minus4"
    log2_max_pic_order_cnt_lsb_minus4 :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "log2_min_luma_coding_block_size_minus3"
    log2_min_luma_coding_block_size_minus3 :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "log2_diff_max_min_luma_coding_block_size"
    log2_diff_max_min_luma_coding_block_size :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "log2_min_luma_transform_block_size_minus2"
    log2_min_luma_transform_block_size_minus2 :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "log2_diff_max_min_luma_transform_block_size"
    log2_diff_max_min_luma_transform_block_size :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "max_transform_hierarchy_depth_inter"
    max_transform_hierarchy_depth_inter :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "max_transform_hierarchy_depth_intra"
    max_transform_hierarchy_depth_intra :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "num_long_term_ref_pics_sps"
    num_long_term_ref_pics_sps :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "pcm_sample_bit_depth_luma_minus1"
    pcm_sample_bit_depth_luma_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "pcm_sample_bit_depth_chroma_minus1"
    pcm_sample_bit_depth_chroma_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "log2_min_pcm_luma_coding_block_size_minus3"
    log2_min_pcm_luma_coding_block_size_minus3 :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "log2_diff_max_min_pcm_luma_coding_block_size"
    log2_diff_max_min_pcm_luma_coding_block_size :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "palette_max_size"
    palette_max_size :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "delta_palette_max_predictor_size"
    delta_palette_max_predictor_size :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "motion_vector_resolution_control_idc"
    motion_vector_resolution_control_idc :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "sps_num_palette_predictor_initializers_minus1"
    sps_num_palette_predictor_initializers_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "conf_win_left_offset"
    conf_win_left_offset :: Word32
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "conf_win_right_offset"
    conf_win_right_offset :: Word32
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "conf_win_top_offset"
    conf_win_top_offset :: Word32
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "conf_win_bottom_offset"
    conf_win_bottom_offset :: Word32
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "pProfileTierLevel"
    profileTierLevel :: Maybe StdVideoH265ProfileTierLevel
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "pDecPicBufMgr"
    decPicBufMgr :: Maybe StdVideoH265DecPicBufMgr
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "pScalingLists"
    scalingLists :: Maybe StdVideoH265ScalingLists
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "pShortTermRefPicSet"
    shortTermRefPicSet :: Vector StdVideoH265ShortTermRefPicSet
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "pLongTermRefPicsSps"
    longTermRefPicsSps :: Maybe StdVideoH265LongTermRefPicsSps
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "pSequenceParameterSetVui"
    sequenceParameterSetVui :: Maybe StdVideoH265SequenceParameterSetVui
  , -- No documentation found for Nested "StdVideoH265SequenceParameterSet" "pPredictorPaletteEntries"
    predictorPaletteEntries :: Maybe StdVideoH265PredictorPaletteEntries
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265SequenceParameterSet)
#endif
deriving instance Show StdVideoH265SequenceParameterSet

instance ToCStruct StdVideoH265SequenceParameterSet where
  withCStruct x f = allocaBytes 112 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265SequenceParameterSet{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoH265SpsFlags)) (flags)
    lift $ poke ((p `plusPtr` 4 :: Ptr StdVideoH265ChromaFormatIdc)) (chroma_format_idc)
    lift $ poke ((p `plusPtr` 8 :: Ptr Word32)) (pic_width_in_luma_samples)
    lift $ poke ((p `plusPtr` 12 :: Ptr Word32)) (pic_height_in_luma_samples)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word8)) (sps_video_parameter_set_id)
    lift $ poke ((p `plusPtr` 17 :: Ptr Word8)) (sps_max_sub_layers_minus1)
    lift $ poke ((p `plusPtr` 18 :: Ptr Word8)) (sps_seq_parameter_set_id)
    lift $ poke ((p `plusPtr` 19 :: Ptr Word8)) (bit_depth_luma_minus8)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word8)) (bit_depth_chroma_minus8)
    lift $ poke ((p `plusPtr` 21 :: Ptr Word8)) (log2_max_pic_order_cnt_lsb_minus4)
    lift $ poke ((p `plusPtr` 22 :: Ptr Word8)) (log2_min_luma_coding_block_size_minus3)
    lift $ poke ((p `plusPtr` 23 :: Ptr Word8)) (log2_diff_max_min_luma_coding_block_size)
    lift $ poke ((p `plusPtr` 24 :: Ptr Word8)) (log2_min_luma_transform_block_size_minus2)
    lift $ poke ((p `plusPtr` 25 :: Ptr Word8)) (log2_diff_max_min_luma_transform_block_size)
    lift $ poke ((p `plusPtr` 26 :: Ptr Word8)) (max_transform_hierarchy_depth_inter)
    lift $ poke ((p `plusPtr` 27 :: Ptr Word8)) (max_transform_hierarchy_depth_intra)
    lift $ poke ((p `plusPtr` 28 :: Ptr Word8)) ((fromIntegral (Data.Vector.length $ (shortTermRefPicSet)) :: Word8))
    lift $ poke ((p `plusPtr` 29 :: Ptr Word8)) (num_long_term_ref_pics_sps)
    lift $ poke ((p `plusPtr` 30 :: Ptr Word8)) (pcm_sample_bit_depth_luma_minus1)
    lift $ poke ((p `plusPtr` 31 :: Ptr Word8)) (pcm_sample_bit_depth_chroma_minus1)
    lift $ poke ((p `plusPtr` 32 :: Ptr Word8)) (log2_min_pcm_luma_coding_block_size_minus3)
    lift $ poke ((p `plusPtr` 33 :: Ptr Word8)) (log2_diff_max_min_pcm_luma_coding_block_size)
    lift $ poke ((p `plusPtr` 34 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 35 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 36 :: Ptr Word8)) (palette_max_size)
    lift $ poke ((p `plusPtr` 37 :: Ptr Word8)) (delta_palette_max_predictor_size)
    lift $ poke ((p `plusPtr` 38 :: Ptr Word8)) (motion_vector_resolution_control_idc)
    lift $ poke ((p `plusPtr` 39 :: Ptr Word8)) (sps_num_palette_predictor_initializers_minus1)
    lift $ poke ((p `plusPtr` 40 :: Ptr Word32)) (conf_win_left_offset)
    lift $ poke ((p `plusPtr` 44 :: Ptr Word32)) (conf_win_right_offset)
    lift $ poke ((p `plusPtr` 48 :: Ptr Word32)) (conf_win_top_offset)
    lift $ poke ((p `plusPtr` 52 :: Ptr Word32)) (conf_win_bottom_offset)
    pProfileTierLevel'' <- case (profileTierLevel) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 56 :: Ptr (Ptr StdVideoH265ProfileTierLevel))) pProfileTierLevel''
    pDecPicBufMgr'' <- case (decPicBufMgr) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 64 :: Ptr (Ptr StdVideoH265DecPicBufMgr))) pDecPicBufMgr''
    pScalingLists'' <- case (scalingLists) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 72 :: Ptr (Ptr StdVideoH265ScalingLists))) pScalingLists''
    pPShortTermRefPicSet' <- ContT $ allocaBytes @StdVideoH265ShortTermRefPicSet ((Data.Vector.length (shortTermRefPicSet)) * 88)
    lift $ Data.Vector.imapM_ (\i e -> poke (pPShortTermRefPicSet' `plusPtr` (88 * (i)) :: Ptr StdVideoH265ShortTermRefPicSet) (e)) (shortTermRefPicSet)
    lift $ poke ((p `plusPtr` 80 :: Ptr (Ptr StdVideoH265ShortTermRefPicSet))) (pPShortTermRefPicSet')
    pLongTermRefPicsSps'' <- case (longTermRefPicsSps) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 88 :: Ptr (Ptr StdVideoH265LongTermRefPicsSps))) pLongTermRefPicsSps''
    pSequenceParameterSetVui'' <- case (sequenceParameterSetVui) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 96 :: Ptr (Ptr StdVideoH265SequenceParameterSetVui))) pSequenceParameterSetVui''
    pPredictorPaletteEntries'' <- case (predictorPaletteEntries) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 104 :: Ptr (Ptr StdVideoH265PredictorPaletteEntries))) pPredictorPaletteEntries''
    lift $ f
  cStructSize = 112
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoH265SpsFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr StdVideoH265ChromaFormatIdc)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 16 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 17 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 18 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 19 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 21 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 22 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 23 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 25 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 26 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 27 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 29 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 30 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 31 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 33 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 34 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 35 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 36 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 37 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 38 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 39 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 40 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 44 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 48 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 52 :: Ptr Word32)) (zero)
    f

instance FromCStruct StdVideoH265SequenceParameterSet where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoH265SpsFlags ((p `plusPtr` 0 :: Ptr StdVideoH265SpsFlags))
    chroma_format_idc <- peek @StdVideoH265ChromaFormatIdc ((p `plusPtr` 4 :: Ptr StdVideoH265ChromaFormatIdc))
    pic_width_in_luma_samples <- peek @Word32 ((p `plusPtr` 8 :: Ptr Word32))
    pic_height_in_luma_samples <- peek @Word32 ((p `plusPtr` 12 :: Ptr Word32))
    sps_video_parameter_set_id <- peek @Word8 ((p `plusPtr` 16 :: Ptr Word8))
    sps_max_sub_layers_minus1 <- peek @Word8 ((p `plusPtr` 17 :: Ptr Word8))
    sps_seq_parameter_set_id <- peek @Word8 ((p `plusPtr` 18 :: Ptr Word8))
    bit_depth_luma_minus8 <- peek @Word8 ((p `plusPtr` 19 :: Ptr Word8))
    bit_depth_chroma_minus8 <- peek @Word8 ((p `plusPtr` 20 :: Ptr Word8))
    log2_max_pic_order_cnt_lsb_minus4 <- peek @Word8 ((p `plusPtr` 21 :: Ptr Word8))
    log2_min_luma_coding_block_size_minus3 <- peek @Word8 ((p `plusPtr` 22 :: Ptr Word8))
    log2_diff_max_min_luma_coding_block_size <- peek @Word8 ((p `plusPtr` 23 :: Ptr Word8))
    log2_min_luma_transform_block_size_minus2 <- peek @Word8 ((p `plusPtr` 24 :: Ptr Word8))
    log2_diff_max_min_luma_transform_block_size <- peek @Word8 ((p `plusPtr` 25 :: Ptr Word8))
    max_transform_hierarchy_depth_inter <- peek @Word8 ((p `plusPtr` 26 :: Ptr Word8))
    max_transform_hierarchy_depth_intra <- peek @Word8 ((p `plusPtr` 27 :: Ptr Word8))
    num_long_term_ref_pics_sps <- peek @Word8 ((p `plusPtr` 29 :: Ptr Word8))
    pcm_sample_bit_depth_luma_minus1 <- peek @Word8 ((p `plusPtr` 30 :: Ptr Word8))
    pcm_sample_bit_depth_chroma_minus1 <- peek @Word8 ((p `plusPtr` 31 :: Ptr Word8))
    log2_min_pcm_luma_coding_block_size_minus3 <- peek @Word8 ((p `plusPtr` 32 :: Ptr Word8))
    log2_diff_max_min_pcm_luma_coding_block_size <- peek @Word8 ((p `plusPtr` 33 :: Ptr Word8))
    palette_max_size <- peek @Word8 ((p `plusPtr` 36 :: Ptr Word8))
    delta_palette_max_predictor_size <- peek @Word8 ((p `plusPtr` 37 :: Ptr Word8))
    motion_vector_resolution_control_idc <- peek @Word8 ((p `plusPtr` 38 :: Ptr Word8))
    sps_num_palette_predictor_initializers_minus1 <- peek @Word8 ((p `plusPtr` 39 :: Ptr Word8))
    conf_win_left_offset <- peek @Word32 ((p `plusPtr` 40 :: Ptr Word32))
    conf_win_right_offset <- peek @Word32 ((p `plusPtr` 44 :: Ptr Word32))
    conf_win_top_offset <- peek @Word32 ((p `plusPtr` 48 :: Ptr Word32))
    conf_win_bottom_offset <- peek @Word32 ((p `plusPtr` 52 :: Ptr Word32))
    pProfileTierLevel <- peek @(Ptr StdVideoH265ProfileTierLevel) ((p `plusPtr` 56 :: Ptr (Ptr StdVideoH265ProfileTierLevel)))
    pProfileTierLevel' <- maybePeek (\j -> peekCStruct @StdVideoH265ProfileTierLevel (j)) pProfileTierLevel
    pDecPicBufMgr <- peek @(Ptr StdVideoH265DecPicBufMgr) ((p `plusPtr` 64 :: Ptr (Ptr StdVideoH265DecPicBufMgr)))
    pDecPicBufMgr' <- maybePeek (\j -> peekCStruct @StdVideoH265DecPicBufMgr (j)) pDecPicBufMgr
    pScalingLists <- peek @(Ptr StdVideoH265ScalingLists) ((p `plusPtr` 72 :: Ptr (Ptr StdVideoH265ScalingLists)))
    pScalingLists' <- maybePeek (\j -> peekCStruct @StdVideoH265ScalingLists (j)) pScalingLists
    num_short_term_ref_pic_sets <- peek @Word8 ((p `plusPtr` 28 :: Ptr Word8))
    pShortTermRefPicSet <- peek @(Ptr StdVideoH265ShortTermRefPicSet) ((p `plusPtr` 80 :: Ptr (Ptr StdVideoH265ShortTermRefPicSet)))
    pShortTermRefPicSet' <- generateM (fromIntegral num_short_term_ref_pic_sets) (\i -> peekCStruct @StdVideoH265ShortTermRefPicSet ((pShortTermRefPicSet `advancePtrBytes` (88 * (i)) :: Ptr StdVideoH265ShortTermRefPicSet)))
    pLongTermRefPicsSps <- peek @(Ptr StdVideoH265LongTermRefPicsSps) ((p `plusPtr` 88 :: Ptr (Ptr StdVideoH265LongTermRefPicsSps)))
    pLongTermRefPicsSps' <- maybePeek (\j -> peekCStruct @StdVideoH265LongTermRefPicsSps (j)) pLongTermRefPicsSps
    pSequenceParameterSetVui <- peek @(Ptr StdVideoH265SequenceParameterSetVui) ((p `plusPtr` 96 :: Ptr (Ptr StdVideoH265SequenceParameterSetVui)))
    pSequenceParameterSetVui' <- maybePeek (\j -> peekCStruct @StdVideoH265SequenceParameterSetVui (j)) pSequenceParameterSetVui
    pPredictorPaletteEntries <- peek @(Ptr StdVideoH265PredictorPaletteEntries) ((p `plusPtr` 104 :: Ptr (Ptr StdVideoH265PredictorPaletteEntries)))
    pPredictorPaletteEntries' <- maybePeek (\j -> peekCStruct @StdVideoH265PredictorPaletteEntries (j)) pPredictorPaletteEntries
    pure $ StdVideoH265SequenceParameterSet
             flags
             chroma_format_idc
             pic_width_in_luma_samples
             pic_height_in_luma_samples
             sps_video_parameter_set_id
             sps_max_sub_layers_minus1
             sps_seq_parameter_set_id
             bit_depth_luma_minus8
             bit_depth_chroma_minus8
             log2_max_pic_order_cnt_lsb_minus4
             log2_min_luma_coding_block_size_minus3
             log2_diff_max_min_luma_coding_block_size
             log2_min_luma_transform_block_size_minus2
             log2_diff_max_min_luma_transform_block_size
             max_transform_hierarchy_depth_inter
             max_transform_hierarchy_depth_intra
             num_long_term_ref_pics_sps
             pcm_sample_bit_depth_luma_minus1
             pcm_sample_bit_depth_chroma_minus1
             log2_min_pcm_luma_coding_block_size_minus3
             log2_diff_max_min_pcm_luma_coding_block_size
             palette_max_size
             delta_palette_max_predictor_size
             motion_vector_resolution_control_idc
             sps_num_palette_predictor_initializers_minus1
             conf_win_left_offset
             conf_win_right_offset
             conf_win_top_offset
             conf_win_bottom_offset
             pProfileTierLevel'
             pDecPicBufMgr'
             pScalingLists'
             pShortTermRefPicSet'
             pLongTermRefPicsSps'
             pSequenceParameterSetVui'
             pPredictorPaletteEntries'

instance Zero StdVideoH265SequenceParameterSet where
  zero = StdVideoH265SequenceParameterSet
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
           Nothing
           Nothing
           mempty
           Nothing
           Nothing
           Nothing


-- No documentation found for TopLevel "StdVideoH265PpsFlags"
data StdVideoH265PpsFlags = StdVideoH265PpsFlags
  { -- No documentation found for Nested "StdVideoH265PpsFlags" "dependent_slice_segments_enabled_flag"
    dependent_slice_segments_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "output_flag_present_flag"
    output_flag_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "sign_data_hiding_enabled_flag"
    sign_data_hiding_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "cabac_init_present_flag"
    cabac_init_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "constrained_intra_pred_flag"
    constrained_intra_pred_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "transform_skip_enabled_flag"
    transform_skip_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "cu_qp_delta_enabled_flag"
    cu_qp_delta_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "pps_slice_chroma_qp_offsets_present_flag"
    pps_slice_chroma_qp_offsets_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "weighted_pred_flag"
    weighted_pred_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "weighted_bipred_flag"
    weighted_bipred_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "transquant_bypass_enabled_flag"
    transquant_bypass_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "tiles_enabled_flag"
    tiles_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "entropy_coding_sync_enabled_flag"
    entropy_coding_sync_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "uniform_spacing_flag"
    uniform_spacing_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "loop_filter_across_tiles_enabled_flag"
    loop_filter_across_tiles_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "pps_loop_filter_across_slices_enabled_flag"
    pps_loop_filter_across_slices_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "deblocking_filter_control_present_flag"
    deblocking_filter_control_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "deblocking_filter_override_enabled_flag"
    deblocking_filter_override_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "pps_deblocking_filter_disabled_flag"
    pps_deblocking_filter_disabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "pps_scaling_list_data_present_flag"
    pps_scaling_list_data_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "lists_modification_present_flag"
    lists_modification_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "slice_segment_header_extension_present_flag"
    slice_segment_header_extension_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "pps_extension_present_flag"
    pps_extension_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "cross_component_prediction_enabled_flag"
    cross_component_prediction_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "chroma_qp_offset_list_enabled_flag"
    chroma_qp_offset_list_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "pps_curr_pic_ref_enabled_flag"
    pps_curr_pic_ref_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "residual_adaptive_colour_transform_enabled_flag"
    residual_adaptive_colour_transform_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "pps_slice_act_qp_offsets_present_flag"
    pps_slice_act_qp_offsets_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "pps_palette_predictor_initializers_present_flag"
    pps_palette_predictor_initializers_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "monochrome_palette_flag"
    monochrome_palette_flag :: Bool
  , -- No documentation found for Nested "StdVideoH265PpsFlags" "pps_range_extension_flag"
    pps_range_extension_flag :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265PpsFlags)
#endif
deriving instance Show StdVideoH265PpsFlags

instance ToCStruct StdVideoH265PpsFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265PpsFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (dependent_slice_segments_enabled_flag)) .|.
                                           (flagBit 1 (output_flag_present_flag)) .|.
                                           (flagBit 2 (sign_data_hiding_enabled_flag)) .|.
                                           (flagBit 3 (cabac_init_present_flag)) .|.
                                           (flagBit 4 (constrained_intra_pred_flag)) .|.
                                           (flagBit 5 (transform_skip_enabled_flag)) .|.
                                           (flagBit 6 (cu_qp_delta_enabled_flag)) .|.
                                           (flagBit 7 (pps_slice_chroma_qp_offsets_present_flag)) .|.
                                           (flagBit 8 (weighted_pred_flag)) .|.
                                           (flagBit 9 (weighted_bipred_flag)) .|.
                                           (flagBit 10 (transquant_bypass_enabled_flag)) .|.
                                           (flagBit 11 (tiles_enabled_flag)) .|.
                                           (flagBit 12 (entropy_coding_sync_enabled_flag)) .|.
                                           (flagBit 13 (uniform_spacing_flag)) .|.
                                           (flagBit 14 (loop_filter_across_tiles_enabled_flag)) .|.
                                           (flagBit 15 (pps_loop_filter_across_slices_enabled_flag)) .|.
                                           (flagBit 16 (deblocking_filter_control_present_flag)) .|.
                                           (flagBit 17 (deblocking_filter_override_enabled_flag)) .|.
                                           (flagBit 18 (pps_deblocking_filter_disabled_flag)) .|.
                                           (flagBit 19 (pps_scaling_list_data_present_flag)) .|.
                                           (flagBit 20 (lists_modification_present_flag)) .|.
                                           (flagBit 21 (slice_segment_header_extension_present_flag)) .|.
                                           (flagBit 22 (pps_extension_present_flag)) .|.
                                           (flagBit 23 (cross_component_prediction_enabled_flag)) .|.
                                           (flagBit 24 (chroma_qp_offset_list_enabled_flag)) .|.
                                           (flagBit 25 (pps_curr_pic_ref_enabled_flag)) .|.
                                           (flagBit 26 (residual_adaptive_colour_transform_enabled_flag)) .|.
                                           (flagBit 27 (pps_slice_act_qp_offsets_present_flag)) .|.
                                           (flagBit 28 (pps_palette_predictor_initializers_present_flag)) .|.
                                           (flagBit 29 (monochrome_palette_flag)) .|.
                                           (flagBit 30 (pps_range_extension_flag))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoH265PpsFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let dependent_slice_segments_enabled_flag = testBit bits 0
    let output_flag_present_flag = testBit bits 1
    let sign_data_hiding_enabled_flag = testBit bits 2
    let cabac_init_present_flag = testBit bits 3
    let constrained_intra_pred_flag = testBit bits 4
    let transform_skip_enabled_flag = testBit bits 5
    let cu_qp_delta_enabled_flag = testBit bits 6
    let pps_slice_chroma_qp_offsets_present_flag = testBit bits 7
    let weighted_pred_flag = testBit bits 8
    let weighted_bipred_flag = testBit bits 9
    let transquant_bypass_enabled_flag = testBit bits 10
    let tiles_enabled_flag = testBit bits 11
    let entropy_coding_sync_enabled_flag = testBit bits 12
    let uniform_spacing_flag = testBit bits 13
    let loop_filter_across_tiles_enabled_flag = testBit bits 14
    let pps_loop_filter_across_slices_enabled_flag = testBit bits 15
    let deblocking_filter_control_present_flag = testBit bits 16
    let deblocking_filter_override_enabled_flag = testBit bits 17
    let pps_deblocking_filter_disabled_flag = testBit bits 18
    let pps_scaling_list_data_present_flag = testBit bits 19
    let lists_modification_present_flag = testBit bits 20
    let slice_segment_header_extension_present_flag = testBit bits 21
    let pps_extension_present_flag = testBit bits 22
    let cross_component_prediction_enabled_flag = testBit bits 23
    let chroma_qp_offset_list_enabled_flag = testBit bits 24
    let pps_curr_pic_ref_enabled_flag = testBit bits 25
    let residual_adaptive_colour_transform_enabled_flag = testBit bits 26
    let pps_slice_act_qp_offsets_present_flag = testBit bits 27
    let pps_palette_predictor_initializers_present_flag = testBit bits 28
    let monochrome_palette_flag = testBit bits 29
    let pps_range_extension_flag = testBit bits 30
    pure $ StdVideoH265PpsFlags
             dependent_slice_segments_enabled_flag
             output_flag_present_flag
             sign_data_hiding_enabled_flag
             cabac_init_present_flag
             constrained_intra_pred_flag
             transform_skip_enabled_flag
             cu_qp_delta_enabled_flag
             pps_slice_chroma_qp_offsets_present_flag
             weighted_pred_flag
             weighted_bipred_flag
             transquant_bypass_enabled_flag
             tiles_enabled_flag
             entropy_coding_sync_enabled_flag
             uniform_spacing_flag
             loop_filter_across_tiles_enabled_flag
             pps_loop_filter_across_slices_enabled_flag
             deblocking_filter_control_present_flag
             deblocking_filter_override_enabled_flag
             pps_deblocking_filter_disabled_flag
             pps_scaling_list_data_present_flag
             lists_modification_present_flag
             slice_segment_header_extension_present_flag
             pps_extension_present_flag
             cross_component_prediction_enabled_flag
             chroma_qp_offset_list_enabled_flag
             pps_curr_pic_ref_enabled_flag
             residual_adaptive_colour_transform_enabled_flag
             pps_slice_act_qp_offsets_present_flag
             pps_palette_predictor_initializers_present_flag
             monochrome_palette_flag
             pps_range_extension_flag

instance Storable StdVideoH265PpsFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoH265PpsFlags where
  zero = StdVideoH265PpsFlags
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
           False
           False


-- No documentation found for TopLevel "StdVideoH265PictureParameterSet"
data StdVideoH265PictureParameterSet = StdVideoH265PictureParameterSet
  { -- No documentation found for Nested "StdVideoH265PictureParameterSet" "flags"
    flags :: StdVideoH265PpsFlags
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "pps_pic_parameter_set_id"
    pps_pic_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "pps_seq_parameter_set_id"
    pps_seq_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "sps_video_parameter_set_id"
    sps_video_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "num_extra_slice_header_bits"
    num_extra_slice_header_bits :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "num_ref_idx_l0_default_active_minus1"
    num_ref_idx_l0_default_active_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "num_ref_idx_l1_default_active_minus1"
    num_ref_idx_l1_default_active_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "init_qp_minus26"
    init_qp_minus26 :: Int8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "diff_cu_qp_delta_depth"
    diff_cu_qp_delta_depth :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "pps_cb_qp_offset"
    pps_cb_qp_offset :: Int8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "pps_cr_qp_offset"
    pps_cr_qp_offset :: Int8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "pps_beta_offset_div2"
    pps_beta_offset_div2 :: Int8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "pps_tc_offset_div2"
    pps_tc_offset_div2 :: Int8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "log2_parallel_merge_level_minus2"
    log2_parallel_merge_level_minus2 :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "log2_max_transform_skip_block_size_minus2"
    log2_max_transform_skip_block_size_minus2 :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "diff_cu_chroma_qp_offset_depth"
    diff_cu_chroma_qp_offset_depth :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "chroma_qp_offset_list_len_minus1"
    chroma_qp_offset_list_len_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "cb_qp_offset_list"
    cb_qp_offset_list :: Vector Int8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "cr_qp_offset_list"
    cr_qp_offset_list :: Vector Int8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "log2_sao_offset_scale_luma"
    log2_sao_offset_scale_luma :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "log2_sao_offset_scale_chroma"
    log2_sao_offset_scale_chroma :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "pps_act_y_qp_offset_plus5"
    pps_act_y_qp_offset_plus5 :: Int8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "pps_act_cb_qp_offset_plus5"
    pps_act_cb_qp_offset_plus5 :: Int8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "pps_act_cr_qp_offset_plus3"
    pps_act_cr_qp_offset_plus3 :: Int8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "pps_num_palette_predictor_initializers"
    pps_num_palette_predictor_initializers :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "luma_bit_depth_entry_minus8"
    luma_bit_depth_entry_minus8 :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "chroma_bit_depth_entry_minus8"
    chroma_bit_depth_entry_minus8 :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "num_tile_columns_minus1"
    num_tile_columns_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "num_tile_rows_minus1"
    num_tile_rows_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "column_width_minus1"
    column_width_minus1 :: Vector Word16
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "row_height_minus1"
    row_height_minus1 :: Vector Word16
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "pScalingLists"
    scalingLists :: Maybe StdVideoH265ScalingLists
  , -- No documentation found for Nested "StdVideoH265PictureParameterSet" "pPredictorPaletteEntries"
    predictorPaletteEntries :: Maybe StdVideoH265PredictorPaletteEntries
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoH265PictureParameterSet)
#endif
deriving instance Show StdVideoH265PictureParameterSet

instance ToCStruct StdVideoH265PictureParameterSet where
  withCStruct x f = allocaBytes 144 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoH265PictureParameterSet{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoH265PpsFlags)) (flags)
    lift $ poke ((p `plusPtr` 4 :: Ptr Word8)) (pps_pic_parameter_set_id)
    lift $ poke ((p `plusPtr` 5 :: Ptr Word8)) (pps_seq_parameter_set_id)
    lift $ poke ((p `plusPtr` 6 :: Ptr Word8)) (sps_video_parameter_set_id)
    lift $ poke ((p `plusPtr` 7 :: Ptr Word8)) (num_extra_slice_header_bits)
    lift $ poke ((p `plusPtr` 8 :: Ptr Word8)) (num_ref_idx_l0_default_active_minus1)
    lift $ poke ((p `plusPtr` 9 :: Ptr Word8)) (num_ref_idx_l1_default_active_minus1)
    lift $ poke ((p `plusPtr` 10 :: Ptr Int8)) (init_qp_minus26)
    lift $ poke ((p `plusPtr` 11 :: Ptr Word8)) (diff_cu_qp_delta_depth)
    lift $ poke ((p `plusPtr` 12 :: Ptr Int8)) (pps_cb_qp_offset)
    lift $ poke ((p `plusPtr` 13 :: Ptr Int8)) (pps_cr_qp_offset)
    lift $ poke ((p `plusPtr` 14 :: Ptr Int8)) (pps_beta_offset_div2)
    lift $ poke ((p `plusPtr` 15 :: Ptr Int8)) (pps_tc_offset_div2)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word8)) (log2_parallel_merge_level_minus2)
    lift $ poke ((p `plusPtr` 17 :: Ptr Word8)) (log2_max_transform_skip_block_size_minus2)
    lift $ poke ((p `plusPtr` 18 :: Ptr Word8)) (diff_cu_chroma_qp_offset_depth)
    lift $ poke ((p `plusPtr` 19 :: Ptr Word8)) (chroma_qp_offset_list_len_minus1)
    let pCb_qp_offset_list = (p `plusPtr` 20 :: Ptr (FixedArray STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE Int8))
    lift $ fillBytes pCb_qp_offset_list 0 6
    lift $ unless ((Data.Vector.length $ (cb_qp_offset_list)) <= STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE) $
      throwIO $ IOError Nothing InvalidArgument "" "cb_qp_offset_list is too long, a maximum of STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE elements are allowed" Nothing Nothing
    lift $ Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pCb_qp_offset_list) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (cb_qp_offset_list)
    let pCr_qp_offset_list = (p `plusPtr` 26 :: Ptr (FixedArray STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE Int8))
    lift $ fillBytes pCr_qp_offset_list 0 6
    lift $ unless ((Data.Vector.length $ (cr_qp_offset_list)) <= STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE) $
      throwIO $ IOError Nothing InvalidArgument "" "cr_qp_offset_list is too long, a maximum of STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE elements are allowed" Nothing Nothing
    lift $ Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pCr_qp_offset_list) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (cr_qp_offset_list)
    lift $ poke ((p `plusPtr` 32 :: Ptr Word8)) (log2_sao_offset_scale_luma)
    lift $ poke ((p `plusPtr` 33 :: Ptr Word8)) (log2_sao_offset_scale_chroma)
    lift $ poke ((p `plusPtr` 34 :: Ptr Int8)) (pps_act_y_qp_offset_plus5)
    lift $ poke ((p `plusPtr` 35 :: Ptr Int8)) (pps_act_cb_qp_offset_plus5)
    lift $ poke ((p `plusPtr` 36 :: Ptr Int8)) (pps_act_cr_qp_offset_plus3)
    lift $ poke ((p `plusPtr` 37 :: Ptr Word8)) (pps_num_palette_predictor_initializers)
    lift $ poke ((p `plusPtr` 38 :: Ptr Word8)) (luma_bit_depth_entry_minus8)
    lift $ poke ((p `plusPtr` 39 :: Ptr Word8)) (chroma_bit_depth_entry_minus8)
    lift $ poke ((p `plusPtr` 40 :: Ptr Word8)) (num_tile_columns_minus1)
    lift $ poke ((p `plusPtr` 41 :: Ptr Word8)) (num_tile_rows_minus1)
    lift $ poke ((p `plusPtr` 42 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 43 :: Ptr Word8)) (0)
    let pColumn_width_minus1 = (p `plusPtr` 44 :: Ptr (FixedArray STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_COLS_LIST_SIZE Word16))
    lift $ fillBytes pColumn_width_minus1 0 38
    lift $ unless ((Data.Vector.length $ (column_width_minus1)) <= STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_COLS_LIST_SIZE) $
      throwIO $ IOError Nothing InvalidArgument "" "column_width_minus1 is too long, a maximum of STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_COLS_LIST_SIZE elements are allowed" Nothing Nothing
    lift $ Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pColumn_width_minus1) `plusPtr` (2 * (i)) :: Ptr Word16) (e)) (column_width_minus1)
    let pRow_height_minus1 = (p `plusPtr` 82 :: Ptr (FixedArray STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_ROWS_LIST_SIZE Word16))
    lift $ fillBytes pRow_height_minus1 0 42
    lift $ unless ((Data.Vector.length $ (row_height_minus1)) <= STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_ROWS_LIST_SIZE) $
      throwIO $ IOError Nothing InvalidArgument "" "row_height_minus1 is too long, a maximum of STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_ROWS_LIST_SIZE elements are allowed" Nothing Nothing
    lift $ Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pRow_height_minus1) `plusPtr` (2 * (i)) :: Ptr Word16) (e)) (row_height_minus1)
    lift $ poke ((p `plusPtr` 124 :: Ptr Word32)) (0)
    pScalingLists'' <- case (scalingLists) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 128 :: Ptr (Ptr StdVideoH265ScalingLists))) pScalingLists''
    pPredictorPaletteEntries'' <- case (predictorPaletteEntries) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 136 :: Ptr (Ptr StdVideoH265PredictorPaletteEntries))) pPredictorPaletteEntries''
    lift $ f
  cStructSize = 144
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoH265PpsFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 7 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 9 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 10 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 11 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 13 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 14 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 15 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 16 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 17 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 18 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 19 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 33 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 34 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 35 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 36 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 37 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 38 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 39 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 40 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 41 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 42 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 43 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 124 :: Ptr Word32)) (0)
    f

instance FromCStruct StdVideoH265PictureParameterSet where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoH265PpsFlags ((p `plusPtr` 0 :: Ptr StdVideoH265PpsFlags))
    pps_pic_parameter_set_id <- peek @Word8 ((p `plusPtr` 4 :: Ptr Word8))
    pps_seq_parameter_set_id <- peek @Word8 ((p `plusPtr` 5 :: Ptr Word8))
    sps_video_parameter_set_id <- peek @Word8 ((p `plusPtr` 6 :: Ptr Word8))
    num_extra_slice_header_bits <- peek @Word8 ((p `plusPtr` 7 :: Ptr Word8))
    num_ref_idx_l0_default_active_minus1 <- peek @Word8 ((p `plusPtr` 8 :: Ptr Word8))
    num_ref_idx_l1_default_active_minus1 <- peek @Word8 ((p `plusPtr` 9 :: Ptr Word8))
    init_qp_minus26 <- peek @Int8 ((p `plusPtr` 10 :: Ptr Int8))
    diff_cu_qp_delta_depth <- peek @Word8 ((p `plusPtr` 11 :: Ptr Word8))
    pps_cb_qp_offset <- peek @Int8 ((p `plusPtr` 12 :: Ptr Int8))
    pps_cr_qp_offset <- peek @Int8 ((p `plusPtr` 13 :: Ptr Int8))
    pps_beta_offset_div2 <- peek @Int8 ((p `plusPtr` 14 :: Ptr Int8))
    pps_tc_offset_div2 <- peek @Int8 ((p `plusPtr` 15 :: Ptr Int8))
    log2_parallel_merge_level_minus2 <- peek @Word8 ((p `plusPtr` 16 :: Ptr Word8))
    log2_max_transform_skip_block_size_minus2 <- peek @Word8 ((p `plusPtr` 17 :: Ptr Word8))
    diff_cu_chroma_qp_offset_depth <- peek @Word8 ((p `plusPtr` 18 :: Ptr Word8))
    chroma_qp_offset_list_len_minus1 <- peek @Word8 ((p `plusPtr` 19 :: Ptr Word8))
    cb_qp_offset_list <- generateM (STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 20 :: Ptr (FixedArray STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    cr_qp_offset_list <- generateM (STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 26 :: Ptr (FixedArray STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    log2_sao_offset_scale_luma <- peek @Word8 ((p `plusPtr` 32 :: Ptr Word8))
    log2_sao_offset_scale_chroma <- peek @Word8 ((p `plusPtr` 33 :: Ptr Word8))
    pps_act_y_qp_offset_plus5 <- peek @Int8 ((p `plusPtr` 34 :: Ptr Int8))
    pps_act_cb_qp_offset_plus5 <- peek @Int8 ((p `plusPtr` 35 :: Ptr Int8))
    pps_act_cr_qp_offset_plus3 <- peek @Int8 ((p `plusPtr` 36 :: Ptr Int8))
    pps_num_palette_predictor_initializers <- peek @Word8 ((p `plusPtr` 37 :: Ptr Word8))
    luma_bit_depth_entry_minus8 <- peek @Word8 ((p `plusPtr` 38 :: Ptr Word8))
    chroma_bit_depth_entry_minus8 <- peek @Word8 ((p `plusPtr` 39 :: Ptr Word8))
    num_tile_columns_minus1 <- peek @Word8 ((p `plusPtr` 40 :: Ptr Word8))
    num_tile_rows_minus1 <- peek @Word8 ((p `plusPtr` 41 :: Ptr Word8))
    column_width_minus1 <- generateM (STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_COLS_LIST_SIZE) (\i -> peek @Word16 (((lowerArrayPtr @Word16 ((p `plusPtr` 44 :: Ptr (FixedArray STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_COLS_LIST_SIZE Word16)))) `advancePtrBytes` (2 * (i)) :: Ptr Word16)))
    row_height_minus1 <- generateM (STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_ROWS_LIST_SIZE) (\i -> peek @Word16 (((lowerArrayPtr @Word16 ((p `plusPtr` 82 :: Ptr (FixedArray STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_ROWS_LIST_SIZE Word16)))) `advancePtrBytes` (2 * (i)) :: Ptr Word16)))
    pScalingLists <- peek @(Ptr StdVideoH265ScalingLists) ((p `plusPtr` 128 :: Ptr (Ptr StdVideoH265ScalingLists)))
    pScalingLists' <- maybePeek (\j -> peekCStruct @StdVideoH265ScalingLists (j)) pScalingLists
    pPredictorPaletteEntries <- peek @(Ptr StdVideoH265PredictorPaletteEntries) ((p `plusPtr` 136 :: Ptr (Ptr StdVideoH265PredictorPaletteEntries)))
    pPredictorPaletteEntries' <- maybePeek (\j -> peekCStruct @StdVideoH265PredictorPaletteEntries (j)) pPredictorPaletteEntries
    pure $ StdVideoH265PictureParameterSet
             flags
             pps_pic_parameter_set_id
             pps_seq_parameter_set_id
             sps_video_parameter_set_id
             num_extra_slice_header_bits
             num_ref_idx_l0_default_active_minus1
             num_ref_idx_l1_default_active_minus1
             init_qp_minus26
             diff_cu_qp_delta_depth
             pps_cb_qp_offset
             pps_cr_qp_offset
             pps_beta_offset_div2
             pps_tc_offset_div2
             log2_parallel_merge_level_minus2
             log2_max_transform_skip_block_size_minus2
             diff_cu_chroma_qp_offset_depth
             chroma_qp_offset_list_len_minus1
             cb_qp_offset_list
             cr_qp_offset_list
             log2_sao_offset_scale_luma
             log2_sao_offset_scale_chroma
             pps_act_y_qp_offset_plus5
             pps_act_cb_qp_offset_plus5
             pps_act_cr_qp_offset_plus3
             pps_num_palette_predictor_initializers
             luma_bit_depth_entry_minus8
             chroma_bit_depth_entry_minus8
             num_tile_columns_minus1
             num_tile_rows_minus1
             column_width_minus1
             row_height_minus1
             pScalingLists'
             pPredictorPaletteEntries'

instance Zero StdVideoH265PictureParameterSet where
  zero = StdVideoH265PictureParameterSet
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
           mempty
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
           Nothing
           Nothing


-- No documentation found for TopLevel "StdVideoH265ChromaFormatIdc"
newtype StdVideoH265ChromaFormatIdc = StdVideoH265ChromaFormatIdc Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoH265ChromaFormatIdc" "STD_VIDEO_H265_CHROMA_FORMAT_IDC_MONOCHROME"
pattern STD_VIDEO_H265_CHROMA_FORMAT_IDC_MONOCHROME = StdVideoH265ChromaFormatIdc 0

-- No documentation found for Nested "StdVideoH265ChromaFormatIdc" "STD_VIDEO_H265_CHROMA_FORMAT_IDC_420"
pattern STD_VIDEO_H265_CHROMA_FORMAT_IDC_420 = StdVideoH265ChromaFormatIdc 1

-- No documentation found for Nested "StdVideoH265ChromaFormatIdc" "STD_VIDEO_H265_CHROMA_FORMAT_IDC_422"
pattern STD_VIDEO_H265_CHROMA_FORMAT_IDC_422 = StdVideoH265ChromaFormatIdc 2

-- No documentation found for Nested "StdVideoH265ChromaFormatIdc" "STD_VIDEO_H265_CHROMA_FORMAT_IDC_444"
pattern STD_VIDEO_H265_CHROMA_FORMAT_IDC_444 = StdVideoH265ChromaFormatIdc 3

-- No documentation found for Nested "StdVideoH265ChromaFormatIdc" "STD_VIDEO_H265_CHROMA_FORMAT_IDC_INVALID"
pattern STD_VIDEO_H265_CHROMA_FORMAT_IDC_INVALID = StdVideoH265ChromaFormatIdc 2147483647

{-# COMPLETE
  STD_VIDEO_H265_CHROMA_FORMAT_IDC_MONOCHROME
  , STD_VIDEO_H265_CHROMA_FORMAT_IDC_420
  , STD_VIDEO_H265_CHROMA_FORMAT_IDC_422
  , STD_VIDEO_H265_CHROMA_FORMAT_IDC_444
  , STD_VIDEO_H265_CHROMA_FORMAT_IDC_INVALID ::
    StdVideoH265ChromaFormatIdc
  #-}

conNameStdVideoH265ChromaFormatIdc :: String
conNameStdVideoH265ChromaFormatIdc = "StdVideoH265ChromaFormatIdc"

enumPrefixStdVideoH265ChromaFormatIdc :: String
enumPrefixStdVideoH265ChromaFormatIdc = "STD_VIDEO_H265_CHROMA_FORMAT_IDC_"

showTableStdVideoH265ChromaFormatIdc :: [(StdVideoH265ChromaFormatIdc, String)]
showTableStdVideoH265ChromaFormatIdc =
  [
    ( STD_VIDEO_H265_CHROMA_FORMAT_IDC_MONOCHROME
    , "MONOCHROME"
    )
  ,
    ( STD_VIDEO_H265_CHROMA_FORMAT_IDC_420
    , "420"
    )
  ,
    ( STD_VIDEO_H265_CHROMA_FORMAT_IDC_422
    , "422"
    )
  ,
    ( STD_VIDEO_H265_CHROMA_FORMAT_IDC_444
    , "444"
    )
  ,
    ( STD_VIDEO_H265_CHROMA_FORMAT_IDC_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH265ChromaFormatIdc where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH265ChromaFormatIdc
      showTableStdVideoH265ChromaFormatIdc
      conNameStdVideoH265ChromaFormatIdc
      (\(StdVideoH265ChromaFormatIdc x) -> x)
      (showsPrec 11)

instance Read StdVideoH265ChromaFormatIdc where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH265ChromaFormatIdc
      showTableStdVideoH265ChromaFormatIdc
      conNameStdVideoH265ChromaFormatIdc
      StdVideoH265ChromaFormatIdc

-- No documentation found for TopLevel "StdVideoH265ProfileIdc"
newtype StdVideoH265ProfileIdc = StdVideoH265ProfileIdc Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- Note that the zero instance does not produce a valid value, passing 'zero' to Vulkan will result in an error

-- No documentation found for Nested "StdVideoH265ProfileIdc" "STD_VIDEO_H265_PROFILE_IDC_MAIN"
pattern STD_VIDEO_H265_PROFILE_IDC_MAIN = StdVideoH265ProfileIdc 1

-- No documentation found for Nested "StdVideoH265ProfileIdc" "STD_VIDEO_H265_PROFILE_IDC_MAIN_10"
pattern STD_VIDEO_H265_PROFILE_IDC_MAIN_10 = StdVideoH265ProfileIdc 2

-- No documentation found for Nested "StdVideoH265ProfileIdc" "STD_VIDEO_H265_PROFILE_IDC_MAIN_STILL_PICTURE"
pattern STD_VIDEO_H265_PROFILE_IDC_MAIN_STILL_PICTURE = StdVideoH265ProfileIdc 3

-- No documentation found for Nested "StdVideoH265ProfileIdc" "STD_VIDEO_H265_PROFILE_IDC_FORMAT_RANGE_EXTENSIONS"
pattern STD_VIDEO_H265_PROFILE_IDC_FORMAT_RANGE_EXTENSIONS = StdVideoH265ProfileIdc 4

-- No documentation found for Nested "StdVideoH265ProfileIdc" "STD_VIDEO_H265_PROFILE_IDC_SCC_EXTENSIONS"
pattern STD_VIDEO_H265_PROFILE_IDC_SCC_EXTENSIONS = StdVideoH265ProfileIdc 9

-- No documentation found for Nested "StdVideoH265ProfileIdc" "STD_VIDEO_H265_PROFILE_IDC_INVALID"
pattern STD_VIDEO_H265_PROFILE_IDC_INVALID = StdVideoH265ProfileIdc 2147483647

{-# COMPLETE
  STD_VIDEO_H265_PROFILE_IDC_MAIN
  , STD_VIDEO_H265_PROFILE_IDC_MAIN_10
  , STD_VIDEO_H265_PROFILE_IDC_MAIN_STILL_PICTURE
  , STD_VIDEO_H265_PROFILE_IDC_FORMAT_RANGE_EXTENSIONS
  , STD_VIDEO_H265_PROFILE_IDC_SCC_EXTENSIONS
  , STD_VIDEO_H265_PROFILE_IDC_INVALID ::
    StdVideoH265ProfileIdc
  #-}

conNameStdVideoH265ProfileIdc :: String
conNameStdVideoH265ProfileIdc = "StdVideoH265ProfileIdc"

enumPrefixStdVideoH265ProfileIdc :: String
enumPrefixStdVideoH265ProfileIdc = "STD_VIDEO_H265_PROFILE_IDC_"

showTableStdVideoH265ProfileIdc :: [(StdVideoH265ProfileIdc, String)]
showTableStdVideoH265ProfileIdc =
  [ (STD_VIDEO_H265_PROFILE_IDC_MAIN, "MAIN")
  ,
    ( STD_VIDEO_H265_PROFILE_IDC_MAIN_10
    , "MAIN_10"
    )
  ,
    ( STD_VIDEO_H265_PROFILE_IDC_MAIN_STILL_PICTURE
    , "MAIN_STILL_PICTURE"
    )
  ,
    ( STD_VIDEO_H265_PROFILE_IDC_FORMAT_RANGE_EXTENSIONS
    , "FORMAT_RANGE_EXTENSIONS"
    )
  ,
    ( STD_VIDEO_H265_PROFILE_IDC_SCC_EXTENSIONS
    , "SCC_EXTENSIONS"
    )
  ,
    ( STD_VIDEO_H265_PROFILE_IDC_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH265ProfileIdc where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH265ProfileIdc
      showTableStdVideoH265ProfileIdc
      conNameStdVideoH265ProfileIdc
      (\(StdVideoH265ProfileIdc x) -> x)
      (showsPrec 11)

instance Read StdVideoH265ProfileIdc where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH265ProfileIdc
      showTableStdVideoH265ProfileIdc
      conNameStdVideoH265ProfileIdc
      StdVideoH265ProfileIdc

-- No documentation found for TopLevel "StdVideoH265LevelIdc"
newtype StdVideoH265LevelIdc = StdVideoH265LevelIdc Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoH265LevelIdc" "STD_VIDEO_H265_LEVEL_IDC_1_0"
pattern STD_VIDEO_H265_LEVEL_IDC_1_0 = StdVideoH265LevelIdc 0

-- No documentation found for Nested "StdVideoH265LevelIdc" "STD_VIDEO_H265_LEVEL_IDC_2_0"
pattern STD_VIDEO_H265_LEVEL_IDC_2_0 = StdVideoH265LevelIdc 1

-- No documentation found for Nested "StdVideoH265LevelIdc" "STD_VIDEO_H265_LEVEL_IDC_2_1"
pattern STD_VIDEO_H265_LEVEL_IDC_2_1 = StdVideoH265LevelIdc 2

-- No documentation found for Nested "StdVideoH265LevelIdc" "STD_VIDEO_H265_LEVEL_IDC_3_0"
pattern STD_VIDEO_H265_LEVEL_IDC_3_0 = StdVideoH265LevelIdc 3

-- No documentation found for Nested "StdVideoH265LevelIdc" "STD_VIDEO_H265_LEVEL_IDC_3_1"
pattern STD_VIDEO_H265_LEVEL_IDC_3_1 = StdVideoH265LevelIdc 4

-- No documentation found for Nested "StdVideoH265LevelIdc" "STD_VIDEO_H265_LEVEL_IDC_4_0"
pattern STD_VIDEO_H265_LEVEL_IDC_4_0 = StdVideoH265LevelIdc 5

-- No documentation found for Nested "StdVideoH265LevelIdc" "STD_VIDEO_H265_LEVEL_IDC_4_1"
pattern STD_VIDEO_H265_LEVEL_IDC_4_1 = StdVideoH265LevelIdc 6

-- No documentation found for Nested "StdVideoH265LevelIdc" "STD_VIDEO_H265_LEVEL_IDC_5_0"
pattern STD_VIDEO_H265_LEVEL_IDC_5_0 = StdVideoH265LevelIdc 7

-- No documentation found for Nested "StdVideoH265LevelIdc" "STD_VIDEO_H265_LEVEL_IDC_5_1"
pattern STD_VIDEO_H265_LEVEL_IDC_5_1 = StdVideoH265LevelIdc 8

-- No documentation found for Nested "StdVideoH265LevelIdc" "STD_VIDEO_H265_LEVEL_IDC_5_2"
pattern STD_VIDEO_H265_LEVEL_IDC_5_2 = StdVideoH265LevelIdc 9

-- No documentation found for Nested "StdVideoH265LevelIdc" "STD_VIDEO_H265_LEVEL_IDC_6_0"
pattern STD_VIDEO_H265_LEVEL_IDC_6_0 = StdVideoH265LevelIdc 10

-- No documentation found for Nested "StdVideoH265LevelIdc" "STD_VIDEO_H265_LEVEL_IDC_6_1"
pattern STD_VIDEO_H265_LEVEL_IDC_6_1 = StdVideoH265LevelIdc 11

-- No documentation found for Nested "StdVideoH265LevelIdc" "STD_VIDEO_H265_LEVEL_IDC_6_2"
pattern STD_VIDEO_H265_LEVEL_IDC_6_2 = StdVideoH265LevelIdc 12

-- No documentation found for Nested "StdVideoH265LevelIdc" "STD_VIDEO_H265_LEVEL_IDC_INVALID"
pattern STD_VIDEO_H265_LEVEL_IDC_INVALID = StdVideoH265LevelIdc 2147483647

{-# COMPLETE
  STD_VIDEO_H265_LEVEL_IDC_1_0
  , STD_VIDEO_H265_LEVEL_IDC_2_0
  , STD_VIDEO_H265_LEVEL_IDC_2_1
  , STD_VIDEO_H265_LEVEL_IDC_3_0
  , STD_VIDEO_H265_LEVEL_IDC_3_1
  , STD_VIDEO_H265_LEVEL_IDC_4_0
  , STD_VIDEO_H265_LEVEL_IDC_4_1
  , STD_VIDEO_H265_LEVEL_IDC_5_0
  , STD_VIDEO_H265_LEVEL_IDC_5_1
  , STD_VIDEO_H265_LEVEL_IDC_5_2
  , STD_VIDEO_H265_LEVEL_IDC_6_0
  , STD_VIDEO_H265_LEVEL_IDC_6_1
  , STD_VIDEO_H265_LEVEL_IDC_6_2
  , STD_VIDEO_H265_LEVEL_IDC_INVALID ::
    StdVideoH265LevelIdc
  #-}

conNameStdVideoH265LevelIdc :: String
conNameStdVideoH265LevelIdc = "StdVideoH265LevelIdc"

enumPrefixStdVideoH265LevelIdc :: String
enumPrefixStdVideoH265LevelIdc = "STD_VIDEO_H265_LEVEL_IDC_"

showTableStdVideoH265LevelIdc :: [(StdVideoH265LevelIdc, String)]
showTableStdVideoH265LevelIdc =
  [ (STD_VIDEO_H265_LEVEL_IDC_1_0, "1_0")
  , (STD_VIDEO_H265_LEVEL_IDC_2_0, "2_0")
  , (STD_VIDEO_H265_LEVEL_IDC_2_1, "2_1")
  , (STD_VIDEO_H265_LEVEL_IDC_3_0, "3_0")
  , (STD_VIDEO_H265_LEVEL_IDC_3_1, "3_1")
  , (STD_VIDEO_H265_LEVEL_IDC_4_0, "4_0")
  , (STD_VIDEO_H265_LEVEL_IDC_4_1, "4_1")
  , (STD_VIDEO_H265_LEVEL_IDC_5_0, "5_0")
  , (STD_VIDEO_H265_LEVEL_IDC_5_1, "5_1")
  , (STD_VIDEO_H265_LEVEL_IDC_5_2, "5_2")
  , (STD_VIDEO_H265_LEVEL_IDC_6_0, "6_0")
  , (STD_VIDEO_H265_LEVEL_IDC_6_1, "6_1")
  , (STD_VIDEO_H265_LEVEL_IDC_6_2, "6_2")
  ,
    ( STD_VIDEO_H265_LEVEL_IDC_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH265LevelIdc where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH265LevelIdc
      showTableStdVideoH265LevelIdc
      conNameStdVideoH265LevelIdc
      (\(StdVideoH265LevelIdc x) -> x)
      (showsPrec 11)

instance Read StdVideoH265LevelIdc where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH265LevelIdc
      showTableStdVideoH265LevelIdc
      conNameStdVideoH265LevelIdc
      StdVideoH265LevelIdc

-- No documentation found for TopLevel "StdVideoH265SliceType"
newtype StdVideoH265SliceType = StdVideoH265SliceType Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoH265SliceType" "STD_VIDEO_H265_SLICE_TYPE_B"
pattern STD_VIDEO_H265_SLICE_TYPE_B = StdVideoH265SliceType 0

-- No documentation found for Nested "StdVideoH265SliceType" "STD_VIDEO_H265_SLICE_TYPE_P"
pattern STD_VIDEO_H265_SLICE_TYPE_P = StdVideoH265SliceType 1

-- No documentation found for Nested "StdVideoH265SliceType" "STD_VIDEO_H265_SLICE_TYPE_I"
pattern STD_VIDEO_H265_SLICE_TYPE_I = StdVideoH265SliceType 2

-- No documentation found for Nested "StdVideoH265SliceType" "STD_VIDEO_H265_SLICE_TYPE_INVALID"
pattern STD_VIDEO_H265_SLICE_TYPE_INVALID = StdVideoH265SliceType 2147483647

{-# COMPLETE
  STD_VIDEO_H265_SLICE_TYPE_B
  , STD_VIDEO_H265_SLICE_TYPE_P
  , STD_VIDEO_H265_SLICE_TYPE_I
  , STD_VIDEO_H265_SLICE_TYPE_INVALID ::
    StdVideoH265SliceType
  #-}

conNameStdVideoH265SliceType :: String
conNameStdVideoH265SliceType = "StdVideoH265SliceType"

enumPrefixStdVideoH265SliceType :: String
enumPrefixStdVideoH265SliceType = "STD_VIDEO_H265_SLICE_TYPE_"

showTableStdVideoH265SliceType :: [(StdVideoH265SliceType, String)]
showTableStdVideoH265SliceType =
  [ (STD_VIDEO_H265_SLICE_TYPE_B, "B")
  , (STD_VIDEO_H265_SLICE_TYPE_P, "P")
  , (STD_VIDEO_H265_SLICE_TYPE_I, "I")
  ,
    ( STD_VIDEO_H265_SLICE_TYPE_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH265SliceType where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH265SliceType
      showTableStdVideoH265SliceType
      conNameStdVideoH265SliceType
      (\(StdVideoH265SliceType x) -> x)
      (showsPrec 11)

instance Read StdVideoH265SliceType where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH265SliceType
      showTableStdVideoH265SliceType
      conNameStdVideoH265SliceType
      StdVideoH265SliceType

-- No documentation found for TopLevel "StdVideoH265PictureType"
newtype StdVideoH265PictureType = StdVideoH265PictureType Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoH265PictureType" "STD_VIDEO_H265_PICTURE_TYPE_P"
pattern STD_VIDEO_H265_PICTURE_TYPE_P = StdVideoH265PictureType 0

-- No documentation found for Nested "StdVideoH265PictureType" "STD_VIDEO_H265_PICTURE_TYPE_B"
pattern STD_VIDEO_H265_PICTURE_TYPE_B = StdVideoH265PictureType 1

-- No documentation found for Nested "StdVideoH265PictureType" "STD_VIDEO_H265_PICTURE_TYPE_I"
pattern STD_VIDEO_H265_PICTURE_TYPE_I = StdVideoH265PictureType 2

-- No documentation found for Nested "StdVideoH265PictureType" "STD_VIDEO_H265_PICTURE_TYPE_IDR"
pattern STD_VIDEO_H265_PICTURE_TYPE_IDR = StdVideoH265PictureType 3

-- No documentation found for Nested "StdVideoH265PictureType" "STD_VIDEO_H265_PICTURE_TYPE_INVALID"
pattern STD_VIDEO_H265_PICTURE_TYPE_INVALID = StdVideoH265PictureType 2147483647

{-# COMPLETE
  STD_VIDEO_H265_PICTURE_TYPE_P
  , STD_VIDEO_H265_PICTURE_TYPE_B
  , STD_VIDEO_H265_PICTURE_TYPE_I
  , STD_VIDEO_H265_PICTURE_TYPE_IDR
  , STD_VIDEO_H265_PICTURE_TYPE_INVALID ::
    StdVideoH265PictureType
  #-}

conNameStdVideoH265PictureType :: String
conNameStdVideoH265PictureType = "StdVideoH265PictureType"

enumPrefixStdVideoH265PictureType :: String
enumPrefixStdVideoH265PictureType = "STD_VIDEO_H265_PICTURE_TYPE_"

showTableStdVideoH265PictureType :: [(StdVideoH265PictureType, String)]
showTableStdVideoH265PictureType =
  [ (STD_VIDEO_H265_PICTURE_TYPE_P, "P")
  , (STD_VIDEO_H265_PICTURE_TYPE_B, "B")
  , (STD_VIDEO_H265_PICTURE_TYPE_I, "I")
  , (STD_VIDEO_H265_PICTURE_TYPE_IDR, "IDR")
  ,
    ( STD_VIDEO_H265_PICTURE_TYPE_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH265PictureType where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH265PictureType
      showTableStdVideoH265PictureType
      conNameStdVideoH265PictureType
      (\(StdVideoH265PictureType x) -> x)
      (showsPrec 11)

instance Read StdVideoH265PictureType where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH265PictureType
      showTableStdVideoH265PictureType
      conNameStdVideoH265PictureType
      StdVideoH265PictureType

-- No documentation found for TopLevel "StdVideoH265AspectRatioIdc"
newtype StdVideoH265AspectRatioIdc = StdVideoH265AspectRatioIdc Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_UNSPECIFIED"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_UNSPECIFIED = StdVideoH265AspectRatioIdc 0

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_SQUARE"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_SQUARE = StdVideoH265AspectRatioIdc 1

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_12_11"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_12_11 = StdVideoH265AspectRatioIdc 2

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_10_11"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_10_11 = StdVideoH265AspectRatioIdc 3

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_16_11"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_16_11 = StdVideoH265AspectRatioIdc 4

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_40_33"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_40_33 = StdVideoH265AspectRatioIdc 5

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_24_11"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_24_11 = StdVideoH265AspectRatioIdc 6

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_20_11"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_20_11 = StdVideoH265AspectRatioIdc 7

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_32_11"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_32_11 = StdVideoH265AspectRatioIdc 8

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_80_33"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_80_33 = StdVideoH265AspectRatioIdc 9

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_18_11"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_18_11 = StdVideoH265AspectRatioIdc 10

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_15_11"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_15_11 = StdVideoH265AspectRatioIdc 11

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_64_33"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_64_33 = StdVideoH265AspectRatioIdc 12

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_160_99"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_160_99 = StdVideoH265AspectRatioIdc 13

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_4_3"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_4_3 = StdVideoH265AspectRatioIdc 14

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_3_2"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_3_2 = StdVideoH265AspectRatioIdc 15

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_2_1"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_2_1 = StdVideoH265AspectRatioIdc 16

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_EXTENDED_SAR"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_EXTENDED_SAR = StdVideoH265AspectRatioIdc 255

-- No documentation found for Nested "StdVideoH265AspectRatioIdc" "STD_VIDEO_H265_ASPECT_RATIO_IDC_INVALID"
pattern STD_VIDEO_H265_ASPECT_RATIO_IDC_INVALID = StdVideoH265AspectRatioIdc 2147483647

{-# COMPLETE
  STD_VIDEO_H265_ASPECT_RATIO_IDC_UNSPECIFIED
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_SQUARE
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_12_11
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_10_11
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_16_11
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_40_33
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_24_11
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_20_11
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_32_11
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_80_33
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_18_11
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_15_11
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_64_33
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_160_99
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_4_3
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_3_2
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_2_1
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_EXTENDED_SAR
  , STD_VIDEO_H265_ASPECT_RATIO_IDC_INVALID ::
    StdVideoH265AspectRatioIdc
  #-}

conNameStdVideoH265AspectRatioIdc :: String
conNameStdVideoH265AspectRatioIdc = "StdVideoH265AspectRatioIdc"

enumPrefixStdVideoH265AspectRatioIdc :: String
enumPrefixStdVideoH265AspectRatioIdc = "STD_VIDEO_H265_ASPECT_RATIO_IDC_"

showTableStdVideoH265AspectRatioIdc :: [(StdVideoH265AspectRatioIdc, String)]
showTableStdVideoH265AspectRatioIdc =
  [
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_UNSPECIFIED
    , "UNSPECIFIED"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_SQUARE
    , "SQUARE"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_12_11
    , "12_11"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_10_11
    , "10_11"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_16_11
    , "16_11"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_40_33
    , "40_33"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_24_11
    , "24_11"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_20_11
    , "20_11"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_32_11
    , "32_11"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_80_33
    , "80_33"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_18_11
    , "18_11"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_15_11
    , "15_11"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_64_33
    , "64_33"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_160_99
    , "160_99"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_4_3
    , "4_3"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_3_2
    , "3_2"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_2_1
    , "2_1"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_EXTENDED_SAR
    , "EXTENDED_SAR"
    )
  ,
    ( STD_VIDEO_H265_ASPECT_RATIO_IDC_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoH265AspectRatioIdc where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoH265AspectRatioIdc
      showTableStdVideoH265AspectRatioIdc
      conNameStdVideoH265AspectRatioIdc
      (\(StdVideoH265AspectRatioIdc x) -> x)
      (showsPrec 11)

instance Read StdVideoH265AspectRatioIdc where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoH265AspectRatioIdc
      showTableStdVideoH265AspectRatioIdc
      conNameStdVideoH265AspectRatioIdc
      StdVideoH265AspectRatioIdc

type STD_VIDEO_H265_CPB_CNT_LIST_SIZE = 32

-- No documentation found for TopLevel "STD_VIDEO_H265_CPB_CNT_LIST_SIZE"
pattern STD_VIDEO_H265_CPB_CNT_LIST_SIZE :: forall a . Integral a => a
pattern STD_VIDEO_H265_CPB_CNT_LIST_SIZE = 32


type STD_VIDEO_H265_SUBLAYERS_LIST_SIZE = 7

-- No documentation found for TopLevel "STD_VIDEO_H265_SUBLAYERS_LIST_SIZE"
pattern STD_VIDEO_H265_SUBLAYERS_LIST_SIZE :: forall a . Integral a => a
pattern STD_VIDEO_H265_SUBLAYERS_LIST_SIZE = 7


type STD_VIDEO_H265_SCALING_LIST_4X4_NUM_LISTS = 6

-- No documentation found for TopLevel "STD_VIDEO_H265_SCALING_LIST_4X4_NUM_LISTS"
pattern STD_VIDEO_H265_SCALING_LIST_4X4_NUM_LISTS :: forall a . Integral a => a
pattern STD_VIDEO_H265_SCALING_LIST_4X4_NUM_LISTS = 6


type STD_VIDEO_H265_SCALING_LIST_4X4_NUM_ELEMENTS = 16

-- No documentation found for TopLevel "STD_VIDEO_H265_SCALING_LIST_4X4_NUM_ELEMENTS"
pattern STD_VIDEO_H265_SCALING_LIST_4X4_NUM_ELEMENTS :: forall a . Integral a => a
pattern STD_VIDEO_H265_SCALING_LIST_4X4_NUM_ELEMENTS = 16


type STD_VIDEO_H265_SCALING_LIST_8X8_NUM_LISTS = 6

-- No documentation found for TopLevel "STD_VIDEO_H265_SCALING_LIST_8X8_NUM_LISTS"
pattern STD_VIDEO_H265_SCALING_LIST_8X8_NUM_LISTS :: forall a . Integral a => a
pattern STD_VIDEO_H265_SCALING_LIST_8X8_NUM_LISTS = 6


type STD_VIDEO_H265_SCALING_LIST_8X8_NUM_ELEMENTS = 64

-- No documentation found for TopLevel "STD_VIDEO_H265_SCALING_LIST_8X8_NUM_ELEMENTS"
pattern STD_VIDEO_H265_SCALING_LIST_8X8_NUM_ELEMENTS :: forall a . Integral a => a
pattern STD_VIDEO_H265_SCALING_LIST_8X8_NUM_ELEMENTS = 64


type STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS = 6

-- No documentation found for TopLevel "STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS"
pattern STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS :: forall a . Integral a => a
pattern STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS = 6


type STD_VIDEO_H265_SCALING_LIST_16X16_NUM_ELEMENTS = 64

-- No documentation found for TopLevel "STD_VIDEO_H265_SCALING_LIST_16X16_NUM_ELEMENTS"
pattern STD_VIDEO_H265_SCALING_LIST_16X16_NUM_ELEMENTS :: forall a . Integral a => a
pattern STD_VIDEO_H265_SCALING_LIST_16X16_NUM_ELEMENTS = 64


type STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS = 2

-- No documentation found for TopLevel "STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS"
pattern STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS :: forall a . Integral a => a
pattern STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS = 2


type STD_VIDEO_H265_SCALING_LIST_32X32_NUM_ELEMENTS = 64

-- No documentation found for TopLevel "STD_VIDEO_H265_SCALING_LIST_32X32_NUM_ELEMENTS"
pattern STD_VIDEO_H265_SCALING_LIST_32X32_NUM_ELEMENTS :: forall a . Integral a => a
pattern STD_VIDEO_H265_SCALING_LIST_32X32_NUM_ELEMENTS = 64


type STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE = 6

-- No documentation found for TopLevel "STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE"
pattern STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE :: forall a . Integral a => a
pattern STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE = 6


type STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_COLS_LIST_SIZE = 19

-- No documentation found for TopLevel "STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_COLS_LIST_SIZE"
pattern STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_COLS_LIST_SIZE :: forall a . Integral a => a
pattern STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_COLS_LIST_SIZE = 19


type STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_ROWS_LIST_SIZE = 21

-- No documentation found for TopLevel "STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_ROWS_LIST_SIZE"
pattern STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_ROWS_LIST_SIZE :: forall a . Integral a => a
pattern STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_ROWS_LIST_SIZE = 21


type STD_VIDEO_H265_PREDICTOR_PALETTE_COMPONENTS_LIST_SIZE = 3

-- No documentation found for TopLevel "STD_VIDEO_H265_PREDICTOR_PALETTE_COMPONENTS_LIST_SIZE"
pattern STD_VIDEO_H265_PREDICTOR_PALETTE_COMPONENTS_LIST_SIZE :: forall a . Integral a => a
pattern STD_VIDEO_H265_PREDICTOR_PALETTE_COMPONENTS_LIST_SIZE = 3


type STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE = 128

-- No documentation found for TopLevel "STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE"
pattern STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE :: forall a . Integral a => a
pattern STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE = 128


type STD_VIDEO_H265_MAX_NUM_LIST_REF = 15

-- No documentation found for TopLevel "STD_VIDEO_H265_MAX_NUM_LIST_REF"
pattern STD_VIDEO_H265_MAX_NUM_LIST_REF :: forall a . Integral a => a
pattern STD_VIDEO_H265_MAX_NUM_LIST_REF = 15


type STD_VIDEO_H265_MAX_CHROMA_PLANES = 2

-- No documentation found for TopLevel "STD_VIDEO_H265_MAX_CHROMA_PLANES"
pattern STD_VIDEO_H265_MAX_CHROMA_PLANES :: forall a . Integral a => a
pattern STD_VIDEO_H265_MAX_CHROMA_PLANES = 2


type STD_VIDEO_H265_MAX_SHORT_TERM_REF_PIC_SETS = 64

-- No documentation found for TopLevel "STD_VIDEO_H265_MAX_SHORT_TERM_REF_PIC_SETS"
pattern STD_VIDEO_H265_MAX_SHORT_TERM_REF_PIC_SETS :: forall a . Integral a => a
pattern STD_VIDEO_H265_MAX_SHORT_TERM_REF_PIC_SETS = 64


type STD_VIDEO_H265_MAX_DPB_SIZE = 16

-- No documentation found for TopLevel "STD_VIDEO_H265_MAX_DPB_SIZE"
pattern STD_VIDEO_H265_MAX_DPB_SIZE :: forall a . Integral a => a
pattern STD_VIDEO_H265_MAX_DPB_SIZE = 16


type STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS = 32

-- No documentation found for TopLevel "STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS"
pattern STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS :: forall a . Integral a => a
pattern STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS = 32


type STD_VIDEO_H265_MAX_LONG_TERM_PICS = 16

-- No documentation found for TopLevel "STD_VIDEO_H265_MAX_LONG_TERM_PICS"
pattern STD_VIDEO_H265_MAX_LONG_TERM_PICS :: forall a . Integral a => a
pattern STD_VIDEO_H265_MAX_LONG_TERM_PICS = 16


type STD_VIDEO_H265_MAX_DELTA_POC = 48

-- No documentation found for TopLevel "STD_VIDEO_H265_MAX_DELTA_POC"
pattern STD_VIDEO_H265_MAX_DELTA_POC :: forall a . Integral a => a
pattern STD_VIDEO_H265_MAX_DELTA_POC = 48


type STD_VIDEO_H265_NO_REFERENCE_PICTURE = 255

-- No documentation found for TopLevel "STD_VIDEO_H265_NO_REFERENCE_PICTURE"
pattern STD_VIDEO_H265_NO_REFERENCE_PICTURE :: forall a . Integral a => a
pattern STD_VIDEO_H265_NO_REFERENCE_PICTURE = 255

