{-# language CPP #-}
-- No documentation found for Chapter "H264Encode"
module Vulkan.Video.H264Encode  ( StdVideoEncodeH264WeightTableFlags(..)
                                , StdVideoEncodeH264WeightTable(..)
                                , StdVideoEncodeH264SliceHeaderFlags(..)
                                , StdVideoEncodeH264PictureInfoFlags(..)
                                , StdVideoEncodeH264ReferenceInfoFlags(..)
                                , StdVideoEncodeH264ReferenceListsInfoFlags(..)
                                , StdVideoEncodeH264RefListModEntry(..)
                                , StdVideoEncodeH264RefPicMarkingEntry(..)
                                , StdVideoEncodeH264ReferenceListsInfo(..)
                                , StdVideoEncodeH264PictureInfo(..)
                                , StdVideoEncodeH264ReferenceInfo(..)
                                , StdVideoEncodeH264SliceHeader(..)
                                , STD_VULKAN_VIDEO_CODEC_H264_ENCODE_SPEC_VERSION
                                , pattern STD_VULKAN_VIDEO_CODEC_H264_ENCODE_SPEC_VERSION
                                , STD_VULKAN_VIDEO_CODEC_H264_ENCODE_EXTENSION_NAME
                                , pattern STD_VULKAN_VIDEO_CODEC_H264_ENCODE_EXTENSION_NAME
                                , STD_VULKAN_VIDEO_CODEC_H264_ENCODE_API_VERSION_1_0_0
                                , pattern STD_VULKAN_VIDEO_CODEC_H264_ENCODE_API_VERSION_1_0_0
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
import Vulkan.Video.H264 (STD_VIDEO_H264_MAX_CHROMA_PLANES)
import Vulkan.Video.H264 (STD_VIDEO_H264_MAX_NUM_LIST_REF)
import Vulkan.Video.H264 (StdVideoH264CabacInitIdc)
import Vulkan.Video.H264 (StdVideoH264DisableDeblockingFilterIdc)
import Vulkan.Video.H264 (StdVideoH264MemMgmtControlOp)
import Vulkan.Video.H264 (StdVideoH264ModificationOfPicNumsIdc)
import Vulkan.Video.H264 (StdVideoH264PictureType)
import Vulkan.Video.H264 (StdVideoH264SliceType)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_MAX_CHROMA_PLANES)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_MAX_NUM_LIST_REF)
-- No documentation found for TopLevel "StdVideoEncodeH264WeightTableFlags"
data StdVideoEncodeH264WeightTableFlags = StdVideoEncodeH264WeightTableFlags
  { -- No documentation found for Nested "StdVideoEncodeH264WeightTableFlags" "luma_weight_l0_flag"
    luma_weight_l0_flag :: Word32
  , -- No documentation found for Nested "StdVideoEncodeH264WeightTableFlags" "chroma_weight_l0_flag"
    chroma_weight_l0_flag :: Word32
  , -- No documentation found for Nested "StdVideoEncodeH264WeightTableFlags" "luma_weight_l1_flag"
    luma_weight_l1_flag :: Word32
  , -- No documentation found for Nested "StdVideoEncodeH264WeightTableFlags" "chroma_weight_l1_flag"
    chroma_weight_l1_flag :: Word32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH264WeightTableFlags)
#endif
deriving instance Show StdVideoEncodeH264WeightTableFlags

instance ToCStruct StdVideoEncodeH264WeightTableFlags where
  withCStruct x f = allocaBytes 16 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH264WeightTableFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (luma_weight_l0_flag)
    poke ((p `plusPtr` 4 :: Ptr Word32)) (chroma_weight_l0_flag)
    poke ((p `plusPtr` 8 :: Ptr Word32)) (luma_weight_l1_flag)
    poke ((p `plusPtr` 12 :: Ptr Word32)) (chroma_weight_l1_flag)
    f
  cStructSize = 16
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Word32)) (zero)
    f

instance FromCStruct StdVideoEncodeH264WeightTableFlags where
  peekCStruct p = do
    luma_weight_l0_flag <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    chroma_weight_l0_flag <- peek @Word32 ((p `plusPtr` 4 :: Ptr Word32))
    luma_weight_l1_flag <- peek @Word32 ((p `plusPtr` 8 :: Ptr Word32))
    chroma_weight_l1_flag <- peek @Word32 ((p `plusPtr` 12 :: Ptr Word32))
    pure $ StdVideoEncodeH264WeightTableFlags
             luma_weight_l0_flag
             chroma_weight_l0_flag
             luma_weight_l1_flag
             chroma_weight_l1_flag

instance Storable StdVideoEncodeH264WeightTableFlags where
  sizeOf ~_ = 16
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH264WeightTableFlags where
  zero = StdVideoEncodeH264WeightTableFlags
           zero
           zero
           zero
           zero


-- No documentation found for TopLevel "StdVideoEncodeH264WeightTable"
data StdVideoEncodeH264WeightTable = StdVideoEncodeH264WeightTable
  { -- No documentation found for Nested "StdVideoEncodeH264WeightTable" "flags"
    flags :: StdVideoEncodeH264WeightTableFlags
  , -- No documentation found for Nested "StdVideoEncodeH264WeightTable" "luma_log2_weight_denom"
    luma_log2_weight_denom :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH264WeightTable" "chroma_log2_weight_denom"
    chroma_log2_weight_denom :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH264WeightTable" "luma_weight_l0"
    luma_weight_l0 :: Vector Int8
  , -- No documentation found for Nested "StdVideoEncodeH264WeightTable" "luma_offset_l0"
    luma_offset_l0 :: Vector Int8
  , -- No documentation found for Nested "StdVideoEncodeH264WeightTable" "chroma_weight_l0"
    chroma_weight_l0 :: Vector (Vector Int8)
  , -- No documentation found for Nested "StdVideoEncodeH264WeightTable" "chroma_offset_l0"
    chroma_offset_l0 :: Vector (Vector Int8)
  , -- No documentation found for Nested "StdVideoEncodeH264WeightTable" "luma_weight_l1"
    luma_weight_l1 :: Vector Int8
  , -- No documentation found for Nested "StdVideoEncodeH264WeightTable" "luma_offset_l1"
    luma_offset_l1 :: Vector Int8
  , -- No documentation found for Nested "StdVideoEncodeH264WeightTable" "chroma_weight_l1"
    chroma_weight_l1 :: Vector (Vector Int8)
  , -- No documentation found for Nested "StdVideoEncodeH264WeightTable" "chroma_offset_l1"
    chroma_offset_l1 :: Vector (Vector Int8)
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH264WeightTable)
#endif
deriving instance Show StdVideoEncodeH264WeightTable

instance ToCStruct StdVideoEncodeH264WeightTable where
  withCStruct x f = allocaBytes 404 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH264WeightTable{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH264WeightTableFlags)) (flags)
    poke ((p `plusPtr` 16 :: Ptr Word8)) (luma_log2_weight_denom)
    poke ((p `plusPtr` 17 :: Ptr Word8)) (chroma_log2_weight_denom)
    let pLuma_weight_l0 = (p `plusPtr` 18 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF Int8))
    fillBytes pLuma_weight_l0 0 32
    unless ((Data.Vector.length $ (luma_weight_l0)) <= STD_VIDEO_H264_MAX_NUM_LIST_REF) $
      throwIO $ IOError Nothing InvalidArgument "" "luma_weight_l0 is too long, a maximum of STD_VIDEO_H264_MAX_NUM_LIST_REF elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pLuma_weight_l0) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (luma_weight_l0)
    let pLuma_offset_l0 = (p `plusPtr` 50 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF Int8))
    fillBytes pLuma_offset_l0 0 32
    unless ((Data.Vector.length $ (luma_offset_l0)) <= STD_VIDEO_H264_MAX_NUM_LIST_REF) $
      throwIO $ IOError Nothing InvalidArgument "" "luma_offset_l0 is too long, a maximum of STD_VIDEO_H264_MAX_NUM_LIST_REF elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pLuma_offset_l0) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (luma_offset_l0)
    let pChroma_weight_l0 = (p `plusPtr` 82 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF (FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8)))
    fillBytes pChroma_weight_l0 0 64
    unless ((Data.Vector.length $ (chroma_weight_l0)) <= STD_VIDEO_H264_MAX_NUM_LIST_REF) $
      throwIO $ IOError Nothing InvalidArgument "" "chroma_weight_l0 is too long, a maximum of STD_VIDEO_H264_MAX_NUM_LIST_REF elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> do
      unless ((Data.Vector.length $ (e)) <= STD_VIDEO_H264_MAX_CHROMA_PLANES) $
        throwIO $ IOError Nothing InvalidArgument "" "chroma_weight_l0 is too long, a maximum of STD_VIDEO_H264_MAX_CHROMA_PLANES elements are allowed" Nothing Nothing
      Data.Vector.imapM_ (\i' e' -> poke ((lowerArrayPtr ((lowerArrayPtr pChroma_weight_l0) `plusPtr` (2 * (i)) :: Ptr (FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8))) `plusPtr` (1 * (i')) :: Ptr Int8) (e')) (e)) (chroma_weight_l0)
    let pChroma_offset_l0 = (p `plusPtr` 146 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF (FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8)))
    fillBytes pChroma_offset_l0 0 64
    unless ((Data.Vector.length $ (chroma_offset_l0)) <= STD_VIDEO_H264_MAX_NUM_LIST_REF) $
      throwIO $ IOError Nothing InvalidArgument "" "chroma_offset_l0 is too long, a maximum of STD_VIDEO_H264_MAX_NUM_LIST_REF elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> do
      unless ((Data.Vector.length $ (e)) <= STD_VIDEO_H264_MAX_CHROMA_PLANES) $
        throwIO $ IOError Nothing InvalidArgument "" "chroma_offset_l0 is too long, a maximum of STD_VIDEO_H264_MAX_CHROMA_PLANES elements are allowed" Nothing Nothing
      Data.Vector.imapM_ (\i' e' -> poke ((lowerArrayPtr ((lowerArrayPtr pChroma_offset_l0) `plusPtr` (2 * (i)) :: Ptr (FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8))) `plusPtr` (1 * (i')) :: Ptr Int8) (e')) (e)) (chroma_offset_l0)
    let pLuma_weight_l1 = (p `plusPtr` 210 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF Int8))
    fillBytes pLuma_weight_l1 0 32
    unless ((Data.Vector.length $ (luma_weight_l1)) <= STD_VIDEO_H264_MAX_NUM_LIST_REF) $
      throwIO $ IOError Nothing InvalidArgument "" "luma_weight_l1 is too long, a maximum of STD_VIDEO_H264_MAX_NUM_LIST_REF elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pLuma_weight_l1) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (luma_weight_l1)
    let pLuma_offset_l1 = (p `plusPtr` 242 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF Int8))
    fillBytes pLuma_offset_l1 0 32
    unless ((Data.Vector.length $ (luma_offset_l1)) <= STD_VIDEO_H264_MAX_NUM_LIST_REF) $
      throwIO $ IOError Nothing InvalidArgument "" "luma_offset_l1 is too long, a maximum of STD_VIDEO_H264_MAX_NUM_LIST_REF elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pLuma_offset_l1) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (luma_offset_l1)
    let pChroma_weight_l1 = (p `plusPtr` 274 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF (FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8)))
    fillBytes pChroma_weight_l1 0 64
    unless ((Data.Vector.length $ (chroma_weight_l1)) <= STD_VIDEO_H264_MAX_NUM_LIST_REF) $
      throwIO $ IOError Nothing InvalidArgument "" "chroma_weight_l1 is too long, a maximum of STD_VIDEO_H264_MAX_NUM_LIST_REF elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> do
      unless ((Data.Vector.length $ (e)) <= STD_VIDEO_H264_MAX_CHROMA_PLANES) $
        throwIO $ IOError Nothing InvalidArgument "" "chroma_weight_l1 is too long, a maximum of STD_VIDEO_H264_MAX_CHROMA_PLANES elements are allowed" Nothing Nothing
      Data.Vector.imapM_ (\i' e' -> poke ((lowerArrayPtr ((lowerArrayPtr pChroma_weight_l1) `plusPtr` (2 * (i)) :: Ptr (FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8))) `plusPtr` (1 * (i')) :: Ptr Int8) (e')) (e)) (chroma_weight_l1)
    let pChroma_offset_l1 = (p `plusPtr` 338 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF (FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8)))
    fillBytes pChroma_offset_l1 0 64
    unless ((Data.Vector.length $ (chroma_offset_l1)) <= STD_VIDEO_H264_MAX_NUM_LIST_REF) $
      throwIO $ IOError Nothing InvalidArgument "" "chroma_offset_l1 is too long, a maximum of STD_VIDEO_H264_MAX_NUM_LIST_REF elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> do
      unless ((Data.Vector.length $ (e)) <= STD_VIDEO_H264_MAX_CHROMA_PLANES) $
        throwIO $ IOError Nothing InvalidArgument "" "chroma_offset_l1 is too long, a maximum of STD_VIDEO_H264_MAX_CHROMA_PLANES elements are allowed" Nothing Nothing
      Data.Vector.imapM_ (\i' e' -> poke ((lowerArrayPtr ((lowerArrayPtr pChroma_offset_l1) `plusPtr` (2 * (i)) :: Ptr (FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8))) `plusPtr` (1 * (i')) :: Ptr Int8) (e')) (e)) (chroma_offset_l1)
    f
  cStructSize = 404
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH264WeightTableFlags)) (zero)
    poke ((p `plusPtr` 16 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 17 :: Ptr Word8)) (zero)
    f

instance FromCStruct StdVideoEncodeH264WeightTable where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoEncodeH264WeightTableFlags ((p `plusPtr` 0 :: Ptr StdVideoEncodeH264WeightTableFlags))
    luma_log2_weight_denom <- peek @Word8 ((p `plusPtr` 16 :: Ptr Word8))
    chroma_log2_weight_denom <- peek @Word8 ((p `plusPtr` 17 :: Ptr Word8))
    luma_weight_l0 <- generateM (STD_VIDEO_H264_MAX_NUM_LIST_REF) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 18 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    luma_offset_l0 <- generateM (STD_VIDEO_H264_MAX_NUM_LIST_REF) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 50 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    chroma_weight_l0 <- generateM (STD_VIDEO_H264_MAX_NUM_LIST_REF) (\i -> generateM (STD_VIDEO_H264_MAX_CHROMA_PLANES) (\i' -> peek @Int8 (((lowerArrayPtr @Int8 (((lowerArrayPtr @(FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8) ((p `plusPtr` 82 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF (FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8))))) `advancePtrBytes` (2 * (i)) :: Ptr (FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8)))) `advancePtrBytes` (1 * (i')) :: Ptr Int8))))
    chroma_offset_l0 <- generateM (STD_VIDEO_H264_MAX_NUM_LIST_REF) (\i -> generateM (STD_VIDEO_H264_MAX_CHROMA_PLANES) (\i' -> peek @Int8 (((lowerArrayPtr @Int8 (((lowerArrayPtr @(FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8) ((p `plusPtr` 146 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF (FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8))))) `advancePtrBytes` (2 * (i)) :: Ptr (FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8)))) `advancePtrBytes` (1 * (i')) :: Ptr Int8))))
    luma_weight_l1 <- generateM (STD_VIDEO_H264_MAX_NUM_LIST_REF) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 210 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    luma_offset_l1 <- generateM (STD_VIDEO_H264_MAX_NUM_LIST_REF) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 242 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    chroma_weight_l1 <- generateM (STD_VIDEO_H264_MAX_NUM_LIST_REF) (\i -> generateM (STD_VIDEO_H264_MAX_CHROMA_PLANES) (\i' -> peek @Int8 (((lowerArrayPtr @Int8 (((lowerArrayPtr @(FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8) ((p `plusPtr` 274 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF (FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8))))) `advancePtrBytes` (2 * (i)) :: Ptr (FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8)))) `advancePtrBytes` (1 * (i')) :: Ptr Int8))))
    chroma_offset_l1 <- generateM (STD_VIDEO_H264_MAX_NUM_LIST_REF) (\i -> generateM (STD_VIDEO_H264_MAX_CHROMA_PLANES) (\i' -> peek @Int8 (((lowerArrayPtr @Int8 (((lowerArrayPtr @(FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8) ((p `plusPtr` 338 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF (FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8))))) `advancePtrBytes` (2 * (i)) :: Ptr (FixedArray STD_VIDEO_H264_MAX_CHROMA_PLANES Int8)))) `advancePtrBytes` (1 * (i')) :: Ptr Int8))))
    pure $ StdVideoEncodeH264WeightTable
             flags
             luma_log2_weight_denom
             chroma_log2_weight_denom
             luma_weight_l0
             luma_offset_l0
             chroma_weight_l0
             chroma_offset_l0
             luma_weight_l1
             luma_offset_l1
             chroma_weight_l1
             chroma_offset_l1

instance Storable StdVideoEncodeH264WeightTable where
  sizeOf ~_ = 404
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH264WeightTable where
  zero = StdVideoEncodeH264WeightTable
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


-- No documentation found for TopLevel "StdVideoEncodeH264SliceHeaderFlags"
data StdVideoEncodeH264SliceHeaderFlags = StdVideoEncodeH264SliceHeaderFlags
  { -- No documentation found for Nested "StdVideoEncodeH264SliceHeaderFlags" "direct_spatial_mv_pred_flag"
    direct_spatial_mv_pred_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH264SliceHeaderFlags" "num_ref_idx_active_override_flag"
    num_ref_idx_active_override_flag :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH264SliceHeaderFlags)
#endif
deriving instance Show StdVideoEncodeH264SliceHeaderFlags

instance ToCStruct StdVideoEncodeH264SliceHeaderFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH264SliceHeaderFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (direct_spatial_mv_pred_flag)) .|.
                                           (flagBit 1 (num_ref_idx_active_override_flag))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoEncodeH264SliceHeaderFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let direct_spatial_mv_pred_flag = testBit bits 0
    let num_ref_idx_active_override_flag = testBit bits 1
    pure $ StdVideoEncodeH264SliceHeaderFlags
             direct_spatial_mv_pred_flag num_ref_idx_active_override_flag

instance Storable StdVideoEncodeH264SliceHeaderFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH264SliceHeaderFlags where
  zero = StdVideoEncodeH264SliceHeaderFlags
           False
           False


-- No documentation found for TopLevel "StdVideoEncodeH264PictureInfoFlags"
data StdVideoEncodeH264PictureInfoFlags = StdVideoEncodeH264PictureInfoFlags
  { -- No documentation found for Nested "StdVideoEncodeH264PictureInfoFlags" "IdrPicFlag"
    idrPicFlag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH264PictureInfoFlags" "is_reference"
    is_reference :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH264PictureInfoFlags" "no_output_of_prior_pics_flag"
    no_output_of_prior_pics_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH264PictureInfoFlags" "long_term_reference_flag"
    long_term_reference_flag :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH264PictureInfoFlags" "adaptive_ref_pic_marking_mode_flag"
    adaptive_ref_pic_marking_mode_flag :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH264PictureInfoFlags)
#endif
deriving instance Show StdVideoEncodeH264PictureInfoFlags

instance ToCStruct StdVideoEncodeH264PictureInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH264PictureInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (idrPicFlag)) .|.
                                           (flagBit 1 (is_reference)) .|.
                                           (flagBit 2 (no_output_of_prior_pics_flag)) .|.
                                           (flagBit 3 (long_term_reference_flag)) .|.
                                           (flagBit 4 (adaptive_ref_pic_marking_mode_flag))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoEncodeH264PictureInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let idrPicFlag = testBit bits 0
    let is_reference = testBit bits 1
    let no_output_of_prior_pics_flag = testBit bits 2
    let long_term_reference_flag = testBit bits 3
    let adaptive_ref_pic_marking_mode_flag = testBit bits 4
    pure $ StdVideoEncodeH264PictureInfoFlags
             idrPicFlag
             is_reference
             no_output_of_prior_pics_flag
             long_term_reference_flag
             adaptive_ref_pic_marking_mode_flag

instance Storable StdVideoEncodeH264PictureInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH264PictureInfoFlags where
  zero = StdVideoEncodeH264PictureInfoFlags
           False
           False
           False
           False
           False


-- No documentation found for TopLevel "StdVideoEncodeH264ReferenceInfoFlags"
data StdVideoEncodeH264ReferenceInfoFlags = StdVideoEncodeH264ReferenceInfoFlags
  { -- No documentation found for Nested "StdVideoEncodeH264ReferenceInfoFlags" "used_for_long_term_reference"
    used_for_long_term_reference :: Bool }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH264ReferenceInfoFlags)
#endif
deriving instance Show StdVideoEncodeH264ReferenceInfoFlags

instance ToCStruct StdVideoEncodeH264ReferenceInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH264ReferenceInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (used_for_long_term_reference))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoEncodeH264ReferenceInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let used_for_long_term_reference = testBit bits 0
    pure $ StdVideoEncodeH264ReferenceInfoFlags
             used_for_long_term_reference

instance Storable StdVideoEncodeH264ReferenceInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH264ReferenceInfoFlags where
  zero = StdVideoEncodeH264ReferenceInfoFlags
           False


-- No documentation found for TopLevel "StdVideoEncodeH264ReferenceListsInfoFlags"
data StdVideoEncodeH264ReferenceListsInfoFlags = StdVideoEncodeH264ReferenceListsInfoFlags
  { -- No documentation found for Nested "StdVideoEncodeH264ReferenceListsInfoFlags" "ref_pic_list_modification_flag_l0"
    ref_pic_list_modification_flag_l0 :: Bool
  , -- No documentation found for Nested "StdVideoEncodeH264ReferenceListsInfoFlags" "ref_pic_list_modification_flag_l1"
    ref_pic_list_modification_flag_l1 :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH264ReferenceListsInfoFlags)
#endif
deriving instance Show StdVideoEncodeH264ReferenceListsInfoFlags

instance ToCStruct StdVideoEncodeH264ReferenceListsInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH264ReferenceListsInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (ref_pic_list_modification_flag_l0)) .|.
                                           (flagBit 1 (ref_pic_list_modification_flag_l1))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoEncodeH264ReferenceListsInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let ref_pic_list_modification_flag_l0 = testBit bits 0
    let ref_pic_list_modification_flag_l1 = testBit bits 1
    pure $ StdVideoEncodeH264ReferenceListsInfoFlags
             ref_pic_list_modification_flag_l0 ref_pic_list_modification_flag_l1

instance Storable StdVideoEncodeH264ReferenceListsInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH264ReferenceListsInfoFlags where
  zero = StdVideoEncodeH264ReferenceListsInfoFlags
           False
           False


-- No documentation found for TopLevel "StdVideoEncodeH264RefListModEntry"
data StdVideoEncodeH264RefListModEntry = StdVideoEncodeH264RefListModEntry
  { -- No documentation found for Nested "StdVideoEncodeH264RefListModEntry" "modification_of_pic_nums_idc"
    modification_of_pic_nums_idc :: StdVideoH264ModificationOfPicNumsIdc
  , -- No documentation found for Nested "StdVideoEncodeH264RefListModEntry" "abs_diff_pic_num_minus1"
    abs_diff_pic_num_minus1 :: Word16
  , -- No documentation found for Nested "StdVideoEncodeH264RefListModEntry" "long_term_pic_num"
    long_term_pic_num :: Word16
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH264RefListModEntry)
#endif
deriving instance Show StdVideoEncodeH264RefListModEntry

instance ToCStruct StdVideoEncodeH264RefListModEntry where
  withCStruct x f = allocaBytes 8 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH264RefListModEntry{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoH264ModificationOfPicNumsIdc)) (modification_of_pic_nums_idc)
    poke ((p `plusPtr` 4 :: Ptr Word16)) (abs_diff_pic_num_minus1)
    poke ((p `plusPtr` 6 :: Ptr Word16)) (long_term_pic_num)
    f
  cStructSize = 8
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoH264ModificationOfPicNumsIdc)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word16)) (zero)
    f

instance FromCStruct StdVideoEncodeH264RefListModEntry where
  peekCStruct p = do
    modification_of_pic_nums_idc <- peek @StdVideoH264ModificationOfPicNumsIdc ((p `plusPtr` 0 :: Ptr StdVideoH264ModificationOfPicNumsIdc))
    abs_diff_pic_num_minus1 <- peek @Word16 ((p `plusPtr` 4 :: Ptr Word16))
    long_term_pic_num <- peek @Word16 ((p `plusPtr` 6 :: Ptr Word16))
    pure $ StdVideoEncodeH264RefListModEntry
             modification_of_pic_nums_idc
             abs_diff_pic_num_minus1
             long_term_pic_num

instance Storable StdVideoEncodeH264RefListModEntry where
  sizeOf ~_ = 8
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH264RefListModEntry where
  zero = StdVideoEncodeH264RefListModEntry
           zero
           zero
           zero


-- No documentation found for TopLevel "StdVideoEncodeH264RefPicMarkingEntry"
data StdVideoEncodeH264RefPicMarkingEntry = StdVideoEncodeH264RefPicMarkingEntry
  { -- No documentation found for Nested "StdVideoEncodeH264RefPicMarkingEntry" "memory_management_control_operation"
    memory_management_control_operation :: StdVideoH264MemMgmtControlOp
  , -- No documentation found for Nested "StdVideoEncodeH264RefPicMarkingEntry" "difference_of_pic_nums_minus1"
    difference_of_pic_nums_minus1 :: Word16
  , -- No documentation found for Nested "StdVideoEncodeH264RefPicMarkingEntry" "long_term_pic_num"
    long_term_pic_num :: Word16
  , -- No documentation found for Nested "StdVideoEncodeH264RefPicMarkingEntry" "long_term_frame_idx"
    long_term_frame_idx :: Word16
  , -- No documentation found for Nested "StdVideoEncodeH264RefPicMarkingEntry" "max_long_term_frame_idx_plus1"
    max_long_term_frame_idx_plus1 :: Word16
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH264RefPicMarkingEntry)
#endif
deriving instance Show StdVideoEncodeH264RefPicMarkingEntry

instance ToCStruct StdVideoEncodeH264RefPicMarkingEntry where
  withCStruct x f = allocaBytes 12 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH264RefPicMarkingEntry{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoH264MemMgmtControlOp)) (memory_management_control_operation)
    poke ((p `plusPtr` 4 :: Ptr Word16)) (difference_of_pic_nums_minus1)
    poke ((p `plusPtr` 6 :: Ptr Word16)) (long_term_pic_num)
    poke ((p `plusPtr` 8 :: Ptr Word16)) (long_term_frame_idx)
    poke ((p `plusPtr` 10 :: Ptr Word16)) (max_long_term_frame_idx_plus1)
    f
  cStructSize = 12
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoH264MemMgmtControlOp)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 10 :: Ptr Word16)) (zero)
    f

instance FromCStruct StdVideoEncodeH264RefPicMarkingEntry where
  peekCStruct p = do
    memory_management_control_operation <- peek @StdVideoH264MemMgmtControlOp ((p `plusPtr` 0 :: Ptr StdVideoH264MemMgmtControlOp))
    difference_of_pic_nums_minus1 <- peek @Word16 ((p `plusPtr` 4 :: Ptr Word16))
    long_term_pic_num <- peek @Word16 ((p `plusPtr` 6 :: Ptr Word16))
    long_term_frame_idx <- peek @Word16 ((p `plusPtr` 8 :: Ptr Word16))
    max_long_term_frame_idx_plus1 <- peek @Word16 ((p `plusPtr` 10 :: Ptr Word16))
    pure $ StdVideoEncodeH264RefPicMarkingEntry
             memory_management_control_operation
             difference_of_pic_nums_minus1
             long_term_pic_num
             long_term_frame_idx
             max_long_term_frame_idx_plus1

instance Storable StdVideoEncodeH264RefPicMarkingEntry where
  sizeOf ~_ = 12
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH264RefPicMarkingEntry where
  zero = StdVideoEncodeH264RefPicMarkingEntry
           zero
           zero
           zero
           zero
           zero


-- No documentation found for TopLevel "StdVideoEncodeH264ReferenceListsInfo"
data StdVideoEncodeH264ReferenceListsInfo = StdVideoEncodeH264ReferenceListsInfo
  { -- No documentation found for Nested "StdVideoEncodeH264ReferenceListsInfo" "flags"
    flags :: StdVideoEncodeH264ReferenceListsInfoFlags
  , -- No documentation found for Nested "StdVideoEncodeH264ReferenceListsInfo" "num_ref_idx_l0_active_minus1"
    num_ref_idx_l0_active_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH264ReferenceListsInfo" "num_ref_idx_l1_active_minus1"
    num_ref_idx_l1_active_minus1 :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH264ReferenceListsInfo" "RefPicList0"
    refPicList0 :: ByteString
  , -- No documentation found for Nested "StdVideoEncodeH264ReferenceListsInfo" "RefPicList1"
    refPicList1 :: ByteString
  , -- No documentation found for Nested "StdVideoEncodeH264ReferenceListsInfo" "pRefList0ModOperations"
    refList0ModOperations :: Vector StdVideoEncodeH264RefListModEntry
  , -- No documentation found for Nested "StdVideoEncodeH264ReferenceListsInfo" "pRefList1ModOperations"
    refList1ModOperations :: Vector StdVideoEncodeH264RefListModEntry
  , -- No documentation found for Nested "StdVideoEncodeH264ReferenceListsInfo" "pRefPicMarkingOperations"
    refPicMarkingOperations :: Vector StdVideoEncodeH264RefPicMarkingEntry
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH264ReferenceListsInfo)
#endif
deriving instance Show StdVideoEncodeH264ReferenceListsInfo

instance ToCStruct StdVideoEncodeH264ReferenceListsInfo where
  withCStruct x f = allocaBytes 104 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH264ReferenceListsInfo{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH264ReferenceListsInfoFlags)) (flags)
    lift $ poke ((p `plusPtr` 4 :: Ptr Word8)) (num_ref_idx_l0_active_minus1)
    lift $ poke ((p `plusPtr` 5 :: Ptr Word8)) (num_ref_idx_l1_active_minus1)
    lift $ pokeFixedLengthByteString ((p `plusPtr` 6 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF Word8))) (refPicList0)
    lift $ pokeFixedLengthByteString ((p `plusPtr` 38 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF Word8))) (refPicList1)
    lift $ poke ((p `plusPtr` 70 :: Ptr Word8)) ((fromIntegral (Data.Vector.length $ (refList0ModOperations)) :: Word8))
    lift $ poke ((p `plusPtr` 71 :: Ptr Word8)) ((fromIntegral (Data.Vector.length $ (refList1ModOperations)) :: Word8))
    lift $ poke ((p `plusPtr` 72 :: Ptr Word8)) ((fromIntegral (Data.Vector.length $ (refPicMarkingOperations)) :: Word8))
    lift $ poke ((p `plusPtr` 73 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 74 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 75 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 76 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 77 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 78 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 79 :: Ptr Word8)) (0)
    pPRefList0ModOperations' <- ContT $ allocaBytes @StdVideoEncodeH264RefListModEntry ((Data.Vector.length (refList0ModOperations)) * 8)
    lift $ Data.Vector.imapM_ (\i e -> poke (pPRefList0ModOperations' `plusPtr` (8 * (i)) :: Ptr StdVideoEncodeH264RefListModEntry) (e)) (refList0ModOperations)
    lift $ poke ((p `plusPtr` 80 :: Ptr (Ptr StdVideoEncodeH264RefListModEntry))) (pPRefList0ModOperations')
    pPRefList1ModOperations' <- ContT $ allocaBytes @StdVideoEncodeH264RefListModEntry ((Data.Vector.length (refList1ModOperations)) * 8)
    lift $ Data.Vector.imapM_ (\i e -> poke (pPRefList1ModOperations' `plusPtr` (8 * (i)) :: Ptr StdVideoEncodeH264RefListModEntry) (e)) (refList1ModOperations)
    lift $ poke ((p `plusPtr` 88 :: Ptr (Ptr StdVideoEncodeH264RefListModEntry))) (pPRefList1ModOperations')
    pPRefPicMarkingOperations' <- ContT $ allocaBytes @StdVideoEncodeH264RefPicMarkingEntry ((Data.Vector.length (refPicMarkingOperations)) * 12)
    lift $ Data.Vector.imapM_ (\i e -> poke (pPRefPicMarkingOperations' `plusPtr` (12 * (i)) :: Ptr StdVideoEncodeH264RefPicMarkingEntry) (e)) (refPicMarkingOperations)
    lift $ poke ((p `plusPtr` 96 :: Ptr (Ptr StdVideoEncodeH264RefPicMarkingEntry))) (pPRefPicMarkingOperations')
    lift $ f
  cStructSize = 104
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH264ReferenceListsInfoFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (zero)
    pokeFixedLengthByteString ((p `plusPtr` 6 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 38 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF Word8))) (mempty)
    poke ((p `plusPtr` 73 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 74 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 75 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 76 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 77 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 78 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 79 :: Ptr Word8)) (0)
    f

instance FromCStruct StdVideoEncodeH264ReferenceListsInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoEncodeH264ReferenceListsInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoEncodeH264ReferenceListsInfoFlags))
    num_ref_idx_l0_active_minus1 <- peek @Word8 ((p `plusPtr` 4 :: Ptr Word8))
    num_ref_idx_l1_active_minus1 <- peek @Word8 ((p `plusPtr` 5 :: Ptr Word8))
    refPicList0 <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 6 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF Word8)))
    refPicList1 <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 38 :: Ptr (FixedArray STD_VIDEO_H264_MAX_NUM_LIST_REF Word8)))
    refList0ModOpCount <- peek @Word8 ((p `plusPtr` 70 :: Ptr Word8))
    pRefList0ModOperations <- peek @(Ptr StdVideoEncodeH264RefListModEntry) ((p `plusPtr` 80 :: Ptr (Ptr StdVideoEncodeH264RefListModEntry)))
    pRefList0ModOperations' <- generateM (fromIntegral refList0ModOpCount) (\i -> peekCStruct @StdVideoEncodeH264RefListModEntry ((pRefList0ModOperations `advancePtrBytes` (8 * (i)) :: Ptr StdVideoEncodeH264RefListModEntry)))
    refList1ModOpCount <- peek @Word8 ((p `plusPtr` 71 :: Ptr Word8))
    pRefList1ModOperations <- peek @(Ptr StdVideoEncodeH264RefListModEntry) ((p `plusPtr` 88 :: Ptr (Ptr StdVideoEncodeH264RefListModEntry)))
    pRefList1ModOperations' <- generateM (fromIntegral refList1ModOpCount) (\i -> peekCStruct @StdVideoEncodeH264RefListModEntry ((pRefList1ModOperations `advancePtrBytes` (8 * (i)) :: Ptr StdVideoEncodeH264RefListModEntry)))
    refPicMarkingOpCount <- peek @Word8 ((p `plusPtr` 72 :: Ptr Word8))
    pRefPicMarkingOperations <- peek @(Ptr StdVideoEncodeH264RefPicMarkingEntry) ((p `plusPtr` 96 :: Ptr (Ptr StdVideoEncodeH264RefPicMarkingEntry)))
    pRefPicMarkingOperations' <- generateM (fromIntegral refPicMarkingOpCount) (\i -> peekCStruct @StdVideoEncodeH264RefPicMarkingEntry ((pRefPicMarkingOperations `advancePtrBytes` (12 * (i)) :: Ptr StdVideoEncodeH264RefPicMarkingEntry)))
    pure $ StdVideoEncodeH264ReferenceListsInfo
             flags
             num_ref_idx_l0_active_minus1
             num_ref_idx_l1_active_minus1
             refPicList0
             refPicList1
             pRefList0ModOperations'
             pRefList1ModOperations'
             pRefPicMarkingOperations'

instance Zero StdVideoEncodeH264ReferenceListsInfo where
  zero = StdVideoEncodeH264ReferenceListsInfo
           zero
           zero
           zero
           mempty
           mempty
           mempty
           mempty
           mempty


-- No documentation found for TopLevel "StdVideoEncodeH264PictureInfo"
data StdVideoEncodeH264PictureInfo = StdVideoEncodeH264PictureInfo
  { -- No documentation found for Nested "StdVideoEncodeH264PictureInfo" "flags"
    flags :: StdVideoEncodeH264PictureInfoFlags
  , -- No documentation found for Nested "StdVideoEncodeH264PictureInfo" "seq_parameter_set_id"
    seq_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH264PictureInfo" "pic_parameter_set_id"
    pic_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH264PictureInfo" "idr_pic_id"
    idr_pic_id :: Word16
  , -- No documentation found for Nested "StdVideoEncodeH264PictureInfo" "primary_pic_type"
    primary_pic_type :: StdVideoH264PictureType
  , -- No documentation found for Nested "StdVideoEncodeH264PictureInfo" "frame_num"
    frame_num :: Word32
  , -- No documentation found for Nested "StdVideoEncodeH264PictureInfo" "PicOrderCnt"
    picOrderCnt :: Int32
  , -- No documentation found for Nested "StdVideoEncodeH264PictureInfo" "temporal_id"
    temporal_id :: Word8
  , -- No documentation found for Nested "StdVideoEncodeH264PictureInfo" "pRefLists"
    refLists :: Maybe StdVideoEncodeH264ReferenceListsInfo
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH264PictureInfo)
#endif
deriving instance Show StdVideoEncodeH264PictureInfo

instance ToCStruct StdVideoEncodeH264PictureInfo where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH264PictureInfo{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH264PictureInfoFlags)) (flags)
    lift $ poke ((p `plusPtr` 4 :: Ptr Word8)) (seq_parameter_set_id)
    lift $ poke ((p `plusPtr` 5 :: Ptr Word8)) (pic_parameter_set_id)
    lift $ poke ((p `plusPtr` 6 :: Ptr Word16)) (idr_pic_id)
    lift $ poke ((p `plusPtr` 8 :: Ptr StdVideoH264PictureType)) (primary_pic_type)
    lift $ poke ((p `plusPtr` 12 :: Ptr Word32)) (frame_num)
    lift $ poke ((p `plusPtr` 16 :: Ptr Int32)) (picOrderCnt)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word8)) (temporal_id)
    lift $ poke ((p `plusPtr` 21 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 22 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 23 :: Ptr Word8)) (0)
    pRefLists'' <- case (refLists) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoEncodeH264ReferenceListsInfo))) pRefLists''
    lift $ f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH264PictureInfoFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 8 :: Ptr StdVideoH264PictureType)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 16 :: Ptr Int32)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 21 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 22 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 23 :: Ptr Word8)) (0)
    f

instance FromCStruct StdVideoEncodeH264PictureInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoEncodeH264PictureInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoEncodeH264PictureInfoFlags))
    seq_parameter_set_id <- peek @Word8 ((p `plusPtr` 4 :: Ptr Word8))
    pic_parameter_set_id <- peek @Word8 ((p `plusPtr` 5 :: Ptr Word8))
    idr_pic_id <- peek @Word16 ((p `plusPtr` 6 :: Ptr Word16))
    primary_pic_type <- peek @StdVideoH264PictureType ((p `plusPtr` 8 :: Ptr StdVideoH264PictureType))
    frame_num <- peek @Word32 ((p `plusPtr` 12 :: Ptr Word32))
    picOrderCnt <- peek @Int32 ((p `plusPtr` 16 :: Ptr Int32))
    temporal_id <- peek @Word8 ((p `plusPtr` 20 :: Ptr Word8))
    pRefLists <- peek @(Ptr StdVideoEncodeH264ReferenceListsInfo) ((p `plusPtr` 24 :: Ptr (Ptr StdVideoEncodeH264ReferenceListsInfo)))
    pRefLists' <- maybePeek (\j -> peekCStruct @StdVideoEncodeH264ReferenceListsInfo (j)) pRefLists
    pure $ StdVideoEncodeH264PictureInfo
             flags
             seq_parameter_set_id
             pic_parameter_set_id
             idr_pic_id
             primary_pic_type
             frame_num
             picOrderCnt
             temporal_id
             pRefLists'

instance Zero StdVideoEncodeH264PictureInfo where
  zero = StdVideoEncodeH264PictureInfo
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           Nothing


-- No documentation found for TopLevel "StdVideoEncodeH264ReferenceInfo"
data StdVideoEncodeH264ReferenceInfo = StdVideoEncodeH264ReferenceInfo
  { -- No documentation found for Nested "StdVideoEncodeH264ReferenceInfo" "flags"
    flags :: StdVideoEncodeH264ReferenceInfoFlags
  , -- No documentation found for Nested "StdVideoEncodeH264ReferenceInfo" "primary_pic_type"
    primary_pic_type :: StdVideoH264PictureType
  , -- No documentation found for Nested "StdVideoEncodeH264ReferenceInfo" "FrameNum"
    frameNum :: Word32
  , -- No documentation found for Nested "StdVideoEncodeH264ReferenceInfo" "PicOrderCnt"
    picOrderCnt :: Int32
  , -- No documentation found for Nested "StdVideoEncodeH264ReferenceInfo" "long_term_pic_num"
    long_term_pic_num :: Word16
  , -- No documentation found for Nested "StdVideoEncodeH264ReferenceInfo" "long_term_frame_idx"
    long_term_frame_idx :: Word16
  , -- No documentation found for Nested "StdVideoEncodeH264ReferenceInfo" "temporal_id"
    temporal_id :: Word8
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH264ReferenceInfo)
#endif
deriving instance Show StdVideoEncodeH264ReferenceInfo

instance ToCStruct StdVideoEncodeH264ReferenceInfo where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH264ReferenceInfo{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH264ReferenceInfoFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr StdVideoH264PictureType)) (primary_pic_type)
    poke ((p `plusPtr` 8 :: Ptr Word32)) (frameNum)
    poke ((p `plusPtr` 12 :: Ptr Int32)) (picOrderCnt)
    poke ((p `plusPtr` 16 :: Ptr Word16)) (long_term_pic_num)
    poke ((p `plusPtr` 18 :: Ptr Word16)) (long_term_frame_idx)
    poke ((p `plusPtr` 20 :: Ptr Word8)) (temporal_id)
    f
  cStructSize = 24
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH264ReferenceInfoFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr StdVideoH264PictureType)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Int32)) (zero)
    poke ((p `plusPtr` 16 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 18 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Word8)) (zero)
    f

instance FromCStruct StdVideoEncodeH264ReferenceInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoEncodeH264ReferenceInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoEncodeH264ReferenceInfoFlags))
    primary_pic_type <- peek @StdVideoH264PictureType ((p `plusPtr` 4 :: Ptr StdVideoH264PictureType))
    frameNum <- peek @Word32 ((p `plusPtr` 8 :: Ptr Word32))
    picOrderCnt <- peek @Int32 ((p `plusPtr` 12 :: Ptr Int32))
    long_term_pic_num <- peek @Word16 ((p `plusPtr` 16 :: Ptr Word16))
    long_term_frame_idx <- peek @Word16 ((p `plusPtr` 18 :: Ptr Word16))
    temporal_id <- peek @Word8 ((p `plusPtr` 20 :: Ptr Word8))
    pure $ StdVideoEncodeH264ReferenceInfo
             flags
             primary_pic_type
             frameNum
             picOrderCnt
             long_term_pic_num
             long_term_frame_idx
             temporal_id

instance Storable StdVideoEncodeH264ReferenceInfo where
  sizeOf ~_ = 24
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoEncodeH264ReferenceInfo where
  zero = StdVideoEncodeH264ReferenceInfo
           zero
           zero
           zero
           zero
           zero
           zero
           zero


-- No documentation found for TopLevel "StdVideoEncodeH264SliceHeader"
data StdVideoEncodeH264SliceHeader = StdVideoEncodeH264SliceHeader
  { -- No documentation found for Nested "StdVideoEncodeH264SliceHeader" "flags"
    flags :: StdVideoEncodeH264SliceHeaderFlags
  , -- No documentation found for Nested "StdVideoEncodeH264SliceHeader" "first_mb_in_slice"
    first_mb_in_slice :: Word32
  , -- No documentation found for Nested "StdVideoEncodeH264SliceHeader" "slice_type"
    slice_type :: StdVideoH264SliceType
  , -- No documentation found for Nested "StdVideoEncodeH264SliceHeader" "slice_alpha_c0_offset_div2"
    slice_alpha_c0_offset_div2 :: Int8
  , -- No documentation found for Nested "StdVideoEncodeH264SliceHeader" "slice_beta_offset_div2"
    slice_beta_offset_div2 :: Int8
  , -- No documentation found for Nested "StdVideoEncodeH264SliceHeader" "slice_qp_delta"
    slice_qp_delta :: Int8
  , -- No documentation found for Nested "StdVideoEncodeH264SliceHeader" "cabac_init_idc"
    cabac_init_idc :: StdVideoH264CabacInitIdc
  , -- No documentation found for Nested "StdVideoEncodeH264SliceHeader" "disable_deblocking_filter_idc"
    disable_deblocking_filter_idc :: StdVideoH264DisableDeblockingFilterIdc
  , -- No documentation found for Nested "StdVideoEncodeH264SliceHeader" "pWeightTable"
    weightTable :: Maybe StdVideoEncodeH264WeightTable
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoEncodeH264SliceHeader)
#endif
deriving instance Show StdVideoEncodeH264SliceHeader

instance ToCStruct StdVideoEncodeH264SliceHeader where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoEncodeH264SliceHeader{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH264SliceHeaderFlags)) (flags)
    lift $ poke ((p `plusPtr` 4 :: Ptr Word32)) (first_mb_in_slice)
    lift $ poke ((p `plusPtr` 8 :: Ptr StdVideoH264SliceType)) (slice_type)
    lift $ poke ((p `plusPtr` 12 :: Ptr Int8)) (slice_alpha_c0_offset_div2)
    lift $ poke ((p `plusPtr` 13 :: Ptr Int8)) (slice_beta_offset_div2)
    lift $ poke ((p `plusPtr` 14 :: Ptr Int8)) (slice_qp_delta)
    lift $ poke ((p `plusPtr` 15 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 16 :: Ptr StdVideoH264CabacInitIdc)) (cabac_init_idc)
    lift $ poke ((p `plusPtr` 20 :: Ptr StdVideoH264DisableDeblockingFilterIdc)) (disable_deblocking_filter_idc)
    pWeightTable'' <- case (weightTable) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoEncodeH264WeightTable))) pWeightTable''
    lift $ f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoEncodeH264SliceHeaderFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 8 :: Ptr StdVideoH264SliceType)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 13 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 14 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 15 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 16 :: Ptr StdVideoH264CabacInitIdc)) (zero)
    poke ((p `plusPtr` 20 :: Ptr StdVideoH264DisableDeblockingFilterIdc)) (zero)
    f

instance FromCStruct StdVideoEncodeH264SliceHeader where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoEncodeH264SliceHeaderFlags ((p `plusPtr` 0 :: Ptr StdVideoEncodeH264SliceHeaderFlags))
    first_mb_in_slice <- peek @Word32 ((p `plusPtr` 4 :: Ptr Word32))
    slice_type <- peek @StdVideoH264SliceType ((p `plusPtr` 8 :: Ptr StdVideoH264SliceType))
    slice_alpha_c0_offset_div2 <- peek @Int8 ((p `plusPtr` 12 :: Ptr Int8))
    slice_beta_offset_div2 <- peek @Int8 ((p `plusPtr` 13 :: Ptr Int8))
    slice_qp_delta <- peek @Int8 ((p `plusPtr` 14 :: Ptr Int8))
    cabac_init_idc <- peek @StdVideoH264CabacInitIdc ((p `plusPtr` 16 :: Ptr StdVideoH264CabacInitIdc))
    disable_deblocking_filter_idc <- peek @StdVideoH264DisableDeblockingFilterIdc ((p `plusPtr` 20 :: Ptr StdVideoH264DisableDeblockingFilterIdc))
    pWeightTable <- peek @(Ptr StdVideoEncodeH264WeightTable) ((p `plusPtr` 24 :: Ptr (Ptr StdVideoEncodeH264WeightTable)))
    pWeightTable' <- maybePeek (\j -> peekCStruct @StdVideoEncodeH264WeightTable (j)) pWeightTable
    pure $ StdVideoEncodeH264SliceHeader
             flags
             first_mb_in_slice
             slice_type
             slice_alpha_c0_offset_div2
             slice_beta_offset_div2
             slice_qp_delta
             cabac_init_idc
             disable_deblocking_filter_idc
             pWeightTable'

instance Zero StdVideoEncodeH264SliceHeader where
  zero = StdVideoEncodeH264SliceHeader
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           Nothing


type STD_VULKAN_VIDEO_CODEC_H264_ENCODE_SPEC_VERSION = 0x400000

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_H264_ENCODE_SPEC_VERSION"
pattern STD_VULKAN_VIDEO_CODEC_H264_ENCODE_SPEC_VERSION :: Word32
pattern STD_VULKAN_VIDEO_CODEC_H264_ENCODE_SPEC_VERSION = 0x400000


type STD_VULKAN_VIDEO_CODEC_H264_ENCODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_h264_encode"

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_H264_ENCODE_EXTENSION_NAME"
pattern STD_VULKAN_VIDEO_CODEC_H264_ENCODE_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern STD_VULKAN_VIDEO_CODEC_H264_ENCODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_h264_encode"


type STD_VULKAN_VIDEO_CODEC_H264_ENCODE_API_VERSION_1_0_0 = 0x400000

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_H264_ENCODE_API_VERSION_1_0_0"
pattern STD_VULKAN_VIDEO_CODEC_H264_ENCODE_API_VERSION_1_0_0 :: Word32
pattern STD_VULKAN_VIDEO_CODEC_H264_ENCODE_API_VERSION_1_0_0 = 0x400000

