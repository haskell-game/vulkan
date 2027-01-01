{-# language CPP #-}
-- No documentation found for Chapter "H265Encode"
module Vulkan.Video.H265Encode  ( StdVideoEncodeH265WeightTableFlags(..)
                                , StdVideoEncodeH265WeightTable(..)
                                , StdVideoEncodeH265LongTermRefPics(..)
                                , StdVideoEncodeH265SliceSegmentHeaderFlags(..)
                                , StdVideoEncodeH265SliceSegmentHeader(..)
                                , StdVideoEncodeH265ReferenceListsInfoFlags(..)
                                , StdVideoEncodeH265ReferenceListsInfo(..)
                                , StdVideoEncodeH265PictureInfoFlags(..)
                                , StdVideoEncodeH265PictureInfo(..)
                                , StdVideoEncodeH265ReferenceInfoFlags(..)
                                , StdVideoEncodeH265ReferenceInfo(..)
                                , STD_VULKAN_VIDEO_CODEC_H265_ENCODE_SPEC_VERSION
                                , pattern STD_VULKAN_VIDEO_CODEC_H265_ENCODE_SPEC_VERSION
                                , STD_VULKAN_VIDEO_CODEC_H265_ENCODE_EXTENSION_NAME
                                , pattern STD_VULKAN_VIDEO_CODEC_H265_ENCODE_EXTENSION_NAME
                                , STD_VULKAN_VIDEO_CODEC_H265_ENCODE_API_VERSION_1_0_0
                                , pattern STD_VULKAN_VIDEO_CODEC_H265_ENCODE_API_VERSION_1_0_0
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
import Data.Int (Int32)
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
import Vulkan.Video.H265 (STD_VIDEO_H265_MAX_CHROMA_PLANES)
import Vulkan.Video.H265 (STD_VIDEO_H265_MAX_DELTA_POC)
import Vulkan.Video.H265 (STD_VIDEO_H265_MAX_LONG_TERM_PICS)
import Vulkan.Video.H265 (STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS)
import Vulkan.Video.H265 (STD_VIDEO_H265_MAX_NUM_LIST_REF)
import Vulkan.Video.H265 (StdVideoH265PictureType)
import Vulkan.Video.H265 (StdVideoH265ShortTermRefPicSet)
import Vulkan.Video.H265 (StdVideoH265SliceType)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_MAX_CHROMA_PLANES)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_MAX_NUM_LIST_REF)
-- No documentation found for TopLevel "StdVideoEncodeH265WeightTableFlags"
data StdVideoEncodeH265WeightTableFlags = StdVideoEncodeH265WeightTableFlags
  { -- No documentation found for Nested "StdVideoEncodeH265WeightTableFlags" "luma_weight_l0_flag"
    luma_weight_l0_flag :: Word16
  , -- No documentation found for Nested "StdVideoEncodeH265WeightTableFlags" "chroma_weight_l0_flag"
    chroma_weight_l0_flag :: Word16
  , -- No documentation found for Nested "StdVideoEncodeH265WeightTableFlags" "luma_weight_l1_flag"
    luma_weight_l1_flag :: Word16
  , -- No documentation found for Nested "StdVideoEncodeH265WeightTableFlags" "chroma_weight_l1_flag"
    chroma_weight_l1_flag :: Word16
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH265WeightTableFlags)
#endif
deriving instance Show StdVideoEncodeH265WeightTableFlags

instance ToCStruct StdVideoEncodeH265WeightTableFlags where
  withCStruct x f = allocaBytes 8 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH265WeightTableFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word16)) (luma_weight_l0_flag)
    poke ((p `plusPtr` 2 :: Ptr Word16)) (chroma_weight_l0_flag)
    poke ((p `plusPtr` 4 :: Ptr Word16)) (luma_weight_l1_flag)
    poke ((p `plusPtr` 6 :: Ptr Word16)) (chroma_weight_l1_flag)
    f
  cStructSize = 8
  cStructAlignment = 2
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 2 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word16)) (zero)
    f

instance FromCStruct StdVideoEncodeH265WeightTableFlags where
  peekCStruct p = do
    luma_weight_l0_flag <- peek @Word16 ((p `plusPtr` 0 :: Ptr Word16))
    chroma_weight_l0_flag <- peek @Word16 ((p `plusPtr` 2 :: Ptr Word16))
    luma_weight_l1_flag <- peek @Word16 ((p `plusPtr` 4 :: Ptr Word16))
    chroma_weight_l1_flag <- peek @Word16 ((p `plusPtr` 6 :: Ptr Word16))
    pure $ StdVideoEncodeH265WeightTableFlags
             luma_weight_l0_flag
             chroma_weight_l0_flag
             luma_weight_l1_flag
             chroma_weight_l1_flag

instance Storable StdVideoEncodeH265WeightTableFlags where
  sizeOf ~_ = 8
  alignment ~_ = 2
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH265WeightTableFlags where
  zero = StdVideoEncodeH265WeightTableFlags
           zero
           zero
           zero
           zero


-- No documentation found for TopLevel "StdVideoEncodeH265WeightTable"
data StdVideoEncodeH265WeightTable = StdVideoEncodeH265WeightTable
  { -- No documentation found for Nested "StdVideoEncodeH265WeightTable" "flags"
    flags :: StdVideoEncodeH265WeightTableFlags
  , -- No documentation found for Nested "StdVideoEncodeH265WeightTable" "luma_log2_weight_denom"
    luma_log2_weight_denom :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH265WeightTable" "delta_chroma_log2_weight_denom"
    delta_chroma_log2_weight_denom :: Int8
  , -- No documentation found for Nested "StdVideoEncodeH265WeightTable" "delta_luma_weight_l0"
    delta_luma_weight_l0 :: Vector Int8
  , -- No documentation found for Nested "StdVideoEncodeH265WeightTable" "luma_offset_l0"
    luma_offset_l0 :: Vector Int8
  , -- No documentation found for Nested "StdVideoEncodeH265WeightTable" "delta_chroma_weight_l0"
    delta_chroma_weight_l0 :: Vector (Vector Int8)
  , -- No documentation found for Nested "StdVideoEncodeH265WeightTable" "delta_chroma_offset_l0"
    delta_chroma_offset_l0 :: Vector (Vector Int8)
  , -- No documentation found for Nested "StdVideoEncodeH265WeightTable" "delta_luma_weight_l1"
    delta_luma_weight_l1 :: Vector Int8
  , -- No documentation found for Nested "StdVideoEncodeH265WeightTable" "luma_offset_l1"
    luma_offset_l1 :: Vector Int8
  , -- No documentation found for Nested "StdVideoEncodeH265WeightTable" "delta_chroma_weight_l1"
    delta_chroma_weight_l1 :: Vector (Vector Int8)
  , -- No documentation found for Nested "StdVideoEncodeH265WeightTable" "delta_chroma_offset_l1"
    delta_chroma_offset_l1 :: Vector (Vector Int8)
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH265WeightTable)
#endif
deriving instance Show StdVideoEncodeH265WeightTable

instance ToCStruct StdVideoEncodeH265WeightTable where
  withCStruct x f = allocaBytes 190 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH265WeightTable{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH265WeightTableFlags)) (flags)
    poke ((p `plusPtr` 8 :: Ptr Word8)) (luma_log2_weight_denom)
    poke ((p `plusPtr` 9 :: Ptr Int8)) (delta_chroma_log2_weight_denom)
    let pDelta_luma_weight_l0 = (p `plusPtr` 10 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Int8))
    fillBytes pDelta_luma_weight_l0 0 15
    unless ((Data.Vector.length $ (delta_luma_weight_l0)) <= STD_VIDEO_H265_MAX_NUM_LIST_REF) $
      throwIO $ IOError Nothing InvalidArgument "" "delta_luma_weight_l0 is too long, a maximum of STD_VIDEO_H265_MAX_NUM_LIST_REF elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pDelta_luma_weight_l0) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (delta_luma_weight_l0)
    let pLuma_offset_l0 = (p `plusPtr` 25 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Int8))
    fillBytes pLuma_offset_l0 0 15
    unless ((Data.Vector.length $ (luma_offset_l0)) <= STD_VIDEO_H265_MAX_NUM_LIST_REF) $
      throwIO $ IOError Nothing InvalidArgument "" "luma_offset_l0 is too long, a maximum of STD_VIDEO_H265_MAX_NUM_LIST_REF elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pLuma_offset_l0) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (luma_offset_l0)
    let pDelta_chroma_weight_l0 = (p `plusPtr` 40 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF (FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8)))
    fillBytes pDelta_chroma_weight_l0 0 30
    unless ((Data.Vector.length $ (delta_chroma_weight_l0)) <= STD_VIDEO_H265_MAX_NUM_LIST_REF) $
      throwIO $ IOError Nothing InvalidArgument "" "delta_chroma_weight_l0 is too long, a maximum of STD_VIDEO_H265_MAX_NUM_LIST_REF elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> do
      unless ((Data.Vector.length $ (e)) <= STD_VIDEO_H265_MAX_CHROMA_PLANES) $
        throwIO $ IOError Nothing InvalidArgument "" "delta_chroma_weight_l0 is too long, a maximum of STD_VIDEO_H265_MAX_CHROMA_PLANES elements are allowed" Nothing Nothing
      Data.Vector.imapM_ (\i' e' -> poke ((lowerArrayPtr ((lowerArrayPtr pDelta_chroma_weight_l0) `plusPtr` (2 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8))) `plusPtr` (1 * (i')) :: Ptr Int8) (e')) (e)) (delta_chroma_weight_l0)
    let pDelta_chroma_offset_l0 = (p `plusPtr` 70 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF (FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8)))
    fillBytes pDelta_chroma_offset_l0 0 30
    unless ((Data.Vector.length $ (delta_chroma_offset_l0)) <= STD_VIDEO_H265_MAX_NUM_LIST_REF) $
      throwIO $ IOError Nothing InvalidArgument "" "delta_chroma_offset_l0 is too long, a maximum of STD_VIDEO_H265_MAX_NUM_LIST_REF elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> do
      unless ((Data.Vector.length $ (e)) <= STD_VIDEO_H265_MAX_CHROMA_PLANES) $
        throwIO $ IOError Nothing InvalidArgument "" "delta_chroma_offset_l0 is too long, a maximum of STD_VIDEO_H265_MAX_CHROMA_PLANES elements are allowed" Nothing Nothing
      Data.Vector.imapM_ (\i' e' -> poke ((lowerArrayPtr ((lowerArrayPtr pDelta_chroma_offset_l0) `plusPtr` (2 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8))) `plusPtr` (1 * (i')) :: Ptr Int8) (e')) (e)) (delta_chroma_offset_l0)
    let pDelta_luma_weight_l1 = (p `plusPtr` 100 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Int8))
    fillBytes pDelta_luma_weight_l1 0 15
    unless ((Data.Vector.length $ (delta_luma_weight_l1)) <= STD_VIDEO_H265_MAX_NUM_LIST_REF) $
      throwIO $ IOError Nothing InvalidArgument "" "delta_luma_weight_l1 is too long, a maximum of STD_VIDEO_H265_MAX_NUM_LIST_REF elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pDelta_luma_weight_l1) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (delta_luma_weight_l1)
    let pLuma_offset_l1 = (p `plusPtr` 115 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Int8))
    fillBytes pLuma_offset_l1 0 15
    unless ((Data.Vector.length $ (luma_offset_l1)) <= STD_VIDEO_H265_MAX_NUM_LIST_REF) $
      throwIO $ IOError Nothing InvalidArgument "" "luma_offset_l1 is too long, a maximum of STD_VIDEO_H265_MAX_NUM_LIST_REF elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pLuma_offset_l1) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (luma_offset_l1)
    let pDelta_chroma_weight_l1 = (p `plusPtr` 130 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF (FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8)))
    fillBytes pDelta_chroma_weight_l1 0 30
    unless ((Data.Vector.length $ (delta_chroma_weight_l1)) <= STD_VIDEO_H265_MAX_NUM_LIST_REF) $
      throwIO $ IOError Nothing InvalidArgument "" "delta_chroma_weight_l1 is too long, a maximum of STD_VIDEO_H265_MAX_NUM_LIST_REF elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> do
      unless ((Data.Vector.length $ (e)) <= STD_VIDEO_H265_MAX_CHROMA_PLANES) $
        throwIO $ IOError Nothing InvalidArgument "" "delta_chroma_weight_l1 is too long, a maximum of STD_VIDEO_H265_MAX_CHROMA_PLANES elements are allowed" Nothing Nothing
      Data.Vector.imapM_ (\i' e' -> poke ((lowerArrayPtr ((lowerArrayPtr pDelta_chroma_weight_l1) `plusPtr` (2 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8))) `plusPtr` (1 * (i')) :: Ptr Int8) (e')) (e)) (delta_chroma_weight_l1)
    let pDelta_chroma_offset_l1 = (p `plusPtr` 160 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF (FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8)))
    fillBytes pDelta_chroma_offset_l1 0 30
    unless ((Data.Vector.length $ (delta_chroma_offset_l1)) <= STD_VIDEO_H265_MAX_NUM_LIST_REF) $
      throwIO $ IOError Nothing InvalidArgument "" "delta_chroma_offset_l1 is too long, a maximum of STD_VIDEO_H265_MAX_NUM_LIST_REF elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> do
      unless ((Data.Vector.length $ (e)) <= STD_VIDEO_H265_MAX_CHROMA_PLANES) $
        throwIO $ IOError Nothing InvalidArgument "" "delta_chroma_offset_l1 is too long, a maximum of STD_VIDEO_H265_MAX_CHROMA_PLANES elements are allowed" Nothing Nothing
      Data.Vector.imapM_ (\i' e' -> poke ((lowerArrayPtr ((lowerArrayPtr pDelta_chroma_offset_l1) `plusPtr` (2 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8))) `plusPtr` (1 * (i')) :: Ptr Int8) (e')) (e)) (delta_chroma_offset_l1)
    f
  cStructSize = 190
  cStructAlignment = 2
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH265WeightTableFlags)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 9 :: Ptr Int8)) (zero)
    f

instance FromCStruct StdVideoEncodeH265WeightTable where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoEncodeH265WeightTableFlags ((p `plusPtr` 0 :: Ptr StdVideoEncodeH265WeightTableFlags))
    luma_log2_weight_denom <- peek @Word8 ((p `plusPtr` 8 :: Ptr Word8))
    delta_chroma_log2_weight_denom <- peek @Int8 ((p `plusPtr` 9 :: Ptr Int8))
    delta_luma_weight_l0 <- generateM (STD_VIDEO_H265_MAX_NUM_LIST_REF) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 10 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    luma_offset_l0 <- generateM (STD_VIDEO_H265_MAX_NUM_LIST_REF) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 25 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    delta_chroma_weight_l0 <- generateM (STD_VIDEO_H265_MAX_NUM_LIST_REF) (\i -> generateM (STD_VIDEO_H265_MAX_CHROMA_PLANES) (\i' -> peek @Int8 (((lowerArrayPtr @Int8 (((lowerArrayPtr @(FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8) ((p `plusPtr` 40 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF (FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8))))) `advancePtrBytes` (2 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8)))) `advancePtrBytes` (1 * (i')) :: Ptr Int8))))
    delta_chroma_offset_l0 <- generateM (STD_VIDEO_H265_MAX_NUM_LIST_REF) (\i -> generateM (STD_VIDEO_H265_MAX_CHROMA_PLANES) (\i' -> peek @Int8 (((lowerArrayPtr @Int8 (((lowerArrayPtr @(FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8) ((p `plusPtr` 70 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF (FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8))))) `advancePtrBytes` (2 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8)))) `advancePtrBytes` (1 * (i')) :: Ptr Int8))))
    delta_luma_weight_l1 <- generateM (STD_VIDEO_H265_MAX_NUM_LIST_REF) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 100 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    luma_offset_l1 <- generateM (STD_VIDEO_H265_MAX_NUM_LIST_REF) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 115 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    delta_chroma_weight_l1 <- generateM (STD_VIDEO_H265_MAX_NUM_LIST_REF) (\i -> generateM (STD_VIDEO_H265_MAX_CHROMA_PLANES) (\i' -> peek @Int8 (((lowerArrayPtr @Int8 (((lowerArrayPtr @(FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8) ((p `plusPtr` 130 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF (FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8))))) `advancePtrBytes` (2 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8)))) `advancePtrBytes` (1 * (i')) :: Ptr Int8))))
    delta_chroma_offset_l1 <- generateM (STD_VIDEO_H265_MAX_NUM_LIST_REF) (\i -> generateM (STD_VIDEO_H265_MAX_CHROMA_PLANES) (\i' -> peek @Int8 (((lowerArrayPtr @Int8 (((lowerArrayPtr @(FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8) ((p `plusPtr` 160 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF (FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8))))) `advancePtrBytes` (2 * (i)) :: Ptr (FixedArray STD_VIDEO_H265_MAX_CHROMA_PLANES Int8)))) `advancePtrBytes` (1 * (i')) :: Ptr Int8))))
    pure $ StdVideoEncodeH265WeightTable
             flags
             luma_log2_weight_denom
             delta_chroma_log2_weight_denom
             delta_luma_weight_l0
             luma_offset_l0
             delta_chroma_weight_l0
             delta_chroma_offset_l0
             delta_luma_weight_l1
             luma_offset_l1
             delta_chroma_weight_l1
             delta_chroma_offset_l1

instance Storable StdVideoEncodeH265WeightTable where
  sizeOf ~_ = 190
  alignment ~_ = 2
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH265WeightTable where
  zero = StdVideoEncodeH265WeightTable
           zero
           zero
           zero
           mempty
           mempty
           mempty
           mempty
           mempty
           mempty
           mempty
           mempty


-- No documentation found for TopLevel "StdVideoEncodeH265LongTermRefPics"
data StdVideoEncodeH265LongTermRefPics = StdVideoEncodeH265LongTermRefPics
  { -- No documentation found for Nested "StdVideoEncodeH265LongTermRefPics" "num_long_term_sps"
    num_long_term_sps :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH265LongTermRefPics" "num_long_term_pics"
    num_long_term_pics :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH265LongTermRefPics" "lt_idx_sps"
    lt_idx_sps :: ByteString
  , -- No documentation found for Nested "StdVideoEncodeH265LongTermRefPics" "poc_lsb_lt"
    poc_lsb_lt :: ByteString
  , -- No documentation found for Nested "StdVideoEncodeH265LongTermRefPics" "used_by_curr_pic_lt_flag"
    used_by_curr_pic_lt_flag :: Word16
  , -- No documentation found for Nested "StdVideoEncodeH265LongTermRefPics" "delta_poc_msb_present_flag"
    delta_poc_msb_present_flag :: ByteString
  , -- No documentation found for Nested "StdVideoEncodeH265LongTermRefPics" "delta_poc_msb_cycle_lt"
    delta_poc_msb_cycle_lt :: ByteString
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH265LongTermRefPics)
#endif
deriving instance Show StdVideoEncodeH265LongTermRefPics

instance ToCStruct StdVideoEncodeH265LongTermRefPics where
  withCStruct x f = allocaBytes 148 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH265LongTermRefPics{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word8)) (num_long_term_sps)
    poke ((p `plusPtr` 1 :: Ptr Word8)) (num_long_term_pics)
    pokeFixedLengthByteString ((p `plusPtr` 2 :: Ptr (FixedArray STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS Word8))) (lt_idx_sps)
    pokeFixedLengthByteString ((p `plusPtr` 34 :: Ptr (FixedArray STD_VIDEO_H265_MAX_LONG_TERM_PICS Word8))) (poc_lsb_lt)
    poke ((p `plusPtr` 50 :: Ptr Word16)) (used_by_curr_pic_lt_flag)
    pokeFixedLengthByteString ((p `plusPtr` 52 :: Ptr (FixedArray STD_VIDEO_H265_MAX_DELTA_POC Word8))) (delta_poc_msb_present_flag)
    pokeFixedLengthByteString ((p `plusPtr` 100 :: Ptr (FixedArray STD_VIDEO_H265_MAX_DELTA_POC Word8))) (delta_poc_msb_cycle_lt)
    f
  cStructSize = 148
  cStructAlignment = 2
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 1 :: Ptr Word8)) (zero)
    pokeFixedLengthByteString ((p `plusPtr` 2 :: Ptr (FixedArray STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 34 :: Ptr (FixedArray STD_VIDEO_H265_MAX_LONG_TERM_PICS Word8))) (mempty)
    poke ((p `plusPtr` 50 :: Ptr Word16)) (zero)
    pokeFixedLengthByteString ((p `plusPtr` 52 :: Ptr (FixedArray STD_VIDEO_H265_MAX_DELTA_POC Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 100 :: Ptr (FixedArray STD_VIDEO_H265_MAX_DELTA_POC Word8))) (mempty)
    f

instance FromCStruct StdVideoEncodeH265LongTermRefPics where
  peekCStruct p = do
    num_long_term_sps <- peek @Word8 ((p `plusPtr` 0 :: Ptr Word8))
    num_long_term_pics <- peek @Word8 ((p `plusPtr` 1 :: Ptr Word8))
    lt_idx_sps <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 2 :: Ptr (FixedArray STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS Word8)))
    poc_lsb_lt <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 34 :: Ptr (FixedArray STD_VIDEO_H265_MAX_LONG_TERM_PICS Word8)))
    used_by_curr_pic_lt_flag <- peek @Word16 ((p `plusPtr` 50 :: Ptr Word16))
    delta_poc_msb_present_flag <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 52 :: Ptr (FixedArray STD_VIDEO_H265_MAX_DELTA_POC Word8)))
    delta_poc_msb_cycle_lt <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 100 :: Ptr (FixedArray STD_VIDEO_H265_MAX_DELTA_POC Word8)))
    pure $ StdVideoEncodeH265LongTermRefPics
             num_long_term_sps
             num_long_term_pics
             lt_idx_sps
             poc_lsb_lt
             used_by_curr_pic_lt_flag
             delta_poc_msb_present_flag
             delta_poc_msb_cycle_lt

instance Storable StdVideoEncodeH265LongTermRefPics where
  sizeOf ~_ = 148
  alignment ~_ = 2
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH265LongTermRefPics where
  zero = StdVideoEncodeH265LongTermRefPics
           zero
           zero
           mempty
           mempty
           zero
           mempty
           mempty


-- No documentation found for TopLevel "StdVideoEncodeH265SliceSegmentHeaderFlags"
data StdVideoEncodeH265SliceSegmentHeaderFlags = StdVideoEncodeH265SliceSegmentHeaderFlags
  { -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeaderFlags" "first_slice_segment_in_pic_flag"
    first_slice_segment_in_pic_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeaderFlags" "dependent_slice_segment_flag"
    dependent_slice_segment_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeaderFlags" "slice_sao_luma_flag"
    slice_sao_luma_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeaderFlags" "slice_sao_chroma_flag"
    slice_sao_chroma_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeaderFlags" "num_ref_idx_active_override_flag"
    num_ref_idx_active_override_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeaderFlags" "mvd_l1_zero_flag"
    mvd_l1_zero_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeaderFlags" "cabac_init_flag"
    cabac_init_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeaderFlags" "cu_chroma_qp_offset_enabled_flag"
    cu_chroma_qp_offset_enabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeaderFlags" "deblocking_filter_override_flag"
    deblocking_filter_override_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeaderFlags" "slice_deblocking_filter_disabled_flag"
    slice_deblocking_filter_disabled_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeaderFlags" "collocated_from_l0_flag"
    collocated_from_l0_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeaderFlags" "slice_loop_filter_across_slices_enabled_flag"
    slice_loop_filter_across_slices_enabled_flag :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH265SliceSegmentHeaderFlags)
#endif
deriving instance Show StdVideoEncodeH265SliceSegmentHeaderFlags

instance ToCStruct StdVideoEncodeH265SliceSegmentHeaderFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH265SliceSegmentHeaderFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (first_slice_segment_in_pic_flag)) .|.
                                           (flagBit 1 (dependent_slice_segment_flag)) .|.
                                           (flagBit 2 (slice_sao_luma_flag)) .|.
                                           (flagBit 3 (slice_sao_chroma_flag)) .|.
                                           (flagBit 4 (num_ref_idx_active_override_flag)) .|.
                                           (flagBit 5 (mvd_l1_zero_flag)) .|.
                                           (flagBit 6 (cabac_init_flag)) .|.
                                           (flagBit 7 (cu_chroma_qp_offset_enabled_flag)) .|.
                                           (flagBit 8 (deblocking_filter_override_flag)) .|.
                                           (flagBit 9 (slice_deblocking_filter_disabled_flag)) .|.
                                           (flagBit 10 (collocated_from_l0_flag)) .|.
                                           (flagBit 11 (slice_loop_filter_across_slices_enabled_flag))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoEncodeH265SliceSegmentHeaderFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let first_slice_segment_in_pic_flag = testBit bits 0
    let dependent_slice_segment_flag = testBit bits 1
    let slice_sao_luma_flag = testBit bits 2
    let slice_sao_chroma_flag = testBit bits 3
    let num_ref_idx_active_override_flag = testBit bits 4
    let mvd_l1_zero_flag = testBit bits 5
    let cabac_init_flag = testBit bits 6
    let cu_chroma_qp_offset_enabled_flag = testBit bits 7
    let deblocking_filter_override_flag = testBit bits 8
    let slice_deblocking_filter_disabled_flag = testBit bits 9
    let collocated_from_l0_flag = testBit bits 10
    let slice_loop_filter_across_slices_enabled_flag = testBit bits 11
    pure $ StdVideoEncodeH265SliceSegmentHeaderFlags
             first_slice_segment_in_pic_flag
             dependent_slice_segment_flag
             slice_sao_luma_flag
             slice_sao_chroma_flag
             num_ref_idx_active_override_flag
             mvd_l1_zero_flag
             cabac_init_flag
             cu_chroma_qp_offset_enabled_flag
             deblocking_filter_override_flag
             slice_deblocking_filter_disabled_flag
             collocated_from_l0_flag
             slice_loop_filter_across_slices_enabled_flag

instance Storable StdVideoEncodeH265SliceSegmentHeaderFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH265SliceSegmentHeaderFlags where
  zero = StdVideoEncodeH265SliceSegmentHeaderFlags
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


-- No documentation found for TopLevel "StdVideoEncodeH265SliceSegmentHeader"
data StdVideoEncodeH265SliceSegmentHeader = StdVideoEncodeH265SliceSegmentHeader
  { -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeader" "flags"
    flags :: StdVideoEncodeH265SliceSegmentHeaderFlags
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeader" "slice_type"
    slice_type :: StdVideoH265SliceType
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeader" "slice_segment_address"
    slice_segment_address :: Word32
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeader" "collocated_ref_idx"
    collocated_ref_idx :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeader" "MaxNumMergeCand"
    maxNumMergeCand :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeader" "slice_cb_qp_offset"
    slice_cb_qp_offset :: Int8
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeader" "slice_cr_qp_offset"
    slice_cr_qp_offset :: Int8
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeader" "slice_beta_offset_div2"
    slice_beta_offset_div2 :: Int8
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeader" "slice_tc_offset_div2"
    slice_tc_offset_div2 :: Int8
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeader" "slice_act_y_qp_offset"
    slice_act_y_qp_offset :: Int8
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeader" "slice_act_cb_qp_offset"
    slice_act_cb_qp_offset :: Int8
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeader" "slice_act_cr_qp_offset"
    slice_act_cr_qp_offset :: Int8
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeader" "slice_qp_delta"
    slice_qp_delta :: Int8
  , -- No documentation found for Nested "StdVideoEncodeH265SliceSegmentHeader" "pWeightTable"
    weightTable :: Maybe StdVideoEncodeH265WeightTable
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH265SliceSegmentHeader)
#endif
deriving instance Show StdVideoEncodeH265SliceSegmentHeader

instance ToCStruct StdVideoEncodeH265SliceSegmentHeader where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH265SliceSegmentHeader{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH265SliceSegmentHeaderFlags)) (flags)
    lift $ poke ((p `plusPtr` 4 :: Ptr StdVideoH265SliceType)) (slice_type)
    lift $ poke ((p `plusPtr` 8 :: Ptr Word32)) (slice_segment_address)
    lift $ poke ((p `plusPtr` 12 :: Ptr Word8)) (collocated_ref_idx)
    lift $ poke ((p `plusPtr` 13 :: Ptr Word8)) (maxNumMergeCand)
    lift $ poke ((p `plusPtr` 14 :: Ptr Int8)) (slice_cb_qp_offset)
    lift $ poke ((p `plusPtr` 15 :: Ptr Int8)) (slice_cr_qp_offset)
    lift $ poke ((p `plusPtr` 16 :: Ptr Int8)) (slice_beta_offset_div2)
    lift $ poke ((p `plusPtr` 17 :: Ptr Int8)) (slice_tc_offset_div2)
    lift $ poke ((p `plusPtr` 18 :: Ptr Int8)) (slice_act_y_qp_offset)
    lift $ poke ((p `plusPtr` 19 :: Ptr Int8)) (slice_act_cb_qp_offset)
    lift $ poke ((p `plusPtr` 20 :: Ptr Int8)) (slice_act_cr_qp_offset)
    lift $ poke ((p `plusPtr` 21 :: Ptr Int8)) (slice_qp_delta)
    lift $ poke ((p `plusPtr` 22 :: Ptr Word16)) (0)
    pWeightTable'' <- case (weightTable) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoEncodeH265WeightTable))) pWeightTable''
    lift $ f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH265SliceSegmentHeaderFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr StdVideoH265SliceType)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 13 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 14 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 15 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 16 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 17 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 18 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 19 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 21 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 22 :: Ptr Word16)) (0)
    f

instance FromCStruct StdVideoEncodeH265SliceSegmentHeader where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoEncodeH265SliceSegmentHeaderFlags ((p `plusPtr` 0 :: Ptr StdVideoEncodeH265SliceSegmentHeaderFlags))
    slice_type <- peek @StdVideoH265SliceType ((p `plusPtr` 4 :: Ptr StdVideoH265SliceType))
    slice_segment_address <- peek @Word32 ((p `plusPtr` 8 :: Ptr Word32))
    collocated_ref_idx <- peek @Word8 ((p `plusPtr` 12 :: Ptr Word8))
    maxNumMergeCand <- peek @Word8 ((p `plusPtr` 13 :: Ptr Word8))
    slice_cb_qp_offset <- peek @Int8 ((p `plusPtr` 14 :: Ptr Int8))
    slice_cr_qp_offset <- peek @Int8 ((p `plusPtr` 15 :: Ptr Int8))
    slice_beta_offset_div2 <- peek @Int8 ((p `plusPtr` 16 :: Ptr Int8))
    slice_tc_offset_div2 <- peek @Int8 ((p `plusPtr` 17 :: Ptr Int8))
    slice_act_y_qp_offset <- peek @Int8 ((p `plusPtr` 18 :: Ptr Int8))
    slice_act_cb_qp_offset <- peek @Int8 ((p `plusPtr` 19 :: Ptr Int8))
    slice_act_cr_qp_offset <- peek @Int8 ((p `plusPtr` 20 :: Ptr Int8))
    slice_qp_delta <- peek @Int8 ((p `plusPtr` 21 :: Ptr Int8))
    pWeightTable <- peek @(Ptr StdVideoEncodeH265WeightTable) ((p `plusPtr` 24 :: Ptr (Ptr StdVideoEncodeH265WeightTable)))
    pWeightTable' <- maybePeek (\j -> peekCStruct @StdVideoEncodeH265WeightTable (j)) pWeightTable
    pure $ StdVideoEncodeH265SliceSegmentHeader
             flags
             slice_type
             slice_segment_address
             collocated_ref_idx
             maxNumMergeCand
             slice_cb_qp_offset
             slice_cr_qp_offset
             slice_beta_offset_div2
             slice_tc_offset_div2
             slice_act_y_qp_offset
             slice_act_cb_qp_offset
             slice_act_cr_qp_offset
             slice_qp_delta
             pWeightTable'

instance Zero StdVideoEncodeH265SliceSegmentHeader where
  zero = StdVideoEncodeH265SliceSegmentHeader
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


-- No documentation found for TopLevel "StdVideoEncodeH265ReferenceListsInfoFlags"
data StdVideoEncodeH265ReferenceListsInfoFlags = StdVideoEncodeH265ReferenceListsInfoFlags
  { -- No documentation found for Nested "StdVideoEncodeH265ReferenceListsInfoFlags" "ref_pic_list_modification_flag_l0"
    ref_pic_list_modification_flag_l0 :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265ReferenceListsInfoFlags" "ref_pic_list_modification_flag_l1"
    ref_pic_list_modification_flag_l1 :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH265ReferenceListsInfoFlags)
#endif
deriving instance Show StdVideoEncodeH265ReferenceListsInfoFlags

instance ToCStruct StdVideoEncodeH265ReferenceListsInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH265ReferenceListsInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (ref_pic_list_modification_flag_l0)) .|.
                                           (flagBit 1 (ref_pic_list_modification_flag_l1))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoEncodeH265ReferenceListsInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let ref_pic_list_modification_flag_l0 = testBit bits 0
    let ref_pic_list_modification_flag_l1 = testBit bits 1
    pure $ StdVideoEncodeH265ReferenceListsInfoFlags
             ref_pic_list_modification_flag_l0 ref_pic_list_modification_flag_l1

instance Storable StdVideoEncodeH265ReferenceListsInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH265ReferenceListsInfoFlags where
  zero = StdVideoEncodeH265ReferenceListsInfoFlags
           False
           False


-- No documentation found for TopLevel "StdVideoEncodeH265ReferenceListsInfo"
data StdVideoEncodeH265ReferenceListsInfo = StdVideoEncodeH265ReferenceListsInfo
  { -- No documentation found for Nested "StdVideoEncodeH265ReferenceListsInfo" "flags"
    flags :: StdVideoEncodeH265ReferenceListsInfoFlags
  , -- No documentation found for Nested "StdVideoEncodeH265ReferenceListsInfo" "num_ref_idx_l0_active_minus1"
    num_ref_idx_l0_active_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH265ReferenceListsInfo" "num_ref_idx_l1_active_minus1"
    num_ref_idx_l1_active_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH265ReferenceListsInfo" "RefPicList0"
    refPicList0 :: ByteString
  , -- No documentation found for Nested "StdVideoEncodeH265ReferenceListsInfo" "RefPicList1"
    refPicList1 :: ByteString
  , -- No documentation found for Nested "StdVideoEncodeH265ReferenceListsInfo" "list_entry_l0"
    list_entry_l0 :: ByteString
  , -- No documentation found for Nested "StdVideoEncodeH265ReferenceListsInfo" "list_entry_l1"
    list_entry_l1 :: ByteString
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH265ReferenceListsInfo)
#endif
deriving instance Show StdVideoEncodeH265ReferenceListsInfo

instance ToCStruct StdVideoEncodeH265ReferenceListsInfo where
  withCStruct x f = allocaBytes 68 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH265ReferenceListsInfo{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH265ReferenceListsInfoFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (num_ref_idx_l0_active_minus1)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (num_ref_idx_l1_active_minus1)
    pokeFixedLengthByteString ((p `plusPtr` 6 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Word8))) (refPicList0)
    pokeFixedLengthByteString ((p `plusPtr` 21 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Word8))) (refPicList1)
    pokeFixedLengthByteString ((p `plusPtr` 36 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Word8))) (list_entry_l0)
    pokeFixedLengthByteString ((p `plusPtr` 51 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Word8))) (list_entry_l1)
    f
  cStructSize = 68
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH265ReferenceListsInfoFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (zero)
    pokeFixedLengthByteString ((p `plusPtr` 6 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 21 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 36 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 51 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Word8))) (mempty)
    f

instance FromCStruct StdVideoEncodeH265ReferenceListsInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoEncodeH265ReferenceListsInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoEncodeH265ReferenceListsInfoFlags))
    num_ref_idx_l0_active_minus1 <- peek @Word8 ((p `plusPtr` 4 :: Ptr Word8))
    num_ref_idx_l1_active_minus1 <- peek @Word8 ((p `plusPtr` 5 :: Ptr Word8))
    refPicList0 <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 6 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Word8)))
    refPicList1 <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 21 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Word8)))
    list_entry_l0 <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 36 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Word8)))
    list_entry_l1 <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 51 :: Ptr (FixedArray STD_VIDEO_H265_MAX_NUM_LIST_REF Word8)))
    pure $ StdVideoEncodeH265ReferenceListsInfo
             flags
             num_ref_idx_l0_active_minus1
             num_ref_idx_l1_active_minus1
             refPicList0
             refPicList1
             list_entry_l0
             list_entry_l1

instance Storable StdVideoEncodeH265ReferenceListsInfo where
  sizeOf ~_ = 68
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH265ReferenceListsInfo where
  zero = StdVideoEncodeH265ReferenceListsInfo
           zero
           zero
           zero
           mempty
           mempty
           mempty
           mempty


-- No documentation found for TopLevel "StdVideoEncodeH265PictureInfoFlags"
data StdVideoEncodeH265PictureInfoFlags = StdVideoEncodeH265PictureInfoFlags
  { -- No documentation found for Nested "StdVideoEncodeH265PictureInfoFlags" "is_reference"
    is_reference :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfoFlags" "IrapPicFlag"
    irapPicFlag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfoFlags" "used_for_long_term_reference"
    used_for_long_term_reference :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfoFlags" "discardable_flag"
    discardable_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfoFlags" "cross_layer_bla_flag"
    cross_layer_bla_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfoFlags" "pic_output_flag"
    pic_output_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfoFlags" "no_output_of_prior_pics_flag"
    no_output_of_prior_pics_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfoFlags" "short_term_ref_pic_set_sps_flag"
    short_term_ref_pic_set_sps_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfoFlags" "slice_temporal_mvp_enabled_flag"
    slice_temporal_mvp_enabled_flag :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH265PictureInfoFlags)
#endif
deriving instance Show StdVideoEncodeH265PictureInfoFlags

instance ToCStruct StdVideoEncodeH265PictureInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH265PictureInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (is_reference)) .|.
                                           (flagBit 1 (irapPicFlag)) .|.
                                           (flagBit 2 (used_for_long_term_reference)) .|.
                                           (flagBit 3 (discardable_flag)) .|.
                                           (flagBit 4 (cross_layer_bla_flag)) .|.
                                           (flagBit 5 (pic_output_flag)) .|.
                                           (flagBit 6 (no_output_of_prior_pics_flag)) .|.
                                           (flagBit 7 (short_term_ref_pic_set_sps_flag)) .|.
                                           (flagBit 8 (slice_temporal_mvp_enabled_flag))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoEncodeH265PictureInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let is_reference = testBit bits 0
    let irapPicFlag = testBit bits 1
    let used_for_long_term_reference = testBit bits 2
    let discardable_flag = testBit bits 3
    let cross_layer_bla_flag = testBit bits 4
    let pic_output_flag = testBit bits 5
    let no_output_of_prior_pics_flag = testBit bits 6
    let short_term_ref_pic_set_sps_flag = testBit bits 7
    let slice_temporal_mvp_enabled_flag = testBit bits 8
    pure $ StdVideoEncodeH265PictureInfoFlags
             is_reference
             irapPicFlag
             used_for_long_term_reference
             discardable_flag
             cross_layer_bla_flag
             pic_output_flag
             no_output_of_prior_pics_flag
             short_term_ref_pic_set_sps_flag
             slice_temporal_mvp_enabled_flag

instance Storable StdVideoEncodeH265PictureInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH265PictureInfoFlags where
  zero = StdVideoEncodeH265PictureInfoFlags
           False
           False
           False
           False
           False
           False
           False
           False
           False


-- No documentation found for TopLevel "StdVideoEncodeH265PictureInfo"
data StdVideoEncodeH265PictureInfo = StdVideoEncodeH265PictureInfo
  { -- No documentation found for Nested "StdVideoEncodeH265PictureInfo" "flags"
    flags :: StdVideoEncodeH265PictureInfoFlags
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfo" "pic_type"
    pic_type :: StdVideoH265PictureType
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfo" "sps_video_parameter_set_id"
    sps_video_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfo" "pps_seq_parameter_set_id"
    pps_seq_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfo" "pps_pic_parameter_set_id"
    pps_pic_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfo" "short_term_ref_pic_set_idx"
    short_term_ref_pic_set_idx :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfo" "PicOrderCntVal"
    picOrderCntVal :: Int32
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfo" "TemporalId"
    temporalId :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfo" "pRefLists"
    refLists :: Maybe StdVideoEncodeH265ReferenceListsInfo
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfo" "pShortTermRefPicSet"
    shortTermRefPicSet :: Maybe StdVideoH265ShortTermRefPicSet
  , -- No documentation found for Nested "StdVideoEncodeH265PictureInfo" "pLongTermRefPics"
    longTermRefPics :: Maybe StdVideoEncodeH265LongTermRefPics
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH265PictureInfo)
#endif
deriving instance Show StdVideoEncodeH265PictureInfo

instance ToCStruct StdVideoEncodeH265PictureInfo where
  withCStruct x f = allocaBytes 48 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH265PictureInfo{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH265PictureInfoFlags)) (flags)
    lift $ poke ((p `plusPtr` 4 :: Ptr StdVideoH265PictureType)) (pic_type)
    lift $ poke ((p `plusPtr` 8 :: Ptr Word8)) (sps_video_parameter_set_id)
    lift $ poke ((p `plusPtr` 9 :: Ptr Word8)) (pps_seq_parameter_set_id)
    lift $ poke ((p `plusPtr` 10 :: Ptr Word8)) (pps_pic_parameter_set_id)
    lift $ poke ((p `plusPtr` 11 :: Ptr Word8)) (short_term_ref_pic_set_idx)
    lift $ poke ((p `plusPtr` 12 :: Ptr Int32)) (picOrderCntVal)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word8)) (temporalId)
    lift $ poke ((p `plusPtr` 17 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 18 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 19 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 21 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 22 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 23 :: Ptr Word8)) (0)
    pRefLists'' <- case (refLists) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoEncodeH265ReferenceListsInfo))) pRefLists''
    pShortTermRefPicSet'' <- case (shortTermRefPicSet) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr StdVideoH265ShortTermRefPicSet))) pShortTermRefPicSet''
    pLongTermRefPics'' <- case (longTermRefPics) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 40 :: Ptr (Ptr StdVideoEncodeH265LongTermRefPics))) pLongTermRefPics''
    lift $ f
  cStructSize = 48
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH265PictureInfoFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr StdVideoH265PictureType)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 9 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 10 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 11 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Int32)) (zero)
    poke ((p `plusPtr` 16 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 17 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 18 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 19 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 20 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 21 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 22 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 23 :: Ptr Word8)) (0)
    f

instance FromCStruct StdVideoEncodeH265PictureInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoEncodeH265PictureInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoEncodeH265PictureInfoFlags))
    pic_type <- peek @StdVideoH265PictureType ((p `plusPtr` 4 :: Ptr StdVideoH265PictureType))
    sps_video_parameter_set_id <- peek @Word8 ((p `plusPtr` 8 :: Ptr Word8))
    pps_seq_parameter_set_id <- peek @Word8 ((p `plusPtr` 9 :: Ptr Word8))
    pps_pic_parameter_set_id <- peek @Word8 ((p `plusPtr` 10 :: Ptr Word8))
    short_term_ref_pic_set_idx <- peek @Word8 ((p `plusPtr` 11 :: Ptr Word8))
    picOrderCntVal <- peek @Int32 ((p `plusPtr` 12 :: Ptr Int32))
    temporalId <- peek @Word8 ((p `plusPtr` 16 :: Ptr Word8))
    pRefLists <- peek @(Ptr StdVideoEncodeH265ReferenceListsInfo) ((p `plusPtr` 24 :: Ptr (Ptr StdVideoEncodeH265ReferenceListsInfo)))
    pRefLists' <- maybePeek (\j -> peekCStruct @StdVideoEncodeH265ReferenceListsInfo (j)) pRefLists
    pShortTermRefPicSet <- peek @(Ptr StdVideoH265ShortTermRefPicSet) ((p `plusPtr` 32 :: Ptr (Ptr StdVideoH265ShortTermRefPicSet)))
    pShortTermRefPicSet' <- maybePeek (\j -> peekCStruct @StdVideoH265ShortTermRefPicSet (j)) pShortTermRefPicSet
    pLongTermRefPics <- peek @(Ptr StdVideoEncodeH265LongTermRefPics) ((p `plusPtr` 40 :: Ptr (Ptr StdVideoEncodeH265LongTermRefPics)))
    pLongTermRefPics' <- maybePeek (\j -> peekCStruct @StdVideoEncodeH265LongTermRefPics (j)) pLongTermRefPics
    pure $ StdVideoEncodeH265PictureInfo
             flags
             pic_type
             sps_video_parameter_set_id
             pps_seq_parameter_set_id
             pps_pic_parameter_set_id
             short_term_ref_pic_set_idx
             picOrderCntVal
             temporalId
             pRefLists'
             pShortTermRefPicSet'
             pLongTermRefPics'

instance Zero StdVideoEncodeH265PictureInfo where
  zero = StdVideoEncodeH265PictureInfo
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


-- No documentation found for TopLevel "StdVideoEncodeH265ReferenceInfoFlags"
data StdVideoEncodeH265ReferenceInfoFlags = StdVideoEncodeH265ReferenceInfoFlags
  { -- No documentation found for Nested "StdVideoEncodeH265ReferenceInfoFlags" "used_for_long_term_reference"
    used_for_long_term_reference :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH265ReferenceInfoFlags" "unused_for_reference"
    unused_for_reference :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH265ReferenceInfoFlags)
#endif
deriving instance Show StdVideoEncodeH265ReferenceInfoFlags

instance ToCStruct StdVideoEncodeH265ReferenceInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH265ReferenceInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (used_for_long_term_reference)) .|.
                                           (flagBit 1 (unused_for_reference))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoEncodeH265ReferenceInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let used_for_long_term_reference = testBit bits 0
    let unused_for_reference = testBit bits 1
    pure $ StdVideoEncodeH265ReferenceInfoFlags
             used_for_long_term_reference unused_for_reference

instance Storable StdVideoEncodeH265ReferenceInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH265ReferenceInfoFlags where
  zero = StdVideoEncodeH265ReferenceInfoFlags
           False
           False


-- No documentation found for TopLevel "StdVideoEncodeH265ReferenceInfo"
data StdVideoEncodeH265ReferenceInfo = StdVideoEncodeH265ReferenceInfo
  { -- No documentation found for Nested "StdVideoEncodeH265ReferenceInfo" "flags"
    flags :: StdVideoEncodeH265ReferenceInfoFlags
  , -- No documentation found for Nested "StdVideoEncodeH265ReferenceInfo" "pic_type"
    pic_type :: StdVideoH265PictureType
  , -- No documentation found for Nested "StdVideoEncodeH265ReferenceInfo" "PicOrderCntVal"
    picOrderCntVal :: Int32
  , -- No documentation found for Nested "StdVideoEncodeH265ReferenceInfo" "TemporalId"
    temporalId :: Word8
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH265ReferenceInfo)
#endif
deriving instance Show StdVideoEncodeH265ReferenceInfo

instance ToCStruct StdVideoEncodeH265ReferenceInfo where
  withCStruct x f = allocaBytes 16 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH265ReferenceInfo{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH265ReferenceInfoFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr StdVideoH265PictureType)) (pic_type)
    poke ((p `plusPtr` 8 :: Ptr Int32)) (picOrderCntVal)
    poke ((p `plusPtr` 12 :: Ptr Word8)) (temporalId)
    f
  cStructSize = 16
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH265ReferenceInfoFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr StdVideoH265PictureType)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Int32)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Word8)) (zero)
    f

instance FromCStruct StdVideoEncodeH265ReferenceInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoEncodeH265ReferenceInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoEncodeH265ReferenceInfoFlags))
    pic_type <- peek @StdVideoH265PictureType ((p `plusPtr` 4 :: Ptr StdVideoH265PictureType))
    picOrderCntVal <- peek @Int32 ((p `plusPtr` 8 :: Ptr Int32))
    temporalId <- peek @Word8 ((p `plusPtr` 12 :: Ptr Word8))
    pure $ StdVideoEncodeH265ReferenceInfo
             flags pic_type picOrderCntVal temporalId

instance Storable StdVideoEncodeH265ReferenceInfo where
  sizeOf ~_ = 16
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH265ReferenceInfo where
  zero = StdVideoEncodeH265ReferenceInfo
           zero
           zero
           zero
           zero


type STD_VULKAN_VIDEO_CODEC_H265_ENCODE_SPEC_VERSION = 0x400000

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_H265_ENCODE_SPEC_VERSION"
pattern STD_VULKAN_VIDEO_CODEC_H265_ENCODE_SPEC_VERSION :: Word32
pattern STD_VULKAN_VIDEO_CODEC_H265_ENCODE_SPEC_VERSION = 0x400000


type STD_VULKAN_VIDEO_CODEC_H265_ENCODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_h265_encode"

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_H265_ENCODE_EXTENSION_NAME"
pattern STD_VULKAN_VIDEO_CODEC_H265_ENCODE_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern STD_VULKAN_VIDEO_CODEC_H265_ENCODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_h265_encode"


type STD_VULKAN_VIDEO_CODEC_H265_ENCODE_API_VERSION_1_0_0 = 0x400000

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_H265_ENCODE_API_VERSION_1_0_0"
pattern STD_VULKAN_VIDEO_CODEC_H265_ENCODE_API_VERSION_1_0_0 :: Word32
pattern STD_VULKAN_VIDEO_CODEC_H265_ENCODE_API_VERSION_1_0_0 = 0x400000

