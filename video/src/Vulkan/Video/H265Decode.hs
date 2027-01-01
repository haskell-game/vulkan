{-# language CPP #-}
-- No documentation found for Chapter "H265Decode"
module Vulkan.Video.H265Decode  ( StdVideoDecodeH265PictureInfoFlags(..)
                                , StdVideoDecodeH265PictureInfo(..)
                                , StdVideoDecodeH265ReferenceInfoFlags(..)
                                , StdVideoDecodeH265ReferenceInfo(..)
                                , STD_VULKAN_VIDEO_CODEC_H265_DECODE_SPEC_VERSION
                                , pattern STD_VULKAN_VIDEO_CODEC_H265_DECODE_SPEC_VERSION
                                , STD_VULKAN_VIDEO_CODEC_H265_DECODE_EXTENSION_NAME
                                , pattern STD_VULKAN_VIDEO_CODEC_H265_DECODE_EXTENSION_NAME
                                , STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE
                                , pattern STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE
                                , STD_VULKAN_VIDEO_CODEC_H265_DECODE_API_VERSION_1_0_0
                                , pattern STD_VULKAN_VIDEO_CODEC_H265_DECODE_API_VERSION_1_0_0
                                ) where

import Vulkan.CStruct.Utils (FixedArray)
import Data.Bits ((.|.))
import Foreign.Marshal.Alloc (allocaBytes)
import GHC.Bits (testBit)
import Foreign.Ptr (plusPtr)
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
import Data.Int (Int32)
import Foreign.Ptr (Ptr)
import Data.Word (Word16)
import Data.Word (Word32)
import Data.Word (Word8)
import Data.ByteString (ByteString)
import Data.Kind (Type)
import Vulkan.CStruct.Utils (flagBit)
import Vulkan.CStruct.Utils (peekByteStringFromSizedVectorPtr)
import Vulkan.CStruct.Utils (pokeFixedLengthByteString)
-- No documentation found for TopLevel "StdVideoDecodeH265PictureInfoFlags"
data StdVideoDecodeH265PictureInfoFlags = StdVideoDecodeH265PictureInfoFlags
  { -- No documentation found for Nested "StdVideoDecodeH265PictureInfoFlags" "IrapPicFlag"
    irapPicFlag :: Bool
  , -- No documentation found for Nested "StdVideoDecodeH265PictureInfoFlags" "IdrPicFlag"
    idrPicFlag :: Bool
  , -- No documentation found for Nested "StdVideoDecodeH265PictureInfoFlags" "IsReference"
    isReference :: Bool
  , -- No documentation found for Nested "StdVideoDecodeH265PictureInfoFlags" "short_term_ref_pic_set_sps_flag"
    short_term_ref_pic_set_sps_flag :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoDecodeH265PictureInfoFlags)
#endif
deriving instance Show StdVideoDecodeH265PictureInfoFlags

instance ToCStruct StdVideoDecodeH265PictureInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoDecodeH265PictureInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (irapPicFlag)) .|.
                                           (flagBit 1 (idrPicFlag)) .|.
                                           (flagBit 2 (isReference)) .|.
                                           (flagBit 3 (short_term_ref_pic_set_sps_flag))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoDecodeH265PictureInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let irapPicFlag = testBit bits 0
    let idrPicFlag = testBit bits 1
    let isReference = testBit bits 2
    let short_term_ref_pic_set_sps_flag = testBit bits 3
    pure $ StdVideoDecodeH265PictureInfoFlags
             irapPicFlag idrPicFlag isReference short_term_ref_pic_set_sps_flag

instance Storable StdVideoDecodeH265PictureInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoDecodeH265PictureInfoFlags where
  zero = StdVideoDecodeH265PictureInfoFlags
           False
           False
           False
           False


-- No documentation found for TopLevel "StdVideoDecodeH265PictureInfo"
data StdVideoDecodeH265PictureInfo = StdVideoDecodeH265PictureInfo
  { -- No documentation found for Nested "StdVideoDecodeH265PictureInfo" "flags"
    flags :: StdVideoDecodeH265PictureInfoFlags
  , -- No documentation found for Nested "StdVideoDecodeH265PictureInfo" "sps_video_parameter_set_id"
    sps_video_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoDecodeH265PictureInfo" "pps_seq_parameter_set_id"
    pps_seq_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoDecodeH265PictureInfo" "pps_pic_parameter_set_id"
    pps_pic_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoDecodeH265PictureInfo" "NumDeltaPocsOfRefRpsIdx"
    numDeltaPocsOfRefRpsIdx :: Word8
  , -- No documentation found for Nested "StdVideoDecodeH265PictureInfo" "PicOrderCntVal"
    picOrderCntVal :: Int32
  , -- No documentation found for Nested "StdVideoDecodeH265PictureInfo" "NumBitsForSTRefPicSetInSlice"
    numBitsForSTRefPicSetInSlice :: Word16
  , -- No documentation found for Nested "StdVideoDecodeH265PictureInfo" "RefPicSetStCurrBefore"
    refPicSetStCurrBefore :: ByteString
  , -- No documentation found for Nested "StdVideoDecodeH265PictureInfo" "RefPicSetStCurrAfter"
    refPicSetStCurrAfter :: ByteString
  , -- No documentation found for Nested "StdVideoDecodeH265PictureInfo" "RefPicSetLtCurr"
    refPicSetLtCurr :: ByteString
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoDecodeH265PictureInfo)
#endif
deriving instance Show StdVideoDecodeH265PictureInfo

instance ToCStruct StdVideoDecodeH265PictureInfo where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoDecodeH265PictureInfo{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoDecodeH265PictureInfoFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (sps_video_parameter_set_id)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (pps_seq_parameter_set_id)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (pps_pic_parameter_set_id)
    poke ((p `plusPtr` 7 :: Ptr Word8)) (numDeltaPocsOfRefRpsIdx)
    poke ((p `plusPtr` 8 :: Ptr Int32)) (picOrderCntVal)
    poke ((p `plusPtr` 12 :: Ptr Word16)) (numBitsForSTRefPicSetInSlice)
    poke ((p `plusPtr` 14 :: Ptr Word16)) (0)
    pokeFixedLengthByteString ((p `plusPtr` 16 :: Ptr (FixedArray STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE Word8))) (refPicSetStCurrBefore)
    pokeFixedLengthByteString ((p `plusPtr` 24 :: Ptr (FixedArray STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE Word8))) (refPicSetStCurrAfter)
    pokeFixedLengthByteString ((p `plusPtr` 32 :: Ptr (FixedArray STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE Word8))) (refPicSetLtCurr)
    f
  cStructSize = 40
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoDecodeH265PictureInfoFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 7 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Int32)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 14 :: Ptr Word16)) (0)
    pokeFixedLengthByteString ((p `plusPtr` 16 :: Ptr (FixedArray STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 24 :: Ptr (FixedArray STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 32 :: Ptr (FixedArray STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE Word8))) (mempty)
    f

instance FromCStruct StdVideoDecodeH265PictureInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoDecodeH265PictureInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoDecodeH265PictureInfoFlags))
    sps_video_parameter_set_id <- peek @Word8 ((p `plusPtr` 4 :: Ptr Word8))
    pps_seq_parameter_set_id <- peek @Word8 ((p `plusPtr` 5 :: Ptr Word8))
    pps_pic_parameter_set_id <- peek @Word8 ((p `plusPtr` 6 :: Ptr Word8))
    numDeltaPocsOfRefRpsIdx <- peek @Word8 ((p `plusPtr` 7 :: Ptr Word8))
    picOrderCntVal <- peek @Int32 ((p `plusPtr` 8 :: Ptr Int32))
    numBitsForSTRefPicSetInSlice <- peek @Word16 ((p `plusPtr` 12 :: Ptr Word16))
    refPicSetStCurrBefore <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 16 :: Ptr (FixedArray STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE Word8)))
    refPicSetStCurrAfter <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 24 :: Ptr (FixedArray STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE Word8)))
    refPicSetLtCurr <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 32 :: Ptr (FixedArray STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE Word8)))
    pure $ StdVideoDecodeH265PictureInfo
             flags
             sps_video_parameter_set_id
             pps_seq_parameter_set_id
             pps_pic_parameter_set_id
             numDeltaPocsOfRefRpsIdx
             picOrderCntVal
             numBitsForSTRefPicSetInSlice
             refPicSetStCurrBefore
             refPicSetStCurrAfter
             refPicSetLtCurr

instance Storable StdVideoDecodeH265PictureInfo where
  sizeOf ~_ = 40
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoDecodeH265PictureInfo where
  zero = StdVideoDecodeH265PictureInfo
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


-- No documentation found for TopLevel "StdVideoDecodeH265ReferenceInfoFlags"
data StdVideoDecodeH265ReferenceInfoFlags = StdVideoDecodeH265ReferenceInfoFlags
  { -- No documentation found for Nested "StdVideoDecodeH265ReferenceInfoFlags" "used_for_long_term_reference"
    used_for_long_term_reference :: Bool
  , -- No documentation found for Nested "StdVideoDecodeH265ReferenceInfoFlags" "unused_for_reference"
    unused_for_reference :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoDecodeH265ReferenceInfoFlags)
#endif
deriving instance Show StdVideoDecodeH265ReferenceInfoFlags

instance ToCStruct StdVideoDecodeH265ReferenceInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoDecodeH265ReferenceInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (used_for_long_term_reference)) .|.
                                           (flagBit 1 (unused_for_reference))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoDecodeH265ReferenceInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let used_for_long_term_reference = testBit bits 0
    let unused_for_reference = testBit bits 1
    pure $ StdVideoDecodeH265ReferenceInfoFlags
             used_for_long_term_reference unused_for_reference

instance Storable StdVideoDecodeH265ReferenceInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoDecodeH265ReferenceInfoFlags where
  zero = StdVideoDecodeH265ReferenceInfoFlags
           False
           False


-- No documentation found for TopLevel "StdVideoDecodeH265ReferenceInfo"
data StdVideoDecodeH265ReferenceInfo = StdVideoDecodeH265ReferenceInfo
  { -- No documentation found for Nested "StdVideoDecodeH265ReferenceInfo" "flags"
    flags :: StdVideoDecodeH265ReferenceInfoFlags
  , -- No documentation found for Nested "StdVideoDecodeH265ReferenceInfo" "PicOrderCntVal"
    picOrderCntVal :: Int32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoDecodeH265ReferenceInfo)
#endif
deriving instance Show StdVideoDecodeH265ReferenceInfo

instance ToCStruct StdVideoDecodeH265ReferenceInfo where
  withCStruct x f = allocaBytes 8 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoDecodeH265ReferenceInfo{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoDecodeH265ReferenceInfoFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr Int32)) (picOrderCntVal)
    f
  cStructSize = 8
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoDecodeH265ReferenceInfoFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Int32)) (zero)
    f

instance FromCStruct StdVideoDecodeH265ReferenceInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoDecodeH265ReferenceInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoDecodeH265ReferenceInfoFlags))
    picOrderCntVal <- peek @Int32 ((p `plusPtr` 4 :: Ptr Int32))
    pure $ StdVideoDecodeH265ReferenceInfo
             flags picOrderCntVal

instance Storable StdVideoDecodeH265ReferenceInfo where
  sizeOf ~_ = 8
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoDecodeH265ReferenceInfo where
  zero = StdVideoDecodeH265ReferenceInfo
           zero
           zero


type STD_VULKAN_VIDEO_CODEC_H265_DECODE_SPEC_VERSION = 0x400000

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_H265_DECODE_SPEC_VERSION"
pattern STD_VULKAN_VIDEO_CODEC_H265_DECODE_SPEC_VERSION :: Word32
pattern STD_VULKAN_VIDEO_CODEC_H265_DECODE_SPEC_VERSION = 0x400000


type STD_VULKAN_VIDEO_CODEC_H265_DECODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_h265_decode"

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_H265_DECODE_EXTENSION_NAME"
pattern STD_VULKAN_VIDEO_CODEC_H265_DECODE_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern STD_VULKAN_VIDEO_CODEC_H265_DECODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_h265_decode"


type STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE = 8

-- No documentation found for TopLevel "STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE"
pattern STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE :: forall a . Integral a => a
pattern STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE = 8


type STD_VULKAN_VIDEO_CODEC_H265_DECODE_API_VERSION_1_0_0 = 0x400000

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_H265_DECODE_API_VERSION_1_0_0"
pattern STD_VULKAN_VIDEO_CODEC_H265_DECODE_API_VERSION_1_0_0 :: Word32
pattern STD_VULKAN_VIDEO_CODEC_H265_DECODE_API_VERSION_1_0_0 = 0x400000

