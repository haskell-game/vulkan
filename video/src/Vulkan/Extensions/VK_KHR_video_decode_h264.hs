{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_decode_h264 - device extension
--
-- = VK_KHR_video_decode_h264
--
-- [__Name String__]
--     @VK_KHR_video_decode_h264@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     41
--
-- [__Revision__]
--     9
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_queue VK_KHR_video_decode_queue>
--
-- [__Contact__]
--
--     -   <mailto:peter.fang@amd.com peter.fang\@amd.com>
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_decode_h264.adoc VK_KHR_video_decode_h264>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2023-12-05
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Ahmed Abdelkhalek, AMD
--
--     -   Chunbo Chen, Intel
--
--     -   HoHin Lau, AMD
--
--     -   Jake Beju, AMD
--
--     -   Peter Fang, AMD
--
--     -   Ping Liu, Intel
--
--     -   Srinath Kumarapuram, NVIDIA
--
--     -   Tony Zlatinski, NVIDIA
--
--     -   Daniel Rakos, RasterGrid
--
-- == Description
--
-- This extension builds upon the @VK_KHR_video_decode_queue@ extension by
-- adding support for decoding elementary video stream sequences compliant
-- with the H.264\/AVC video compression standard.
--
-- This extension was promoted to @KHR@ from the provisional extension
-- @VK_EXT_video_decode_h264@.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoDecodeH264CapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR':
--
--     -   'VideoDecodeH264PictureInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR',
--     'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'VideoDecodeH264ProfileInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR':
--
--     -   'VideoDecodeH264DpbSlotInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR':
--
--     -   'VideoDecodeH264SessionParametersCreateInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersUpdateInfoKHR':
--
--     -   'VideoDecodeH264SessionParametersAddInfoKHR'
--
-- == New Enums
--
-- -   'VideoDecodeH264PictureLayoutFlagBitsKHR'
--
-- == New Bitmasks
--
-- -   'VideoDecodeH264PictureLayoutFlagsKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_DECODE_H264_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_DECODE_H264_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H264_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H264_DPB_SLOT_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H264_PICTURE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H264_PROFILE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H264_SESSION_PARAMETERS_ADD_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H264_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodecOperationFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2018-6-11 (Peter Fang)
--
--     -   Initial draft
--
-- -   Revision 2, March 29 2021 (Tony Zlatinski)
--
--     -   Spec and API Updates
--
-- -   Revision 3, August 1 2021 (Srinath Kumarapuram)
--
--     -   Rename @VkVideoDecodeH264FieldLayoutFlagsEXT@ to
--         @VkVideoDecodeH264PictureLayoutFlagsEXT@,
--         @VkVideoDecodeH264FieldLayoutFlagBitsEXT@ to
--         @VkVideoDecodeH264PictureLayoutFlagBitsEXT@ (along with the
--         names of enumerants it defines), and
--         @VkVideoDecodeH264ProfileEXT.fieldLayout@ to
--         @VkVideoDecodeH264ProfileEXT.pictureLayout@, following Vulkan
--         naming conventions.
--
-- -   Revision 4, 2022-03-16 (Ahmed Abdelkhalek)
--
--     -   Relocate Std header version reporting\/requesting from this
--         extension to VK_KHR_video_queue extension.
--
--     -   Remove the now empty VkVideoDecodeH264SessionCreateInfoEXT.
--
-- -   Revision 5, 2022-03-31 (Ahmed Abdelkhalek)
--
--     -   Use type StdVideoH264Level for
--         VkVideoDecodeH264Capabilities.maxLevel
--
-- -   Revision 6, 2022-08-09 (Daniel Rakos)
--
--     -   Rename @VkVideoDecodeH264ProfileEXT@ to
--         @VkVideoDecodeH264ProfileInfoEXT@
--
--     -   Rename @VkVideoDecodeH264MvcEXT@ to
--         @VkVideoDecodeH264MvcInfoEXT@
--
-- -   Revision 7, 2022-09-18 (Daniel Rakos)
--
--     -   Change type of @VkVideoDecodeH264ProfileInfoEXT::pictureLayout@
--         to @VkVideoDecodeH264PictureLayoutFlagBitsEXT@
--
--     -   Remove MVC support and related @VkVideoDecodeH264MvcInfoEXT@
--         structure
--
--     -   Rename @spsStdCount@, @pSpsStd@, @ppsStdCount@, and @pPpsStd@ to
--         @stdSPSCount@, @pStdSPSs@, @stdPPSCount@, and @pStdPPSs@,
--         respectively, in @VkVideoDecodeH264SessionParametersAddInfoEXT@
--
--     -   Rename @maxSpsStdCount@ and @maxPpsStdCount@ to @maxStdSPSCount@
--         and @maxStdPPSCount@, respectively, in
--         @VkVideoDecodeH264SessionParametersCreateInfoEXT@
--
--     -   Rename @slicesCount@ and @pSlicesDataOffsets@ to @sliceCount@
--         and @pSliceOffsets@, respectively, in
--         @VkVideoDecodeH264PictureInfoEXT@
--
-- -   Revision 8, 2022-09-29 (Daniel Rakos)
--
--     -   Change extension from @EXT@ to @KHR@
--
--     -   Extension is no longer provisional
--
-- -   Revision 9, 2023-12-05 (Daniel Rakos)
--
--     -   Condition reference picture setup based on the value of
--         @StdVideoDecodeH264PictureInfo::flags.is_reference@
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_decode_h264 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_decode_h264  ( VideoDecodeH264ProfileInfoKHR(..)
                                                   , VideoDecodeH264CapabilitiesKHR(..)
                                                   , VideoDecodeH264SessionParametersAddInfoKHR(..)
                                                   , VideoDecodeH264SessionParametersCreateInfoKHR(..)
                                                   , VideoDecodeH264PictureInfoKHR(..)
                                                   , VideoDecodeH264DpbSlotInfoKHR(..)
                                                   , VideoDecodeH264PictureLayoutFlagsKHR
                                                   , VideoDecodeH264PictureLayoutFlagBitsKHR( VIDEO_DECODE_H264_PICTURE_LAYOUT_PROGRESSIVE_KHR
                                                                                            , VIDEO_DECODE_H264_PICTURE_LAYOUT_INTERLACED_INTERLEAVED_LINES_BIT_KHR
                                                                                            , VIDEO_DECODE_H264_PICTURE_LAYOUT_INTERLACED_SEPARATE_PLANES_BIT_KHR
                                                                                            , ..
                                                                                            )
                                                   , KHR_VIDEO_DECODE_H264_SPEC_VERSION
                                                   , pattern KHR_VIDEO_DECODE_H264_SPEC_VERSION
                                                   , KHR_VIDEO_DECODE_H264_EXTENSION_NAME
                                                   , pattern KHR_VIDEO_DECODE_H264_EXTENSION_NAME
                                                   , StdVideoH264SpsVuiFlags(..)
                                                   , StdVideoH264HrdParameters(..)
                                                   , StdVideoH264SequenceParameterSetVui(..)
                                                   , StdVideoH264SpsFlags(..)
                                                   , StdVideoH264ScalingLists(..)
                                                   , StdVideoH264SequenceParameterSet(..)
                                                   , StdVideoH264PpsFlags(..)
                                                   , StdVideoH264PictureParameterSet(..)
                                                   , StdVideoDecodeH264PictureInfoFlags(..)
                                                   , StdVideoDecodeH264PictureInfo(..)
                                                   , StdVideoDecodeH264ReferenceInfoFlags(..)
                                                   , StdVideoDecodeH264ReferenceInfo(..)
                                                   , VideoCodecOperationFlagBitsKHR(..)
                                                   , VideoCodecOperationFlagsKHR
                                                   , StdVideoH264ChromaFormatIdc(..)
                                                   , StdVideoH264ProfileIdc(..)
                                                   , StdVideoH264LevelIdc(..)
                                                   , StdVideoH264PocType(..)
                                                   , StdVideoH264AspectRatioIdc(..)
                                                   , StdVideoH264WeightedBipredIdc(..)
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
                                                   , STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE
                                                   , pattern STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE
                                                   ) where

import Data.Bits (Bits)
import Data.Bits (FiniteBits)
import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Utils (maybePeek)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import GHC.Show (showString)
import Numeric (showHex)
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
import Data.String (IsString)
import Data.Typeable (Typeable)
import Foreign.Storable (Storable)
import Foreign.Storable (Storable(peek))
import Foreign.Storable (Storable(poke))
import qualified Foreign.Storable (Storable(..))
import GHC.Generics (Generic)
import Foreign.Ptr (Ptr)
import GHC.Read (Read(readPrec))
import GHC.Show (Show(showsPrec))
import Data.Word (Word32)
import Data.Kind (Type)
import Control.Monad.Trans.Cont (ContT(..))
import Data.Vector (Vector)
import Vulkan.CStruct.Utils (advancePtrBytes)
import Vulkan.CStruct.Extends (Extends)
import Vulkan.Core10.FundamentalTypes (Flags)
import Vulkan.Core10.FundamentalTypes (Offset2D)
import Vulkan.Core10.Query (QueryPoolCreateInfo)
import Vulkan.Video.H264Decode (StdVideoDecodeH264PictureInfo)
import Vulkan.Video.H264Decode (StdVideoDecodeH264ReferenceInfo)
import Vulkan.Video.H264 (StdVideoH264LevelIdc)
import Vulkan.Video.H264 (StdVideoH264PictureParameterSet)
import Vulkan.Video.H264 (StdVideoH264ProfileIdc)
import Vulkan.Video.H264 (StdVideoH264SequenceParameterSet)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H264_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H264_DPB_SLOT_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H264_PICTURE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H264_PROFILE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H264_SESSION_PARAMETERS_ADD_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H264_SESSION_PARAMETERS_CREATE_INFO_KHR))
import Vulkan.Video.H264Decode (STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE)
import Vulkan.Video.H264 (STD_VIDEO_H264_CPB_CNT_LIST_SIZE)
import Vulkan.Video.H264 (STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS)
import Vulkan.Video.H264 (STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS)
import Vulkan.Video.H264 (STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS)
import Vulkan.Video.H264 (STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS)
import Vulkan.Video.H264Decode (StdVideoDecodeH264PictureInfo(..))
import Vulkan.Video.H264Decode (StdVideoDecodeH264PictureInfoFlags(..))
import Vulkan.Video.H264Decode (StdVideoDecodeH264ReferenceInfo(..))
import Vulkan.Video.H264Decode (StdVideoDecodeH264ReferenceInfoFlags(..))
import Vulkan.Video.H264 (StdVideoH264AspectRatioIdc(..))
import Vulkan.Video.H264 (StdVideoH264ChromaFormatIdc(..))
import Vulkan.Video.H264 (StdVideoH264HrdParameters(..))
import Vulkan.Video.H264 (StdVideoH264LevelIdc(..))
import Vulkan.Video.H264 (StdVideoH264PictureParameterSet(..))
import Vulkan.Video.H264 (StdVideoH264PocType(..))
import Vulkan.Video.H264 (StdVideoH264PpsFlags(..))
import Vulkan.Video.H264 (StdVideoH264ProfileIdc(..))
import Vulkan.Video.H264 (StdVideoH264ScalingLists(..))
import Vulkan.Video.H264 (StdVideoH264SequenceParameterSet(..))
import Vulkan.Video.H264 (StdVideoH264SequenceParameterSetVui(..))
import Vulkan.Video.H264 (StdVideoH264SpsFlags(..))
import Vulkan.Video.H264 (StdVideoH264SpsVuiFlags(..))
import Vulkan.Video.H264 (StdVideoH264WeightedBipredIdc(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodecOperationFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodecOperationFlagsKHR)
import Vulkan.Video.H264Decode (pattern STD_VIDEO_DECODE_H264_FIELD_ORDER_COUNT_LIST_SIZE)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_CPB_CNT_LIST_SIZE)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS)
-- | VkVideoDecodeH264ProfileInfoKHR - Structure specifying H.264
-- decode-specific video profile parameters
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoDecodeH264ProfileInfoKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H264_PROFILE_INFO_KHR'
--
-- -   #VUID-VkVideoDecodeH264ProfileInfoKHR-pictureLayout-parameter# If
--     @pictureLayout@ is not @0@, @pictureLayout@ /must/ be a valid
--     'VideoDecodeH264PictureLayoutFlagBitsKHR' value
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structures>]
--
--     -   'Vulkan.Core10.Query.QueryPoolCreateInfo'
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_h264 VK_KHR_video_decode_h264>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoDecodeH264PictureLayoutFlagBitsKHR'
data VideoDecodeH264ProfileInfoKHR = VideoDecodeH264ProfileInfoKHR
  { -- | @stdProfileIdc@ is a 'Vulkan.Video.H264.StdVideoH264ProfileIdc' value
    -- specifying the H.264 codec profile IDC, where enum constant
    -- 'Vulkan.Video.H264.STD_VIDEO_H264_PROFILE_IDC_BASELINE' identifies the
    -- Constrained Baseline profile as defined in A.2.1.1 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>,
    -- and all other values correspond to profiles defined in section A.2 of
    -- the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>.
    stdProfileIdc :: StdVideoH264ProfileIdc
  , -- | @pictureLayout@ is a 'VideoDecodeH264PictureLayoutFlagBitsKHR' value
    -- specifying the picture layout used by the H.264 video sequence to be
    -- decoded.
    pictureLayout :: VideoDecodeH264PictureLayoutFlagBitsKHR
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeH264ProfileInfoKHR)
#endif
deriving instance Show VideoDecodeH264ProfileInfoKHR

instance Extends QueryPoolCreateInfo VideoDecodeH264ProfileInfoKHR

instance ToCStruct VideoDecodeH264ProfileInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeH264ProfileInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H264_PROFILE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoH264ProfileIdc)) (stdProfileIdc)
    poke ((p `plusPtr` 20 :: Ptr VideoDecodeH264PictureLayoutFlagBitsKHR)) (pictureLayout)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H264_PROFILE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoH264ProfileIdc)) (zero)
    f

instance FromCStruct VideoDecodeH264ProfileInfoKHR where
  peekCStruct p = do
    stdProfileIdc <- peek @StdVideoH264ProfileIdc ((p `plusPtr` 16 :: Ptr StdVideoH264ProfileIdc))
    pictureLayout <- peek @VideoDecodeH264PictureLayoutFlagBitsKHR ((p `plusPtr` 20 :: Ptr VideoDecodeH264PictureLayoutFlagBitsKHR))
    pure $ VideoDecodeH264ProfileInfoKHR
             stdProfileIdc pictureLayout

instance Storable VideoDecodeH264ProfileInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoDecodeH264ProfileInfoKHR where
  zero = VideoDecodeH264ProfileInfoKHR
           zero
           zero


-- | VkVideoDecodeH264CapabilitiesKHR - Structure describing H.264 decode
-- capabilities
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_h264 VK_KHR_video_decode_h264>,
-- 'Vulkan.Core10.FundamentalTypes.Offset2D',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeH264CapabilitiesKHR = VideoDecodeH264CapabilitiesKHR
  { -- | @maxLevelIdc@ is a 'Vulkan.Video.H264.StdVideoH264LevelIdc' value
    -- indicating the maximum H.264 level supported by the profile, where enum
    -- constant @STD_VIDEO_H264_LEVEL_IDC_\<major>_\<minor>@ identifies H.264
    -- level @\<major>.\<minor>@ as defined in section A.3 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>.
    maxLevelIdc :: StdVideoH264LevelIdc
  , -- | @fieldOffsetGranularity@ is the minimum alignment for
    -- 'Vulkan.Extensions.VK_KHR_video_queue.VideoPictureResourceInfoKHR'::@codedOffset@
    -- specified for a
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resources video picture resource>
    -- when using the picture layout
    -- 'VIDEO_DECODE_H264_PICTURE_LAYOUT_INTERLACED_SEPARATE_PLANES_BIT_KHR'.
    fieldOffsetGranularity :: Offset2D
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeH264CapabilitiesKHR)
#endif
deriving instance Show VideoDecodeH264CapabilitiesKHR

instance ToCStruct VideoDecodeH264CapabilitiesKHR where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeH264CapabilitiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H264_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoH264LevelIdc)) (maxLevelIdc)
    poke ((p `plusPtr` 20 :: Ptr Offset2D)) (fieldOffsetGranularity)
    f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H264_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoH264LevelIdc)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Offset2D)) (zero)
    f

instance FromCStruct VideoDecodeH264CapabilitiesKHR where
  peekCStruct p = do
    maxLevelIdc <- peek @StdVideoH264LevelIdc ((p `plusPtr` 16 :: Ptr StdVideoH264LevelIdc))
    fieldOffsetGranularity <- peekCStruct @Offset2D ((p `plusPtr` 20 :: Ptr Offset2D))
    pure $ VideoDecodeH264CapabilitiesKHR
             maxLevelIdc fieldOffsetGranularity

instance Storable VideoDecodeH264CapabilitiesKHR where
  sizeOf ~_ = 32
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoDecodeH264CapabilitiesKHR where
  zero = VideoDecodeH264CapabilitiesKHR
           zero
           zero


-- | VkVideoDecodeH264SessionParametersAddInfoKHR - Structure specifies H.264
-- decoder parameter set information
--
-- = Description
--
-- This structure /can/ be specified in the following places:
--
-- -   In the @pParametersAddInfo@ member of the
--     'VideoDecodeH264SessionParametersCreateInfoKHR' structure specified
--     in the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR'
--     used to create a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-parameters video session parameters>
--     object. In this case, if the video codec operation the video session
--     parameters object is created with is
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR',
--     then it defines the set of initial parameters to add to the created
--     object (see
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#creating-video-session-parameters Creating Video Session Parameters>).
--
-- -   In the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersUpdateInfoKHR'.
--     In this case, if the video codec operation the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-parameters video session parameters>
--     object to be updated was created with is
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR',
--     then it defines the set of parameters to add to it (see
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-parameters-update Updating Video Session Parameters>).
--
-- == Valid Usage
--
-- -   #VUID-VkVideoDecodeH264SessionParametersAddInfoKHR-None-04825# The
--     @seq_parameter_set_id@ member of each
--     'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' structure
--     specified in the elements of @pStdSPSs@ /must/ be unique within
--     @pStdSPSs@
--
-- -   #VUID-VkVideoDecodeH264SessionParametersAddInfoKHR-None-04826# The
--     pair constructed from the @seq_parameter_set_id@ and
--     @pic_parameter_set_id@ members of each
--     'Vulkan.Video.H264.StdVideoH264PictureParameterSet' structure
--     specified in the elements of @pStdPPSs@ /must/ be unique within
--     @pStdPPSs@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoDecodeH264SessionParametersAddInfoKHR-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H264_SESSION_PARAMETERS_ADD_INFO_KHR'
--
-- -   #VUID-VkVideoDecodeH264SessionParametersAddInfoKHR-pStdSPSs-parameter#
--     If @stdSPSCount@ is not @0@, @pStdSPSs@ /must/ be a valid pointer to
--     an array of @stdSPSCount@
--     'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' values
--
-- -   #VUID-VkVideoDecodeH264SessionParametersAddInfoKHR-pStdPPSs-parameter#
--     If @stdPPSCount@ is not @0@, @pStdPPSs@ /must/ be a valid pointer to
--     an array of @stdPPSCount@
--     'Vulkan.Video.H264.StdVideoH264PictureParameterSet' values
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersUpdateInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_h264 VK_KHR_video_decode_h264>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoDecodeH264SessionParametersCreateInfoKHR'
data VideoDecodeH264SessionParametersAddInfoKHR = VideoDecodeH264SessionParametersAddInfoKHR
  { -- | @pStdSPSs@ is a pointer to an array of
    -- 'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' structures
    -- describing the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-sps H.264 SPS>
    -- entries to add.
    stdSPSs :: Vector StdVideoH264SequenceParameterSet
  , -- | @pStdPPSs@ is a pointer to an array of
    -- 'Vulkan.Video.H264.StdVideoH264PictureParameterSet' structures
    -- describing the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-pps H.264 PPS>
    -- entries to add.
    stdPPSs :: Vector StdVideoH264PictureParameterSet
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeH264SessionParametersAddInfoKHR)
#endif
deriving instance Show VideoDecodeH264SessionParametersAddInfoKHR

instance ToCStruct VideoDecodeH264SessionParametersAddInfoKHR where
  withCStruct x f = allocaBytes 48 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeH264SessionParametersAddInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H264_SESSION_PARAMETERS_ADD_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word32)) ((fromIntegral (Data.Vector.length $ (stdSPSs)) :: Word32))
    pPStdSPSs' <- ContT $ allocaBytes @StdVideoH264SequenceParameterSet ((Data.Vector.length (stdSPSs)) * 88)
    Data.Vector.imapM_ (\i e -> ContT $ pokeCStruct (pPStdSPSs' `plusPtr` (88 * (i)) :: Ptr StdVideoH264SequenceParameterSet) (e) . ($ ())) (stdSPSs)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoH264SequenceParameterSet))) (pPStdSPSs')
    lift $ poke ((p `plusPtr` 32 :: Ptr Word32)) ((fromIntegral (Data.Vector.length $ (stdPPSs)) :: Word32))
    pPStdPPSs' <- ContT $ allocaBytes @StdVideoH264PictureParameterSet ((Data.Vector.length (stdPPSs)) * 24)
    Data.Vector.imapM_ (\i e -> ContT $ pokeCStruct (pPStdPPSs' `plusPtr` (24 * (i)) :: Ptr StdVideoH264PictureParameterSet) (e) . ($ ())) (stdPPSs)
    lift $ poke ((p `plusPtr` 40 :: Ptr (Ptr StdVideoH264PictureParameterSet))) (pPStdPPSs')
    lift $ f
  cStructSize = 48
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H264_SESSION_PARAMETERS_ADD_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    f

instance FromCStruct VideoDecodeH264SessionParametersAddInfoKHR where
  peekCStruct p = do
    stdSPSCount <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    pStdSPSs <- peek @(Ptr StdVideoH264SequenceParameterSet) ((p `plusPtr` 24 :: Ptr (Ptr StdVideoH264SequenceParameterSet)))
    pStdSPSs' <- generateM (fromIntegral stdSPSCount) (\i -> peekCStruct @StdVideoH264SequenceParameterSet ((pStdSPSs `advancePtrBytes` (88 * (i)) :: Ptr StdVideoH264SequenceParameterSet)))
    stdPPSCount <- peek @Word32 ((p `plusPtr` 32 :: Ptr Word32))
    pStdPPSs <- peek @(Ptr StdVideoH264PictureParameterSet) ((p `plusPtr` 40 :: Ptr (Ptr StdVideoH264PictureParameterSet)))
    pStdPPSs' <- generateM (fromIntegral stdPPSCount) (\i -> peekCStruct @StdVideoH264PictureParameterSet ((pStdPPSs `advancePtrBytes` (24 * (i)) :: Ptr StdVideoH264PictureParameterSet)))
    pure $ VideoDecodeH264SessionParametersAddInfoKHR
             pStdSPSs' pStdPPSs'

instance Zero VideoDecodeH264SessionParametersAddInfoKHR where
  zero = VideoDecodeH264SessionParametersAddInfoKHR
           mempty
           mempty


-- | VkVideoDecodeH264SessionParametersCreateInfoKHR - Structure specifies
-- H.264 decoder parameter set information
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoDecodeH264SessionParametersCreateInfoKHR-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H264_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
-- -   #VUID-VkVideoDecodeH264SessionParametersCreateInfoKHR-pParametersAddInfo-parameter#
--     If @pParametersAddInfo@ is not @NULL@, @pParametersAddInfo@ /must/
--     be a valid pointer to a valid
--     'VideoDecodeH264SessionParametersAddInfoKHR' structure
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_h264 VK_KHR_video_decode_h264>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoDecodeH264SessionParametersAddInfoKHR'
data VideoDecodeH264SessionParametersCreateInfoKHR = VideoDecodeH264SessionParametersCreateInfoKHR
  { -- | @maxStdSPSCount@ is the maximum number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-sps H.264 SPS>
    -- entries the created 'Vulkan.Video.Handles.VideoSessionParametersKHR'
    -- /can/ contain.
    maxStdSPSCount :: Word32
  , -- | @maxStdPPSCount@ is the maximum number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-pps H.264 PPS>
    -- entries the created 'Vulkan.Video.Handles.VideoSessionParametersKHR'
    -- /can/ contain.
    maxStdPPSCount :: Word32
  , -- | @pParametersAddInfo@ is @NULL@ or a pointer to a
    -- 'VideoDecodeH264SessionParametersAddInfoKHR' structure specifying H.264
    -- parameters to add upon object creation.
    parametersAddInfo :: Maybe VideoDecodeH264SessionParametersAddInfoKHR
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeH264SessionParametersCreateInfoKHR)
#endif
deriving instance Show VideoDecodeH264SessionParametersCreateInfoKHR

instance ToCStruct VideoDecodeH264SessionParametersCreateInfoKHR where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeH264SessionParametersCreateInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H264_SESSION_PARAMETERS_CREATE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word32)) (maxStdSPSCount)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word32)) (maxStdPPSCount)
    pParametersAddInfo'' <- case (parametersAddInfo) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr VideoDecodeH264SessionParametersAddInfoKHR))) pParametersAddInfo''
    lift $ f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H264_SESSION_PARAMETERS_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoDecodeH264SessionParametersCreateInfoKHR where
  peekCStruct p = do
    maxStdSPSCount <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    maxStdPPSCount <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    pParametersAddInfo <- peek @(Ptr VideoDecodeH264SessionParametersAddInfoKHR) ((p `plusPtr` 24 :: Ptr (Ptr VideoDecodeH264SessionParametersAddInfoKHR)))
    pParametersAddInfo' <- maybePeek (\j -> peekCStruct @VideoDecodeH264SessionParametersAddInfoKHR (j)) pParametersAddInfo
    pure $ VideoDecodeH264SessionParametersCreateInfoKHR
             maxStdSPSCount maxStdPPSCount pParametersAddInfo'

instance Zero VideoDecodeH264SessionParametersCreateInfoKHR where
  zero = VideoDecodeH264SessionParametersCreateInfoKHR
           zero
           zero
           Nothing


-- | VkVideoDecodeH264PictureInfoKHR - Structure specifies H.264 decode
-- picture parameters when decoding a picture
--
-- = Description
--
-- This structure is specified in the @pNext@ chain of the
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'
-- structure passed to
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.cmdDecodeVideoKHR' to
-- specify the codec-specific picture information for an
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264 H.264 decode operation>.
--
-- [Decode Output Picture Information]
--     When this structure is specified in the @pNext@ chain of the
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'
--     structure passed to
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.cmdDecodeVideoKHR', the
--     information related to the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-output-picture-info decode output picture>
--     is defined as follows:
--
--     -   If @pStdPictureInfo->flags.field_pic_flag@ is not set, then the
--         picture represents a frame.
--
--     -   If @pStdPictureInfo->flags.field_pic_flag@ is set, then the
--         picture represents a field. Specifically:
--
--         -   If @pStdPictureInfo->flags.bottom_field_flag@ is not set,
--             then the picture represents the top field of the frame.
--
--         -   If @pStdPictureInfo->flags.bottom_field_flag@ is set, then
--             the picture represents the bottom field of the frame.
--
--     -   The image subregion used is determined according to the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-picture-data-access H.264 Decode Picture Data Access>
--         section.
--
--     -   The decode output picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-picture-info H.264 picture information>
--         provided in @pStdPictureInfo@.
--
-- [Std Picture Information]
--     The members of the
--     'Vulkan.Video.H264Decode.StdVideoDecodeH264PictureInfo' structure
--     pointed to by @pStdPictureInfo@ are interpreted as follows:
--
--     -   @reserved1@ and @reserved2@ are used only for padding purposes
--         and are otherwise ignored;
--
--     -   @flags.is_intra@ as defined in section 3.73 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--     -   @flags.is_reference@ as defined in section 3.136 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--     -   @flags.complementary_field_pair@ as defined in section 3.35 of
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--     -   @seq_parameter_set_id@ and @pic_parameter_set_id@ are used to
--         identify the active parameter sets, as described below;
--
--     -   all other members are interpreted as defined in section 7.4.3 of
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>.
--
-- Reference picture setup is controlled by the value of
-- 'Vulkan.Video.H264Decode.StdVideoDecodeH264PictureInfo'::@flags.is_reference@.
-- If it is set and a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-reconstructed-picture-info reconstructed picture>
-- is specified, then the latter is used as the target of picture
-- reconstruction to
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states activate>
-- the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
-- specified in @pDecodeInfo->pSetupReferenceSlot->slotIndex@. If
-- 'Vulkan.Video.H264Decode.StdVideoDecodeH264PictureInfo'::@flags.is_reference@
-- is not set, but a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-reconstructed-picture-info reconstructed picture>
-- is specified, then the corresponding picture reference associated with
-- the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
-- is invalidated, as described in the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states DPB Slot States>
-- section.
--
-- [Active Parameter Sets]
--     The members of the
--     'Vulkan.Video.H264Decode.StdVideoDecodeH264PictureInfo' structure
--     pointed to by @pStdPictureInfo@ are used to select the active
--     parameter sets to use from the specified
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-inline-parameter-sets inline parameter sets>
--     or from the bound video session parameters object, as follows:
--
--     -   #decode-h264-active-sps# The /active SPS/ is the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-sps SPS>
--         identified by the key specified in
--         'Vulkan.Video.H264Decode.StdVideoDecodeH264PictureInfo'::@seq_parameter_set_id@.
--
--     -   #decode-h264-active-pps# The /active PPS/ is the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-pps PPS>
--         identified by the key specified by the pair constructed from
--         'Vulkan.Video.H264Decode.StdVideoDecodeH264PictureInfo'::@seq_parameter_set_id@
--         and
--         'Vulkan.Video.H264Decode.StdVideoDecodeH264PictureInfo'::@pic_parameter_set_id@.
--
-- If the bound video session was created with
-- 'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR'
-- and any of the active parameter sets are specified
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-inline-parameter-sets inline>,
-- then the corresponding inline parameter set is used. Otherwise, the
-- parameter set in question is sourced from the bound video session
-- parameters object.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_h264 VK_KHR_video_decode_h264>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeH264PictureInfoKHR = VideoDecodeH264PictureInfoKHR
  { -- | @pStdPictureInfo@ is a pointer to a
    -- 'Vulkan.Video.H264Decode.StdVideoDecodeH264PictureInfo' structure
    -- specifying
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-picture-info H.264 picture information>.
    --
    -- #VUID-VkVideoDecodeH264PictureInfoKHR-pStdPictureInfo-parameter#
    -- @pStdPictureInfo@ /must/ be a valid pointer to a valid
    -- 'Vulkan.Video.H264Decode.StdVideoDecodeH264PictureInfo' value
    stdPictureInfo :: StdVideoDecodeH264PictureInfo
  , -- | @pSliceOffsets@ is a pointer to an array of @sliceCount@ offsets
    -- specifying the start offset of the slices of the picture within the
    -- video bitstream buffer range specified in
    -- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'.
    --
    -- #VUID-VkVideoDecodeH264PictureInfoKHR-pSliceOffsets-parameter#
    -- @pSliceOffsets@ /must/ be a valid pointer to an array of @sliceCount@
    -- @uint32_t@ values
    sliceOffsets :: Vector Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeH264PictureInfoKHR)
#endif
deriving instance Show VideoDecodeH264PictureInfoKHR

instance ToCStruct VideoDecodeH264PictureInfoKHR where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeH264PictureInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H264_PICTURE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdPictureInfo'' <- ContT $ withCStruct (stdPictureInfo)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeH264PictureInfo))) pStdPictureInfo''
    lift $ poke ((p `plusPtr` 24 :: Ptr Word32)) ((fromIntegral (Data.Vector.length $ (sliceOffsets)) :: Word32))
    pPSliceOffsets' <- ContT $ allocaBytes @Word32 ((Data.Vector.length (sliceOffsets)) * 4)
    lift $ Data.Vector.imapM_ (\i e -> poke (pPSliceOffsets' `plusPtr` (4 * (i)) :: Ptr Word32) (e)) (sliceOffsets)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr Word32))) (pPSliceOffsets')
    lift $ f
  cStructSize = 40
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H264_PICTURE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdPictureInfo'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeH264PictureInfo))) pStdPictureInfo''
    lift $ f

instance FromCStruct VideoDecodeH264PictureInfoKHR where
  peekCStruct p = do
    pStdPictureInfo <- peekCStruct @StdVideoDecodeH264PictureInfo =<< peek ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeH264PictureInfo)))
    sliceCount <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    pSliceOffsets <- peek @(Ptr Word32) ((p `plusPtr` 32 :: Ptr (Ptr Word32)))
    pSliceOffsets' <- generateM (fromIntegral sliceCount) (\i -> peek @Word32 ((pSliceOffsets `advancePtrBytes` (4 * (i)) :: Ptr Word32)))
    pure $ VideoDecodeH264PictureInfoKHR
             pStdPictureInfo pSliceOffsets'

instance Zero VideoDecodeH264PictureInfoKHR where
  zero = VideoDecodeH264PictureInfoKHR
           zero
           mempty


-- | VkVideoDecodeH264DpbSlotInfoKHR - Structure specifies H.264 decode DPB
-- picture information
--
-- = Description
--
-- This structure is specified in the @pNext@ chain of
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pSetupReferenceSlot@,
-- if not @NULL@, and the @pNext@ chain of the elements of
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pReferenceSlots@
-- to specify the codec-specific reference picture information for an
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264 H.264 decode operation>.
--
-- [Active Reference Picture Information]
--     When this structure is specified in the @pNext@ chain of the
--     elements of
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pReferenceSlots@,
--     one or two elements are added to the list of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-active-reference-picture-info active reference pictures>
--     used by the video decode operation for each element of
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pReferenceSlots@
--     as follows:
--
--     -   If neither @pStdReferenceInfo->flags.top_field_flag@ nor
--         @pStdReferenceInfo->flags.bottom_field_flag@ is set, then the
--         picture is added as a frame reference to the list of active
--         reference pictures.
--
--     -   If @pStdReferenceInfo->flags.top_field_flag@ is set, then the
--         picture is added as a top field reference to the list of active
--         reference pictures.
--
--     -   If @pStdReferenceInfo->flags.bottom_field_flag@ is set, then the
--         picture is added as a bottom field reference to the list of
--         active reference pictures.
--
--     -   For each added reference picture, the corresponding image
--         subregion used is determined according to the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-picture-data-access H.264 Decode Picture Data Access>
--         section.
--
--     -   Each added reference picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--         index specified in the @slotIndex@ member of the corresponding
--         element of
--         'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pReferenceSlots@.
--
--     -   Each added reference picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-reference-info H.264 reference information>
--         provided in @pStdReferenceInfo@.
--
-- When both the top and bottom field of an interlaced frame currently
-- associated with a DPB slot is intended to be used as an active reference
-- picture and both fields are stored in the same image subregion (which is
-- the case when using
-- 'VIDEO_DECODE_H264_PICTURE_LAYOUT_INTERLACED_INTERLEAVED_LINES_BIT_KHR'
-- which stores the two fields at even and odd scanlines of the same image
-- subregion), both references have to be provided through a single
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
-- structure that has both @flags.top_field_flag@ and
-- @flags.bottom_field_flag@ set in the
-- 'Vulkan.Video.H264Decode.StdVideoDecodeH264ReferenceInfo' structure
-- pointed to by the @pStdReferenceInfo@ member of the
-- 'VideoDecodeH264DpbSlotInfoKHR' structure included in the corresponding
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
-- structure’s @pNext@ chain. However, this approach can only be used when
-- both fields are stored in the same image subregion. If that is not the
-- case (e.g. when using
-- 'VIDEO_DECODE_H264_PICTURE_LAYOUT_INTERLACED_SEPARATE_PLANES_BIT_KHR'
-- which requires separate @codedOffset@ values for the two fields and also
-- allows storing the two fields of a frame in separate image layers or
-- entirely separate images), then a separate
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
-- structure needs to be provided for referencing the two fields, each only
-- setting one of @flags.top_field_flag@ or @flags.bottom_field_flag@, and
-- providing the appropriate video picture resource information in
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'::@pPictureResource@.
--
-- [Reconstructed Picture Information]
--     When this structure is specified in the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pSetupReferenceSlot@,
--     the information related to the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-reconstructed-picture-info reconstructed picture>
--     is defined as follows:
--
--     -   If neither @pStdReferenceInfo->flags.top_field_flag@ nor
--         @pStdReferenceInfo->flags.bottom_field_flag@ is set, then the
--         picture represents a frame.
--
--     -   If @pStdReferenceInfo->flags.top_field_flag@ is set, then the
--         picture represents a field, specifically, the top field of the
--         frame.
--
--     -   If @pStdReferenceInfo->flags.bottom_field_flag@ is set, then the
--         picture represents a field, specifically, the bottom field of
--         the frame.
--
--     -   The image subregion used is determined according to the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-picture-data-access H.264 Decode Picture Data Access>
--         section.
--
--     -   If
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-ref-pic-setup reference picture setup>
--         is requested, then the reconstructed picture is used to
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states activate>
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--         with the index specified in
--         'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pSetupReferenceSlot->slotIndex@.
--
--     -   The reconstructed picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-reference-info H.264 reference information>
--         provided in @pStdReferenceInfo@.
--
-- [Std Reference Information]
--     The members of the
--     'Vulkan.Video.H264Decode.StdVideoDecodeH264ReferenceInfo' structure
--     pointed to by @pStdReferenceInfo@ are interpreted as follows:
--
--     -   @flags.top_field_flag@ is used to indicate whether the reference
--         is used as top field reference;
--
--     -   @flags.bottom_field_flag@ is used to indicate whether the
--         reference is used as bottom field reference;
--
--     -   @flags.used_for_long_term_reference@ is used to indicate whether
--         the picture is marked as “used for long-term reference” as
--         defined in section 8.2.5.1 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--     -   @flags.is_non_existing@ is used to indicate whether the picture
--         is marked as “non-existing” as defined in section 8.2.5.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--     -   all other members are interpreted as defined in section 8.2 of
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_h264 VK_KHR_video_decode_h264>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeH264DpbSlotInfoKHR = VideoDecodeH264DpbSlotInfoKHR
  { -- | @pStdReferenceInfo@ is a pointer to a
    -- 'Vulkan.Video.H264Decode.StdVideoDecodeH264ReferenceInfo' structure
    -- specifying
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-reference-info H.264 reference information>.
    --
    -- #VUID-VkVideoDecodeH264DpbSlotInfoKHR-pStdReferenceInfo-parameter#
    -- @pStdReferenceInfo@ /must/ be a valid pointer to a valid
    -- 'Vulkan.Video.H264Decode.StdVideoDecodeH264ReferenceInfo' value
    stdReferenceInfo :: StdVideoDecodeH264ReferenceInfo }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeH264DpbSlotInfoKHR)
#endif
deriving instance Show VideoDecodeH264DpbSlotInfoKHR

instance ToCStruct VideoDecodeH264DpbSlotInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeH264DpbSlotInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H264_DPB_SLOT_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdReferenceInfo'' <- ContT $ withCStruct (stdReferenceInfo)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeH264ReferenceInfo))) pStdReferenceInfo''
    lift $ f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H264_DPB_SLOT_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdReferenceInfo'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeH264ReferenceInfo))) pStdReferenceInfo''
    lift $ f

instance FromCStruct VideoDecodeH264DpbSlotInfoKHR where
  peekCStruct p = do
    pStdReferenceInfo <- peekCStruct @StdVideoDecodeH264ReferenceInfo =<< peek ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeH264ReferenceInfo)))
    pure $ VideoDecodeH264DpbSlotInfoKHR
             pStdReferenceInfo

instance Zero VideoDecodeH264DpbSlotInfoKHR where
  zero = VideoDecodeH264DpbSlotInfoKHR
           zero


type VideoDecodeH264PictureLayoutFlagsKHR = VideoDecodeH264PictureLayoutFlagBitsKHR

-- | VkVideoDecodeH264PictureLayoutFlagBitsKHR - H.264 video decode picture
-- layout flags
--
-- = Description
--
-- -   'VIDEO_DECODE_H264_PICTURE_LAYOUT_PROGRESSIVE_KHR' specifies support
--     for progressive content. This flag has the value @0@.
--
-- -   'VIDEO_DECODE_H264_PICTURE_LAYOUT_INTERLACED_INTERLEAVED_LINES_BIT_KHR'
--     specifies support for or use of a picture layout for interlaced
--     content where all lines belonging to the top field are decoded to
--     the even-numbered lines within the picture resource, and all lines
--     belonging to the bottom field are decoded to the odd-numbered lines
--     within the picture resource.
--
-- -   'VIDEO_DECODE_H264_PICTURE_LAYOUT_INTERLACED_SEPARATE_PLANES_BIT_KHR'
--     specifies support for or use of a picture layout for interlaced
--     content where all lines belonging to a field are grouped together in
--     a single image subregion, and the two fields comprising the frame
--     /can/ be stored in separate image subregions of the same image
--     subresource or in separate image subresources.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_h264 VK_KHR_video_decode_h264>,
-- 'VideoDecodeH264PictureLayoutFlagsKHR', 'VideoDecodeH264ProfileInfoKHR'
newtype VideoDecodeH264PictureLayoutFlagBitsKHR = VideoDecodeH264PictureLayoutFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoDecodeH264PictureLayoutFlagBitsKHR" "VK_VIDEO_DECODE_H264_PICTURE_LAYOUT_PROGRESSIVE_KHR"
pattern VIDEO_DECODE_H264_PICTURE_LAYOUT_PROGRESSIVE_KHR = VideoDecodeH264PictureLayoutFlagBitsKHR 0x00000000

-- No documentation found for Nested "VkVideoDecodeH264PictureLayoutFlagBitsKHR" "VK_VIDEO_DECODE_H264_PICTURE_LAYOUT_INTERLACED_INTERLEAVED_LINES_BIT_KHR"
pattern VIDEO_DECODE_H264_PICTURE_LAYOUT_INTERLACED_INTERLEAVED_LINES_BIT_KHR = VideoDecodeH264PictureLayoutFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoDecodeH264PictureLayoutFlagBitsKHR" "VK_VIDEO_DECODE_H264_PICTURE_LAYOUT_INTERLACED_SEPARATE_PLANES_BIT_KHR"
pattern VIDEO_DECODE_H264_PICTURE_LAYOUT_INTERLACED_SEPARATE_PLANES_BIT_KHR = VideoDecodeH264PictureLayoutFlagBitsKHR 0x00000002

conNameVideoDecodeH264PictureLayoutFlagBitsKHR :: String
conNameVideoDecodeH264PictureLayoutFlagBitsKHR = "VideoDecodeH264PictureLayoutFlagBitsKHR"

enumPrefixVideoDecodeH264PictureLayoutFlagBitsKHR :: String
enumPrefixVideoDecodeH264PictureLayoutFlagBitsKHR = "VIDEO_DECODE_H264_PICTURE_LAYOUT_"

showTableVideoDecodeH264PictureLayoutFlagBitsKHR :: [(VideoDecodeH264PictureLayoutFlagBitsKHR, String)]
showTableVideoDecodeH264PictureLayoutFlagBitsKHR =
  [
    ( VIDEO_DECODE_H264_PICTURE_LAYOUT_PROGRESSIVE_KHR
    , "PROGRESSIVE_KHR"
    )
  ,
    ( VIDEO_DECODE_H264_PICTURE_LAYOUT_INTERLACED_INTERLEAVED_LINES_BIT_KHR
    , "INTERLACED_INTERLEAVED_LINES_BIT_KHR"
    )
  ,
    ( VIDEO_DECODE_H264_PICTURE_LAYOUT_INTERLACED_SEPARATE_PLANES_BIT_KHR
    , "INTERLACED_SEPARATE_PLANES_BIT_KHR"
    )
  ]

instance Show VideoDecodeH264PictureLayoutFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoDecodeH264PictureLayoutFlagBitsKHR
      showTableVideoDecodeH264PictureLayoutFlagBitsKHR
      conNameVideoDecodeH264PictureLayoutFlagBitsKHR
      (\(VideoDecodeH264PictureLayoutFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoDecodeH264PictureLayoutFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoDecodeH264PictureLayoutFlagBitsKHR
      showTableVideoDecodeH264PictureLayoutFlagBitsKHR
      conNameVideoDecodeH264PictureLayoutFlagBitsKHR
      VideoDecodeH264PictureLayoutFlagBitsKHR

type KHR_VIDEO_DECODE_H264_SPEC_VERSION = 9

-- No documentation found for TopLevel "VK_KHR_VIDEO_DECODE_H264_SPEC_VERSION"
pattern KHR_VIDEO_DECODE_H264_SPEC_VERSION :: forall a . Integral a => a
pattern KHR_VIDEO_DECODE_H264_SPEC_VERSION = 9


type KHR_VIDEO_DECODE_H264_EXTENSION_NAME = "VK_KHR_video_decode_h264"

-- No documentation found for TopLevel "VK_KHR_VIDEO_DECODE_H264_EXTENSION_NAME"
pattern KHR_VIDEO_DECODE_H264_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern KHR_VIDEO_DECODE_H264_EXTENSION_NAME = "VK_KHR_video_decode_h264"

