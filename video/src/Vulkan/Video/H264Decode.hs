{-# language CPP #-}
-- No documentation found for Chapter "H264Decode"
module Vulkan.Video.H264Decode  ( StdVideoDecodeH264PictureInfoFlags(..)
                                , StdVideoDecodeH264PictureInfo(..)
                                , StdVideoDecodeH264ReferenceInfoFlags(..)
                                , StdVideoDecodeH264ReferenceInfo(..)
                                , StdVideoDecodeH264FieldOrderCount( STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_TOP
                                                                   , STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_BOTTOM
                                                                   , STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_INVALID
                                                                   , ..
                                                                   )
                                , STD_VULKAN_VIDEO_CODEC_H264_DECODE_SPEC_VERSION
                                , pattern STD_VULKAN_VIDEO_CODEC_H264_DECODE_SPEC_VERSION
                                , STD_VULKAN_VIDEO_CODEC_H264_DECODE_EXTENSION_NAME
                                , pattern STD_VULKAN_VIDEO_CODEC_H264_DECODE_EXTENSION_NAME
                                , STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE
                                , pattern STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE
                                , STD_VULKAN_VIDEO_CODEC_H264_DECODE_API_VERSION_1_0_0
                                , pattern STD_VULKAN_VIDEO_CODEC_H264_DECODE_API_VERSION_1_0_0
                                ) where

import Vulkan.CStruct.Utils (FixedArray)
import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import Control.Monad (unless)
import Data.Bits ((.|.))
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Utils (fillBytes)
import GHC.Bits (testBit)
import GHC.IO (throwIO)
import Foreign.Ptr (plusPtr)
import GHC.Show (showsPrec)
import Data.Vector (generateM)
import qualified Data.Vector (imapM_)
import qualified Data.Vector (length)
import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (FromCStruct(..))
import Vulkan.CStruct (ToCStruct)
import Vulkan.CStruct (ToCStruct(..))
import Vulkan.Zero (Zero)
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
import Foreign.Ptr (Ptr)
import GHC.Read (Read(readPrec))
import GHC.Show (Show(showsPrec))
import Data.Word (Word16)
import Data.Word (Word32)
import Data.Word (Word8)
import Data.Kind (Type)
import Data.Vector (Vector)
import Vulkan.CStruct.Utils (advancePtrBytes)
import Vulkan.CStruct.Utils (flagBit)
import Vulkan.CStruct.Utils (lowerArrayPtr)
-- No documentation found for TopLevel "StdVideoDecodeH264PictureInfoFlags"
data StdVideoDecodeH264PictureInfoFlags = StdVideoDecodeH264PictureInfoFlags
  { -- No documentation found for Nested "StdVideoDecodeH264PictureInfoFlags" "field_pic_flag"
    field_pic_flag :: Bool
  , -- No documentation found for Nested "StdVideoDecodeH264PictureInfoFlags" "is_intra"
    is_intra :: Bool
  , -- No documentation found for Nested "StdVideoDecodeH264PictureInfoFlags" "IdrPicFlag"
    idrPicFlag :: Bool
  , -- No documentation found for Nested "StdVideoDecodeH264PictureInfoFlags" "bottom_field_flag"
    bottom_field_flag :: Bool
  , -- No documentation found for Nested "StdVideoDecodeH264PictureInfoFlags" "is_reference"
    is_reference :: Bool
  , -- No documentation found for Nested "StdVideoDecodeH264PictureInfoFlags" "complementary_field_pair"
    complementary_field_pair :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoDecodeH264PictureInfoFlags)
#endif
deriving instance Show StdVideoDecodeH264PictureInfoFlags

instance ToCStruct StdVideoDecodeH264PictureInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoDecodeH264PictureInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (field_pic_flag)) .|.
                                           (flagBit 1 (is_intra)) .|.
                                           (flagBit 2 (idrPicFlag)) .|.
                                           (flagBit 3 (bottom_field_flag)) .|.
                                           (flagBit 4 (is_reference)) .|.
                                           (flagBit 5 (complementary_field_pair))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoDecodeH264PictureInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let field_pic_flag = testBit bits 0
    let is_intra = testBit bits 1
    let idrPicFlag = testBit bits 2
    let bottom_field_flag = testBit bits 3
    let is_reference = testBit bits 4
    let complementary_field_pair = testBit bits 5
    pure $ StdVideoDecodeH264PictureInfoFlags
             field_pic_flag
             is_intra
             idrPicFlag
             bottom_field_flag
             is_reference
             complementary_field_pair

instance Storable StdVideoDecodeH264PictureInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoDecodeH264PictureInfoFlags where
  zero = StdVideoDecodeH264PictureInfoFlags
           False
           False
           False
           False
           False
           False


-- No documentation found for TopLevel "StdVideoDecodeH264PictureInfo"
data StdVideoDecodeH264PictureInfo = StdVideoDecodeH264PictureInfo
  { -- No documentation found for Nested "StdVideoDecodeH264PictureInfo" "flags"
    flags :: StdVideoDecodeH264PictureInfoFlags
  , -- No documentation found for Nested "StdVideoDecodeH264PictureInfo" "seq_parameter_set_id"
    seq_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoDecodeH264PictureInfo" "pic_parameter_set_id"
    pic_parameter_set_id :: Word8
  , -- No documentation found for Nested "StdVideoDecodeH264PictureInfo" "frame_num"
    frame_num :: Word16
  , -- No documentation found for Nested "StdVideoDecodeH264PictureInfo" "idr_pic_id"
    idr_pic_id :: Word16
  , -- No documentation found for Nested "StdVideoDecodeH264PictureInfo" "PicOrderCnt"
    picOrderCnt :: Vector Int32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoDecodeH264PictureInfo)
#endif
deriving instance Show StdVideoDecodeH264PictureInfo

instance ToCStruct StdVideoDecodeH264PictureInfo where
  withCStruct x f = allocaBytes 20 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoDecodeH264PictureInfo{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoDecodeH264PictureInfoFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (seq_parameter_set_id)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (pic_parameter_set_id)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 7 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 8 :: Ptr Word16)) (frame_num)
    poke ((p `plusPtr` 10 :: Ptr Word16)) (idr_pic_id)
    let pPicOrderCnt = (p `plusPtr` 12 :: Ptr (FixedArray STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE Int32))
    fillBytes pPicOrderCnt 0 8
    unless ((Data.Vector.length $ (picOrderCnt)) <= STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE) $
      throwIO $ IOError Nothing InvalidArgument "" "PicOrderCnt is too long, a maximum of STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pPicOrderCnt) `plusPtr` (4 * (i)) :: Ptr Int32) (e)) (picOrderCnt)
    f
  cStructSize = 20
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoDecodeH264PictureInfoFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 7 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 8 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 10 :: Ptr Word16)) (zero)
    f

instance FromCStruct StdVideoDecodeH264PictureInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoDecodeH264PictureInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoDecodeH264PictureInfoFlags))
    seq_parameter_set_id <- peek @Word8 ((p `plusPtr` 4 :: Ptr Word8))
    pic_parameter_set_id <- peek @Word8 ((p `plusPtr` 5 :: Ptr Word8))
    frame_num <- peek @Word16 ((p `plusPtr` 8 :: Ptr Word16))
    idr_pic_id <- peek @Word16 ((p `plusPtr` 10 :: Ptr Word16))
    picOrderCnt <- generateM (STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE) (\i -> peek @Int32 (((lowerArrayPtr @Int32 ((p `plusPtr` 12 :: Ptr (FixedArray STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE Int32)))) `advancePtrBytes` (4 * (i)) :: Ptr Int32)))
    pure $ StdVideoDecodeH264PictureInfo
             flags
             seq_parameter_set_id
             pic_parameter_set_id
             frame_num
             idr_pic_id
             picOrderCnt

instance Storable StdVideoDecodeH264PictureInfo where
  sizeOf ~_ = 20
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoDecodeH264PictureInfo where
  zero = StdVideoDecodeH264PictureInfo
           zero
           zero
           zero
           zero
           zero
           mempty


-- No documentation found for TopLevel "StdVideoDecodeH264ReferenceInfoFlags"
data StdVideoDecodeH264ReferenceInfoFlags = StdVideoDecodeH264ReferenceInfoFlags
  { -- No documentation found for Nested "StdVideoDecodeH264ReferenceInfoFlags" "top_field_flag"
    top_field_flag :: Bool
  , -- No documentation found for Nested "StdVideoDecodeH264ReferenceInfoFlags" "bottom_field_flag"
    bottom_field_flag :: Bool
  , -- No documentation found for Nested "StdVideoDecodeH264ReferenceInfoFlags" "used_for_long_term_reference"
    used_for_long_term_reference :: Bool
  , -- No documentation found for Nested "StdVideoDecodeH264ReferenceInfoFlags" "is_non_existing"
    is_non_existing :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoDecodeH264ReferenceInfoFlags)
#endif
deriving instance Show StdVideoDecodeH264ReferenceInfoFlags

instance ToCStruct StdVideoDecodeH264ReferenceInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoDecodeH264ReferenceInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (top_field_flag)) .|.
                                           (flagBit 1 (bottom_field_flag)) .|.
                                           (flagBit 2 (used_for_long_term_reference)) .|.
                                           (flagBit 3 (is_non_existing))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoDecodeH264ReferenceInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let top_field_flag = testBit bits 0
    let bottom_field_flag = testBit bits 1
    let used_for_long_term_reference = testBit bits 2
    let is_non_existing = testBit bits 3
    pure $ StdVideoDecodeH264ReferenceInfoFlags
             top_field_flag
             bottom_field_flag
             used_for_long_term_reference
             is_non_existing

instance Storable StdVideoDecodeH264ReferenceInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoDecodeH264ReferenceInfoFlags where
  zero = StdVideoDecodeH264ReferenceInfoFlags
           False
           False
           False
           False


-- No documentation found for TopLevel "StdVideoDecodeH264ReferenceInfo"
data StdVideoDecodeH264ReferenceInfo = StdVideoDecodeH264ReferenceInfo
  { -- No documentation found for Nested "StdVideoDecodeH264ReferenceInfo" "flags"
    flags :: StdVideoDecodeH264ReferenceInfoFlags
  , -- No documentation found for Nested "StdVideoDecodeH264ReferenceInfo" "FrameNum"
    frameNum :: Word16
  , -- No documentation found for Nested "StdVideoDecodeH264ReferenceInfo" "PicOrderCnt"
    picOrderCnt :: Vector Int32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoDecodeH264ReferenceInfo)
#endif
deriving instance Show StdVideoDecodeH264ReferenceInfo

instance ToCStruct StdVideoDecodeH264ReferenceInfo where
  withCStruct x f = allocaBytes 16 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoDecodeH264ReferenceInfo{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoDecodeH264ReferenceInfoFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr Word16)) (frameNum)
    poke ((p `plusPtr` 6 :: Ptr Word16)) (0)
    let pPicOrderCnt = (p `plusPtr` 8 :: Ptr (FixedArray STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE Int32))
    fillBytes pPicOrderCnt 0 8
    unless ((Data.Vector.length $ (picOrderCnt)) <= STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE) $
      throwIO $ IOError Nothing InvalidArgument "" "PicOrderCnt is too long, a maximum of STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pPicOrderCnt) `plusPtr` (4 * (i)) :: Ptr Int32) (e)) (picOrderCnt)
    f
  cStructSize = 16
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoDecodeH264ReferenceInfoFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word16)) (0)
    f

instance FromCStruct StdVideoDecodeH264ReferenceInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoDecodeH264ReferenceInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoDecodeH264ReferenceInfoFlags))
    frameNum <- peek @Word16 ((p `plusPtr` 4 :: Ptr Word16))
    picOrderCnt <- generateM (STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE) (\i -> peek @Int32 (((lowerArrayPtr @Int32 ((p `plusPtr` 8 :: Ptr (FixedArray STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE Int32)))) `advancePtrBytes` (4 * (i)) :: Ptr Int32)))
    pure $ StdVideoDecodeH264ReferenceInfo
             flags frameNum picOrderCnt

instance Storable StdVideoDecodeH264ReferenceInfo where
  sizeOf ~_ = 16
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoDecodeH264ReferenceInfo where
  zero = StdVideoDecodeH264ReferenceInfo
           zero
           zero
           mempty


-- No documentation found for TopLevel "StdVideoDecodeH264FieldOrderCount"
newtype StdVideoDecodeH264FieldOrderCount = StdVideoDecodeH264FieldOrderCount Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoDecodeH264FieldOrderCount" "STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_TOP"
pattern STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_TOP = StdVideoDecodeH264FieldOrderCount 0

-- No documentation found for Nested "StdVideoDecodeH264FieldOrderCount" "STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_BOTTOM"
pattern STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_BOTTOM = StdVideoDecodeH264FieldOrderCount 1

-- No documentation found for Nested "StdVideoDecodeH264FieldOrderCount" "STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_INVALID"
pattern STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_INVALID = StdVideoDecodeH264FieldOrderCount 2147483647

{-# COMPLETE
  STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_TOP
  , STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_BOTTOM
  , STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_INVALID ::
    StdVideoDecodeH264FieldOrderCount
  #-}

conNameStdVideoDecodeH264FieldOrderCount :: String
conNameStdVideoDecodeH264FieldOrderCount = "StdVideoDecodeH264FieldOrderCount"

enumPrefixStdVideoDecodeH264FieldOrderCount :: String
enumPrefixStdVideoDecodeH264FieldOrderCount = "STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_"

showTableStdVideoDecodeH264FieldOrderCount :: [(StdVideoDecodeH264FieldOrderCount, String)]
showTableStdVideoDecodeH264FieldOrderCount =
  [
    ( STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_TOP
    , "TOP"
    )
  ,
    ( STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_BOTTOM
    , "BOTTOM"
    )
  ,
    ( STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoDecodeH264FieldOrderCount where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoDecodeH264FieldOrderCount
      showTableStdVideoDecodeH264FieldOrderCount
      conNameStdVideoDecodeH264FieldOrderCount
      (\(StdVideoDecodeH264FieldOrderCount x) -> x)
      (showsPrec 11)

instance Read StdVideoDecodeH264FieldOrderCount where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoDecodeH264FieldOrderCount
      showTableStdVideoDecodeH264FieldOrderCount
      conNameStdVideoDecodeH264FieldOrderCount
      StdVideoDecodeH264FieldOrderCount

type STD_VULKAN_VIDEO_CODEC_H264_DECODE_SPEC_VERSION = 0x400000

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_H264_DECODE_SPEC_VERSION"
pattern STD_VULKAN_VIDEO_CODEC_H264_DECODE_SPEC_VERSION :: Word32
pattern STD_VULKAN_VIDEO_CODEC_H264_DECODE_SPEC_VERSION = 0x400000


type STD_VULKAN_VIDEO_CODEC_H264_DECODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_h264_decode"

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_H264_DECODE_EXTENSION_NAME"
pattern STD_VULKAN_VIDEO_CODEC_H264_DECODE_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern STD_VULKAN_VIDEO_CODEC_H264_DECODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_h264_decode"


type STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE = 2

-- No documentation found for TopLevel "STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE"
pattern STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE :: forall a . Integral a => a
pattern STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE = 2


type STD_VULKAN_VIDEO_CODEC_H264_DECODE_API_VERSION_1_0_0 = 0x400000

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_H264_DECODE_API_VERSION_1_0_0"
pattern STD_VULKAN_VIDEO_CODEC_H264_DECODE_API_VERSION_1_0_0 :: Word32
pattern STD_VULKAN_VIDEO_CODEC_H264_DECODE_API_VERSION_1_0_0 = 0x400000

