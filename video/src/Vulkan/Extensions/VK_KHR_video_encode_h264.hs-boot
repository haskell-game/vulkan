{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_encode_h264 - device extension
--
-- = VK_KHR_video_encode_h264
--
-- [__Name String__]
--     @VK_KHR_video_encode_h264@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     39
--
-- [__Revision__]
--     14
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>
--
-- [__Contact__]
--
--     -   Ahmed Abdelkhalek
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_encode_h264] @aabdelkh%0A*Here describe the issue or question you have about the VK_KHR_video_encode_h264 extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_encode_h264.adoc VK_KHR_video_encode_h264>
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
--     -   George Hao, AMD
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
--     -   Ravi Chaudhary, NVIDIA
--
--     -   Yang Liu, AMD
--
--     -   Daniel Rakos, RasterGrid
--
--     -   Aidan Fabius, Lynx
--
--     -   Lynne Iribarren, Independent
--
-- == Description
--
-- This extension builds upon the @VK_KHR_video_encode_queue@ extension by
-- adding support for encoding elementary video stream sequences compliant
-- with the H.264\/AVC video compression standard.
--
-- This extension was promoted to @KHR@ from the provisional extension
-- @VK_EXT_video_encode_h264@.
--
-- == New Structures
--
-- -   'VideoEncodeH264FrameSizeKHR'
--
-- -   'VideoEncodeH264NaluSliceInfoKHR'
--
-- -   'VideoEncodeH264QpKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR':
--
--     -   'VideoEncodeH264GopRemainingFrameInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoEncodeH264CapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR':
--
--     -   'VideoEncodeH264RateControlInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR':
--
--     -   'VideoEncodeH264PictureInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeQualityLevelPropertiesKHR':
--
--     -   'VideoEncodeH264QualityLevelPropertiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlLayerInfoKHR':
--
--     -   'VideoEncodeH264RateControlLayerInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeSessionParametersFeedbackInfoKHR':
--
--     -   'VideoEncodeH264SessionParametersFeedbackInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeSessionParametersGetInfoKHR':
--
--     -   'VideoEncodeH264SessionParametersGetInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR',
--     'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'VideoEncodeH264ProfileInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR':
--
--     -   'VideoEncodeH264DpbSlotInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR':
--
--     -   'VideoEncodeH264SessionCreateInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR':
--
--     -   'VideoEncodeH264SessionParametersCreateInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersUpdateInfoKHR':
--
--     -   'VideoEncodeH264SessionParametersAddInfoKHR'
--
-- == New Enums
--
-- -   'VideoEncodeH264CapabilityFlagBitsKHR'
--
-- -   'VideoEncodeH264RateControlFlagBitsKHR'
--
-- -   'VideoEncodeH264StdFlagBitsKHR'
--
-- == New Bitmasks
--
-- -   'VideoEncodeH264CapabilityFlagsKHR'
--
-- -   'VideoEncodeH264RateControlFlagsKHR'
--
-- -   'VideoEncodeH264StdFlagsKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_ENCODE_H264_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_ENCODE_H264_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_DPB_SLOT_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_GOP_REMAINING_FRAME_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_NALU_SLICE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_PICTURE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_PROFILE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_QUALITY_LEVEL_PROPERTIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_RATE_CONTROL_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_RATE_CONTROL_LAYER_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_ADD_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_FEEDBACK_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_GET_INFO_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodecOperationFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR'
--
-- == Version History
--
-- -   Revision 0, 2018-7-23 (Ahmed Abdelkhalek)
--
--     -   Initial draft
--
-- -   Revision 0.5, 2020-02-13 (Tony Zlatinski)
--
--     -   General Spec cleanup
--
--     -   Added DPB structures
--
--     -   Change the VCL frame encode structure
--
--     -   Added a common Non-VCL Picture Paramarameters structure
--
-- -   Revision 1, 2021-03-29 (Tony Zlatinski)
--
--     -   Spec and API updates
--
-- -   Revision 2, August 1 2021 (Srinath Kumarapuram)
--
--     -   Rename @VkVideoEncodeH264CapabilitiesFlagsEXT@ to
--         @VkVideoEncodeH264CapabilityFlagsEXT@ and
--         @VkVideoEncodeH264CapabilitiesFlagsEXT@ to
--         @VkVideoEncodeH264CapabilityFlagsEXT@, following Vulkan naming
--         conventions.
--
-- -   Revision 3, 2021-12-08 (Ahmed Abdelkhalek)
--
--     -   Rate control updates
--
-- -   Revision 4, 2022-02-04 (Ahmed Abdelkhalek)
--
--     -   Align VkVideoEncodeH264VclFrameInfoEXT structure to similar one
--         in VK_EXT_video_encode_h265 extension
--
-- -   Revision 5, 2022-02-10 (Ahmed Abdelkhalek)
--
--     -   Updates to encode capability interface
--
-- -   Revision 6, 2022-03-16 (Ahmed Abdelkhalek)
--
--     -   Relocate Std header version reporting\/requesting from this
--         extension to VK_KHR_video_queue extension.
--
--     -   Remove redundant maxPictureSizeInMbs from
--         VkVideoEncodeH264SessionCreateInfoEXT.
--
--     -   Remove the now empty VkVideoEncodeH264SessionCreateInfoEXT.
--
-- -   Revision 7, 2022-04-06 (Ahmed Abdelkhalek)
--
--     -   Add capability flag to report support to use B frame in L1
--         reference list.
--
--     -   Add capability flag to report support for disabling SPS
--         direct_8x8_inference_flag.
--
-- -   Revision 8, 2022-07-18 (Daniel Rakos)
--
--     -   Replace @VkVideoEncodeH264RateControlStructureFlagBitsEXT@ bit
--         enum with @VkVideoEncodeH264RateControlStructureEXT@ enum
--
--     -   Rename @VkVideoEncodeH264ProfileEXT@ to
--         @VkVideoEncodeH264ProfileInfoEXT@
--
--     -   Rename @VkVideoEncodeH264ReferenceListsEXT@ to
--         @VkVideoEncodeH264ReferenceListsInfoEXT@
--
--     -   Rename @VkVideoEncodeH264EmitPictureParametersEXT@ to
--         @VkVideoEncodeH264EmitPictureParametersInfoEXT@
--
--     -   Rename @VkVideoEncodeH264NaluSliceEXT@ to
--         @VkVideoEncodeH264NaluSliceInfoEXT@
--
-- -   Revision 9, 2022-09-18 (Daniel Rakos)
--
--     -   Rename @spsStdCount@, @pSpsStd@, @ppsStdCount@, and @pPpsStd@ to
--         @stdSPSCount@, @pStdSPSs@, @stdPPSCount@, and @pStdPPSs@,
--         respectively, in @VkVideoEncodeH264SessionParametersAddInfoEXT@
--
--     -   Rename @maxSpsStdCount@ and @maxPpsStdCount@ to @maxStdSPSCount@
--         and @maxStdPPSCount@, respectively, in
--         @VkVideoEncodeH264SessionParametersCreateInfoEXT@
--
-- -   Revision 10, 2023-03-06 (Daniel Rakos)
--
--     -   Removed @VkVideoEncodeH264EmitPictureParametersInfoEXT@
--
--     -   Changed member types in @VkVideoEncodeH264CapabilitiesEXT@ and
--         @VkVideoEncodeH264ReferenceListsInfoEXT@ from @uint8_t@ to
--         @uint32_t@
--
--     -   Changed the type of
--         @VkVideoEncodeH264RateControlInfoEXT::temporalLayerCount@ and
--         @VkVideoEncodeH264RateControlLayerInfoEXT::temporalLayerId@ from
--         @uint8_t@ to @uint32_t@
--
--     -   Removed @VkVideoEncodeH264InputModeFlagsEXT@ and
--         @VkVideoEncodeH264OutputModeFlagsEXT@ as we only support
--         frame-in-frame-out mode for now
--
--     -   Rename @pCurrentPictureInfo@ in
--         @VkVideoEncodeH264VclFrameInfoEXT@ to @pStdPictureInfo@
--
--     -   Rename @pSliceHeaderStd@ in @VkVideoEncodeH264NaluSliceInfoEXT@
--         to @pStdSliceHeader@
--
--     -   Rename @pReferenceFinalLists@ in
--         @VkVideoEncodeH264VclFrameInfoEXT@ and
--         @VkVideoEncodeH264NaluSliceInfoEXT@ to @pStdReferenceFinalLists@
--
--     -   Removed the @slotIndex@ member of
--         @VkVideoEncodeH264DpbSlotInfoEXT@ and changed it to be chained
--         to
--         'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
--
--     -   Replaced @VkVideoEncodeH264ReferenceListsInfoEXT@ with the new
--         Video Std header structure @StdVideoEncodeH264ReferenceLists@
--         that also includes data previously part of the now removed
--         @StdVideoEncodeH264RefMemMgmtCtrlOperations@ structure
--
--     -   Added new capability flag
--         @VK_VIDEO_ENCODE_H264_CAPABILITY_DIFFERENT_REFERENCE_FINAL_LISTS_BIT_EXT@
--
-- -   Revision 11, 2023-05-22 (Daniel Rakos)
--
--     -   Renamed @VkVideoEncodeH264VclFrameInfoEXT@ to
--         @VkVideoEncodeH264PictureInfoEXT@
--
--     -   Added @VkVideoEncodeH264PictureInfoEXT::generatePrefixNalu@ and
--         @VK_VIDEO_ENCODE_H264_CAPABILITY_GENERATE_PREFIX_NALU_BIT_EXT@
--         to enable the generation of H.264 prefix NALUs when supported by
--         the implementation
--
--     -   Removed
--         @VkVideoEncodeH264RateControlLayerInfoEXT::temporalLayerId@
--
--     -   Added @expectDyadicTemporalLayerPattern@ capability
--
--     -   Added the @VkVideoEncodeH264SessionParametersGetInfoEXT@
--         structure to identify the H.264 parameter sets to retrieve
--         encoded parameter data for, and the
--         @VkVideoEncodeH264SessionParametersFeedbackInfoEXT@ structure to
--         retrieve H.264 parameter set override information when using the
--         new
--         'Vulkan.Extensions.VK_KHR_video_encode_queue.getEncodedVideoSessionParametersKHR'
--         command
--
--     -   Added @VkVideoEncodeH264NaluSliceInfoEXT::constantQp@ to specify
--         per-slice constant QP when rate control mode is
--         'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR'
--
--     -   Added @VkVideoEncodeH264QualityLevelPropertiesEXT@ for
--         retrieving H.264 specific quality level recommendations
--
--     -   Replaced @VkVideoEncodeH264RateControlStructureEXT@ enum with
--         the flags type @VkVideoEncodeH264RateControlFlagsEXT@ and bits
--         defined in @VkVideoEncodeH264RateControlFlagBitsEXT@ and added
--         HRD compliance flag
--
--     -   Removed @useInitialRcQp@ and @initialRcQp@ members of
--         @VkVideoEncodeH264RateControlLayerInfoEXT@
--
--     -   Added @prefersGopRemainingFrames@ and
--         @requiresGopRemainingFrames@, and the new
--         @VkVideoEncodeH264GopRemainingFrameInfoEXT@ structure to allow
--         specifying remaining frames of each type in the rate control GOP
--
--     -   Added @maxTemporalLayers@, @maxQp@, and @minQp@ capabilities
--
--     -   Added @maxLevelIdc@ capability and new
--         @VkVideoEncodeH264SessionCreateInfoEXT@ structure to specify
--         upper bounds on the H.264 level of the produced video bitstream
--
--     -   Moved capability flags specific to codec syntax restrictions
--         from @VkVideoEncodeH264CapabilityFlagsEXT@ to the new
--         @VkVideoEncodeH264StdFlagsEXT@ which is now included as a
--         separate @stdSyntaxFlags@ member in
--         @VkVideoEncodeH264CapabilitiesEXT@
--
--     -   Removed codec syntax override values from
--         @VkVideoEncodeH264CapabilitiesEXT@
--
--     -   Removed @VkVideoEncodeH264NaluSliceInfoEXT::mbCount@ and
--         @VK_VIDEO_ENCODE_H264_CAPABILITY_SLICE_MB_COUNT_BIT_EXT@
--
--     -   Replaced
--         @VK_VIDEO_ENCODE_H264_CAPABILITY_MULTIPLE_SLICES_PER_FRAME_BIT_EXT@
--         with the new @maxSliceCount@ capability
--
--     -   Removed capability flag
--         @VK_VIDEO_ENCODE_H264_CAPABILITY_DIFFERENT_REFERENCE_FINAL_LISTS_BIT_EXT@
--         and removed @pStdReferenceFinalLists@ members from the
--         @VkVideoEncodeH264PictureInfoEXT@ and
--         @VkVideoEncodeH264NaluSliceInfoEXT@ structures as reference
--         lists info is now included in @pStdPictureInfo@
--
--     -   Added capability flag
--         @VK_VIDEO_ENCODE_H264_CAPABILITY_B_FRAME_IN_L0_LIST_BIT_EXT@
--
-- -   Revision 12, 2023-07-19 (Daniel Rakos)
--
--     -   Added video std capability flags
--         @VK_VIDEO_ENCODE_H264_STD_SLICE_QP_DELTA_BIT_EXT@ and
--         @VK_VIDEO_ENCODE_H264_STD_DIFFERENT_SLICE_QP_DELTA_BIT_EXT@
--
--     -   Fixed optionality of the array members of
--         @VkVideoEncodeH264SessionParametersAddInfoEXT@
--
--     -   Fixed optionality of
--         @VkVideoEncodeH264RateControlInfoEXT::flags@
--
-- -   Revision 13, 2023-09-04 (Daniel Rakos)
--
--     -   Change extension from @EXT@ to @KHR@
--
--     -   Extension is no longer provisional
--
-- -   Revision 14, 2023-12-05 (Daniel Rakos)
--
--     -   Condition reference picture setup based on the value of
--         @StdVideoEncodeH264PictureInfo::flags.is_reference@
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_encode_h264 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_encode_h264  ( VideoEncodeH264ProfileInfoKHR
                                                   , VideoEncodeH264SessionParametersGetInfoKHR
                                                   , VideoEncodeH264SessionParametersFeedbackInfoKHR
                                                   , VideoEncodeH264PictureInfoKHR
                                                   , VideoEncodeH264QualityLevelPropertiesKHR
                                                   , VideoEncodeH264RateControlLayerInfoKHR
                                                   , VideoEncodeH264CapabilitiesKHR
                                                   , VideoEncodeH264DpbSlotInfoKHR
                                                   , VideoEncodeH264SessionCreateInfoKHR
                                                   , VideoEncodeH264SessionParametersCreateInfoKHR
                                                   , VideoEncodeH264SessionParametersAddInfoKHR
                                                   , VideoEncodeH264GopRemainingFrameInfoKHR
                                                   , VideoEncodeH264RateControlInfoKHR
                                                   ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data VideoEncodeH264ProfileInfoKHR

instance ToCStruct VideoEncodeH264ProfileInfoKHR
instance Show VideoEncodeH264ProfileInfoKHR

instance FromCStruct VideoEncodeH264ProfileInfoKHR


data VideoEncodeH264SessionParametersGetInfoKHR

instance ToCStruct VideoEncodeH264SessionParametersGetInfoKHR
instance Show VideoEncodeH264SessionParametersGetInfoKHR

instance FromCStruct VideoEncodeH264SessionParametersGetInfoKHR


data VideoEncodeH264SessionParametersFeedbackInfoKHR

instance ToCStruct VideoEncodeH264SessionParametersFeedbackInfoKHR
instance Show VideoEncodeH264SessionParametersFeedbackInfoKHR

instance FromCStruct VideoEncodeH264SessionParametersFeedbackInfoKHR


data VideoEncodeH264PictureInfoKHR

instance ToCStruct VideoEncodeH264PictureInfoKHR
instance Show VideoEncodeH264PictureInfoKHR

instance FromCStruct VideoEncodeH264PictureInfoKHR


data VideoEncodeH264QualityLevelPropertiesKHR

instance ToCStruct VideoEncodeH264QualityLevelPropertiesKHR
instance Show VideoEncodeH264QualityLevelPropertiesKHR

instance FromCStruct VideoEncodeH264QualityLevelPropertiesKHR


data VideoEncodeH264RateControlLayerInfoKHR

instance ToCStruct VideoEncodeH264RateControlLayerInfoKHR
instance Show VideoEncodeH264RateControlLayerInfoKHR

instance FromCStruct VideoEncodeH264RateControlLayerInfoKHR


data VideoEncodeH264CapabilitiesKHR

instance ToCStruct VideoEncodeH264CapabilitiesKHR
instance Show VideoEncodeH264CapabilitiesKHR

instance FromCStruct VideoEncodeH264CapabilitiesKHR


data VideoEncodeH264DpbSlotInfoKHR

instance ToCStruct VideoEncodeH264DpbSlotInfoKHR
instance Show VideoEncodeH264DpbSlotInfoKHR

instance FromCStruct VideoEncodeH264DpbSlotInfoKHR


data VideoEncodeH264SessionCreateInfoKHR

instance ToCStruct VideoEncodeH264SessionCreateInfoKHR
instance Show VideoEncodeH264SessionCreateInfoKHR

instance FromCStruct VideoEncodeH264SessionCreateInfoKHR


data VideoEncodeH264SessionParametersCreateInfoKHR

instance ToCStruct VideoEncodeH264SessionParametersCreateInfoKHR
instance Show VideoEncodeH264SessionParametersCreateInfoKHR

instance FromCStruct VideoEncodeH264SessionParametersCreateInfoKHR


data VideoEncodeH264SessionParametersAddInfoKHR

instance ToCStruct VideoEncodeH264SessionParametersAddInfoKHR
instance Show VideoEncodeH264SessionParametersAddInfoKHR

instance FromCStruct VideoEncodeH264SessionParametersAddInfoKHR


data VideoEncodeH264GopRemainingFrameInfoKHR

instance ToCStruct VideoEncodeH264GopRemainingFrameInfoKHR
instance Show VideoEncodeH264GopRemainingFrameInfoKHR

instance FromCStruct VideoEncodeH264GopRemainingFrameInfoKHR


data VideoEncodeH264RateControlInfoKHR

instance ToCStruct VideoEncodeH264RateControlInfoKHR
instance Show VideoEncodeH264RateControlInfoKHR

instance FromCStruct VideoEncodeH264RateControlInfoKHR

