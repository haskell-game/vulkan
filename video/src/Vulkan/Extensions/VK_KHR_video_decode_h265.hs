{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_decode_h265 - device extension
--
-- = VK_KHR_video_decode_h265
--
-- [__Name String__]
--     @VK_KHR_video_decode_h265@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     188
--
-- [__Revision__]
--     8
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
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_decode_h265.adoc VK_KHR_video_decode_h265>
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
-- with the H.265\/HEVC video compression standard.
--
-- This extension was promoted to @KHR@ from the provisional extension
-- @VK_EXT_video_decode_h265@.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoDecodeH265CapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR':
--
--     -   'VideoDecodeH265PictureInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR',
--     'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'VideoDecodeH265ProfileInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR':
--
--     -   'VideoDecodeH265DpbSlotInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR':
--
--     -   'VideoDecodeH265SessionParametersCreateInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersUpdateInfoKHR':
--
--     -   'VideoDecodeH265SessionParametersAddInfoKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_DECODE_H265_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_DECODE_H265_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H265_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H265_DPB_SLOT_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H265_PICTURE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H265_PROFILE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H265_SESSION_PARAMETERS_ADD_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H265_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodecOperationFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2018-6-11 (Peter Fang)
--
--     -   Initial draft
--
-- -   Revision 1.6, March 29 2021 (Tony Zlatinski)
--
--     -   Spec and API updates.
--
-- -   Revision 2, 2022-03-16 (Ahmed Abdelkhalek)
--
--     -   Relocate Std header version reporting\/requesting from this
--         extension to VK_KHR_video_queue extension.
--
--     -   Remove the now empty VkVideoDecodeH265SessionCreateInfoEXT.
--
-- -   Revision 3, 2022-03-31 (Ahmed Abdelkhalek)
--
--     -   Use type StdVideoH265Level for
--         VkVideoDecodeH265Capabilities.maxLevel
--
-- -   Revision 4, 2022-08-09 (Daniel Rakos)
--
--     -   Rename @VkVideoDecodeH265ProfileEXT@ to
--         @VkVideoDecodeH265ProfileInfoEXT@
--
-- -   Revision 5, 2022-09-18 (Daniel Rakos)
--
--     -   Rename @vpsStdCount@, @pVpsStd@, @spsStdCount@, @pSpsStd@,
--         @ppsStdCount@, and @pPpsStd@ to @stdVPSCount@, @pStdVPSs@,
--         @stdSPSCount@, @pStdSPSs@, @stdPPSCount@, and @pStdPPSs@,
--         respectively, in @VkVideoDecodeH265SessionParametersAddInfoEXT@
--
--     -   Rename @maxVpsStdCount@, @maxSpsStdCount@, and @maxPpsStdCount@
--         to @maxStdVPSCount@, @maxStdSPSCount@ and @maxStdPPSCount@,
--         respectively, in
--         @VkVideoDecodeH265SessionParametersCreateInfoEXT@
--
--     -   Rename @slicesCount@ and @pSlicesDataOffsets@ to @sliceCount@
--         and @pSliceOffsets@, respectively, in
--         @VkVideoDecodeH265PictureInfoEXT@
--
-- -   Revision 6, 2022-11-14 (Daniel Rakos)
--
--     -   Rename @slice@ to @sliceSegment@ in the APIs for better clarity
--
-- -   Revision 7, 2022-11-14 (Daniel Rakos)
--
--     -   Change extension from @EXT@ to @KHR@
--
--     -   Extension is no longer provisional
--
-- -   Revision 8, 2023-12-05 (Daniel Rakos)
--
--     -   Condition reference picture setup based on the value of
--         @StdVideoDecodeH265PictureInfo::flags.IsReference@
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_decode_h265 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_decode_h265  ( VideoDecodeH265ProfileInfoKHR(..)
                                                   , VideoDecodeH265CapabilitiesKHR(..)
                                                   , VideoDecodeH265SessionParametersAddInfoKHR(..)
                                                   , VideoDecodeH265SessionParametersCreateInfoKHR(..)
                                                   , VideoDecodeH265PictureInfoKHR(..)
                                                   , VideoDecodeH265DpbSlotInfoKHR(..)
                                                   , KHR_VIDEO_DECODE_H265_SPEC_VERSION
                                                   , pattern KHR_VIDEO_DECODE_H265_SPEC_VERSION
                                                   , KHR_VIDEO_DECODE_H265_EXTENSION_NAME
                                                   , pattern KHR_VIDEO_DECODE_H265_EXTENSION_NAME
                                                   , StdVideoH265ProfileTierLevelFlags(..)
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
                                                   , StdVideoDecodeH265PictureInfoFlags(..)
                                                   , StdVideoDecodeH265PictureInfo(..)
                                                   , StdVideoDecodeH265ReferenceInfoFlags(..)
                                                   , StdVideoDecodeH265ReferenceInfo(..)
                                                   , VideoCodecOperationFlagBitsKHR(..)
                                                   , VideoCodecOperationFlagsKHR
                                                   , StdVideoH265ChromaFormatIdc(..)
                                                   , StdVideoH265ProfileIdc(..)
                                                   , StdVideoH265LevelIdc(..)
                                                   , StdVideoH265AspectRatioIdc(..)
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
                                                   , STD_VIDEO_H265_MAX_DPB_SIZE
                                                   , pattern STD_VIDEO_H265_MAX_DPB_SIZE
                                                   , STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS
                                                   , pattern STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS
                                                   , STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE
                                                   , pattern STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE
                                                   ) where

import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Utils (maybePeek)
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
import Foreign.Ptr (Ptr)
import Data.Word (Word32)
import Data.Kind (Type)
import Control.Monad.Trans.Cont (ContT(..))
import Data.Vector (Vector)
import Vulkan.CStruct.Utils (advancePtrBytes)
import Vulkan.CStruct.Extends (Extends)
import Vulkan.Core10.Query (QueryPoolCreateInfo)
import Vulkan.Video.H265Decode (StdVideoDecodeH265PictureInfo)
import Vulkan.Video.H265Decode (StdVideoDecodeH265ReferenceInfo)
import Vulkan.Video.H265 (StdVideoH265LevelIdc)
import Vulkan.Video.H265 (StdVideoH265PictureParameterSet)
import Vulkan.Video.H265 (StdVideoH265ProfileIdc)
import Vulkan.Video.H265 (StdVideoH265SequenceParameterSet)
import Vulkan.Video.H265 (StdVideoH265VideoParameterSet)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H265_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H265_DPB_SLOT_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H265_PICTURE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H265_PROFILE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H265_SESSION_PARAMETERS_ADD_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H265_SESSION_PARAMETERS_CREATE_INFO_KHR))
import Vulkan.Video.H265Decode (STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE)
import Vulkan.Video.H265 (STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE)
import Vulkan.Video.H265 (STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_COLS_LIST_SIZE)
import Vulkan.Video.H265 (STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_ROWS_LIST_SIZE)
import Vulkan.Video.H265 (STD_VIDEO_H265_CPB_CNT_LIST_SIZE)
import Vulkan.Video.H265 (STD_VIDEO_H265_MAX_DPB_SIZE)
import Vulkan.Video.H265 (STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS)
import Vulkan.Video.H265 (STD_VIDEO_H265_PREDICTOR_PALETTE_COMPONENTS_LIST_SIZE)
import Vulkan.Video.H265 (STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE)
import Vulkan.Video.H265 (STD_VIDEO_H265_SCALING_LIST_16X16_NUM_ELEMENTS)
import Vulkan.Video.H265 (STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS)
import Vulkan.Video.H265 (STD_VIDEO_H265_SCALING_LIST_32X32_NUM_ELEMENTS)
import Vulkan.Video.H265 (STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS)
import Vulkan.Video.H265 (STD_VIDEO_H265_SCALING_LIST_4X4_NUM_ELEMENTS)
import Vulkan.Video.H265 (STD_VIDEO_H265_SCALING_LIST_4X4_NUM_LISTS)
import Vulkan.Video.H265 (STD_VIDEO_H265_SCALING_LIST_8X8_NUM_ELEMENTS)
import Vulkan.Video.H265 (STD_VIDEO_H265_SCALING_LIST_8X8_NUM_LISTS)
import Vulkan.Video.H265 (STD_VIDEO_H265_SUBLAYERS_LIST_SIZE)
import Vulkan.Video.H265Decode (StdVideoDecodeH265PictureInfo(..))
import Vulkan.Video.H265Decode (StdVideoDecodeH265PictureInfoFlags(..))
import Vulkan.Video.H265Decode (StdVideoDecodeH265ReferenceInfo(..))
import Vulkan.Video.H265Decode (StdVideoDecodeH265ReferenceInfoFlags(..))
import Vulkan.Video.H265 (StdVideoH265AspectRatioIdc(..))
import Vulkan.Video.H265 (StdVideoH265ChromaFormatIdc(..))
import Vulkan.Video.H265 (StdVideoH265DecPicBufMgr(..))
import Vulkan.Video.H265 (StdVideoH265HrdFlags(..))
import Vulkan.Video.H265 (StdVideoH265HrdParameters(..))
import Vulkan.Video.H265 (StdVideoH265LevelIdc(..))
import Vulkan.Video.H265 (StdVideoH265LongTermRefPicsSps(..))
import Vulkan.Video.H265 (StdVideoH265PictureParameterSet(..))
import Vulkan.Video.H265 (StdVideoH265PpsFlags(..))
import Vulkan.Video.H265 (StdVideoH265PredictorPaletteEntries(..))
import Vulkan.Video.H265 (StdVideoH265ProfileIdc(..))
import Vulkan.Video.H265 (StdVideoH265ProfileTierLevel(..))
import Vulkan.Video.H265 (StdVideoH265ProfileTierLevelFlags(..))
import Vulkan.Video.H265 (StdVideoH265ScalingLists(..))
import Vulkan.Video.H265 (StdVideoH265SequenceParameterSet(..))
import Vulkan.Video.H265 (StdVideoH265SequenceParameterSetVui(..))
import Vulkan.Video.H265 (StdVideoH265ShortTermRefPicSet(..))
import Vulkan.Video.H265 (StdVideoH265ShortTermRefPicSetFlags(..))
import Vulkan.Video.H265 (StdVideoH265SpsFlags(..))
import Vulkan.Video.H265 (StdVideoH265SpsVuiFlags(..))
import Vulkan.Video.H265 (StdVideoH265SubLayerHrdParameters(..))
import Vulkan.Video.H265 (StdVideoH265VideoParameterSet(..))
import Vulkan.Video.H265 (StdVideoH265VpsFlags(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodecOperationFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodecOperationFlagsKHR)
import Vulkan.Video.H265Decode (pattern STD_VIDEO_DECODE_H265_REF_PIC_SET_LIST_SIZE)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_COLS_LIST_SIZE)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_ROWS_LIST_SIZE)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_CPB_CNT_LIST_SIZE)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_MAX_DPB_SIZE)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_PREDICTOR_PALETTE_COMPONENTS_LIST_SIZE)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_PREDICTOR_PALETTE_COMP_ENTRIES_LIST_SIZE)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_SCALING_LIST_16X16_NUM_ELEMENTS)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_SCALING_LIST_16X16_NUM_LISTS)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_SCALING_LIST_32X32_NUM_ELEMENTS)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_SCALING_LIST_32X32_NUM_LISTS)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_SCALING_LIST_4X4_NUM_ELEMENTS)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_SCALING_LIST_4X4_NUM_LISTS)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_SCALING_LIST_8X8_NUM_ELEMENTS)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_SCALING_LIST_8X8_NUM_LISTS)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_SUBLAYERS_LIST_SIZE)
-- | VkVideoDecodeH265ProfileInfoKHR - Structure specifying H.265 decode
-- profile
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_h265 VK_KHR_video_decode_h265>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeH265ProfileInfoKHR = VideoDecodeH265ProfileInfoKHR
  { -- | @stdProfileIdc@ is a 'Vulkan.Video.H265.StdVideoH265ProfileIdc' value
    -- specifying the H.265 codec profile IDC, as defined in section A.3 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>.
    stdProfileIdc :: StdVideoH265ProfileIdc }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeH265ProfileInfoKHR)
#endif
deriving instance Show VideoDecodeH265ProfileInfoKHR

instance Extends QueryPoolCreateInfo VideoDecodeH265ProfileInfoKHR

instance ToCStruct VideoDecodeH265ProfileInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeH265ProfileInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H265_PROFILE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoH265ProfileIdc)) (stdProfileIdc)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H265_PROFILE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoH265ProfileIdc)) (zero)
    f

instance FromCStruct VideoDecodeH265ProfileInfoKHR where
  peekCStruct p = do
    stdProfileIdc <- peek @StdVideoH265ProfileIdc ((p `plusPtr` 16 :: Ptr StdVideoH265ProfileIdc))
    pure $ VideoDecodeH265ProfileInfoKHR
             stdProfileIdc

instance Storable VideoDecodeH265ProfileInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoDecodeH265ProfileInfoKHR where
  zero = VideoDecodeH265ProfileInfoKHR
           zero


-- | VkVideoDecodeH265CapabilitiesKHR - Structure describing H.265 decode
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_h265 VK_KHR_video_decode_h265>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeH265CapabilitiesKHR = VideoDecodeH265CapabilitiesKHR
  { -- | @maxLevelIdc@ is a 'Vulkan.Video.H265.StdVideoH265LevelIdc' value
    -- indicating the maximum H.265 level supported by the profile, where enum
    -- constant @STD_VIDEO_H265_LEVEL_IDC_\<major>_\<minor>@ identifies H.265
    -- level @\<major>.\<minor>@ as defined in section A.4 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>.
    maxLevelIdc :: StdVideoH265LevelIdc }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeH265CapabilitiesKHR)
#endif
deriving instance Show VideoDecodeH265CapabilitiesKHR

instance ToCStruct VideoDecodeH265CapabilitiesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeH265CapabilitiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H265_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoH265LevelIdc)) (maxLevelIdc)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H265_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoH265LevelIdc)) (zero)
    f

instance FromCStruct VideoDecodeH265CapabilitiesKHR where
  peekCStruct p = do
    maxLevelIdc <- peek @StdVideoH265LevelIdc ((p `plusPtr` 16 :: Ptr StdVideoH265LevelIdc))
    pure $ VideoDecodeH265CapabilitiesKHR
             maxLevelIdc

instance Storable VideoDecodeH265CapabilitiesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoDecodeH265CapabilitiesKHR where
  zero = VideoDecodeH265CapabilitiesKHR
           zero


-- | VkVideoDecodeH265SessionParametersAddInfoKHR - Structure specifies H.265
-- decoder parameter set information
--
-- = Description
--
-- This structure /can/ be specified in the following places:
--
-- -   In the @pParametersAddInfo@ member of the
--     'VideoDecodeH265SessionParametersCreateInfoKHR' structure specified
--     in the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR'
--     used to create a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-parameters video session parameters>
--     object. In this case, if the video codec operation the video session
--     parameters object is created with is
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR',
--     then it defines the set of initial parameters to add to the created
--     object (see
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#creating-video-session-parameters Creating Video Session Parameters>).
--
-- -   In the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersUpdateInfoKHR'.
--     In this case, if the video codec operation the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-parameters video session parameters>
--     object to be updated was created with is
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR',
--     then it defines the set of parameters to add to it (see
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-parameters-update Updating Video Session Parameters>).
--
-- == Valid Usage
--
-- -   #VUID-VkVideoDecodeH265SessionParametersAddInfoKHR-None-04833# The
--     @vps_video_parameter_set_id@ member of each
--     'Vulkan.Video.H265.StdVideoH265VideoParameterSet' structure
--     specified in the elements of @pStdVPSs@ /must/ be unique within
--     @pStdVPSs@
--
-- -   #VUID-VkVideoDecodeH265SessionParametersAddInfoKHR-None-04834# The
--     pair constructed from the @sps_video_parameter_set_id@ and
--     @sps_seq_parameter_set_id@ members of each
--     'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' structure
--     specified in the elements of @pStdSPSs@ /must/ be unique within
--     @pStdSPSs@
--
-- -   #VUID-VkVideoDecodeH265SessionParametersAddInfoKHR-None-04835# The
--     triplet constructed from the @sps_video_parameter_set_id@,
--     @pps_seq_parameter_set_id@, and @pps_pic_parameter_set_id@ members
--     of each 'Vulkan.Video.H265.StdVideoH265PictureParameterSet'
--     structure specified in the elements of @pStdPPSs@ /must/ be unique
--     within @pStdPPSs@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoDecodeH265SessionParametersAddInfoKHR-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H265_SESSION_PARAMETERS_ADD_INFO_KHR'
--
-- -   #VUID-VkVideoDecodeH265SessionParametersAddInfoKHR-pStdVPSs-parameter#
--     If @stdVPSCount@ is not @0@, @pStdVPSs@ /must/ be a valid pointer to
--     an array of @stdVPSCount@
--     'Vulkan.Video.H265.StdVideoH265VideoParameterSet' values
--
-- -   #VUID-VkVideoDecodeH265SessionParametersAddInfoKHR-pStdSPSs-parameter#
--     If @stdSPSCount@ is not @0@, @pStdSPSs@ /must/ be a valid pointer to
--     an array of @stdSPSCount@
--     'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' values
--
-- -   #VUID-VkVideoDecodeH265SessionParametersAddInfoKHR-pStdPPSs-parameter#
--     If @stdPPSCount@ is not @0@, @pStdPPSs@ /must/ be a valid pointer to
--     an array of @stdPPSCount@
--     'Vulkan.Video.H265.StdVideoH265PictureParameterSet' values
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersUpdateInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_h265 VK_KHR_video_decode_h265>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoDecodeH265SessionParametersCreateInfoKHR'
data VideoDecodeH265SessionParametersAddInfoKHR = VideoDecodeH265SessionParametersAddInfoKHR
  { -- | @pStdVPSs@ is a pointer to an array of
    -- 'Vulkan.Video.H265.StdVideoH265VideoParameterSet' structures describing
    -- the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-vps H.265 VPS>
    -- entries to add.
    stdVPSs :: Vector StdVideoH265VideoParameterSet
  , -- | @pStdSPSs@ is a pointer to an array of
    -- 'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' structures
    -- describing the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-sps H.265 SPS>
    -- entries to add.
    stdSPSs :: Vector StdVideoH265SequenceParameterSet
  , -- | @pStdPPSs@ is a pointer to an array of
    -- 'Vulkan.Video.H265.StdVideoH265PictureParameterSet' structures
    -- describing the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-pps H.265 PPS>
    -- entries to add.
    stdPPSs :: Vector StdVideoH265PictureParameterSet
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeH265SessionParametersAddInfoKHR)
#endif
deriving instance Show VideoDecodeH265SessionParametersAddInfoKHR

instance ToCStruct VideoDecodeH265SessionParametersAddInfoKHR where
  withCStruct x f = allocaBytes 64 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeH265SessionParametersAddInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H265_SESSION_PARAMETERS_ADD_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word32)) ((fromIntegral (Data.Vector.length $ (stdVPSs)) :: Word32))
    pPStdVPSs' <- ContT $ allocaBytes @StdVideoH265VideoParameterSet ((Data.Vector.length (stdVPSs)) * 48)
    Data.Vector.imapM_ (\i e -> ContT $ pokeCStruct (pPStdVPSs' `plusPtr` (48 * (i)) :: Ptr StdVideoH265VideoParameterSet) (e) . ($ ())) (stdVPSs)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoH265VideoParameterSet))) (pPStdVPSs')
    lift $ poke ((p `plusPtr` 32 :: Ptr Word32)) ((fromIntegral (Data.Vector.length $ (stdSPSs)) :: Word32))
    pPStdSPSs' <- ContT $ allocaBytes @StdVideoH265SequenceParameterSet ((Data.Vector.length (stdSPSs)) * 112)
    Data.Vector.imapM_ (\i e -> ContT $ pokeCStruct (pPStdSPSs' `plusPtr` (112 * (i)) :: Ptr StdVideoH265SequenceParameterSet) (e) . ($ ())) (stdSPSs)
    lift $ poke ((p `plusPtr` 40 :: Ptr (Ptr StdVideoH265SequenceParameterSet))) (pPStdSPSs')
    lift $ poke ((p `plusPtr` 48 :: Ptr Word32)) ((fromIntegral (Data.Vector.length $ (stdPPSs)) :: Word32))
    pPStdPPSs' <- ContT $ allocaBytes @StdVideoH265PictureParameterSet ((Data.Vector.length (stdPPSs)) * 144)
    Data.Vector.imapM_ (\i e -> ContT $ pokeCStruct (pPStdPPSs' `plusPtr` (144 * (i)) :: Ptr StdVideoH265PictureParameterSet) (e) . ($ ())) (stdPPSs)
    lift $ poke ((p `plusPtr` 56 :: Ptr (Ptr StdVideoH265PictureParameterSet))) (pPStdPPSs')
    lift $ f
  cStructSize = 64
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H265_SESSION_PARAMETERS_ADD_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    f

instance FromCStruct VideoDecodeH265SessionParametersAddInfoKHR where
  peekCStruct p = do
    stdVPSCount <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    pStdVPSs <- peek @(Ptr StdVideoH265VideoParameterSet) ((p `plusPtr` 24 :: Ptr (Ptr StdVideoH265VideoParameterSet)))
    pStdVPSs' <- generateM (fromIntegral stdVPSCount) (\i -> peekCStruct @StdVideoH265VideoParameterSet ((pStdVPSs `advancePtrBytes` (48 * (i)) :: Ptr StdVideoH265VideoParameterSet)))
    stdSPSCount <- peek @Word32 ((p `plusPtr` 32 :: Ptr Word32))
    pStdSPSs <- peek @(Ptr StdVideoH265SequenceParameterSet) ((p `plusPtr` 40 :: Ptr (Ptr StdVideoH265SequenceParameterSet)))
    pStdSPSs' <- generateM (fromIntegral stdSPSCount) (\i -> peekCStruct @StdVideoH265SequenceParameterSet ((pStdSPSs `advancePtrBytes` (112 * (i)) :: Ptr StdVideoH265SequenceParameterSet)))
    stdPPSCount <- peek @Word32 ((p `plusPtr` 48 :: Ptr Word32))
    pStdPPSs <- peek @(Ptr StdVideoH265PictureParameterSet) ((p `plusPtr` 56 :: Ptr (Ptr StdVideoH265PictureParameterSet)))
    pStdPPSs' <- generateM (fromIntegral stdPPSCount) (\i -> peekCStruct @StdVideoH265PictureParameterSet ((pStdPPSs `advancePtrBytes` (144 * (i)) :: Ptr StdVideoH265PictureParameterSet)))
    pure $ VideoDecodeH265SessionParametersAddInfoKHR
             pStdVPSs' pStdSPSs' pStdPPSs'

instance Zero VideoDecodeH265SessionParametersAddInfoKHR where
  zero = VideoDecodeH265SessionParametersAddInfoKHR
           mempty
           mempty
           mempty


-- | VkVideoDecodeH265SessionParametersCreateInfoKHR - Structure specifies
-- H.265 decoder parameter set information
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoDecodeH265SessionParametersCreateInfoKHR-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H265_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
-- -   #VUID-VkVideoDecodeH265SessionParametersCreateInfoKHR-pParametersAddInfo-parameter#
--     If @pParametersAddInfo@ is not @NULL@, @pParametersAddInfo@ /must/
--     be a valid pointer to a valid
--     'VideoDecodeH265SessionParametersAddInfoKHR' structure
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_h265 VK_KHR_video_decode_h265>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoDecodeH265SessionParametersAddInfoKHR'
data VideoDecodeH265SessionParametersCreateInfoKHR = VideoDecodeH265SessionParametersCreateInfoKHR
  { -- | @maxStdVPSCount@ is the maximum number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-vps H.265 VPS>
    -- entries the created 'Vulkan.Video.Handles.VideoSessionParametersKHR'
    -- /can/ contain.
    maxStdVPSCount :: Word32
  , -- | @maxStdSPSCount@ is the maximum number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-sps H.265 SPS>
    -- entries the created 'Vulkan.Video.Handles.VideoSessionParametersKHR'
    -- /can/ contain.
    maxStdSPSCount :: Word32
  , -- | @maxStdPPSCount@ is the maximum number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-pps H.265 PPS>
    -- entries the created 'Vulkan.Video.Handles.VideoSessionParametersKHR'
    -- /can/ contain.
    maxStdPPSCount :: Word32
  , -- | @pParametersAddInfo@ is @NULL@ or a pointer to a
    -- 'VideoDecodeH265SessionParametersAddInfoKHR' structure specifying H.265
    -- parameters to add upon object creation.
    parametersAddInfo :: Maybe VideoDecodeH265SessionParametersAddInfoKHR
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeH265SessionParametersCreateInfoKHR)
#endif
deriving instance Show VideoDecodeH265SessionParametersCreateInfoKHR

instance ToCStruct VideoDecodeH265SessionParametersCreateInfoKHR where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeH265SessionParametersCreateInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H265_SESSION_PARAMETERS_CREATE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word32)) (maxStdVPSCount)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word32)) (maxStdSPSCount)
    lift $ poke ((p `plusPtr` 24 :: Ptr Word32)) (maxStdPPSCount)
    pParametersAddInfo'' <- case (parametersAddInfo) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr VideoDecodeH265SessionParametersAddInfoKHR))) pParametersAddInfo''
    lift $ f
  cStructSize = 40
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H265_SESSION_PARAMETERS_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoDecodeH265SessionParametersCreateInfoKHR where
  peekCStruct p = do
    maxStdVPSCount <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    maxStdSPSCount <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    maxStdPPSCount <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    pParametersAddInfo <- peek @(Ptr VideoDecodeH265SessionParametersAddInfoKHR) ((p `plusPtr` 32 :: Ptr (Ptr VideoDecodeH265SessionParametersAddInfoKHR)))
    pParametersAddInfo' <- maybePeek (\j -> peekCStruct @VideoDecodeH265SessionParametersAddInfoKHR (j)) pParametersAddInfo
    pure $ VideoDecodeH265SessionParametersCreateInfoKHR
             maxStdVPSCount maxStdSPSCount maxStdPPSCount pParametersAddInfo'

instance Zero VideoDecodeH265SessionParametersCreateInfoKHR where
  zero = VideoDecodeH265SessionParametersCreateInfoKHR
           zero
           zero
           zero
           Nothing


-- | VkVideoDecodeH265PictureInfoKHR - Structure specifies H.265 picture
-- information when decoding a frame
--
-- = Description
--
-- This structure is specified in the @pNext@ chain of the
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'
-- structure passed to
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.cmdDecodeVideoKHR' to
-- specify the codec-specific picture information for an
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265 H.265 decode operation>.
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
--     -   The image subregion used is determined according to the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-picture-data-access H.265 Decode Picture Data Access>
--         section.
--
--     -   The decode output picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-picture-info H.265 picture information>
--         provided in @pStdPictureInfo@.
--
-- [Std Picture Information]
--     The members of the
--     'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo' structure
--     pointed to by @pStdPictureInfo@ are interpreted as follows:
--
--     -   @reserved@ is used only for padding purposes and is otherwise
--         ignored;
--
--     -   @flags.IrapPicFlag@ as defined in section 3.73 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   @flags.IdrPicFlag@ as defined in section 3.67 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   @flags.IsReference@ as defined in section 3.132 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   @sps_video_parameter_set_id@, @pps_seq_parameter_set_id@, and
--         @pps_pic_parameter_set_id@ are used to identify the active
--         parameter sets, as described below;
--
--     -   @PicOrderCntVal@ as defined in section 8.3.1 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   @NumBitsForSTRefPicSetInSlice@ is the number of bits used in
--         @st_ref_pic_set@ when @short_term_ref_pic_set_sps_flag@ is @0@,
--         or @0@ otherwise, as defined in sections 7.4.7 and 7.4.8 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   @NumDeltaPocsOfRefRpsIdx@ is the value of
--         @NumDeltaPocs[RefRpsIdx]@ when @short_term_ref_pic_set_sps_flag@
--         is @1@, or @0@ otherwise, as defined in sections 7.4.7 and 7.4.8
--         of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   @RefPicSetStCurrBefore@, @RefPicSetStCurrAfter@, and
--         @RefPicSetLtCurr@ are interpreted as defined in section 8.3.2 of
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>
--         where each element of these arrays either identifies an
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-active-reference-picture-info active reference picture>
--         using its
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--         index or contains the value
--         'Vulkan.Video.H265.STD_VIDEO_H265_NO_REFERENCE_PICTURE' to
--         indicate “no reference picture”;
--
--     -   all other members are interpreted as defined in section 8.3.2 of
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>.
--
-- Reference picture setup is controlled by the value of
-- 'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@flags.IsReference@.
-- If it is set and a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-reconstructed-picture-info reconstructed picture>
-- is specified, then the latter is used as the target of picture
-- reconstruction to
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states activate>
-- the corresponding
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>.
-- If
-- 'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@flags.IsReference@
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
--     'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo' structure
--     pointed to by @pStdPictureInfo@ are used to select the active
--     parameter sets to use from the specified
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-inline-parameter-sets inline parameter sets>
--     or from the bound video session parameters object, as follows:
--
--     -   #decode-h265-active-vps# The /active VPS/ is the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-vps VPS>
--         identified by the key specified in
--         'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@sps_video_parameter_set_id@.
--
--     -   #decode-h265-active-sps# The /active SPS/ is the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-sps SPS>
--         identified by the key specified by the pair constructed from
--         'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@sps_video_parameter_set_id@
--         and
--         'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@pps_seq_parameter_set_id@.
--
--     -   #decode-h265-active-pps# The /active PPS/ is the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-pps PPS>
--         identified by the key specified by the triplet constructed from
--         'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@sps_video_parameter_set_id@,
--         'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@pps_seq_parameter_set_id@,
--         and
--         'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@pps_pic_parameter_set_id@.
--
-- If the bound video session was created with
-- 'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR'
-- and any of the active parameter sets are specified
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-inline-parameter-sets inline>,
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_h265 VK_KHR_video_decode_h265>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeH265PictureInfoKHR = VideoDecodeH265PictureInfoKHR
  { -- | @pStdPictureInfo@ is a pointer to a
    -- 'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo' structure
    -- specifying
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-picture-info H.265 picture information>.
    --
    -- #VUID-VkVideoDecodeH265PictureInfoKHR-pStdPictureInfo-parameter#
    -- @pStdPictureInfo@ /must/ be a valid pointer to a valid
    -- 'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo' value
    stdPictureInfo :: StdVideoDecodeH265PictureInfo
  , -- | @pSliceSegmentOffsets@ is a pointer to an array of @sliceSegmentCount@
    -- offsets specifying the start offset of the slice segments of the picture
    -- within the video bitstream buffer range specified in
    -- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'.
    --
    -- #VUID-VkVideoDecodeH265PictureInfoKHR-pSliceSegmentOffsets-parameter#
    -- @pSliceSegmentOffsets@ /must/ be a valid pointer to an array of
    -- @sliceSegmentCount@ @uint32_t@ values
    sliceSegmentOffsets :: Vector Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeH265PictureInfoKHR)
#endif
deriving instance Show VideoDecodeH265PictureInfoKHR

instance ToCStruct VideoDecodeH265PictureInfoKHR where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeH265PictureInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H265_PICTURE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdPictureInfo'' <- ContT $ withCStruct (stdPictureInfo)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeH265PictureInfo))) pStdPictureInfo''
    lift $ poke ((p `plusPtr` 24 :: Ptr Word32)) ((fromIntegral (Data.Vector.length $ (sliceSegmentOffsets)) :: Word32))
    pPSliceSegmentOffsets' <- ContT $ allocaBytes @Word32 ((Data.Vector.length (sliceSegmentOffsets)) * 4)
    lift $ Data.Vector.imapM_ (\i e -> poke (pPSliceSegmentOffsets' `plusPtr` (4 * (i)) :: Ptr Word32) (e)) (sliceSegmentOffsets)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr Word32))) (pPSliceSegmentOffsets')
    lift $ f
  cStructSize = 40
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H265_PICTURE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdPictureInfo'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeH265PictureInfo))) pStdPictureInfo''
    lift $ f

instance FromCStruct VideoDecodeH265PictureInfoKHR where
  peekCStruct p = do
    pStdPictureInfo <- peekCStruct @StdVideoDecodeH265PictureInfo =<< peek ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeH265PictureInfo)))
    sliceSegmentCount <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    pSliceSegmentOffsets <- peek @(Ptr Word32) ((p `plusPtr` 32 :: Ptr (Ptr Word32)))
    pSliceSegmentOffsets' <- generateM (fromIntegral sliceSegmentCount) (\i -> peek @Word32 ((pSliceSegmentOffsets `advancePtrBytes` (4 * (i)) :: Ptr Word32)))
    pure $ VideoDecodeH265PictureInfoKHR
             pStdPictureInfo pSliceSegmentOffsets'

instance Zero VideoDecodeH265PictureInfoKHR where
  zero = VideoDecodeH265PictureInfoKHR
           zero
           mempty


-- | VkVideoDecodeH265DpbSlotInfoKHR - Structure specifies H.265 DPB
-- information when decoding a frame
--
-- = Description
--
-- This structure is specified in the @pNext@ chain of
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pSetupReferenceSlot@,
-- if not @NULL@, and the @pNext@ chain of the elements of
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pReferenceSlots@
-- to specify the codec-specific reference picture information for an
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265 H.265 decode operation>.
--
-- [Active Reference Picture Information]
--     When this structure is specified in the @pNext@ chain of the
--     elements of
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pReferenceSlots@,
--     one element is added to the list of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-active-reference-picture-info active reference pictures>
--     used by the video decode operation for each element of
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pReferenceSlots@
--     as follows:
--
--     -   The image subregion used is determined according to the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-picture-data-access H.265 Decode Picture Data Access>
--         section.
--
--     -   The reference picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--         index specified in the @slotIndex@ member of the corresponding
--         element of
--         'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pReferenceSlots@.
--
--     -   The reference picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-reference-info H.265 reference information>
--         provided in @pStdReferenceInfo@.
--
-- [Reconstructed Picture Information]
--     When this structure is specified in the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pSetupReferenceSlot@,
--     the information related to the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-reconstructed-picture-info reconstructed picture>
--     is defined as follows:
--
--     -   The image subregion used is determined according to the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-picture-data-access H.265 Decode Picture Data Access>
--         section.
--
--     -   If
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-ref-pic-setup reference picture setup>
--         is requested, then the reconstructed picture is used to
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states activate>
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--         with the index specified in
--         'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pSetupReferenceSlot->slotIndex@.
--
--     -   The reconstructed picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-reference-info H.265 reference information>
--         provided in @pStdReferenceInfo@.
--
-- [Std Reference Information]
--     The members of the
--     'Vulkan.Video.H265Decode.StdVideoDecodeH265ReferenceInfo' structure
--     pointed to by @pStdReferenceInfo@ are interpreted as follows:
--
--     -   @flags.used_for_long_term_reference@ is used to indicate whether
--         the picture is marked as “used for long-term reference” as
--         defined in section 8.3.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   @flags.unused_for_reference@ is used to indicate whether the
--         picture is marked as “unused for reference” as defined in
--         section 8.3.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   all other members are interpreted as defined in section 8.3 of
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_h265 VK_KHR_video_decode_h265>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeH265DpbSlotInfoKHR = VideoDecodeH265DpbSlotInfoKHR
  { -- | @pStdReferenceInfo@ is a pointer to a
    -- 'Vulkan.Video.H265Decode.StdVideoDecodeH265ReferenceInfo' structure
    -- specifying reference picture information described in section 8.3 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>.
    --
    -- #VUID-VkVideoDecodeH265DpbSlotInfoKHR-pStdReferenceInfo-parameter#
    -- @pStdReferenceInfo@ /must/ be a valid pointer to a valid
    -- 'Vulkan.Video.H265Decode.StdVideoDecodeH265ReferenceInfo' value
    stdReferenceInfo :: StdVideoDecodeH265ReferenceInfo }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeH265DpbSlotInfoKHR)
#endif
deriving instance Show VideoDecodeH265DpbSlotInfoKHR

instance ToCStruct VideoDecodeH265DpbSlotInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeH265DpbSlotInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H265_DPB_SLOT_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdReferenceInfo'' <- ContT $ withCStruct (stdReferenceInfo)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeH265ReferenceInfo))) pStdReferenceInfo''
    lift $ f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H265_DPB_SLOT_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdReferenceInfo'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeH265ReferenceInfo))) pStdReferenceInfo''
    lift $ f

instance FromCStruct VideoDecodeH265DpbSlotInfoKHR where
  peekCStruct p = do
    pStdReferenceInfo <- peekCStruct @StdVideoDecodeH265ReferenceInfo =<< peek ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeH265ReferenceInfo)))
    pure $ VideoDecodeH265DpbSlotInfoKHR
             pStdReferenceInfo

instance Zero VideoDecodeH265DpbSlotInfoKHR where
  zero = VideoDecodeH265DpbSlotInfoKHR
           zero


type KHR_VIDEO_DECODE_H265_SPEC_VERSION = 8

-- No documentation found for TopLevel "VK_KHR_VIDEO_DECODE_H265_SPEC_VERSION"
pattern KHR_VIDEO_DECODE_H265_SPEC_VERSION :: forall a . Integral a => a
pattern KHR_VIDEO_DECODE_H265_SPEC_VERSION = 8


type KHR_VIDEO_DECODE_H265_EXTENSION_NAME = "VK_KHR_video_decode_h265"

-- No documentation found for TopLevel "VK_KHR_VIDEO_DECODE_H265_EXTENSION_NAME"
pattern KHR_VIDEO_DECODE_H265_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern KHR_VIDEO_DECODE_H265_EXTENSION_NAME = "VK_KHR_video_decode_h265"

