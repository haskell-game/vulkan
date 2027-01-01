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
module Vulkan.Extensions.VK_KHR_video_encode_h264  ( VideoEncodeH264CapabilitiesKHR(..)
                                                   , VideoEncodeH264QualityLevelPropertiesKHR(..)
                                                   , VideoEncodeH264SessionCreateInfoKHR(..)
                                                   , VideoEncodeH264SessionParametersAddInfoKHR(..)
                                                   , VideoEncodeH264SessionParametersCreateInfoKHR(..)
                                                   , VideoEncodeH264SessionParametersGetInfoKHR(..)
                                                   , VideoEncodeH264SessionParametersFeedbackInfoKHR(..)
                                                   , VideoEncodeH264DpbSlotInfoKHR(..)
                                                   , VideoEncodeH264PictureInfoKHR(..)
                                                   , VideoEncodeH264ProfileInfoKHR(..)
                                                   , VideoEncodeH264NaluSliceInfoKHR(..)
                                                   , VideoEncodeH264RateControlInfoKHR(..)
                                                   , VideoEncodeH264QpKHR(..)
                                                   , VideoEncodeH264FrameSizeKHR(..)
                                                   , VideoEncodeH264GopRemainingFrameInfoKHR(..)
                                                   , VideoEncodeH264RateControlLayerInfoKHR(..)
                                                   , VideoEncodeH264CapabilityFlagsKHR
                                                   , VideoEncodeH264CapabilityFlagBitsKHR( VIDEO_ENCODE_H264_CAPABILITY_HRD_COMPLIANCE_BIT_KHR
                                                                                         , VIDEO_ENCODE_H264_CAPABILITY_PREDICTION_WEIGHT_TABLE_GENERATED_BIT_KHR
                                                                                         , VIDEO_ENCODE_H264_CAPABILITY_ROW_UNALIGNED_SLICE_BIT_KHR
                                                                                         , VIDEO_ENCODE_H264_CAPABILITY_DIFFERENT_SLICE_TYPE_BIT_KHR
                                                                                         , VIDEO_ENCODE_H264_CAPABILITY_B_FRAME_IN_L0_LIST_BIT_KHR
                                                                                         , VIDEO_ENCODE_H264_CAPABILITY_B_FRAME_IN_L1_LIST_BIT_KHR
                                                                                         , VIDEO_ENCODE_H264_CAPABILITY_PER_PICTURE_TYPE_MIN_MAX_QP_BIT_KHR
                                                                                         , VIDEO_ENCODE_H264_CAPABILITY_PER_SLICE_CONSTANT_QP_BIT_KHR
                                                                                         , VIDEO_ENCODE_H264_CAPABILITY_GENERATE_PREFIX_NALU_BIT_KHR
                                                                                         , VIDEO_ENCODE_H264_CAPABILITY_MB_QP_DIFF_WRAPAROUND_BIT_KHR
                                                                                         , VIDEO_ENCODE_H264_CAPABILITY_B_PICTURE_INTRA_REFRESH_BIT_KHR
                                                                                         , ..
                                                                                         )
                                                   , VideoEncodeH264StdFlagsKHR
                                                   , VideoEncodeH264StdFlagBitsKHR( VIDEO_ENCODE_H264_STD_SEPARATE_COLOR_PLANE_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_QPPRIME_Y_ZERO_TRANSFORM_BYPASS_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_SCALING_MATRIX_PRESENT_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_CHROMA_QP_INDEX_OFFSET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_SECOND_CHROMA_QP_INDEX_OFFSET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_PIC_INIT_QP_MINUS26_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_WEIGHTED_PRED_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_WEIGHTED_BIPRED_IDC_EXPLICIT_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_WEIGHTED_BIPRED_IDC_IMPLICIT_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_TRANSFORM_8X8_MODE_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_DIRECT_SPATIAL_MV_PRED_FLAG_UNSET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_ENTROPY_CODING_MODE_FLAG_UNSET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_ENTROPY_CODING_MODE_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_DIRECT_8X8_INFERENCE_FLAG_UNSET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_CONSTRAINED_INTRA_PRED_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_DEBLOCKING_FILTER_DISABLED_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_DEBLOCKING_FILTER_ENABLED_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_DEBLOCKING_FILTER_PARTIAL_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_SLICE_QP_DELTA_BIT_KHR
                                                                                  , VIDEO_ENCODE_H264_STD_DIFFERENT_SLICE_QP_DELTA_BIT_KHR
                                                                                  , ..
                                                                                  )
                                                   , VideoEncodeH264RateControlFlagsKHR
                                                   , VideoEncodeH264RateControlFlagBitsKHR( VIDEO_ENCODE_H264_RATE_CONTROL_ATTEMPT_HRD_COMPLIANCE_BIT_KHR
                                                                                          , VIDEO_ENCODE_H264_RATE_CONTROL_REGULAR_GOP_BIT_KHR
                                                                                          , VIDEO_ENCODE_H264_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR
                                                                                          , VIDEO_ENCODE_H264_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR
                                                                                          , VIDEO_ENCODE_H264_RATE_CONTROL_TEMPORAL_LAYER_PATTERN_DYADIC_BIT_KHR
                                                                                          , ..
                                                                                          )
                                                   , KHR_VIDEO_ENCODE_H264_SPEC_VERSION
                                                   , pattern KHR_VIDEO_ENCODE_H264_SPEC_VERSION
                                                   , KHR_VIDEO_ENCODE_H264_EXTENSION_NAME
                                                   , pattern KHR_VIDEO_ENCODE_H264_EXTENSION_NAME
                                                   , StdVideoH264SpsVuiFlags(..)
                                                   , StdVideoH264HrdParameters(..)
                                                   , StdVideoH264SequenceParameterSetVui(..)
                                                   , StdVideoH264SpsFlags(..)
                                                   , StdVideoH264ScalingLists(..)
                                                   , StdVideoH264SequenceParameterSet(..)
                                                   , StdVideoH264PpsFlags(..)
                                                   , StdVideoH264PictureParameterSet(..)
                                                   , StdVideoEncodeH264WeightTableFlags(..)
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
                                                   , VideoCodecOperationFlagBitsKHR(..)
                                                   , VideoCodecOperationFlagsKHR
                                                   , StdVideoH264ChromaFormatIdc(..)
                                                   , StdVideoH264ProfileIdc(..)
                                                   , StdVideoH264LevelIdc(..)
                                                   , StdVideoH264PocType(..)
                                                   , StdVideoH264AspectRatioIdc(..)
                                                   , StdVideoH264WeightedBipredIdc(..)
                                                   , StdVideoH264ModificationOfPicNumsIdc(..)
                                                   , StdVideoH264MemMgmtControlOp(..)
                                                   , StdVideoH264CabacInitIdc(..)
                                                   , StdVideoH264DisableDeblockingFilterIdc(..)
                                                   , StdVideoH264SliceType(..)
                                                   , StdVideoH264PictureType(..)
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
                                                   ) where

import Data.Bits (Bits)
import Data.Bits (FiniteBits)
import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import Control.Monad (unless)
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Utils (maybePeek)
import GHC.IO (throwIO)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import GHC.Show (showString)
import Numeric (showHex)
import Control.Monad.Trans.Class (lift)
import Control.Monad.Trans.Cont (evalContT)
import Data.Vector (generateM)
import qualified Data.Vector (imapM_)
import qualified Data.Vector (length)
import qualified Data.Vector (null)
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
import Data.Word (Word32)
import Data.Kind (Type)
import Control.Monad.Trans.Cont (ContT(..))
import Data.Vector (Vector)
import Vulkan.CStruct.Utils (advancePtrBytes)
import Vulkan.Core10.FundamentalTypes (bool32ToBool)
import Vulkan.Core10.FundamentalTypes (boolToBool32)
import Vulkan.Core10.FundamentalTypes (Bool32)
import Vulkan.CStruct.Extends (Extends)
import Vulkan.Core10.FundamentalTypes (Flags)
import Vulkan.Core10.Query (QueryPoolCreateInfo)
import Vulkan.Video.H264Encode (StdVideoEncodeH264PictureInfo)
import Vulkan.Video.H264Encode (StdVideoEncodeH264ReferenceInfo)
import Vulkan.Video.H264Encode (StdVideoEncodeH264SliceHeader)
import Vulkan.Video.H264 (StdVideoH264LevelIdc)
import Vulkan.Video.H264 (StdVideoH264PictureParameterSet)
import Vulkan.Video.H264 (StdVideoH264ProfileIdc)
import Vulkan.Video.H264 (StdVideoH264SequenceParameterSet)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_DPB_SLOT_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_GOP_REMAINING_FRAME_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_NALU_SLICE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_PICTURE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_PROFILE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_QUALITY_LEVEL_PROPERTIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_RATE_CONTROL_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_RATE_CONTROL_LAYER_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_ADD_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_FEEDBACK_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_GET_INFO_KHR))
import Vulkan.Video.H264 (STD_VIDEO_H264_CPB_CNT_LIST_SIZE)
import Vulkan.Video.H264 (STD_VIDEO_H264_MAX_CHROMA_PLANES)
import Vulkan.Video.H264 (STD_VIDEO_H264_MAX_NUM_LIST_REF)
import Vulkan.Video.H264 (STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS)
import Vulkan.Video.H264 (STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS)
import Vulkan.Video.H264 (STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS)
import Vulkan.Video.H264 (STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS)
import Vulkan.Video.H264Encode (StdVideoEncodeH264PictureInfo(..))
import Vulkan.Video.H264Encode (StdVideoEncodeH264PictureInfoFlags(..))
import Vulkan.Video.H264Encode (StdVideoEncodeH264RefListModEntry(..))
import Vulkan.Video.H264Encode (StdVideoEncodeH264RefPicMarkingEntry(..))
import Vulkan.Video.H264Encode (StdVideoEncodeH264ReferenceInfo(..))
import Vulkan.Video.H264Encode (StdVideoEncodeH264ReferenceInfoFlags(..))
import Vulkan.Video.H264Encode (StdVideoEncodeH264ReferenceListsInfo(..))
import Vulkan.Video.H264Encode (StdVideoEncodeH264ReferenceListsInfoFlags(..))
import Vulkan.Video.H264Encode (StdVideoEncodeH264SliceHeader(..))
import Vulkan.Video.H264Encode (StdVideoEncodeH264SliceHeaderFlags(..))
import Vulkan.Video.H264Encode (StdVideoEncodeH264WeightTable(..))
import Vulkan.Video.H264Encode (StdVideoEncodeH264WeightTableFlags(..))
import Vulkan.Video.H264 (StdVideoH264AspectRatioIdc(..))
import Vulkan.Video.H264 (StdVideoH264CabacInitIdc(..))
import Vulkan.Video.H264 (StdVideoH264ChromaFormatIdc(..))
import Vulkan.Video.H264 (StdVideoH264DisableDeblockingFilterIdc(..))
import Vulkan.Video.H264 (StdVideoH264HrdParameters(..))
import Vulkan.Video.H264 (StdVideoH264LevelIdc(..))
import Vulkan.Video.H264 (StdVideoH264MemMgmtControlOp(..))
import Vulkan.Video.H264 (StdVideoH264ModificationOfPicNumsIdc(..))
import Vulkan.Video.H264 (StdVideoH264PictureParameterSet(..))
import Vulkan.Video.H264 (StdVideoH264PictureType(..))
import Vulkan.Video.H264 (StdVideoH264PocType(..))
import Vulkan.Video.H264 (StdVideoH264PpsFlags(..))
import Vulkan.Video.H264 (StdVideoH264ProfileIdc(..))
import Vulkan.Video.H264 (StdVideoH264ScalingLists(..))
import Vulkan.Video.H264 (StdVideoH264SequenceParameterSet(..))
import Vulkan.Video.H264 (StdVideoH264SequenceParameterSetVui(..))
import Vulkan.Video.H264 (StdVideoH264SliceType(..))
import Vulkan.Video.H264 (StdVideoH264SpsFlags(..))
import Vulkan.Video.H264 (StdVideoH264SpsVuiFlags(..))
import Vulkan.Video.H264 (StdVideoH264WeightedBipredIdc(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodecOperationFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodecOperationFlagsKHR)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_CPB_CNT_LIST_SIZE)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_MAX_CHROMA_PLANES)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_MAX_NUM_LIST_REF)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_SCALING_LIST_4X4_NUM_ELEMENTS)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_SCALING_LIST_4X4_NUM_LISTS)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_SCALING_LIST_8X8_NUM_ELEMENTS)
import Vulkan.Video.H264 (pattern STD_VIDEO_H264_SCALING_LIST_8X8_NUM_LISTS)
-- | VkVideoEncodeH264CapabilitiesKHR - Structure describing H.264 encode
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeH264CapabilityFlagsKHR', 'VideoEncodeH264StdFlagsKHR'
data VideoEncodeH264CapabilitiesKHR = VideoEncodeH264CapabilitiesKHR
  { -- | @flags@ is a bitmask of 'VideoEncodeH264CapabilityFlagBitsKHR'
    -- indicating supported H.264 encoding capabilities.
    flags :: VideoEncodeH264CapabilityFlagsKHR
  , -- | @maxLevelIdc@ is a 'Vulkan.Video.H264.StdVideoH264LevelIdc' value
    -- indicating the maximum H.264 level supported by the profile, where enum
    -- constant @STD_VIDEO_H264_LEVEL_IDC_\<major>_\<minor>@ identifies H.264
    -- level @\<major>.\<minor>@ as defined in section A.3 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>.
    maxLevelIdc :: StdVideoH264LevelIdc
  , -- | @maxSliceCount@ indicates the maximum number of slices that /can/ be
    -- encoded for a single picture. Further restrictions /may/ apply to the
    -- number of slices that /can/ be encoded for a single picture depending on
    -- other capabilities and codec-specific rules.
    maxSliceCount :: Word32
  , -- | @maxPPictureL0ReferenceCount@ indicates the maximum number of reference
    -- pictures the implementation supports in the reference list L0 for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-p-pic P pictures>.
    --
    -- As implementations /may/
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-overrides override>
    -- the reference lists, @maxPPictureL0ReferenceCount@ does not limit the
    -- number of elements that the application /can/ specify in the L0
    -- reference list for P pictures. However, if @maxPPictureL0ReferenceCount@
    -- is zero, then the use of P pictures is not allowed.
    maxPPictureL0ReferenceCount :: Word32
  , -- | @maxBPictureL0ReferenceCount@ indicates the maximum number of reference
    -- pictures the implementation supports in the reference list L0 for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-b-pic B pictures>.
    maxBPictureL0ReferenceCount :: Word32
  , -- | @maxL1ReferenceCount@ indicates the maximum number of reference pictures
    -- the implementation supports in the reference list L1 if encoding of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-b-pic B pictures>
    -- is supported.
    --
    -- As implementations /may/
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-overrides override>
    -- the reference lists, @maxBPictureL0ReferenceCount@ and
    -- @maxL1ReferenceCount@ does not limit the number of elements that the
    -- application /can/ specify in the L0 and L1 reference lists for B
    -- pictures. However, if @maxBPictureL0ReferenceCount@ and
    -- @maxL1ReferenceCount@ are both zero, then the use of B pictures is not
    -- allowed.
    maxL1ReferenceCount :: Word32
  , -- | @maxTemporalLayerCount@ indicates the maximum number of H.264 temporal
    -- layers supported by the implementation.
    maxTemporalLayerCount :: Word32
  , -- | @expectDyadicTemporalLayerPattern@ indicates that the implementation’s
    -- rate control algorithms expect the application to use a
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-layer-pattern-dyadic dyadic temporal layer pattern>
    -- when encoding multiple temporal layers.
    expectDyadicTemporalLayerPattern :: Bool
  , -- | @minQp@ indicates the minimum QP value supported.
    minQp :: Int32
  , -- | @maxQp@ indicates the maximum QP value supported.
    maxQp :: Int32
  , -- | @prefersGopRemainingFrames@ indicates that the implementation’s rate
    -- control algorithm prefers the application to specify the number of
    -- frames of each type
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-gop-remaining-frames remaining>
    -- in the current
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-gop group of pictures>
    -- when beginning a
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-coding-scope video coding scope>.
    prefersGopRemainingFrames :: Bool
  , -- | @requiresGopRemainingFrames@ indicates that the implementation’s rate
    -- control algorithm requires the application to specify the number of
    -- frames of each type
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-gop-remaining-frames remaining>
    -- in the current
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-gop group of pictures>
    -- when beginning a
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-coding-scope video coding scope>.
    requiresGopRemainingFrames :: Bool
  , -- | @stdSyntaxFlags@ is a bitmask of 'VideoEncodeH264StdFlagBitsKHR'
    -- indicating capabilities related to H.264 syntax elements.
    stdSyntaxFlags :: VideoEncodeH264StdFlagsKHR
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH264CapabilitiesKHR)
#endif
deriving instance Show VideoEncodeH264CapabilitiesKHR

instance ToCStruct VideoEncodeH264CapabilitiesKHR where
  withCStruct x f = allocaBytes 72 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH264CapabilitiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeH264CapabilityFlagsKHR)) (flags)
    poke ((p `plusPtr` 20 :: Ptr StdVideoH264LevelIdc)) (maxLevelIdc)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (maxSliceCount)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (maxPPictureL0ReferenceCount)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (maxBPictureL0ReferenceCount)
    poke ((p `plusPtr` 36 :: Ptr Word32)) (maxL1ReferenceCount)
    poke ((p `plusPtr` 40 :: Ptr Word32)) (maxTemporalLayerCount)
    poke ((p `plusPtr` 44 :: Ptr Bool32)) (boolToBool32 (expectDyadicTemporalLayerPattern))
    poke ((p `plusPtr` 48 :: Ptr Int32)) (minQp)
    poke ((p `plusPtr` 52 :: Ptr Int32)) (maxQp)
    poke ((p `plusPtr` 56 :: Ptr Bool32)) (boolToBool32 (prefersGopRemainingFrames))
    poke ((p `plusPtr` 60 :: Ptr Bool32)) (boolToBool32 (requiresGopRemainingFrames))
    poke ((p `plusPtr` 64 :: Ptr VideoEncodeH264StdFlagsKHR)) (stdSyntaxFlags)
    f
  cStructSize = 72
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeH264CapabilityFlagsKHR)) (zero)
    poke ((p `plusPtr` 20 :: Ptr StdVideoH264LevelIdc)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 36 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 40 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 44 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 48 :: Ptr Int32)) (zero)
    poke ((p `plusPtr` 52 :: Ptr Int32)) (zero)
    poke ((p `plusPtr` 56 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 60 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 64 :: Ptr VideoEncodeH264StdFlagsKHR)) (zero)
    f

instance FromCStruct VideoEncodeH264CapabilitiesKHR where
  peekCStruct p = do
    flags <- peek @VideoEncodeH264CapabilityFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeH264CapabilityFlagsKHR))
    maxLevelIdc <- peek @StdVideoH264LevelIdc ((p `plusPtr` 20 :: Ptr StdVideoH264LevelIdc))
    maxSliceCount <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    maxPPictureL0ReferenceCount <- peek @Word32 ((p `plusPtr` 28 :: Ptr Word32))
    maxBPictureL0ReferenceCount <- peek @Word32 ((p `plusPtr` 32 :: Ptr Word32))
    maxL1ReferenceCount <- peek @Word32 ((p `plusPtr` 36 :: Ptr Word32))
    maxTemporalLayerCount <- peek @Word32 ((p `plusPtr` 40 :: Ptr Word32))
    expectDyadicTemporalLayerPattern <- peek @Bool32 ((p `plusPtr` 44 :: Ptr Bool32))
    minQp <- peek @Int32 ((p `plusPtr` 48 :: Ptr Int32))
    maxQp <- peek @Int32 ((p `plusPtr` 52 :: Ptr Int32))
    prefersGopRemainingFrames <- peek @Bool32 ((p `plusPtr` 56 :: Ptr Bool32))
    requiresGopRemainingFrames <- peek @Bool32 ((p `plusPtr` 60 :: Ptr Bool32))
    stdSyntaxFlags <- peek @VideoEncodeH264StdFlagsKHR ((p `plusPtr` 64 :: Ptr VideoEncodeH264StdFlagsKHR))
    pure $ VideoEncodeH264CapabilitiesKHR
             flags
             maxLevelIdc
             maxSliceCount
             maxPPictureL0ReferenceCount
             maxBPictureL0ReferenceCount
             maxL1ReferenceCount
             maxTemporalLayerCount
             (bool32ToBool expectDyadicTemporalLayerPattern)
             minQp
             maxQp
             (bool32ToBool prefersGopRemainingFrames)
             (bool32ToBool requiresGopRemainingFrames)
             stdSyntaxFlags

instance Storable VideoEncodeH264CapabilitiesKHR where
  sizeOf ~_ = 72
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH264CapabilitiesKHR where
  zero = VideoEncodeH264CapabilitiesKHR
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


-- | VkVideoEncodeH264QualityLevelPropertiesKHR - Structure describing the
-- H.264 encode quality level properties
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeQualityLevelPropertiesKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeH264QpKHR', 'VideoEncodeH264RateControlFlagsKHR'
data VideoEncodeH264QualityLevelPropertiesKHR = VideoEncodeH264QualityLevelPropertiesKHR
  { -- | @preferredRateControlFlags@ is a bitmask of
    -- 'VideoEncodeH264RateControlFlagBitsKHR' values indicating the preferred
    -- flags to use for 'VideoEncodeH264RateControlInfoKHR'::@flags@.
    preferredRateControlFlags :: VideoEncodeH264RateControlFlagsKHR
  , -- | @preferredGopFrameCount@ indicates the preferred value to use for
    -- 'VideoEncodeH264RateControlInfoKHR'::@gopFrameCount@.
    preferredGopFrameCount :: Word32
  , -- | @preferredIdrPeriod@ indicates the preferred value to use for
    -- 'VideoEncodeH264RateControlInfoKHR'::@idrPeriod@.
    preferredIdrPeriod :: Word32
  , -- | @preferredConsecutiveBFrameCount@ indicates the preferred value to use
    -- for 'VideoEncodeH264RateControlInfoKHR'::@consecutiveBFrameCount@.
    preferredConsecutiveBFrameCount :: Word32
  , -- | @preferredTemporalLayerCount@ indicates the preferred value to use for
    -- 'VideoEncodeH264RateControlInfoKHR'::@temporalLayerCount@.
    preferredTemporalLayerCount :: Word32
  , -- | @preferredConstantQp@ indicates the preferred values to use for
    -- 'VideoEncodeH264NaluSliceInfoKHR'::@constantQp@ for each picture type
    -- when using
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
    -- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR'.
    preferredConstantQp :: VideoEncodeH264QpKHR
  , -- | @preferredMaxL0ReferenceCount@ indicates the preferred maximum number of
    -- reference pictures to use in the reference list L0.
    preferredMaxL0ReferenceCount :: Word32
  , -- | @preferredMaxL1ReferenceCount@ indicates the preferred maximum number of
    -- reference pictures to use in the reference list L1.
    preferredMaxL1ReferenceCount :: Word32
  , -- | @preferredStdEntropyCodingModeFlag@ indicates the preferred value to use
    -- for @entropy_coding_mode_flag@ in
    -- 'Vulkan.Video.H264.StdVideoH264PpsFlags'.
    preferredStdEntropyCodingModeFlag :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH264QualityLevelPropertiesKHR)
#endif
deriving instance Show VideoEncodeH264QualityLevelPropertiesKHR

instance ToCStruct VideoEncodeH264QualityLevelPropertiesKHR where
  withCStruct x f = allocaBytes 64 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH264QualityLevelPropertiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_QUALITY_LEVEL_PROPERTIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeH264RateControlFlagsKHR)) (preferredRateControlFlags)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (preferredGopFrameCount)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (preferredIdrPeriod)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (preferredConsecutiveBFrameCount)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (preferredTemporalLayerCount)
    poke ((p `plusPtr` 36 :: Ptr VideoEncodeH264QpKHR)) (preferredConstantQp)
    poke ((p `plusPtr` 48 :: Ptr Word32)) (preferredMaxL0ReferenceCount)
    poke ((p `plusPtr` 52 :: Ptr Word32)) (preferredMaxL1ReferenceCount)
    poke ((p `plusPtr` 56 :: Ptr Bool32)) (boolToBool32 (preferredStdEntropyCodingModeFlag))
    f
  cStructSize = 64
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_QUALITY_LEVEL_PROPERTIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeH264RateControlFlagsKHR)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 36 :: Ptr VideoEncodeH264QpKHR)) (zero)
    poke ((p `plusPtr` 48 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 52 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 56 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct VideoEncodeH264QualityLevelPropertiesKHR where
  peekCStruct p = do
    preferredRateControlFlags <- peek @VideoEncodeH264RateControlFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeH264RateControlFlagsKHR))
    preferredGopFrameCount <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    preferredIdrPeriod <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    preferredConsecutiveBFrameCount <- peek @Word32 ((p `plusPtr` 28 :: Ptr Word32))
    preferredTemporalLayerCount <- peek @Word32 ((p `plusPtr` 32 :: Ptr Word32))
    preferredConstantQp <- peekCStruct @VideoEncodeH264QpKHR ((p `plusPtr` 36 :: Ptr VideoEncodeH264QpKHR))
    preferredMaxL0ReferenceCount <- peek @Word32 ((p `plusPtr` 48 :: Ptr Word32))
    preferredMaxL1ReferenceCount <- peek @Word32 ((p `plusPtr` 52 :: Ptr Word32))
    preferredStdEntropyCodingModeFlag <- peek @Bool32 ((p `plusPtr` 56 :: Ptr Bool32))
    pure $ VideoEncodeH264QualityLevelPropertiesKHR
             preferredRateControlFlags
             preferredGopFrameCount
             preferredIdrPeriod
             preferredConsecutiveBFrameCount
             preferredTemporalLayerCount
             preferredConstantQp
             preferredMaxL0ReferenceCount
             preferredMaxL1ReferenceCount
             (bool32ToBool preferredStdEntropyCodingModeFlag)

instance Storable VideoEncodeH264QualityLevelPropertiesKHR where
  sizeOf ~_ = 64
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH264QualityLevelPropertiesKHR where
  zero = VideoEncodeH264QualityLevelPropertiesKHR
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero


-- | VkVideoEncodeH264SessionCreateInfoKHR - Structure specifies H.264 encode
-- session parameters
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeH264SessionCreateInfoKHR = VideoEncodeH264SessionCreateInfoKHR
  { -- | @useMaxLevelIdc@ indicates whether the value of @maxLevelIdc@ should be
    -- used by the implementation. When it is
    -- 'Vulkan.Core10.FundamentalTypes.FALSE', the implementation ignores the
    -- value of @maxLevelIdc@ and uses the value of
    -- 'VideoEncodeH264CapabilitiesKHR'::@maxLevelIdc@, as reported by
    -- 'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
    -- for the video profile.
    useMaxLevelIdc :: Bool
  , -- | @maxLevelIdc@ is a 'Vulkan.Video.H264.StdVideoH264LevelIdc' value
    -- specifying the upper bound on the H.264 level for the video bitstreams
    -- produced by the created video session, where enum constant
    -- @STD_VIDEO_H264_LEVEL_IDC_\<major>_\<minor>@ identifies H.264 level
    -- @\<major>.\<minor>@ as defined in section A.3 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>.
    maxLevelIdc :: StdVideoH264LevelIdc
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH264SessionCreateInfoKHR)
#endif
deriving instance Show VideoEncodeH264SessionCreateInfoKHR

instance ToCStruct VideoEncodeH264SessionCreateInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH264SessionCreateInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (useMaxLevelIdc))
    poke ((p `plusPtr` 20 :: Ptr StdVideoH264LevelIdc)) (maxLevelIdc)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 20 :: Ptr StdVideoH264LevelIdc)) (zero)
    f

instance FromCStruct VideoEncodeH264SessionCreateInfoKHR where
  peekCStruct p = do
    useMaxLevelIdc <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    maxLevelIdc <- peek @StdVideoH264LevelIdc ((p `plusPtr` 20 :: Ptr StdVideoH264LevelIdc))
    pure $ VideoEncodeH264SessionCreateInfoKHR
             (bool32ToBool useMaxLevelIdc) maxLevelIdc

instance Storable VideoEncodeH264SessionCreateInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH264SessionCreateInfoKHR where
  zero = VideoEncodeH264SessionCreateInfoKHR
           zero
           zero


-- | VkVideoEncodeH264SessionParametersAddInfoKHR - Structure specifies H.264
-- encoder parameter set information
--
-- = Description
--
-- This structure /can/ be specified in the following places:
--
-- -   In the @pParametersAddInfo@ member of the
--     'VideoEncodeH264SessionParametersCreateInfoKHR' structure specified
--     in the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR'
--     used to create a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-parameters video session parameters>
--     object. In this case, if the video codec operation the video session
--     parameters object is created with is
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
--     then it defines the set of initial parameters to add to the created
--     object (see
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#creating-video-session-parameters Creating Video Session Parameters>).
--
-- -   In the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersUpdateInfoKHR'.
--     In this case, if the video codec operation the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-parameters video session parameters>
--     object to be updated was created with is
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
--     then it defines the set of parameters to add to it (see
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-parameters-update Updating Video Session Parameters>).
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeH264SessionParametersAddInfoKHR-None-04837# The
--     @seq_parameter_set_id@ member of each
--     'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' structure
--     specified in the elements of @pStdSPSs@ /must/ be unique within
--     @pStdSPSs@
--
-- -   #VUID-VkVideoEncodeH264SessionParametersAddInfoKHR-None-04838# The
--     pair constructed from the @seq_parameter_set_id@ and
--     @pic_parameter_set_id@ members of each
--     'Vulkan.Video.H264.StdVideoH264PictureParameterSet' structure
--     specified in the elements of @pStdPPSs@ /must/ be unique within
--     @pStdPPSs@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeH264SessionParametersAddInfoKHR-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_ADD_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeH264SessionParametersAddInfoKHR-pStdSPSs-parameter#
--     If @stdSPSCount@ is not @0@, and @pStdSPSs@ is not @NULL@,
--     @pStdSPSs@ /must/ be a valid pointer to an array of @stdSPSCount@
--     'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' values
--
-- -   #VUID-VkVideoEncodeH264SessionParametersAddInfoKHR-pStdPPSs-parameter#
--     If @stdPPSCount@ is not @0@, and @pStdPPSs@ is not @NULL@,
--     @pStdPPSs@ /must/ be a valid pointer to an array of @stdPPSCount@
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeH264SessionParametersCreateInfoKHR'
data VideoEncodeH264SessionParametersAddInfoKHR = VideoEncodeH264SessionParametersAddInfoKHR
  { -- | @stdSPSCount@ is the number of elements in the @pStdSPSs@ array.
    stdSPSCount :: Word32
  , -- | @pStdSPSs@ is a pointer to an array of
    -- 'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' structures
    -- describing the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-sps H.264 SPS>
    -- entries to add.
    stdSPSs :: Vector StdVideoH264SequenceParameterSet
  , -- | @stdPPSCount@ is the number of elements in the @pStdPPSs@ array.
    stdPPSCount :: Word32
  , -- | @pStdPPSs@ is a pointer to an array of
    -- 'Vulkan.Video.H264.StdVideoH264PictureParameterSet' structures
    -- describing the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps H.264 PPS>
    -- entries to add.
    stdPPSs :: Vector StdVideoH264PictureParameterSet
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH264SessionParametersAddInfoKHR)
#endif
deriving instance Show VideoEncodeH264SessionParametersAddInfoKHR

instance ToCStruct VideoEncodeH264SessionParametersAddInfoKHR where
  withCStruct x f = allocaBytes 48 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH264SessionParametersAddInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_ADD_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    let pStdSPSsLength = Data.Vector.length $ (stdSPSs)
    stdSPSCount'' <- lift $ if (stdSPSCount) == 0
      then pure $ fromIntegral pStdSPSsLength
      else do
        unless (fromIntegral pStdSPSsLength == (stdSPSCount) || pStdSPSsLength == 0) $
          throwIO $ IOError Nothing InvalidArgument "" "pStdSPSs must be empty or have 'stdSPSCount' elements" Nothing Nothing
        pure (stdSPSCount)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word32)) (stdSPSCount'')
    pStdSPSs'' <- if Data.Vector.null (stdSPSs)
      then pure nullPtr
      else do
        pPStdSPSs <- ContT $ allocaBytes @StdVideoH264SequenceParameterSet (((Data.Vector.length (stdSPSs))) * 88)
        Data.Vector.imapM_ (\i e -> ContT $ pokeCStruct (pPStdSPSs `plusPtr` (88 * (i)) :: Ptr StdVideoH264SequenceParameterSet) (e) . ($ ())) ((stdSPSs))
        pure $ pPStdSPSs
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoH264SequenceParameterSet))) pStdSPSs''
    let pStdPPSsLength = Data.Vector.length $ (stdPPSs)
    stdPPSCount'' <- lift $ if (stdPPSCount) == 0
      then pure $ fromIntegral pStdPPSsLength
      else do
        unless (fromIntegral pStdPPSsLength == (stdPPSCount) || pStdPPSsLength == 0) $
          throwIO $ IOError Nothing InvalidArgument "" "pStdPPSs must be empty or have 'stdPPSCount' elements" Nothing Nothing
        pure (stdPPSCount)
    lift $ poke ((p `plusPtr` 32 :: Ptr Word32)) (stdPPSCount'')
    pStdPPSs'' <- if Data.Vector.null (stdPPSs)
      then pure nullPtr
      else do
        pPStdPPSs <- ContT $ allocaBytes @StdVideoH264PictureParameterSet (((Data.Vector.length (stdPPSs))) * 24)
        Data.Vector.imapM_ (\i e -> ContT $ pokeCStruct (pPStdPPSs `plusPtr` (24 * (i)) :: Ptr StdVideoH264PictureParameterSet) (e) . ($ ())) ((stdPPSs))
        pure $ pPStdPPSs
    lift $ poke ((p `plusPtr` 40 :: Ptr (Ptr StdVideoH264PictureParameterSet))) pStdPPSs''
    lift $ f
  cStructSize = 48
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_ADD_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    f

instance FromCStruct VideoEncodeH264SessionParametersAddInfoKHR where
  peekCStruct p = do
    stdSPSCount <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    pStdSPSs <- peek @(Ptr StdVideoH264SequenceParameterSet) ((p `plusPtr` 24 :: Ptr (Ptr StdVideoH264SequenceParameterSet)))
    let pStdSPSsLength = if pStdSPSs == nullPtr then 0 else (fromIntegral stdSPSCount)
    pStdSPSs' <- generateM pStdSPSsLength (\i -> peekCStruct @StdVideoH264SequenceParameterSet ((pStdSPSs `advancePtrBytes` (88 * (i)) :: Ptr StdVideoH264SequenceParameterSet)))
    stdPPSCount <- peek @Word32 ((p `plusPtr` 32 :: Ptr Word32))
    pStdPPSs <- peek @(Ptr StdVideoH264PictureParameterSet) ((p `plusPtr` 40 :: Ptr (Ptr StdVideoH264PictureParameterSet)))
    let pStdPPSsLength = if pStdPPSs == nullPtr then 0 else (fromIntegral stdPPSCount)
    pStdPPSs' <- generateM pStdPPSsLength (\i -> peekCStruct @StdVideoH264PictureParameterSet ((pStdPPSs `advancePtrBytes` (24 * (i)) :: Ptr StdVideoH264PictureParameterSet)))
    pure $ VideoEncodeH264SessionParametersAddInfoKHR
             stdSPSCount pStdSPSs' stdPPSCount pStdPPSs'

instance Zero VideoEncodeH264SessionParametersAddInfoKHR where
  zero = VideoEncodeH264SessionParametersAddInfoKHR
           zero
           mempty
           zero
           mempty


-- | VkVideoEncodeH264SessionParametersCreateInfoKHR - Structure specifies
-- H.264 encoder parameter set information
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeH264SessionParametersCreateInfoKHR-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeH264SessionParametersCreateInfoKHR-pParametersAddInfo-parameter#
--     If @pParametersAddInfo@ is not @NULL@, @pParametersAddInfo@ /must/
--     be a valid pointer to a valid
--     'VideoEncodeH264SessionParametersAddInfoKHR' structure
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeH264SessionParametersAddInfoKHR'
data VideoEncodeH264SessionParametersCreateInfoKHR = VideoEncodeH264SessionParametersCreateInfoKHR
  { -- | @maxStdSPSCount@ is the maximum number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-sps H.264 SPS>
    -- entries the created 'Vulkan.Video.Handles.VideoSessionParametersKHR'
    -- /can/ contain.
    maxStdSPSCount :: Word32
  , -- | @maxStdPPSCount@ is the maximum number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps H.264 PPS>
    -- entries the created 'Vulkan.Video.Handles.VideoSessionParametersKHR'
    -- /can/ contain.
    maxStdPPSCount :: Word32
  , -- | @pParametersAddInfo@ is @NULL@ or a pointer to a
    -- 'VideoEncodeH264SessionParametersAddInfoKHR' structure specifying H.264
    -- parameters to add upon object creation.
    parametersAddInfo :: Maybe VideoEncodeH264SessionParametersAddInfoKHR
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH264SessionParametersCreateInfoKHR)
#endif
deriving instance Show VideoEncodeH264SessionParametersCreateInfoKHR

instance ToCStruct VideoEncodeH264SessionParametersCreateInfoKHR where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH264SessionParametersCreateInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_CREATE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word32)) (maxStdSPSCount)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word32)) (maxStdPPSCount)
    pParametersAddInfo'' <- case (parametersAddInfo) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr VideoEncodeH264SessionParametersAddInfoKHR))) pParametersAddInfo''
    lift $ f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeH264SessionParametersCreateInfoKHR where
  peekCStruct p = do
    maxStdSPSCount <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    maxStdPPSCount <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    pParametersAddInfo <- peek @(Ptr VideoEncodeH264SessionParametersAddInfoKHR) ((p `plusPtr` 24 :: Ptr (Ptr VideoEncodeH264SessionParametersAddInfoKHR)))
    pParametersAddInfo' <- maybePeek (\j -> peekCStruct @VideoEncodeH264SessionParametersAddInfoKHR (j)) pParametersAddInfo
    pure $ VideoEncodeH264SessionParametersCreateInfoKHR
             maxStdSPSCount maxStdPPSCount pParametersAddInfo'

instance Zero VideoEncodeH264SessionParametersCreateInfoKHR where
  zero = VideoEncodeH264SessionParametersCreateInfoKHR
           zero
           zero
           Nothing


-- | VkVideoEncodeH264SessionParametersGetInfoKHR - Structure specifying
-- parameters for retrieving encoded H.264 parameter set data
--
-- = Description
--
-- When this structure is specified in the @pNext@ chain of the
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeSessionParametersGetInfoKHR'
-- structure passed to
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.getEncodedVideoSessionParametersKHR',
-- the command will write encoded parameter data to the output buffer in
-- the following order:
--
-- 1.  The
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-sps H.264 sequence parameter set>
--     identified by @stdSPSId@, if @writeStdSPS@ is
--     'Vulkan.Core10.FundamentalTypes.TRUE'.
--
-- 2.  The
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps H.264 picture parameter set>
--     identified by the pair constructed from @stdSPSId@ and @stdPPSId@,
--     if @writeStdPPS@ is 'Vulkan.Core10.FundamentalTypes.TRUE'.
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeH264SessionParametersGetInfoKHR-writeStdSPS-08279#
--     At least one of @writeStdSPS@ and @writeStdPPS@ /must/ be
--     'Vulkan.Core10.FundamentalTypes.TRUE'
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeH264SessionParametersGetInfoKHR-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_GET_INFO_KHR'
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeSessionParametersGetInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeH264SessionParametersGetInfoKHR = VideoEncodeH264SessionParametersGetInfoKHR
  { -- | @writeStdSPS@ indicates whether the encoded
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-sps H.264 sequence parameter set>
    -- identified by @stdSPSId@ is requested to be retrieved.
    writeStdSPS :: Bool
  , -- | @writeStdPPS@ indicates whether the encoded
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps H.264 picture parameter set>
    -- identified by the pair constructed from @stdSPSId@ and @stdPPSId@ is
    -- requested to be retrieved.
    writeStdPPS :: Bool
  , -- | @stdSPSId@ specifies the H.264 sequence parameter set ID used to
    -- identify the retrieved H.264 sequence and\/or picture parameter set(s).
    stdSPSId :: Word32
  , -- | @stdPPSId@ specifies the H.264 picture parameter set ID used to identify
    -- the retrieved H.264 picture parameter set when @writeStdPPS@ is
    -- 'Vulkan.Core10.FundamentalTypes.TRUE'.
    stdPPSId :: Word32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH264SessionParametersGetInfoKHR)
#endif
deriving instance Show VideoEncodeH264SessionParametersGetInfoKHR

instance ToCStruct VideoEncodeH264SessionParametersGetInfoKHR where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH264SessionParametersGetInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_GET_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (writeStdSPS))
    poke ((p `plusPtr` 20 :: Ptr Bool32)) (boolToBool32 (writeStdPPS))
    poke ((p `plusPtr` 24 :: Ptr Word32)) (stdSPSId)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (stdPPSId)
    f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_GET_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 20 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeH264SessionParametersGetInfoKHR where
  peekCStruct p = do
    writeStdSPS <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    writeStdPPS <- peek @Bool32 ((p `plusPtr` 20 :: Ptr Bool32))
    stdSPSId <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    stdPPSId <- peek @Word32 ((p `plusPtr` 28 :: Ptr Word32))
    pure $ VideoEncodeH264SessionParametersGetInfoKHR
             (bool32ToBool writeStdSPS)
             (bool32ToBool writeStdPPS)
             stdSPSId
             stdPPSId

instance Storable VideoEncodeH264SessionParametersGetInfoKHR where
  sizeOf ~_ = 32
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH264SessionParametersGetInfoKHR where
  zero = VideoEncodeH264SessionParametersGetInfoKHR
           zero
           zero
           zero
           zero


-- | VkVideoEncodeH264SessionParametersFeedbackInfoKHR - Structure providing
-- feedback about the requested H.264 video session parameters
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeSessionParametersFeedbackInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeH264SessionParametersFeedbackInfoKHR = VideoEncodeH264SessionParametersFeedbackInfoKHR
  { -- | @hasStdSPSOverrides@ indicates whether any of the parameters of the
    -- requested
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-sps H.264 sequence parameter set>,
    -- if one was requested via
    -- 'VideoEncodeH264SessionParametersGetInfoKHR'::@writeStdSPS@, were
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-overrides overridden>
    -- by the implementation.
    hasStdSPSOverrides :: Bool
  , -- | @hasStdPPSOverrides@ indicates whether any of the parameters of the
    -- requested
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps H.264 picture parameter set>,
    -- if one was requested via
    -- 'VideoEncodeH264SessionParametersGetInfoKHR'::@writeStdPPS@, were
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-overrides overridden>
    -- by the implementation.
    hasStdPPSOverrides :: Bool
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH264SessionParametersFeedbackInfoKHR)
#endif
deriving instance Show VideoEncodeH264SessionParametersFeedbackInfoKHR

instance ToCStruct VideoEncodeH264SessionParametersFeedbackInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH264SessionParametersFeedbackInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_FEEDBACK_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (hasStdSPSOverrides))
    poke ((p `plusPtr` 20 :: Ptr Bool32)) (boolToBool32 (hasStdPPSOverrides))
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_FEEDBACK_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 20 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct VideoEncodeH264SessionParametersFeedbackInfoKHR where
  peekCStruct p = do
    hasStdSPSOverrides <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    hasStdPPSOverrides <- peek @Bool32 ((p `plusPtr` 20 :: Ptr Bool32))
    pure $ VideoEncodeH264SessionParametersFeedbackInfoKHR
             (bool32ToBool hasStdSPSOverrides) (bool32ToBool hasStdPPSOverrides)

instance Storable VideoEncodeH264SessionParametersFeedbackInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH264SessionParametersFeedbackInfoKHR where
  zero = VideoEncodeH264SessionParametersFeedbackInfoKHR
           zero
           zero


-- | VkVideoEncodeH264DpbSlotInfoKHR - Structure specifies H.264 encode DPB
-- picture information
--
-- = Description
--
-- This structure is specified in the @pNext@ chain of
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pSetupReferenceSlot@,
-- if not @NULL@, and the @pNext@ chain of the elements of
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pReferenceSlots@
-- to specify the codec-specific reference picture information for an
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264 H.264 encode operation>.
--
-- [Active Reference Picture Information]
--     When this structure is specified in the @pNext@ chain of the
--     elements of
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pReferenceSlots@,
--     one element is added to the list of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-active-reference-picture-info active reference pictures>
--     used by the video encode operation for each element of
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pReferenceSlots@
--     as follows:
--
--     -   The image subregion used is determined according to the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-picture-data-access H.264 Encode Picture Data Access>
--         section.
--
--     -   The reference picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--         index specified in the @slotIndex@ member of the corresponding
--         element of
--         'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pReferenceSlots@.
--
--     -   The reference picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-reference-info H.264 reference information>
--         provided in @pStdReferenceInfo@.
--
-- [Reconstructed Picture Information]
--     When this structure is specified in the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pSetupReferenceSlot@,
--     the information related to the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-reconstructed-picture-info reconstructed picture>
--     is defined as follows:
--
--     -   The image subregion used is determined according to the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-picture-data-access H.264 Encode Picture Data Access>
--         section.
--
--     -   If
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-ref-pic-setup reference picture setup>
--         is requested, then the reconstructed picture is used to
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states activate>
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--         with the index specified in
--         'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pSetupReferenceSlot->slotIndex@.
--
--     -   The reconstructed picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-reference-info H.264 reference information>
--         provided in @pStdReferenceInfo@.
--
-- [Std Reference Information]
--     The members of the
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264ReferenceInfo' structure
--     pointed to by @pStdReferenceInfo@ are interpreted as follows:
--
--     -   @flags.reserved@ is used only for padding purposes and is
--         otherwise ignored;
--
--     -   @flags.used_for_long_term_reference@ is used to indicate whether
--         the picture is marked as “used for long-term reference” as
--         defined in section 8.2.5.1 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--     -   @primary_pic_type@ as defined in section 7.4.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--     -   @long_term_pic_num@ and @long_term_frame_idx@ as defined in
--         section 7.4.3 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--     -   @temporal_id@ as defined in section G.7.4.1.1 of the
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeH264DpbSlotInfoKHR = VideoEncodeH264DpbSlotInfoKHR
  { -- | @pStdReferenceInfo@ is a pointer to a
    -- 'Vulkan.Video.H264Encode.StdVideoEncodeH264ReferenceInfo' structure
    -- specifying
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-reference-info H.264 reference information>.
    --
    -- #VUID-VkVideoEncodeH264DpbSlotInfoKHR-pStdReferenceInfo-parameter#
    -- @pStdReferenceInfo@ /must/ be a valid pointer to a valid
    -- 'Vulkan.Video.H264Encode.StdVideoEncodeH264ReferenceInfo' value
    stdReferenceInfo :: StdVideoEncodeH264ReferenceInfo }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH264DpbSlotInfoKHR)
#endif
deriving instance Show VideoEncodeH264DpbSlotInfoKHR

instance ToCStruct VideoEncodeH264DpbSlotInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH264DpbSlotInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_DPB_SLOT_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdReferenceInfo'' <- ContT $ withCStruct (stdReferenceInfo)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoEncodeH264ReferenceInfo))) pStdReferenceInfo''
    lift $ f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_DPB_SLOT_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdReferenceInfo'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoEncodeH264ReferenceInfo))) pStdReferenceInfo''
    lift $ f

instance FromCStruct VideoEncodeH264DpbSlotInfoKHR where
  peekCStruct p = do
    pStdReferenceInfo <- peekCStruct @StdVideoEncodeH264ReferenceInfo =<< peek ((p `plusPtr` 16 :: Ptr (Ptr StdVideoEncodeH264ReferenceInfo)))
    pure $ VideoEncodeH264DpbSlotInfoKHR
             pStdReferenceInfo

instance Zero VideoEncodeH264DpbSlotInfoKHR where
  zero = VideoEncodeH264DpbSlotInfoKHR
           zero


-- | VkVideoEncodeH264PictureInfoKHR - Structure specifies H.264 encode frame
-- parameters
--
-- = Description
--
-- This structure is specified in the @pNext@ chain of the
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'
-- structure passed to
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.cmdEncodeVideoKHR' to
-- specify the codec-specific picture information for an
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264 H.264 encode operation>.
--
-- [Encode Input Picture Information]
--     When this structure is specified in the @pNext@ chain of the
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'
--     structure passed to
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.cmdEncodeVideoKHR', the
--     information related to the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-input-picture-info encode input picture>
--     is defined as follows:
--
--     -   The image subregion used is determined according to the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-picture-data-access H.264 Encode Picture Data Access>
--         section.
--
--     -   The encode input picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-picture-info H.264 picture information>
--         provided in @pStdPictureInfo@.
--
-- [Std Picture Information]
--     The members of the
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264PictureInfo' structure
--     pointed to by @pStdPictureInfo@ are interpreted as follows:
--
--     -   @flags.reserved@ and @reserved1@ are used only for padding
--         purposes and are otherwise ignored;
--
--     -   @flags.IdrPicFlag@ as defined in section 7.4.1 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--     -   @flags.is_reference@ as defined in section 3.136 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--     -   @seq_parameter_set_id@ and @pic_parameter_set_id@ are used to
--         identify the active parameter sets, as described below;
--
--     -   @primary_pic_type@ as defined in section 7.4.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--     -   @PicOrderCnt@ as defined in section 8.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--     -   @temporal_id@ as defined in section G.7.4.1.1 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--     -   if @pRefLists@ is not @NULL@, then it is a pointer to a
--         'Vulkan.Video.H264Encode.StdVideoEncodeH264ReferenceListsInfo'
--         structure that is interpreted as follows:
--
--         -   @flags.reserved@ is used only for padding purposes and is
--             otherwise ignored;
--
--         -   @ref_pic_list_modification_flag_l0@ and
--             @ref_pic_list_modification_flag_l1@ as defined in section
--             7.4.3.1 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--         -   @num_ref_idx_l0_active_minus1@ and
--             @num_ref_idx_l1_active_minus1@ as defined in section 7.4.3
--             of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--         -   @RefPicList0@ and @RefPicList1@ as defined in section 8.2.4
--             of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>
--             where each element of these arrays either identifies an
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-active-reference-picture-info active reference picture>
--             using its
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--             index or contains the value
--             'Vulkan.Video.H264.STD_VIDEO_H264_NO_REFERENCE_PICTURE' to
--             indicate “no reference picture”;
--
--         -   if @refList0ModOpCount@ is not zero, then
--             @pRefList0ModOperations@ is a pointer to an array of
--             @refList0ModOpCount@ number of
--             'Vulkan.Video.H264Encode.StdVideoEncodeH264RefListModEntry'
--             structures specifying the modification parameters for the
--             reference list L0 as defined in section 7.4.3.1 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--         -   if @refList1ModOpCount@ is not zero, then
--             @pRefList1ModOperations@ is a pointer to an array of
--             @refList1ModOpCount@ number of
--             'Vulkan.Video.H264Encode.StdVideoEncodeH264RefListModEntry'
--             structures specifying the modification parameters for the
--             reference list L1 as defined in section 7.4.3.1 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--         -   if @refPicMarkingOpCount@ is not zero, then
--             @refPicMarkingOperations@ is a pointer to an array of
--             @refPicMarkingOpCount@ number of
--             'Vulkan.Video.H264Encode.StdVideoEncodeH264RefPicMarkingEntry'
--             structures specifying the reference picture marking
--             parameters as defined in section 7.4.3.3 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--     -   all other members are interpreted as defined in section 7.4.3 of
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>.
--
-- Reference picture setup is controlled by the value of
-- 'Vulkan.Video.H264Encode.StdVideoEncodeH264PictureInfo'::@flags.is_reference@.
-- If it is set and a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-reconstructed-picture-info reconstructed picture>
-- is specified, then the latter is used as the target of picture
-- reconstruction to
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states activate>
-- the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
-- specified in @pEncodeInfo->pSetupReferenceSlot->slotIndex@. If
-- 'Vulkan.Video.H264Encode.StdVideoEncodeH264PictureInfo'::@flags.is_reference@
-- is not set, but a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-reconstructed-picture-info reconstructed picture>
-- is specified, then the corresponding picture reference associated with
-- the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
-- is invalidated, as described in the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states DPB Slot States>
-- section.
--
-- [Active Parameter Sets]
--     The members of the
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264PictureInfo' structure
--     pointed to by @pStdPictureInfo@ are used to select the active
--     parameter sets to use from the bound video session parameters
--     object, as follows:
--
--     -   #encode-h264-active-sps# The /active SPS/ is the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-sps SPS>
--         identified by the key specified in
--         'Vulkan.Video.H264Encode.StdVideoEncodeH264PictureInfo'::@seq_parameter_set_id@.
--
--     -   #encode-h264-active-pps# The /active PPS/ is the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps PPS>
--         identified by the key specified by the pair constructed from
--         'Vulkan.Video.H264Encode.StdVideoEncodeH264PictureInfo'::@seq_parameter_set_id@
--         and
--         'Vulkan.Video.H264Encode.StdVideoEncodeH264PictureInfo'::@pic_parameter_set_id@.
--
-- H.264 encoding uses /explicit weighted sample prediction/ for a slice,
-- as defined in section 8.4.2.3 of the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>,
-- if any of the following conditions are true for the active
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps PPS>
-- and the @pStdSliceHeader@ member of the corresponding element of
-- @pNaluSliceEntries@:
--
-- -   @pStdSliceHeader->slice_type@ is
--     'Vulkan.Video.H264.STD_VIDEO_H264_SLICE_TYPE_P' and
--     @weighted_pred_flag@ is enabled in the active PPS.
--
-- -   @pStdSliceHeader->slice_type@ is
--     'Vulkan.Video.H264.STD_VIDEO_H264_SLICE_TYPE_B' and
--     @weighted_bipred_idc@ in the active PPS equals
--     'Vulkan.Video.H264.STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_EXPLICIT'.
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeH264PictureInfoKHR-naluSliceEntryCount-08301#
--     @naluSliceEntryCount@ /must/ be between @1@ and
--     'VideoEncodeH264CapabilitiesKHR'::@maxSliceCount@, inclusive, as
--     returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile
--
-- -   #VUID-VkVideoEncodeH264PictureInfoKHR-flags-08304# If
--     'VideoEncodeH264CapabilitiesKHR'::@flags@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile, does not include
--     'VIDEO_ENCODE_H264_CAPABILITY_GENERATE_PREFIX_NALU_BIT_KHR', then
--     @generatePrefixNalu@ /must/ be
--     'Vulkan.Core10.FundamentalTypes.FALSE'
--
-- -   #VUID-VkVideoEncodeH264PictureInfoKHR-flags-08314# If
--     'VideoEncodeH264CapabilitiesKHR'::@flags@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile, does not include
--     'VIDEO_ENCODE_H264_CAPABILITY_PREDICTION_WEIGHT_TABLE_GENERATED_BIT_KHR'
--     and the slice corresponding to any element of @pNaluSliceEntries@
--     uses
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-weighted-pred explicit weighted sample prediction>,
--     then
--     'VideoEncodeH264NaluSliceInfoKHR'::@pStdSliceHeader->pWeightTable@
--     /must/ not be @NULL@ for that element of @pNaluSliceEntries@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeH264PictureInfoKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_PICTURE_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeH264PictureInfoKHR-pNaluSliceEntries-parameter#
--     @pNaluSliceEntries@ /must/ be a valid pointer to an array of
--     @naluSliceEntryCount@ valid 'VideoEncodeH264NaluSliceInfoKHR'
--     structures
--
-- -   #VUID-VkVideoEncodeH264PictureInfoKHR-pStdPictureInfo-parameter#
--     @pStdPictureInfo@ /must/ be a valid pointer to a valid
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264PictureInfo' value
--
-- -   #VUID-VkVideoEncodeH264PictureInfoKHR-naluSliceEntryCount-arraylength#
--     @naluSliceEntryCount@ /must/ be greater than @0@
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeH264NaluSliceInfoKHR'
data VideoEncodeH264PictureInfoKHR = VideoEncodeH264PictureInfoKHR
  { -- | @pNaluSliceEntries@ is a pointer to an array of @naluSliceEntryCount@
    -- 'VideoEncodeH264NaluSliceInfoKHR' structures specifying the parameters
    -- of the individual H.264 slices to encode for the input picture.
    naluSliceEntries :: Vector VideoEncodeH264NaluSliceInfoKHR
  , -- | @pStdPictureInfo@ is a pointer to a
    -- 'Vulkan.Video.H264Encode.StdVideoEncodeH264PictureInfo' structure
    -- specifying
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-picture-info H.264 picture information>.
    stdPictureInfo :: StdVideoEncodeH264PictureInfo
  , -- | @generatePrefixNalu@ controls whether prefix NALUs are generated before
    -- slice NALUs into the target bitstream, as defined in sections 7.3.2.12
    -- and 7.4.2.12 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>.
    generatePrefixNalu :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH264PictureInfoKHR)
#endif
deriving instance Show VideoEncodeH264PictureInfoKHR

instance ToCStruct VideoEncodeH264PictureInfoKHR where
  withCStruct x f = allocaBytes 48 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH264PictureInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_PICTURE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word32)) ((fromIntegral (Data.Vector.length $ (naluSliceEntries)) :: Word32))
    pPNaluSliceEntries' <- ContT $ allocaBytes @VideoEncodeH264NaluSliceInfoKHR ((Data.Vector.length (naluSliceEntries)) * 32)
    Data.Vector.imapM_ (\i e -> ContT $ pokeCStruct (pPNaluSliceEntries' `plusPtr` (32 * (i)) :: Ptr VideoEncodeH264NaluSliceInfoKHR) (e) . ($ ())) (naluSliceEntries)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr VideoEncodeH264NaluSliceInfoKHR))) (pPNaluSliceEntries')
    pStdPictureInfo'' <- ContT $ withCStruct (stdPictureInfo)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr StdVideoEncodeH264PictureInfo))) pStdPictureInfo''
    lift $ poke ((p `plusPtr` 40 :: Ptr Bool32)) (boolToBool32 (generatePrefixNalu))
    lift $ f
  cStructSize = 48
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_PICTURE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdPictureInfo'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr StdVideoEncodeH264PictureInfo))) pStdPictureInfo''
    lift $ poke ((p `plusPtr` 40 :: Ptr Bool32)) (boolToBool32 (zero))
    lift $ f

instance FromCStruct VideoEncodeH264PictureInfoKHR where
  peekCStruct p = do
    naluSliceEntryCount <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    pNaluSliceEntries <- peek @(Ptr VideoEncodeH264NaluSliceInfoKHR) ((p `plusPtr` 24 :: Ptr (Ptr VideoEncodeH264NaluSliceInfoKHR)))
    pNaluSliceEntries' <- generateM (fromIntegral naluSliceEntryCount) (\i -> peekCStruct @VideoEncodeH264NaluSliceInfoKHR ((pNaluSliceEntries `advancePtrBytes` (32 * (i)) :: Ptr VideoEncodeH264NaluSliceInfoKHR)))
    pStdPictureInfo <- peekCStruct @StdVideoEncodeH264PictureInfo =<< peek ((p `plusPtr` 32 :: Ptr (Ptr StdVideoEncodeH264PictureInfo)))
    generatePrefixNalu <- peek @Bool32 ((p `plusPtr` 40 :: Ptr Bool32))
    pure $ VideoEncodeH264PictureInfoKHR
             pNaluSliceEntries'
             pStdPictureInfo
             (bool32ToBool generatePrefixNalu)

instance Zero VideoEncodeH264PictureInfoKHR where
  zero = VideoEncodeH264PictureInfoKHR
           mempty
           zero
           zero


-- | VkVideoEncodeH264ProfileInfoKHR - Structure specifying H.264
-- encode-specific video profile parameters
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeH264ProfileInfoKHR = VideoEncodeH264ProfileInfoKHR
  { -- | @stdProfileIdc@ is a 'Vulkan.Video.H264.StdVideoH264ProfileIdc' value
    -- specifying the H.264 codec profile IDC, where enum constant
    -- 'Vulkan.Video.H264.STD_VIDEO_H264_PROFILE_IDC_BASELINE' identifies the
    -- Constrained Baseline profile as defined in A.2.1.1 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>,
    -- and all other values correspond to profiles defined in section A.2 of
    -- the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>.
    stdProfileIdc :: StdVideoH264ProfileIdc }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH264ProfileInfoKHR)
#endif
deriving instance Show VideoEncodeH264ProfileInfoKHR

instance Extends QueryPoolCreateInfo VideoEncodeH264ProfileInfoKHR

instance ToCStruct VideoEncodeH264ProfileInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH264ProfileInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_PROFILE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoH264ProfileIdc)) (stdProfileIdc)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_PROFILE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoH264ProfileIdc)) (zero)
    f

instance FromCStruct VideoEncodeH264ProfileInfoKHR where
  peekCStruct p = do
    stdProfileIdc <- peek @StdVideoH264ProfileIdc ((p `plusPtr` 16 :: Ptr StdVideoH264ProfileIdc))
    pure $ VideoEncodeH264ProfileInfoKHR
             stdProfileIdc

instance Storable VideoEncodeH264ProfileInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH264ProfileInfoKHR where
  zero = VideoEncodeH264ProfileInfoKHR
           zero


-- | VkVideoEncodeH264NaluSliceInfoKHR - Structure specifies H.264 encode
-- slice NALU parameters
--
-- = Description
--
-- [Std Slice Header Parameters]
--     The members of the
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264SliceHeader' structure
--     pointed to by @pStdSliceHeader@ are interpreted as follows:
--
--     -   @flags.reserved@ and @reserved1@ are used only for padding
--         purposes and are otherwise ignored;
--
--     -   if @pWeightTable@ is not @NULL@, then it is a pointer to a
--         'Vulkan.Video.H264Encode.StdVideoEncodeH264WeightTable' that is
--         interpreted as follows:
--
--         -   @flags.reserved@ is used only for padding purposes and is
--             otherwise ignored;
--
--         -   all other members of
--             'Vulkan.Video.H264Encode.StdVideoEncodeH264WeightTable' are
--             interpreted as defined in section 7.4.3.2 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>;
--
--     -   all other members are interpreted as defined in section 7.4.3 of
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>.
--
-- == Valid Usage (Implicit)
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeH264PictureInfoKHR'
data VideoEncodeH264NaluSliceInfoKHR = VideoEncodeH264NaluSliceInfoKHR
  { -- | @constantQp@ is the QP to use for the slice if the current
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
    -- configured for the video session is
    -- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR'.
    constantQp :: Int32
  , -- | @pStdSliceHeader@ is a pointer to a
    -- 'Vulkan.Video.H264Encode.StdVideoEncodeH264SliceHeader' structure
    -- specifying
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-slice-header-params H.264 slice header parameters>
    -- for the slice.
    --
    -- #VUID-VkVideoEncodeH264NaluSliceInfoKHR-pStdSliceHeader-parameter#
    -- @pStdSliceHeader@ /must/ be a valid pointer to a valid
    -- 'Vulkan.Video.H264Encode.StdVideoEncodeH264SliceHeader' value
    stdSliceHeader :: StdVideoEncodeH264SliceHeader
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH264NaluSliceInfoKHR)
#endif
deriving instance Show VideoEncodeH264NaluSliceInfoKHR

instance ToCStruct VideoEncodeH264NaluSliceInfoKHR where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH264NaluSliceInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_NALU_SLICE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr Int32)) (constantQp)
    pStdSliceHeader'' <- ContT $ withCStruct (stdSliceHeader)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoEncodeH264SliceHeader))) pStdSliceHeader''
    lift $ f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_NALU_SLICE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr Int32)) (zero)
    pStdSliceHeader'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoEncodeH264SliceHeader))) pStdSliceHeader''
    lift $ f

instance FromCStruct VideoEncodeH264NaluSliceInfoKHR where
  peekCStruct p = do
    constantQp <- peek @Int32 ((p `plusPtr` 16 :: Ptr Int32))
    pStdSliceHeader <- peekCStruct @StdVideoEncodeH264SliceHeader =<< peek ((p `plusPtr` 24 :: Ptr (Ptr StdVideoEncodeH264SliceHeader)))
    pure $ VideoEncodeH264NaluSliceInfoKHR
             constantQp pStdSliceHeader

instance Zero VideoEncodeH264NaluSliceInfoKHR where
  zero = VideoEncodeH264NaluSliceInfoKHR
           zero
           zero


-- | VkVideoEncodeH264RateControlInfoKHR - Structure describing H.264 stream
-- rate control parameters
--
-- = Description
--
-- When an instance of this structure is included in the @pNext@ chain of
-- the 'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR'
-- structure passed to the
-- 'Vulkan.Extensions.VK_KHR_video_queue.cmdControlVideoCodingKHR' command,
-- and
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR'::@flags@
-- includes
-- 'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_BIT_KHR',
-- the parameters in this structure are used as guidance for the
-- implementation’s rate control algorithm (see
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-coding-control Video Coding Control>).
--
-- If @flags@ includes
-- 'VIDEO_ENCODE_H264_RATE_CONTROL_ATTEMPT_HRD_COMPLIANCE_BIT_KHR', then
-- the rate control state is reset to an initial state to meet HRD
-- compliance requirements. Otherwise the new rate control state /may/ be
-- applied without a reset depending on the implementation and the
-- specified rate control parameters.
--
-- It would be possible to infer the picture type to be used when encoding
-- a frame, on the basis of the values provided for
-- @consecutiveBFrameCount@, @idrPeriod@, and @gopFrameCount@, but this
-- inferred picture type will not be used by implementations to override
-- the picture type provided to the video encode operation.
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeH264RateControlInfoKHR-flags-08280# If
--     'VideoEncodeH264CapabilitiesKHR'::@flags@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile, does not include
--     'VIDEO_ENCODE_H264_CAPABILITY_HRD_COMPLIANCE_BIT_KHR', then @flags@
--     /must/ not contain
--     'VIDEO_ENCODE_H264_RATE_CONTROL_ATTEMPT_HRD_COMPLIANCE_BIT_KHR'
--
-- -   #VUID-VkVideoEncodeH264RateControlInfoKHR-flags-08281# If @flags@
--     contains
--     'VIDEO_ENCODE_H264_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR' or
--     'VIDEO_ENCODE_H264_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR',
--     then it /must/ also contain
--     'VIDEO_ENCODE_H264_RATE_CONTROL_REGULAR_GOP_BIT_KHR'
--
-- -   #VUID-VkVideoEncodeH264RateControlInfoKHR-flags-08282# If @flags@
--     contains
--     'VIDEO_ENCODE_H264_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR',
--     then it /must/ not also contain
--     'VIDEO_ENCODE_H264_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR'
--
-- -   #VUID-VkVideoEncodeH264RateControlInfoKHR-flags-08283# If @flags@
--     contains 'VIDEO_ENCODE_H264_RATE_CONTROL_REGULAR_GOP_BIT_KHR', then
--     @gopFrameCount@ /must/ be greater than @0@
--
-- -   #VUID-VkVideoEncodeH264RateControlInfoKHR-idrPeriod-08284# If
--     @idrPeriod@ is not @0@, then it /must/ be greater than or equal to
--     @gopFrameCount@
--
-- -   #VUID-VkVideoEncodeH264RateControlInfoKHR-consecutiveBFrameCount-08285#
--     If @consecutiveBFrameCount@ is not @0@, then it /must/ be less than
--     @gopFrameCount@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeH264RateControlInfoKHR-sType-sType# @sType@
--     /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_RATE_CONTROL_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeH264RateControlInfoKHR-flags-parameter# If
--     @flags@ is not @0@, @flags@ /must/ be a valid combination of
--     'VideoEncodeH264RateControlFlagBitsKHR' values
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structures>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeH264RateControlFlagsKHR'
data VideoEncodeH264RateControlInfoKHR = VideoEncodeH264RateControlInfoKHR
  { -- | @flags@ is a bitmask of 'VideoEncodeH264RateControlFlagBitsKHR'
    -- specifying H.264 rate control flags.
    flags :: VideoEncodeH264RateControlFlagsKHR
  , -- | @gopFrameCount@ is the number of frames within a
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-gop group of pictures (GOP)>
    -- intended to be used by the application. If it is 0, the rate control
    -- algorithm /may/ assume an implementation-dependent GOP length. If it is
    -- @UINT32_MAX@, the GOP length is treated as infinite.
    gopFrameCount :: Word32
  , -- | @idrPeriod@ is the interval, in terms of number of frames, between two
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-idr-pic IDR frames>
    -- (see
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-idr-period IDR period>).
    -- If it is 0, the rate control algorithm /may/ assume an
    -- implementation-dependent IDR period. If it is @UINT32_MAX@, the IDR
    -- period is treated as infinite.
    idrPeriod :: Word32
  , -- | @consecutiveBFrameCount@ is the number of consecutive B frames between I
    -- and\/or P frames within the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-gop GOP>.
    consecutiveBFrameCount :: Word32
  , -- | @temporalLayerCount@ specifies the number of H.264 temporal layers that
    -- the application intends to use.
    temporalLayerCount :: Word32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH264RateControlInfoKHR)
#endif
deriving instance Show VideoEncodeH264RateControlInfoKHR

instance ToCStruct VideoEncodeH264RateControlInfoKHR where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH264RateControlInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_RATE_CONTROL_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeH264RateControlFlagsKHR)) (flags)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (gopFrameCount)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (idrPeriod)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (consecutiveBFrameCount)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (temporalLayerCount)
    f
  cStructSize = 40
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_RATE_CONTROL_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeH264RateControlInfoKHR where
  peekCStruct p = do
    flags <- peek @VideoEncodeH264RateControlFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeH264RateControlFlagsKHR))
    gopFrameCount <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    idrPeriod <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    consecutiveBFrameCount <- peek @Word32 ((p `plusPtr` 28 :: Ptr Word32))
    temporalLayerCount <- peek @Word32 ((p `plusPtr` 32 :: Ptr Word32))
    pure $ VideoEncodeH264RateControlInfoKHR
             flags
             gopFrameCount
             idrPeriod
             consecutiveBFrameCount
             temporalLayerCount

instance Storable VideoEncodeH264RateControlInfoKHR where
  sizeOf ~_ = 40
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH264RateControlInfoKHR where
  zero = VideoEncodeH264RateControlInfoKHR
           zero
           zero
           zero
           zero
           zero


-- | VkVideoEncodeH264QpKHR - Structure describing H.264 QP values per
-- picture type
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'VideoEncodeH264QualityLevelPropertiesKHR',
-- 'VideoEncodeH264RateControlLayerInfoKHR'
data VideoEncodeH264QpKHR = VideoEncodeH264QpKHR
  { -- | @qpI@ is the QP to be used for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-i-pic I pictures>.
    qpI :: Int32
  , -- | @qpP@ is the QP to be used for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-p-pic P pictures>.
    qpP :: Int32
  , -- | @qpB@ is the QP to be used for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-b-pic B pictures>.
    qpB :: Int32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH264QpKHR)
#endif
deriving instance Show VideoEncodeH264QpKHR

instance ToCStruct VideoEncodeH264QpKHR where
  withCStruct x f = allocaBytes 12 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH264QpKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Int32)) (qpI)
    poke ((p `plusPtr` 4 :: Ptr Int32)) (qpP)
    poke ((p `plusPtr` 8 :: Ptr Int32)) (qpB)
    f
  cStructSize = 12
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr Int32)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Int32)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Int32)) (zero)
    f

instance FromCStruct VideoEncodeH264QpKHR where
  peekCStruct p = do
    qpI <- peek @Int32 ((p `plusPtr` 0 :: Ptr Int32))
    qpP <- peek @Int32 ((p `plusPtr` 4 :: Ptr Int32))
    qpB <- peek @Int32 ((p `plusPtr` 8 :: Ptr Int32))
    pure $ VideoEncodeH264QpKHR
             qpI qpP qpB

instance Storable VideoEncodeH264QpKHR where
  sizeOf ~_ = 12
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH264QpKHR where
  zero = VideoEncodeH264QpKHR
           zero
           zero
           zero


-- | VkVideoEncodeH264FrameSizeKHR - Structure describing frame size values
-- per H.264 picture type
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'VideoEncodeH264RateControlLayerInfoKHR'
data VideoEncodeH264FrameSizeKHR = VideoEncodeH264FrameSizeKHR
  { -- | @frameISize@ is the size in bytes to be used for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-i-pic I pictures>.
    frameISize :: Word32
  , -- | @framePSize@ is the size in bytes to be used for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-p-pic P pictures>.
    framePSize :: Word32
  , -- | @frameBSize@ is the size in bytes to be used for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-b-pic B pictures>.
    frameBSize :: Word32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH264FrameSizeKHR)
#endif
deriving instance Show VideoEncodeH264FrameSizeKHR

instance ToCStruct VideoEncodeH264FrameSizeKHR where
  withCStruct x f = allocaBytes 12 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH264FrameSizeKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (frameISize)
    poke ((p `plusPtr` 4 :: Ptr Word32)) (framePSize)
    poke ((p `plusPtr` 8 :: Ptr Word32)) (frameBSize)
    f
  cStructSize = 12
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeH264FrameSizeKHR where
  peekCStruct p = do
    frameISize <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    framePSize <- peek @Word32 ((p `plusPtr` 4 :: Ptr Word32))
    frameBSize <- peek @Word32 ((p `plusPtr` 8 :: Ptr Word32))
    pure $ VideoEncodeH264FrameSizeKHR
             frameISize framePSize frameBSize

instance Storable VideoEncodeH264FrameSizeKHR where
  sizeOf ~_ = 12
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH264FrameSizeKHR where
  zero = VideoEncodeH264FrameSizeKHR
           zero
           zero
           zero


-- | VkVideoEncodeH264GopRemainingFrameInfoKHR - Structure specifying H.264
-- encode rate control GOP remaining frame counts
--
-- = Description
--
-- Setting @useGopRemainingFrames@ to 'Vulkan.Core10.FundamentalTypes.TRUE'
-- and including this structure in the @pNext@ chain of
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR' is only
-- mandatory if the
-- 'VideoEncodeH264CapabilitiesKHR'::@requiresGopRemainingFrames@ reported
-- for the used
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profiles video profile>
-- is 'Vulkan.Core10.FundamentalTypes.TRUE'. However, implementations /may/
-- use these remaining frame counts, when specified, even when it is not
-- required. In particular, when the application does not use a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-regular-gop regular GOP structure>,
-- these values /may/ provide additional guidance for the implementation’s
-- rate control algorithm.
--
-- The 'VideoEncodeH264CapabilitiesKHR'::@prefersGopRemainingFrames@
-- capability is also used to indicate that the implementation’s rate
-- control algorithm /may/ operate more accurately if the application
-- specifies the remaining frame counts using this structure.
--
-- As with other rate control guidance values, if the effective order and
-- number of frames encoded by the application are not in line with the
-- remaining frame counts specified in this structure at any given point,
-- then the behavior of the implementation’s rate control algorithm /may/
-- deviate from the one expected by the application.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeH264GopRemainingFrameInfoKHR = VideoEncodeH264GopRemainingFrameInfoKHR
  { -- | @useGopRemainingFrames@ indicates whether the implementation’s rate
    -- control algorithm /should/ use the values specified in @gopRemainingI@,
    -- @gopRemainingP@, and @gopRemainingB@. If @useGopRemainingFrames@ is
    -- 'Vulkan.Core10.FundamentalTypes.FALSE', then the values of
    -- @gopRemainingI@, @gopRemainingP@, and @gopRemainingB@ are ignored.
    useGopRemainingFrames :: Bool
  , -- | @gopRemainingI@ specifies the number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-i-pic I frames>
    -- the implementation’s rate control algorithm /should/ assume to be
    -- remaining in the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-gop GOP>
    -- prior to executing the video encode operation.
    gopRemainingI :: Word32
  , -- | @gopRemainingP@ specifies the number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-p-pic P frames>
    -- the implementation’s rate control algorithm /should/ assume to be
    -- remaining in the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-gop GOP>
    -- prior to executing the video encode operation.
    gopRemainingP :: Word32
  , -- | @gopRemainingB@ specifies the number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-b-pic B frames>
    -- the implementation’s rate control algorithm /should/ assume to be
    -- remaining in the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-gop GOP>
    -- prior to executing the video encode operation.
    gopRemainingB :: Word32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH264GopRemainingFrameInfoKHR)
#endif
deriving instance Show VideoEncodeH264GopRemainingFrameInfoKHR

instance ToCStruct VideoEncodeH264GopRemainingFrameInfoKHR where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH264GopRemainingFrameInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_GOP_REMAINING_FRAME_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (useGopRemainingFrames))
    poke ((p `plusPtr` 20 :: Ptr Word32)) (gopRemainingI)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (gopRemainingP)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (gopRemainingB)
    f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_GOP_REMAINING_FRAME_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeH264GopRemainingFrameInfoKHR where
  peekCStruct p = do
    useGopRemainingFrames <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    gopRemainingI <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    gopRemainingP <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    gopRemainingB <- peek @Word32 ((p `plusPtr` 28 :: Ptr Word32))
    pure $ VideoEncodeH264GopRemainingFrameInfoKHR
             (bool32ToBool useGopRemainingFrames)
             gopRemainingI
             gopRemainingP
             gopRemainingB

instance Storable VideoEncodeH264GopRemainingFrameInfoKHR where
  sizeOf ~_ = 32
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH264GopRemainingFrameInfoKHR where
  zero = VideoEncodeH264GopRemainingFrameInfoKHR
           zero
           zero
           zero
           zero


-- | VkVideoEncodeH264RateControlLayerInfoKHR - Structure describing H.264
-- per-layer rate control parameters
--
-- = Description
--
-- When used, the values in @minQp@ and @maxQp@ guarantee that the
-- effective QP values used by the implementation will respect those lower
-- and upper bounds, respectively. However, limiting the range of QP values
-- that the implementation is able to use will also limit the capabilities
-- of the implementation’s rate control algorithm to comply to other
-- constraints. In particular, the implementation /may/ not be able to
-- comply to the following:
--
-- -   The average and\/or peak
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-bitrate bitrate>
--     values to be used for the encoded bitstream specified in the
--     @averageBitrate@ and @maxBitrate@ members of the
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlLayerInfoKHR'
--     structure.
--
-- -   The upper bounds on the encoded frame size, for each picture type,
--     specified in the @maxFrameSize@ member of
--     'VideoEncodeH264RateControlLayerInfoKHR'.
--
-- In general, applications need to configure rate control parameters
-- appropriately in order to be able to get the desired rate control
-- behavior, as described in the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control Video Encode Rate Control>
-- section.
--
-- When an instance of this structure is included in the @pNext@ chain of a
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlLayerInfoKHR'
-- structure specified in one of the elements of the @pLayers@ array member
-- of the
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlInfoKHR'
-- structure passed to the
-- 'Vulkan.Extensions.VK_KHR_video_queue.cmdControlVideoCodingKHR' command,
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR'::@flags@
-- includes
-- 'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_BIT_KHR',
-- and the bound video session was created with the video codec operation
-- 'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
-- it specifies the H.264-specific rate control parameters of the rate
-- control layer corresponding to that element of @pLayers@.
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeH264RateControlLayerInfoKHR-useMinQp-08286# If
--     @useMinQp@ is 'Vulkan.Core10.FundamentalTypes.TRUE', then the @qpI@,
--     @qpP@, and @qpB@ members of @minQp@ /must/ all be between
--     'VideoEncodeH264CapabilitiesKHR'::@minQp@ and
--     'VideoEncodeH264CapabilitiesKHR'::@maxQp@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile
--
-- -   #VUID-VkVideoEncodeH264RateControlLayerInfoKHR-useMaxQp-08287# If
--     @useMaxQp@ is 'Vulkan.Core10.FundamentalTypes.TRUE', then the @qpI@,
--     @qpP@, and @qpB@ members of @maxQp@ /must/ all be between
--     'VideoEncodeH264CapabilitiesKHR'::@minQp@ and
--     'VideoEncodeH264CapabilitiesKHR'::@maxQp@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile
--
-- -   #VUID-VkVideoEncodeH264RateControlLayerInfoKHR-useMinQp-08288# If
--     @useMinQp@ is 'Vulkan.Core10.FundamentalTypes.TRUE' and
--     'VideoEncodeH264CapabilitiesKHR'::@flags@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile, does not include
--     'VIDEO_ENCODE_H264_CAPABILITY_PER_PICTURE_TYPE_MIN_MAX_QP_BIT_KHR',
--     then the @qpI@, @qpP@, and @qpB@ members of @minQp@ /must/ all
--     specify the same value
--
-- -   #VUID-VkVideoEncodeH264RateControlLayerInfoKHR-useMaxQp-08289# If
--     @useMaxQp@ is 'Vulkan.Core10.FundamentalTypes.TRUE' and
--     'VideoEncodeH264CapabilitiesKHR'::@flags@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile, does not include
--     'VIDEO_ENCODE_H264_CAPABILITY_PER_PICTURE_TYPE_MIN_MAX_QP_BIT_KHR',
--     then the @qpI@, @qpP@, and @qpB@ members of @maxQp@ /must/ all
--     specify the same value
--
-- -   #VUID-VkVideoEncodeH264RateControlLayerInfoKHR-useMinQp-08374# If
--     @useMinQp@ and @useMaxQp@ are both
--     'Vulkan.Core10.FundamentalTypes.TRUE', then the @qpI@, @qpP@, and
--     @qpB@ members of @minQp@ /must/ all be less than or equal to the
--     respective members of @maxQp@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeH264RateControlLayerInfoKHR-sType-sType# @sType@
--     /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_RATE_CONTROL_LAYER_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeH264RateControlLayerInfoKHR-minQp-parameter#
--     @minQp@ /must/ be a valid 'VideoEncodeH264QpKHR' structure
--
-- -   #VUID-VkVideoEncodeH264RateControlLayerInfoKHR-maxQp-parameter#
--     @maxQp@ /must/ be a valid 'VideoEncodeH264QpKHR' structure
--
-- -   #VUID-VkVideoEncodeH264RateControlLayerInfoKHR-maxFrameSize-parameter#
--     @maxFrameSize@ /must/ be a valid 'VideoEncodeH264FrameSizeKHR'
--     structure
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlLayerInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeH264FrameSizeKHR', 'VideoEncodeH264QpKHR'
data VideoEncodeH264RateControlLayerInfoKHR = VideoEncodeH264RateControlLayerInfoKHR
  { -- | @useMinQp@ indicates whether the QP values determined by rate control
    -- will be clamped to the lower bounds on the QP values specified in
    -- @minQp@.
    useMinQp :: Bool
  , -- | @minQp@ specifies the lower bounds on the QP values, for each picture
    -- type, that the implementation’s rate control algorithm will use when
    -- @useMinQp@ is 'Vulkan.Core10.FundamentalTypes.TRUE'.
    minQp :: VideoEncodeH264QpKHR
  , -- | @useMaxQp@ indicates whether the QP values determined by rate control
    -- will be clamped to the upper bounds on the QP values specified in
    -- @maxQp@.
    useMaxQp :: Bool
  , -- | @maxQp@ specifies the upper bounds on the QP values, for each picture
    -- type, that the implementation’s rate control algorithm will use when
    -- @useMaxQp@ is 'Vulkan.Core10.FundamentalTypes.TRUE'.
    maxQp :: VideoEncodeH264QpKHR
  , -- | @useMaxFrameSize@ indicates whether the implementation’s rate control
    -- algorithm /should/ use the values specified in @maxFrameSize@ as the
    -- upper bounds on the encoded frame size for each picture type.
    useMaxFrameSize :: Bool
  , -- | @maxFrameSize@ specifies the upper bounds on the encoded frame size, for
    -- each picture type, when @useMaxFrameSize@ is
    -- 'Vulkan.Core10.FundamentalTypes.TRUE'.
    maxFrameSize :: VideoEncodeH264FrameSizeKHR
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH264RateControlLayerInfoKHR)
#endif
deriving instance Show VideoEncodeH264RateControlLayerInfoKHR

instance ToCStruct VideoEncodeH264RateControlLayerInfoKHR where
  withCStruct x f = allocaBytes 64 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH264RateControlLayerInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_RATE_CONTROL_LAYER_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (useMinQp))
    poke ((p `plusPtr` 20 :: Ptr VideoEncodeH264QpKHR)) (minQp)
    poke ((p `plusPtr` 32 :: Ptr Bool32)) (boolToBool32 (useMaxQp))
    poke ((p `plusPtr` 36 :: Ptr VideoEncodeH264QpKHR)) (maxQp)
    poke ((p `plusPtr` 48 :: Ptr Bool32)) (boolToBool32 (useMaxFrameSize))
    poke ((p `plusPtr` 52 :: Ptr VideoEncodeH264FrameSizeKHR)) (maxFrameSize)
    f
  cStructSize = 64
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_RATE_CONTROL_LAYER_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 20 :: Ptr VideoEncodeH264QpKHR)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 36 :: Ptr VideoEncodeH264QpKHR)) (zero)
    poke ((p `plusPtr` 48 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 52 :: Ptr VideoEncodeH264FrameSizeKHR)) (zero)
    f

instance FromCStruct VideoEncodeH264RateControlLayerInfoKHR where
  peekCStruct p = do
    useMinQp <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    minQp <- peekCStruct @VideoEncodeH264QpKHR ((p `plusPtr` 20 :: Ptr VideoEncodeH264QpKHR))
    useMaxQp <- peek @Bool32 ((p `plusPtr` 32 :: Ptr Bool32))
    maxQp <- peekCStruct @VideoEncodeH264QpKHR ((p `plusPtr` 36 :: Ptr VideoEncodeH264QpKHR))
    useMaxFrameSize <- peek @Bool32 ((p `plusPtr` 48 :: Ptr Bool32))
    maxFrameSize <- peekCStruct @VideoEncodeH264FrameSizeKHR ((p `plusPtr` 52 :: Ptr VideoEncodeH264FrameSizeKHR))
    pure $ VideoEncodeH264RateControlLayerInfoKHR
             (bool32ToBool useMinQp)
             minQp
             (bool32ToBool useMaxQp)
             maxQp
             (bool32ToBool useMaxFrameSize)
             maxFrameSize

instance Storable VideoEncodeH264RateControlLayerInfoKHR where
  sizeOf ~_ = 64
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH264RateControlLayerInfoKHR where
  zero = VideoEncodeH264RateControlLayerInfoKHR
           zero
           zero
           zero
           zero
           zero
           zero


type VideoEncodeH264CapabilityFlagsKHR = VideoEncodeH264CapabilityFlagBitsKHR

-- | VkVideoEncodeH264CapabilityFlagBitsKHR - H.264 encode capability flags
--
-- = Description
--
-- -   'VIDEO_ENCODE_H264_CAPABILITY_HRD_COMPLIANCE_BIT_KHR' specifies
--     whether the implementation /may/ be able to generate HRD compliant
--     bitstreams if any of the @nal_hrd_parameters_present_flag@ or
--     @vcl_hrd_parameters_present_flag@ members of
--     'Vulkan.Video.H264.StdVideoH264SpsVuiFlags' are set to @1@ in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-active-sps active SPS>.
--
-- -   'VIDEO_ENCODE_H264_CAPABILITY_PREDICTION_WEIGHT_TABLE_GENERATED_BIT_KHR'
--     specifies that if
--     'Vulkan.Video.H264.StdVideoH264PpsFlags'::@weighted_pred_flag@ is
--     set to @1@ or
--     'Vulkan.Video.H264.StdVideoH264PictureParameterSet'::@weighted_bipred_idc@
--     is set to
--     'Vulkan.Video.H264.STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_EXPLICIT' in
--     the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-active-pps active PPS>
--     when encoding a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-p-pic P picture>
--     or
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-b-pic B picture>,
--     respectively, then the implementation is able to internally decide
--     syntax for @pred_weight_table@, as defined in section 7.4.3.2 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>,
--     and the application is not /required/ to provide a weight table in
--     the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-slice-header-params H.264 slice header parameters>.
--
-- -   'VIDEO_ENCODE_H264_CAPABILITY_ROW_UNALIGNED_SLICE_BIT_KHR' specifies
--     that each slice in a frame with multiple slices may begin or finish
--     at any offset in a macroblock row. If not supported, all slices in
--     the frame /must/ begin at the start of a macroblock row (and hence
--     each slice /must/ finish at the end of a macroblock row). When a
--     picture is encoded with
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh intra refresh>,
--     encoding non-rectangular slices also requires: support for the
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshCapabilitiesKHR'::@nonRectangularIntraRefreshRegions@
--     capability.
--
-- -   'VIDEO_ENCODE_H264_CAPABILITY_DIFFERENT_SLICE_TYPE_BIT_KHR'
--     specifies that when a frame is encoded with multiple slices, the
--     implementation allows encoding each slice with a different
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264SliceHeader'::@slice_type@
--     specified in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-slice-header-params H.264 slice header parameters>.
--     If not supported, all slices of the frame /must/ be encoded with the
--     same @slice_type@ which corresponds to the picture type of the
--     frame. There is one exception to this rule: if the picture is
--     encoded with the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-modes intra refresh mode>
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VIDEO_ENCODE_INTRA_REFRESH_MODE_PER_PICTURE_PARTITION_BIT_KHR',
--     then the currently refreshed slice /must/ specify the @slice_type@
--     'Vulkan.Video.H264.STD_VIDEO_H264_SLICE_TYPE_I' and /can/ differ
--     from the @slice_type@ of the other slices regardless of whether
--     'VIDEO_ENCODE_H264_CAPABILITY_DIFFERENT_SLICE_TYPE_BIT_KHR' is
--     supported.
--
-- -   'VIDEO_ENCODE_H264_CAPABILITY_B_FRAME_IN_L0_LIST_BIT_KHR' specifies
--     support for using a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-b-pic B frame>
--     as L0 reference, as specified in
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264ReferenceListsInfo'::@RefPicList0@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-picture-info H.264 picture information>.
--
-- -   'VIDEO_ENCODE_H264_CAPABILITY_B_FRAME_IN_L1_LIST_BIT_KHR' specifies
--     support for using a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-b-pic B frame>
--     as L1 reference, as specified in
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264ReferenceListsInfo'::@RefPicList1@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-picture-info H.264 picture information>.
--
-- -   'VIDEO_ENCODE_H264_CAPABILITY_PER_PICTURE_TYPE_MIN_MAX_QP_BIT_KHR'
--     specifies support for specifying different QP values in the members
--     of 'VideoEncodeH264QpKHR'.
--
-- -   'VIDEO_ENCODE_H264_CAPABILITY_PER_SLICE_CONSTANT_QP_BIT_KHR'
--     specifies support for specifying different constant QP values for
--     each slice.
--
-- -   'VIDEO_ENCODE_H264_CAPABILITY_GENERATE_PREFIX_NALU_BIT_KHR'
--     specifies support for generating prefix NAL units by setting
--     'VideoEncodeH264PictureInfoKHR'::@generatePrefixNalu@ to
--     'Vulkan.Core10.FundamentalTypes.TRUE'.
--
-- -   #encode-h264-mb-qp-delta-wraparound#
--     'VIDEO_ENCODE_H264_CAPABILITY_MB_QP_DIFF_WRAPAROUND_BIT_KHR'
--     specifies support for wraparound during the calculation of the QP
--     values of subsequently encoded macroblocks, as defined in equation
--     7-37 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>.
--     If not supported, equation 7-37 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>
--     is effectively reduced to the following:
--
--     QPY = QPY,PREV + @mb_qp_delta@
--
--     The effect of this is that the maximum QP difference across
--     subsequent macroblocks is limited to the [-(26 + QpBdOffsetY \/ 2),
--     25 + QpBdOffsetY \/ 2] range.
--
-- -   'VIDEO_ENCODE_H264_CAPABILITY_B_PICTURE_INTRA_REFRESH_BIT_KHR'
--     specifies support for encoding
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-b-pic B pictures>
--     with
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh intra refresh>
--     enabled.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'VideoEncodeH264CapabilityFlagsKHR'
newtype VideoEncodeH264CapabilityFlagBitsKHR = VideoEncodeH264CapabilityFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeH264CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H264_CAPABILITY_HRD_COMPLIANCE_BIT_KHR"
pattern VIDEO_ENCODE_H264_CAPABILITY_HRD_COMPLIANCE_BIT_KHR = VideoEncodeH264CapabilityFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeH264CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H264_CAPABILITY_PREDICTION_WEIGHT_TABLE_GENERATED_BIT_KHR"
pattern VIDEO_ENCODE_H264_CAPABILITY_PREDICTION_WEIGHT_TABLE_GENERATED_BIT_KHR = VideoEncodeH264CapabilityFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeH264CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H264_CAPABILITY_ROW_UNALIGNED_SLICE_BIT_KHR"
pattern VIDEO_ENCODE_H264_CAPABILITY_ROW_UNALIGNED_SLICE_BIT_KHR = VideoEncodeH264CapabilityFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoEncodeH264CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H264_CAPABILITY_DIFFERENT_SLICE_TYPE_BIT_KHR"
pattern VIDEO_ENCODE_H264_CAPABILITY_DIFFERENT_SLICE_TYPE_BIT_KHR = VideoEncodeH264CapabilityFlagBitsKHR 0x00000008

-- No documentation found for Nested "VkVideoEncodeH264CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H264_CAPABILITY_B_FRAME_IN_L0_LIST_BIT_KHR"
pattern VIDEO_ENCODE_H264_CAPABILITY_B_FRAME_IN_L0_LIST_BIT_KHR = VideoEncodeH264CapabilityFlagBitsKHR 0x00000010

-- No documentation found for Nested "VkVideoEncodeH264CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H264_CAPABILITY_B_FRAME_IN_L1_LIST_BIT_KHR"
pattern VIDEO_ENCODE_H264_CAPABILITY_B_FRAME_IN_L1_LIST_BIT_KHR = VideoEncodeH264CapabilityFlagBitsKHR 0x00000020

-- No documentation found for Nested "VkVideoEncodeH264CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H264_CAPABILITY_PER_PICTURE_TYPE_MIN_MAX_QP_BIT_KHR"
pattern VIDEO_ENCODE_H264_CAPABILITY_PER_PICTURE_TYPE_MIN_MAX_QP_BIT_KHR = VideoEncodeH264CapabilityFlagBitsKHR 0x00000040

-- No documentation found for Nested "VkVideoEncodeH264CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H264_CAPABILITY_PER_SLICE_CONSTANT_QP_BIT_KHR"
pattern VIDEO_ENCODE_H264_CAPABILITY_PER_SLICE_CONSTANT_QP_BIT_KHR = VideoEncodeH264CapabilityFlagBitsKHR 0x00000080

-- No documentation found for Nested "VkVideoEncodeH264CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H264_CAPABILITY_GENERATE_PREFIX_NALU_BIT_KHR"
pattern VIDEO_ENCODE_H264_CAPABILITY_GENERATE_PREFIX_NALU_BIT_KHR = VideoEncodeH264CapabilityFlagBitsKHR 0x00000100

-- No documentation found for Nested "VkVideoEncodeH264CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H264_CAPABILITY_MB_QP_DIFF_WRAPAROUND_BIT_KHR"
pattern VIDEO_ENCODE_H264_CAPABILITY_MB_QP_DIFF_WRAPAROUND_BIT_KHR = VideoEncodeH264CapabilityFlagBitsKHR 0x00000200

-- No documentation found for Nested "VkVideoEncodeH264CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H264_CAPABILITY_B_PICTURE_INTRA_REFRESH_BIT_KHR"
pattern VIDEO_ENCODE_H264_CAPABILITY_B_PICTURE_INTRA_REFRESH_BIT_KHR = VideoEncodeH264CapabilityFlagBitsKHR 0x00000400

conNameVideoEncodeH264CapabilityFlagBitsKHR :: String
conNameVideoEncodeH264CapabilityFlagBitsKHR = "VideoEncodeH264CapabilityFlagBitsKHR"

enumPrefixVideoEncodeH264CapabilityFlagBitsKHR :: String
enumPrefixVideoEncodeH264CapabilityFlagBitsKHR = "VIDEO_ENCODE_H264_CAPABILITY_"

showTableVideoEncodeH264CapabilityFlagBitsKHR :: [(VideoEncodeH264CapabilityFlagBitsKHR, String)]
showTableVideoEncodeH264CapabilityFlagBitsKHR =
  [
    ( VIDEO_ENCODE_H264_CAPABILITY_HRD_COMPLIANCE_BIT_KHR
    , "HRD_COMPLIANCE_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_CAPABILITY_PREDICTION_WEIGHT_TABLE_GENERATED_BIT_KHR
    , "PREDICTION_WEIGHT_TABLE_GENERATED_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_CAPABILITY_ROW_UNALIGNED_SLICE_BIT_KHR
    , "ROW_UNALIGNED_SLICE_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_CAPABILITY_DIFFERENT_SLICE_TYPE_BIT_KHR
    , "DIFFERENT_SLICE_TYPE_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_CAPABILITY_B_FRAME_IN_L0_LIST_BIT_KHR
    , "B_FRAME_IN_L0_LIST_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_CAPABILITY_B_FRAME_IN_L1_LIST_BIT_KHR
    , "B_FRAME_IN_L1_LIST_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_CAPABILITY_PER_PICTURE_TYPE_MIN_MAX_QP_BIT_KHR
    , "PER_PICTURE_TYPE_MIN_MAX_QP_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_CAPABILITY_PER_SLICE_CONSTANT_QP_BIT_KHR
    , "PER_SLICE_CONSTANT_QP_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_CAPABILITY_GENERATE_PREFIX_NALU_BIT_KHR
    , "GENERATE_PREFIX_NALU_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_CAPABILITY_MB_QP_DIFF_WRAPAROUND_BIT_KHR
    , "MB_QP_DIFF_WRAPAROUND_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_CAPABILITY_B_PICTURE_INTRA_REFRESH_BIT_KHR
    , "B_PICTURE_INTRA_REFRESH_BIT_KHR"
    )
  ]

instance Show VideoEncodeH264CapabilityFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeH264CapabilityFlagBitsKHR
      showTableVideoEncodeH264CapabilityFlagBitsKHR
      conNameVideoEncodeH264CapabilityFlagBitsKHR
      (\(VideoEncodeH264CapabilityFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeH264CapabilityFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeH264CapabilityFlagBitsKHR
      showTableVideoEncodeH264CapabilityFlagBitsKHR
      conNameVideoEncodeH264CapabilityFlagBitsKHR
      VideoEncodeH264CapabilityFlagBitsKHR

type VideoEncodeH264StdFlagsKHR = VideoEncodeH264StdFlagBitsKHR

-- | VkVideoEncodeH264StdFlagBitsKHR - Video encode H.264 syntax capability
-- flags
--
-- = Description
--
-- -   'VIDEO_ENCODE_H264_STD_SEPARATE_COLOR_PLANE_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H264.StdVideoH264SpsFlags'::@separate_colour_plane_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-sps SPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H264_STD_QPPRIME_Y_ZERO_TRANSFORM_BYPASS_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H264.StdVideoH264SpsFlags'::@qpprime_y_zero_transform_bypass_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-sps SPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H264_STD_SCALING_MATRIX_PRESENT_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided values for
--     'Vulkan.Video.H264.StdVideoH264SpsFlags'::@seq_scaling_matrix_present_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-sps SPS>
--     and
--     'Vulkan.Video.H264.StdVideoH264PpsFlags'::@pic_scaling_matrix_present_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps PPS>
--     when any of those values are @1@.
--
-- -   'VIDEO_ENCODE_H264_STD_CHROMA_QP_INDEX_OFFSET_BIT_KHR' specifies
--     whether the implementation supports using the application-provided
--     value for
--     'Vulkan.Video.H264.StdVideoH264PictureParameterSet'::@chroma_qp_index_offset@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps PPS>
--     when that value is non-zero.
--
-- -   'VIDEO_ENCODE_H264_STD_SECOND_CHROMA_QP_INDEX_OFFSET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H264.StdVideoH264PictureParameterSet'::@second_chroma_qp_index_offset@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps PPS>
--     when that value is non-zero.
--
-- -   'VIDEO_ENCODE_H264_STD_PIC_INIT_QP_MINUS26_BIT_KHR' specifies
--     whether the implementation supports using the application-provided
--     value for
--     'Vulkan.Video.H264.StdVideoH264PictureParameterSet'::@pic_init_qp_minus26@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps PPS>
--     when that value is non-zero.
--
-- -   'VIDEO_ENCODE_H264_STD_WEIGHTED_PRED_FLAG_SET_BIT_KHR' specifies
--     whether the implementation supports using the application-provided
--     value for
--     'Vulkan.Video.H264.StdVideoH264PpsFlags'::@weighted_pred_flag@ in
--     the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps PPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H264_STD_WEIGHTED_BIPRED_IDC_EXPLICIT_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H264.StdVideoH264PictureParameterSet'::@weighted_bipred_idc@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps PPS>
--     when that value is
--     'Vulkan.Video.H264.STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_EXPLICIT'.
--
-- -   'VIDEO_ENCODE_H264_STD_WEIGHTED_BIPRED_IDC_IMPLICIT_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H264.StdVideoH264PictureParameterSet'::@weighted_bipred_idc@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps PPS>
--     when that value is
--     'Vulkan.Video.H264.STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_IMPLICIT'.
--
-- -   'VIDEO_ENCODE_H264_STD_TRANSFORM_8X8_MODE_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H264.StdVideoH264PpsFlags'::@transform_8x8_mode_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps PPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H264_STD_DIRECT_SPATIAL_MV_PRED_FLAG_UNSET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264SliceHeaderFlags'::@direct_spatial_mv_pred_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-slice-header-params H.264 slice header parameters>
--     when that value is @0@.
--
-- -   'VIDEO_ENCODE_H264_STD_ENTROPY_CODING_MODE_FLAG_UNSET_BIT_KHR'
--     specifies whether the implementation supports CAVLC entropy coding,
--     as defined in section 9.2 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>,
--     and thus supports using the application-provided value for
--     'Vulkan.Video.H264.StdVideoH264PpsFlags'::@entropy_coding_mode_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps PPS>
--     when that value is @0@.
--
-- -   'VIDEO_ENCODE_H264_STD_ENTROPY_CODING_MODE_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports CABAC entropy coding,
--     as defined in section 9.3 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>,
--     and thus supports using the application-provided value for
--     'Vulkan.Video.H264.StdVideoH264PpsFlags'::@entropy_coding_mode_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps PPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H264_STD_DIRECT_8X8_INFERENCE_FLAG_UNSET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H264.StdVideoH264SpsFlags'::@direct_8x8_inference_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-sps SPS>
--     when that value is @0@.
--
-- -   'VIDEO_ENCODE_H264_STD_CONSTRAINED_INTRA_PRED_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H264.StdVideoH264PpsFlags'::@constrained_intra_pred_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps PPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H264_STD_DEBLOCKING_FILTER_DISABLED_BIT_KHR' specifies
--     whether the implementation supports using the application-provided
--     value for
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264SliceHeader'::@disable_deblocking_filter_idc@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-slice-header-params H.264 slice header parameters>
--     when that value is
--     'Vulkan.Video.H264.STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_DISABLED'.
--
-- -   'VIDEO_ENCODE_H264_STD_DEBLOCKING_FILTER_ENABLED_BIT_KHR' specifies
--     whether the implementation supports using the application-provided
--     value for
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264SliceHeader'::@disable_deblocking_filter_idc@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-slice-header-params H.264 slice header parameters>
--     when that value is
--     'Vulkan.Video.H264.STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_ENABLED'.
--
-- -   'VIDEO_ENCODE_H264_STD_DEBLOCKING_FILTER_PARTIAL_BIT_KHR' specifies
--     whether the implementation supports using the application-provided
--     value for
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264SliceHeader'::@disable_deblocking_filter_idc@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-slice-header-params H.264 slice header parameters>
--     when that value is
--     'Vulkan.Video.H264.STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_PARTIAL'.
--
-- -   'VIDEO_ENCODE_H264_STD_SLICE_QP_DELTA_BIT_KHR' specifies whether the
--     implementation supports using the application-provided value for
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264SliceHeader'::@slice_qp_delta@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-slice-header-params H.264 slice header parameters>
--     when that value is identical across the slices of the encoded frame.
--
-- -   'VIDEO_ENCODE_H264_STD_DIFFERENT_SLICE_QP_DELTA_BIT_KHR' specifies
--     whether the implementation supports using the application-provided
--     value for
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264SliceHeader'::@slice_qp_delta@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-slice-header-params H.264 slice header parameters>
--     when that value is different across the slices of the encoded frame.
--
-- These capability flags provide information to the application about
-- specific H.264 syntax element values that the implementation supports
-- without having to
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-overrides override>
-- them and do not otherwise restrict the values that the application /can/
-- specify for any of the mentioned H.264 syntax elements.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'VideoEncodeH264StdFlagsKHR'
newtype VideoEncodeH264StdFlagBitsKHR = VideoEncodeH264StdFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_SEPARATE_COLOR_PLANE_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_SEPARATE_COLOR_PLANE_FLAG_SET_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_QPPRIME_Y_ZERO_TRANSFORM_BYPASS_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_QPPRIME_Y_ZERO_TRANSFORM_BYPASS_FLAG_SET_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_SCALING_MATRIX_PRESENT_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_SCALING_MATRIX_PRESENT_FLAG_SET_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_CHROMA_QP_INDEX_OFFSET_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_CHROMA_QP_INDEX_OFFSET_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00000008

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_SECOND_CHROMA_QP_INDEX_OFFSET_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_SECOND_CHROMA_QP_INDEX_OFFSET_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00000010

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_PIC_INIT_QP_MINUS26_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_PIC_INIT_QP_MINUS26_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00000020

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_WEIGHTED_PRED_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_WEIGHTED_PRED_FLAG_SET_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00000040

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_WEIGHTED_BIPRED_IDC_EXPLICIT_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_WEIGHTED_BIPRED_IDC_EXPLICIT_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00000080

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_WEIGHTED_BIPRED_IDC_IMPLICIT_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_WEIGHTED_BIPRED_IDC_IMPLICIT_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00000100

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_TRANSFORM_8X8_MODE_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_TRANSFORM_8X8_MODE_FLAG_SET_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00000200

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_DIRECT_SPATIAL_MV_PRED_FLAG_UNSET_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_DIRECT_SPATIAL_MV_PRED_FLAG_UNSET_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00000400

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_ENTROPY_CODING_MODE_FLAG_UNSET_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_ENTROPY_CODING_MODE_FLAG_UNSET_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00000800

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_ENTROPY_CODING_MODE_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_ENTROPY_CODING_MODE_FLAG_SET_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00001000

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_DIRECT_8X8_INFERENCE_FLAG_UNSET_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_DIRECT_8X8_INFERENCE_FLAG_UNSET_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00002000

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_CONSTRAINED_INTRA_PRED_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_CONSTRAINED_INTRA_PRED_FLAG_SET_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00004000

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_DEBLOCKING_FILTER_DISABLED_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_DEBLOCKING_FILTER_DISABLED_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00008000

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_DEBLOCKING_FILTER_ENABLED_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_DEBLOCKING_FILTER_ENABLED_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00010000

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_DEBLOCKING_FILTER_PARTIAL_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_DEBLOCKING_FILTER_PARTIAL_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00020000

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_SLICE_QP_DELTA_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_SLICE_QP_DELTA_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00080000

-- No documentation found for Nested "VkVideoEncodeH264StdFlagBitsKHR" "VK_VIDEO_ENCODE_H264_STD_DIFFERENT_SLICE_QP_DELTA_BIT_KHR"
pattern VIDEO_ENCODE_H264_STD_DIFFERENT_SLICE_QP_DELTA_BIT_KHR = VideoEncodeH264StdFlagBitsKHR 0x00100000

conNameVideoEncodeH264StdFlagBitsKHR :: String
conNameVideoEncodeH264StdFlagBitsKHR = "VideoEncodeH264StdFlagBitsKHR"

enumPrefixVideoEncodeH264StdFlagBitsKHR :: String
enumPrefixVideoEncodeH264StdFlagBitsKHR = "VIDEO_ENCODE_H264_STD_"

showTableVideoEncodeH264StdFlagBitsKHR :: [(VideoEncodeH264StdFlagBitsKHR, String)]
showTableVideoEncodeH264StdFlagBitsKHR =
  [
    ( VIDEO_ENCODE_H264_STD_SEPARATE_COLOR_PLANE_FLAG_SET_BIT_KHR
    , "SEPARATE_COLOR_PLANE_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_QPPRIME_Y_ZERO_TRANSFORM_BYPASS_FLAG_SET_BIT_KHR
    , "QPPRIME_Y_ZERO_TRANSFORM_BYPASS_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_SCALING_MATRIX_PRESENT_FLAG_SET_BIT_KHR
    , "SCALING_MATRIX_PRESENT_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_CHROMA_QP_INDEX_OFFSET_BIT_KHR
    , "CHROMA_QP_INDEX_OFFSET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_SECOND_CHROMA_QP_INDEX_OFFSET_BIT_KHR
    , "SECOND_CHROMA_QP_INDEX_OFFSET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_PIC_INIT_QP_MINUS26_BIT_KHR
    , "PIC_INIT_QP_MINUS26_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_WEIGHTED_PRED_FLAG_SET_BIT_KHR
    , "WEIGHTED_PRED_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_WEIGHTED_BIPRED_IDC_EXPLICIT_BIT_KHR
    , "WEIGHTED_BIPRED_IDC_EXPLICIT_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_WEIGHTED_BIPRED_IDC_IMPLICIT_BIT_KHR
    , "WEIGHTED_BIPRED_IDC_IMPLICIT_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_TRANSFORM_8X8_MODE_FLAG_SET_BIT_KHR
    , "TRANSFORM_8X8_MODE_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_DIRECT_SPATIAL_MV_PRED_FLAG_UNSET_BIT_KHR
    , "DIRECT_SPATIAL_MV_PRED_FLAG_UNSET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_ENTROPY_CODING_MODE_FLAG_UNSET_BIT_KHR
    , "ENTROPY_CODING_MODE_FLAG_UNSET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_ENTROPY_CODING_MODE_FLAG_SET_BIT_KHR
    , "ENTROPY_CODING_MODE_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_DIRECT_8X8_INFERENCE_FLAG_UNSET_BIT_KHR
    , "DIRECT_8X8_INFERENCE_FLAG_UNSET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_CONSTRAINED_INTRA_PRED_FLAG_SET_BIT_KHR
    , "CONSTRAINED_INTRA_PRED_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_DEBLOCKING_FILTER_DISABLED_BIT_KHR
    , "DEBLOCKING_FILTER_DISABLED_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_DEBLOCKING_FILTER_ENABLED_BIT_KHR
    , "DEBLOCKING_FILTER_ENABLED_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_DEBLOCKING_FILTER_PARTIAL_BIT_KHR
    , "DEBLOCKING_FILTER_PARTIAL_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_SLICE_QP_DELTA_BIT_KHR
    , "SLICE_QP_DELTA_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_STD_DIFFERENT_SLICE_QP_DELTA_BIT_KHR
    , "DIFFERENT_SLICE_QP_DELTA_BIT_KHR"
    )
  ]

instance Show VideoEncodeH264StdFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeH264StdFlagBitsKHR
      showTableVideoEncodeH264StdFlagBitsKHR
      conNameVideoEncodeH264StdFlagBitsKHR
      (\(VideoEncodeH264StdFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeH264StdFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeH264StdFlagBitsKHR
      showTableVideoEncodeH264StdFlagBitsKHR
      conNameVideoEncodeH264StdFlagBitsKHR
      VideoEncodeH264StdFlagBitsKHR

type VideoEncodeH264RateControlFlagsKHR = VideoEncodeH264RateControlFlagBitsKHR

-- | VkVideoEncodeH264RateControlFlagBitsKHR - H.264 encode rate control bits
--
-- = Description
--
-- -   'VIDEO_ENCODE_H264_RATE_CONTROL_ATTEMPT_HRD_COMPLIANCE_BIT_KHR'
--     specifies that rate control /should/ attempt to produce an HRD
--     compliant bitstream, as defined in annex C of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h264 ITU-T H.264 Specification>.
--
-- -   'VIDEO_ENCODE_H264_RATE_CONTROL_REGULAR_GOP_BIT_KHR' specifies that
--     the application intends to use a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-regular-gop regular GOP structure>
--     according to the parameters specified in the @gopFrameCount@,
--     @idrPeriod@, and @consecutiveBFrameCount@ members of the
--     'VideoEncodeH264RateControlInfoKHR' structure.
--
-- -   'VIDEO_ENCODE_H264_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR'
--     specifies that the application intends to follow a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-ref-pattern-flat flat reference pattern>
--     in the GOP.
--
-- -   'VIDEO_ENCODE_H264_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR'
--     specifies that the application intends to follow a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-ref-pattern-dyadic dyadic reference pattern>
--     in the GOP.
--
-- -   'VIDEO_ENCODE_H264_RATE_CONTROL_TEMPORAL_LAYER_PATTERN_DYADIC_BIT_KHR'
--     specifies that the application intends to follow a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-layer-pattern-dyadic dyadic temporal layer pattern>.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- 'VideoEncodeH264RateControlFlagsKHR'
newtype VideoEncodeH264RateControlFlagBitsKHR = VideoEncodeH264RateControlFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeH264RateControlFlagBitsKHR" "VK_VIDEO_ENCODE_H264_RATE_CONTROL_ATTEMPT_HRD_COMPLIANCE_BIT_KHR"
pattern VIDEO_ENCODE_H264_RATE_CONTROL_ATTEMPT_HRD_COMPLIANCE_BIT_KHR = VideoEncodeH264RateControlFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeH264RateControlFlagBitsKHR" "VK_VIDEO_ENCODE_H264_RATE_CONTROL_REGULAR_GOP_BIT_KHR"
pattern VIDEO_ENCODE_H264_RATE_CONTROL_REGULAR_GOP_BIT_KHR = VideoEncodeH264RateControlFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeH264RateControlFlagBitsKHR" "VK_VIDEO_ENCODE_H264_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR"
pattern VIDEO_ENCODE_H264_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR = VideoEncodeH264RateControlFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoEncodeH264RateControlFlagBitsKHR" "VK_VIDEO_ENCODE_H264_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR"
pattern VIDEO_ENCODE_H264_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR = VideoEncodeH264RateControlFlagBitsKHR 0x00000008

-- No documentation found for Nested "VkVideoEncodeH264RateControlFlagBitsKHR" "VK_VIDEO_ENCODE_H264_RATE_CONTROL_TEMPORAL_LAYER_PATTERN_DYADIC_BIT_KHR"
pattern VIDEO_ENCODE_H264_RATE_CONTROL_TEMPORAL_LAYER_PATTERN_DYADIC_BIT_KHR = VideoEncodeH264RateControlFlagBitsKHR 0x00000010

conNameVideoEncodeH264RateControlFlagBitsKHR :: String
conNameVideoEncodeH264RateControlFlagBitsKHR = "VideoEncodeH264RateControlFlagBitsKHR"

enumPrefixVideoEncodeH264RateControlFlagBitsKHR :: String
enumPrefixVideoEncodeH264RateControlFlagBitsKHR = "VIDEO_ENCODE_H264_RATE_CONTROL_"

showTableVideoEncodeH264RateControlFlagBitsKHR :: [(VideoEncodeH264RateControlFlagBitsKHR, String)]
showTableVideoEncodeH264RateControlFlagBitsKHR =
  [
    ( VIDEO_ENCODE_H264_RATE_CONTROL_ATTEMPT_HRD_COMPLIANCE_BIT_KHR
    , "ATTEMPT_HRD_COMPLIANCE_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_RATE_CONTROL_REGULAR_GOP_BIT_KHR
    , "REGULAR_GOP_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR
    , "REFERENCE_PATTERN_FLAT_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR
    , "REFERENCE_PATTERN_DYADIC_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H264_RATE_CONTROL_TEMPORAL_LAYER_PATTERN_DYADIC_BIT_KHR
    , "TEMPORAL_LAYER_PATTERN_DYADIC_BIT_KHR"
    )
  ]

instance Show VideoEncodeH264RateControlFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeH264RateControlFlagBitsKHR
      showTableVideoEncodeH264RateControlFlagBitsKHR
      conNameVideoEncodeH264RateControlFlagBitsKHR
      (\(VideoEncodeH264RateControlFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeH264RateControlFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeH264RateControlFlagBitsKHR
      showTableVideoEncodeH264RateControlFlagBitsKHR
      conNameVideoEncodeH264RateControlFlagBitsKHR
      VideoEncodeH264RateControlFlagBitsKHR

type KHR_VIDEO_ENCODE_H264_SPEC_VERSION = 14

-- No documentation found for TopLevel "VK_KHR_VIDEO_ENCODE_H264_SPEC_VERSION"
pattern KHR_VIDEO_ENCODE_H264_SPEC_VERSION :: forall a . Integral a => a
pattern KHR_VIDEO_ENCODE_H264_SPEC_VERSION = 14


type KHR_VIDEO_ENCODE_H264_EXTENSION_NAME = "VK_KHR_video_encode_h264"

-- No documentation found for TopLevel "VK_KHR_VIDEO_ENCODE_H264_EXTENSION_NAME"
pattern KHR_VIDEO_ENCODE_H264_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern KHR_VIDEO_ENCODE_H264_EXTENSION_NAME = "VK_KHR_video_encode_h264"

