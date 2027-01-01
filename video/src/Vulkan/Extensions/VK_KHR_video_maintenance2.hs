{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_maintenance2 - device extension
--
-- = VK_KHR_video_maintenance2
--
-- [__Name String__]
--     @VK_KHR_video_maintenance2@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     587
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>
--
-- [__API Interactions__]
--
--     -   Interacts with VK_KHR_video_decode_av1
--
--     -   Interacts with VK_KHR_video_decode_h264
--
--     -   Interacts with VK_KHR_video_decode_h265
--
--     -   Interacts with VK_KHR_video_decode_queue
--
-- [__Contact__]
--
--     -   Daniel Rakos
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_maintenance2] @aqnuep%0A*Here describe the issue or question you have about the VK_KHR_video_maintenance2 extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_maintenance2.adoc VK_KHR_video_maintenance2>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2024-10-14
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Ahmed Abdelkhalek, AMD
--
--     -   Benjamin Cheng, AMD
--
--     -   Aidan Fabius, Lynx
--
--     -   Ping Liu, Intel
--
--     -   Lynne Iribarren, Independent
--
--     -   Srinath Kumarapuram, NVIDIA
--
--     -   Tony Zlatinski, NVIDIA
--
--     -   Daniel Rakos, RasterGrid
--
-- == Description
--
-- @VK_KHR_video_maintenance2@ adds a collection of minor video coding
-- features, none of which would warrant an entire extension of their own.
--
-- The new features are as follows:
--
-- -   Allow video coding control commands (such as video session reset) to
--     be issued without the need for a bound video session parameters
--     object for video decode operations that would otherwise require the
--     use of video session parameters objects.
--
-- -   Allow applications to specify codec-specific parameter sets inline
--     for each decode operation instead of having to construct video
--     session parameters objects.
--
-- -   Require support for
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR'
--     in all applicable video encode profiles.
--
-- -   Provide additional guarantees on Video Std parameters that the
--     encoder implementation will not override.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceVideoMaintenance2FeaturesKHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_av1 VK_KHR_video_decode_av1>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR':
--
--     -   'VideoDecodeAV1InlineSessionParametersInfoKHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_h264 VK_KHR_video_decode_h264>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR':
--
--     -   'VideoDecodeH264InlineSessionParametersInfoKHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_h265 VK_KHR_video_decode_h265>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR':
--
--     -   'VideoDecodeH265InlineSessionParametersInfoKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_MAINTENANCE_2_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_MAINTENANCE_2_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_MAINTENANCE_2_FEATURES_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_av1 VK_KHR_video_decode_av1>
-- is supported:
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_AV1_INLINE_SESSION_PARAMETERS_INFO_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_h264 VK_KHR_video_decode_h264>
-- is supported:
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H264_INLINE_SESSION_PARAMETERS_INFO_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_h265 VK_KHR_video_decode_h265>
-- is supported:
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H265_INLINE_SESSION_PARAMETERS_INFO_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_queue VK_KHR_video_decode_queue>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2024-10-14 (Daniel Rakos)
--
--     -   internal revisions
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_maintenance2 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_maintenance2  ( PhysicalDeviceVideoMaintenance2FeaturesKHR(..)
                                                    , VideoDecodeH264InlineSessionParametersInfoKHR(..)
                                                    , VideoDecodeH265InlineSessionParametersInfoKHR(..)
                                                    , VideoDecodeAV1InlineSessionParametersInfoKHR(..)
                                                    , KHR_VIDEO_MAINTENANCE_2_SPEC_VERSION
                                                    , pattern KHR_VIDEO_MAINTENANCE_2_SPEC_VERSION
                                                    , KHR_VIDEO_MAINTENANCE_2_EXTENSION_NAME
                                                    , pattern KHR_VIDEO_MAINTENANCE_2_EXTENSION_NAME
                                                    , StdVideoH264SpsVuiFlags(..)
                                                    , StdVideoH264HrdParameters(..)
                                                    , StdVideoH264SequenceParameterSetVui(..)
                                                    , StdVideoH264SpsFlags(..)
                                                    , StdVideoH264ScalingLists(..)
                                                    , StdVideoH264SequenceParameterSet(..)
                                                    , StdVideoH264PpsFlags(..)
                                                    , StdVideoH264PictureParameterSet(..)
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
                                                    , StdVideoAV1ColorConfigFlags(..)
                                                    , StdVideoAV1ColorConfig(..)
                                                    , StdVideoAV1TimingInfoFlags(..)
                                                    , StdVideoAV1TimingInfo(..)
                                                    , StdVideoAV1SequenceHeaderFlags(..)
                                                    , StdVideoAV1SequenceHeader(..)
                                                    , VideoSessionCreateFlagBitsKHR(..)
                                                    , VideoSessionCreateFlagsKHR
                                                    , StdVideoH264ChromaFormatIdc(..)
                                                    , StdVideoH264ProfileIdc(..)
                                                    , StdVideoH264LevelIdc(..)
                                                    , StdVideoH264PocType(..)
                                                    , StdVideoH264AspectRatioIdc(..)
                                                    , StdVideoH264WeightedBipredIdc(..)
                                                    , StdVideoH265ChromaFormatIdc(..)
                                                    , StdVideoH265ProfileIdc(..)
                                                    , StdVideoH265LevelIdc(..)
                                                    , StdVideoH265AspectRatioIdc(..)
                                                    , StdVideoAV1Profile(..)
                                                    , StdVideoAV1ColorPrimaries(..)
                                                    , StdVideoAV1TransferCharacteristics(..)
                                                    , StdVideoAV1MatrixCoefficients(..)
                                                    , StdVideoAV1ChromaSamplePosition(..)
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
                                                    ) where

import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Utils (maybePeek)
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
import Foreign.Ptr (Ptr)
import Data.Kind (Type)
import Control.Monad.Trans.Cont (ContT(..))
import Vulkan.Core10.FundamentalTypes (bool32ToBool)
import Vulkan.Core10.FundamentalTypes (boolToBool32)
import Vulkan.Core10.FundamentalTypes (Bool32)
import Vulkan.Core10.Device (DeviceCreateInfo)
import Vulkan.CStruct.Extends (Extends)
import Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2 (PhysicalDeviceFeatures2)
import Vulkan.Video.AV1 (StdVideoAV1SequenceHeader)
import Vulkan.Video.H264 (StdVideoH264PictureParameterSet)
import Vulkan.Video.H264 (StdVideoH264SequenceParameterSet)
import Vulkan.Video.H265 (StdVideoH265PictureParameterSet)
import Vulkan.Video.H265 (StdVideoH265SequenceParameterSet)
import Vulkan.Video.H265 (StdVideoH265VideoParameterSet)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_MAINTENANCE_2_FEATURES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_AV1_INLINE_SESSION_PARAMETERS_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H264_INLINE_SESSION_PARAMETERS_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H265_INLINE_SESSION_PARAMETERS_INFO_KHR))
import Vulkan.Video.H264 (STD_VIDEO_H264_CPB_CNT_LIST_SIZE)
import Vulkan.Video.H264 (STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS)
import Vulkan.Video.H264 (STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS)
import Vulkan.Video.H264 (STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS)
import Vulkan.Video.H264 (STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS)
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
import Vulkan.Video.AV1 (StdVideoAV1ChromaSamplePosition(..))
import Vulkan.Video.AV1 (StdVideoAV1ColorConfig(..))
import Vulkan.Video.AV1 (StdVideoAV1ColorConfigFlags(..))
import Vulkan.Video.AV1 (StdVideoAV1ColorPrimaries(..))
import Vulkan.Video.AV1 (StdVideoAV1MatrixCoefficients(..))
import Vulkan.Video.AV1 (StdVideoAV1Profile(..))
import Vulkan.Video.AV1 (StdVideoAV1SequenceHeader(..))
import Vulkan.Video.AV1 (StdVideoAV1SequenceHeaderFlags(..))
import Vulkan.Video.AV1 (StdVideoAV1TimingInfo(..))
import Vulkan.Video.AV1 (StdVideoAV1TimingInfoFlags(..))
import Vulkan.Video.AV1 (StdVideoAV1TransferCharacteristics(..))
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
import Vulkan.Extensions.VK_KHR_video_queue (VideoSessionCreateFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoSessionCreateFlagsKHR)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_CPB_CNT_LIST_SIZE)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS)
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
-- | VkPhysicalDeviceVideoMaintenance2FeaturesKHR - Structure describing the
-- video maintenance features that can be supported by an implementation
--
-- = Members
--
-- This structure describes the following features:
--
-- = Description
--
-- If the 'PhysicalDeviceVideoMaintenance2FeaturesKHR' structure is
-- included in the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFeatures2',
-- it is filled in to indicate whether each corresponding feature is
-- supported. If the application wishes to use a
-- 'Vulkan.Core10.Handles.Device' with any features described by
-- 'PhysicalDeviceVideoMaintenance2FeaturesKHR', it /must/ add an instance
-- of the structure, with the desired feature members set to
-- 'Vulkan.Core10.FundamentalTypes.TRUE', to the @pNext@ chain of
-- 'Vulkan.Core10.Device.DeviceCreateInfo' when creating the
-- 'Vulkan.Core10.Handles.Device'.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structures>]
--
--     -   'Vulkan.Core10.Device.DeviceCreateInfo'
--
--     -   'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_maintenance2 VK_KHR_video_maintenance2>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data PhysicalDeviceVideoMaintenance2FeaturesKHR = PhysicalDeviceVideoMaintenance2FeaturesKHR
  { -- | #features-videoMaintenance2# @videoMaintenance2@ specifies that the
    -- implementation supports the following:
    --
    -- -   Support for issuing
    --     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-coding-control video coding control>
    --     commands against video decode sessions without a bound video session
    --     parameters object.
    --
    -- -   The new video session creation flag
    --     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR'
    --     for video decode sessions.
    --
    -- -   Required support for the
    --     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
    --     'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR'
    --     for the following video encode profiles:
    --
    --     -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-profile H.264 encode profiles>;
    --
    --     -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-profile H.265 encode profiles>;
    --
    --     -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-profile AV1 encode profiles>.
    --
    -- -   Additional guarantees on Video Std parameters used with video encode
    --     profiles that the implementations support without the need to
    --     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-overrides override>
    --     them.
    videoMaintenance2 :: Bool }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceVideoMaintenance2FeaturesKHR)
#endif
deriving instance Show PhysicalDeviceVideoMaintenance2FeaturesKHR

instance Extends PhysicalDeviceFeatures2 PhysicalDeviceVideoMaintenance2FeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceVideoMaintenance2FeaturesKHR

instance ToCStruct PhysicalDeviceVideoMaintenance2FeaturesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceVideoMaintenance2FeaturesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_MAINTENANCE_2_FEATURES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (videoMaintenance2))
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_MAINTENANCE_2_FEATURES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct PhysicalDeviceVideoMaintenance2FeaturesKHR where
  peekCStruct p = do
    videoMaintenance2 <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    pure $ PhysicalDeviceVideoMaintenance2FeaturesKHR
             (bool32ToBool videoMaintenance2)

instance Storable PhysicalDeviceVideoMaintenance2FeaturesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDeviceVideoMaintenance2FeaturesKHR where
  zero = PhysicalDeviceVideoMaintenance2FeaturesKHR
           zero


-- | VkVideoDecodeH264InlineSessionParametersInfoKHR - Structure specifies
-- inline H.264 decoder parameter set information
--
-- = Description
--
-- If @pStdSPS@ or @pStdPPS@ is not @NULL@, the issued video decode
-- operations will use the parameter sets specified by them, respectively,
-- instead of the corresponding parameter sets being sourced from the bound
-- video session parameters object.
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoDecodeH264InlineSessionParametersInfoKHR-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H264_INLINE_SESSION_PARAMETERS_INFO_KHR'
--
-- -   #VUID-VkVideoDecodeH264InlineSessionParametersInfoKHR-pStdSPS-parameter#
--     If @pStdSPS@ is not @NULL@, @pStdSPS@ /must/ be a valid pointer to a
--     valid 'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' value
--
-- -   #VUID-VkVideoDecodeH264InlineSessionParametersInfoKHR-pStdPPS-parameter#
--     If @pStdPPS@ is not @NULL@, @pStdPPS@ /must/ be a valid pointer to a
--     valid 'Vulkan.Video.H264.StdVideoH264PictureParameterSet' value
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_maintenance2 VK_KHR_video_maintenance2>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeH264InlineSessionParametersInfoKHR = VideoDecodeH264InlineSessionParametersInfoKHR
  { -- | @pStdSPS@ is @NULL@ or a pointer to an instance of the
    -- 'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' structure
    -- describing the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-active-sps active H.264 SPS>.
    stdSPS :: Maybe StdVideoH264SequenceParameterSet
  , -- | @pStdPPS@ is @NULL@ or a pointer to an instance of the
    -- 'Vulkan.Video.H264.StdVideoH264PictureParameterSet' structure describing
    -- the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-active-pps active H.264 PPS>.
    stdPPS :: Maybe StdVideoH264PictureParameterSet
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeH264InlineSessionParametersInfoKHR)
#endif
deriving instance Show VideoDecodeH264InlineSessionParametersInfoKHR

instance ToCStruct VideoDecodeH264InlineSessionParametersInfoKHR where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeH264InlineSessionParametersInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H264_INLINE_SESSION_PARAMETERS_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdSPS'' <- case (stdSPS) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoH264SequenceParameterSet))) pStdSPS''
    pStdPPS'' <- case (stdPPS) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoH264PictureParameterSet))) pStdPPS''
    lift $ f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H264_INLINE_SESSION_PARAMETERS_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    f

instance FromCStruct VideoDecodeH264InlineSessionParametersInfoKHR where
  peekCStruct p = do
    pStdSPS <- peek @(Ptr StdVideoH264SequenceParameterSet) ((p `plusPtr` 16 :: Ptr (Ptr StdVideoH264SequenceParameterSet)))
    pStdSPS' <- maybePeek (\j -> peekCStruct @StdVideoH264SequenceParameterSet (j)) pStdSPS
    pStdPPS <- peek @(Ptr StdVideoH264PictureParameterSet) ((p `plusPtr` 24 :: Ptr (Ptr StdVideoH264PictureParameterSet)))
    pStdPPS' <- maybePeek (\j -> peekCStruct @StdVideoH264PictureParameterSet (j)) pStdPPS
    pure $ VideoDecodeH264InlineSessionParametersInfoKHR
             pStdSPS' pStdPPS'

instance Zero VideoDecodeH264InlineSessionParametersInfoKHR where
  zero = VideoDecodeH264InlineSessionParametersInfoKHR
           Nothing
           Nothing


-- | VkVideoDecodeH265InlineSessionParametersInfoKHR - Structure specifies
-- inline H.265 decoder parameter set information
--
-- = Description
--
-- If @pStdVPS@, @pStdSPS@, or @pStdPPS@ is not @NULL@, the issued video
-- decode operations will use the parameter sets specified by them,
-- respectively, instead of the corresponding active parameter sets being
-- sourced from the bound video session parameters object.
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoDecodeH265InlineSessionParametersInfoKHR-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H265_INLINE_SESSION_PARAMETERS_INFO_KHR'
--
-- -   #VUID-VkVideoDecodeH265InlineSessionParametersInfoKHR-pStdVPS-parameter#
--     If @pStdVPS@ is not @NULL@, @pStdVPS@ /must/ be a valid pointer to a
--     valid 'Vulkan.Video.H265.StdVideoH265VideoParameterSet' value
--
-- -   #VUID-VkVideoDecodeH265InlineSessionParametersInfoKHR-pStdSPS-parameter#
--     If @pStdSPS@ is not @NULL@, @pStdSPS@ /must/ be a valid pointer to a
--     valid 'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' value
--
-- -   #VUID-VkVideoDecodeH265InlineSessionParametersInfoKHR-pStdPPS-parameter#
--     If @pStdPPS@ is not @NULL@, @pStdPPS@ /must/ be a valid pointer to a
--     valid 'Vulkan.Video.H265.StdVideoH265PictureParameterSet' value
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_maintenance2 VK_KHR_video_maintenance2>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeH265InlineSessionParametersInfoKHR = VideoDecodeH265InlineSessionParametersInfoKHR
  { -- | @pStdVPS@ is @NULL@ or a pointer to an instance of the
    -- 'Vulkan.Video.H265.StdVideoH265VideoParameterSet' structure describing
    -- the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-active-vps active H.265 VPS>.
    stdVPS :: Maybe StdVideoH265VideoParameterSet
  , -- | @pStdSPS@ is @NULL@ or a pointer to an instance of the
    -- 'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' structure
    -- describing the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-active-sps active H.265 SPS>.
    stdSPS :: Maybe StdVideoH265SequenceParameterSet
  , -- | @pStdPPS@ is @NULL@ or a pointer to an instance of the
    -- 'Vulkan.Video.H265.StdVideoH265PictureParameterSet' structure describing
    -- the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-active-pps active H.265 PPS>.
    stdPPS :: Maybe StdVideoH265PictureParameterSet
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeH265InlineSessionParametersInfoKHR)
#endif
deriving instance Show VideoDecodeH265InlineSessionParametersInfoKHR

instance ToCStruct VideoDecodeH265InlineSessionParametersInfoKHR where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeH265InlineSessionParametersInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H265_INLINE_SESSION_PARAMETERS_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdVPS'' <- case (stdVPS) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoH265VideoParameterSet))) pStdVPS''
    pStdSPS'' <- case (stdSPS) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoH265SequenceParameterSet))) pStdSPS''
    pStdPPS'' <- case (stdPPS) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr StdVideoH265PictureParameterSet))) pStdPPS''
    lift $ f
  cStructSize = 40
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_H265_INLINE_SESSION_PARAMETERS_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    f

instance FromCStruct VideoDecodeH265InlineSessionParametersInfoKHR where
  peekCStruct p = do
    pStdVPS <- peek @(Ptr StdVideoH265VideoParameterSet) ((p `plusPtr` 16 :: Ptr (Ptr StdVideoH265VideoParameterSet)))
    pStdVPS' <- maybePeek (\j -> peekCStruct @StdVideoH265VideoParameterSet (j)) pStdVPS
    pStdSPS <- peek @(Ptr StdVideoH265SequenceParameterSet) ((p `plusPtr` 24 :: Ptr (Ptr StdVideoH265SequenceParameterSet)))
    pStdSPS' <- maybePeek (\j -> peekCStruct @StdVideoH265SequenceParameterSet (j)) pStdSPS
    pStdPPS <- peek @(Ptr StdVideoH265PictureParameterSet) ((p `plusPtr` 32 :: Ptr (Ptr StdVideoH265PictureParameterSet)))
    pStdPPS' <- maybePeek (\j -> peekCStruct @StdVideoH265PictureParameterSet (j)) pStdPPS
    pure $ VideoDecodeH265InlineSessionParametersInfoKHR
             pStdVPS' pStdSPS' pStdPPS'

instance Zero VideoDecodeH265InlineSessionParametersInfoKHR where
  zero = VideoDecodeH265InlineSessionParametersInfoKHR
           Nothing
           Nothing
           Nothing


-- | VkVideoDecodeAV1InlineSessionParametersInfoKHR - Structure specifies
-- inline AV1 decoder parameter set information
--
-- = Description
--
-- If @pStdSequenceHeader@ is not @NULL@, the issued video decode
-- operations will use the specified sequence header parameters instead of
-- the active sequence header being sourced from the bound video session
-- parameters object.
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoDecodeAV1InlineSessionParametersInfoKHR-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_AV1_INLINE_SESSION_PARAMETERS_INFO_KHR'
--
-- -   #VUID-VkVideoDecodeAV1InlineSessionParametersInfoKHR-pStdSequenceHeader-parameter#
--     If @pStdSequenceHeader@ is not @NULL@, @pStdSequenceHeader@ /must/
--     be a valid pointer to a valid
--     'Vulkan.Video.AV1.StdVideoAV1SequenceHeader' value
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_av1 VK_KHR_video_decode_av1>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_maintenance2 VK_KHR_video_maintenance2>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeAV1InlineSessionParametersInfoKHR = VideoDecodeAV1InlineSessionParametersInfoKHR
  { -- | @pStdSequenceHeader@ is @NULL@ or a pointer to an instance of the
    -- 'Vulkan.Video.AV1.StdVideoAV1SequenceHeader' structure describing the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-active-sequence-header active AV1 sequence header>.
    stdSequenceHeader :: Maybe StdVideoAV1SequenceHeader }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeAV1InlineSessionParametersInfoKHR)
#endif
deriving instance Show VideoDecodeAV1InlineSessionParametersInfoKHR

instance ToCStruct VideoDecodeAV1InlineSessionParametersInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeAV1InlineSessionParametersInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_AV1_INLINE_SESSION_PARAMETERS_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdSequenceHeader'' <- case (stdSequenceHeader) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoAV1SequenceHeader))) pStdSequenceHeader''
    lift $ f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_AV1_INLINE_SESSION_PARAMETERS_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    f

instance FromCStruct VideoDecodeAV1InlineSessionParametersInfoKHR where
  peekCStruct p = do
    pStdSequenceHeader <- peek @(Ptr StdVideoAV1SequenceHeader) ((p `plusPtr` 16 :: Ptr (Ptr StdVideoAV1SequenceHeader)))
    pStdSequenceHeader' <- maybePeek (\j -> peekCStruct @StdVideoAV1SequenceHeader (j)) pStdSequenceHeader
    pure $ VideoDecodeAV1InlineSessionParametersInfoKHR
             pStdSequenceHeader'

instance Zero VideoDecodeAV1InlineSessionParametersInfoKHR where
  zero = VideoDecodeAV1InlineSessionParametersInfoKHR
           Nothing


type KHR_VIDEO_MAINTENANCE_2_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_KHR_VIDEO_MAINTENANCE_2_SPEC_VERSION"
pattern KHR_VIDEO_MAINTENANCE_2_SPEC_VERSION :: forall a . Integral a => a
pattern KHR_VIDEO_MAINTENANCE_2_SPEC_VERSION = 1


type KHR_VIDEO_MAINTENANCE_2_EXTENSION_NAME = "VK_KHR_video_maintenance2"

-- No documentation found for TopLevel "VK_KHR_VIDEO_MAINTENANCE_2_EXTENSION_NAME"
pattern KHR_VIDEO_MAINTENANCE_2_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern KHR_VIDEO_MAINTENANCE_2_EXTENSION_NAME = "VK_KHR_video_maintenance2"

