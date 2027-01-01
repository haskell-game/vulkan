{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_encode_h265 - device extension
--
-- = VK_KHR_video_encode_h265
--
-- [__Name String__]
--     @VK_KHR_video_encode_h265@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     40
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
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_encode_h265] @aabdelkh%0A*Here describe the issue or question you have about the VK_KHR_video_encode_h265 extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_encode_h265.adoc VK_KHR_video_encode_h265>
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
--     -   Chunbo Chen, Intel
--
--     -   Ping Liu, Intel
--
--     -   Srinath Kumarapuram, NVIDIA
--
--     -   Tony Zlatinski, NVIDIA
--
--     -   Ravi Chaudhary, NVIDIA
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
-- with the H.265\/HEVC video compression standard.
--
-- This extension was promoted to @KHR@ from the provisional extension
-- @VK_EXT_video_encode_h265@.
--
-- == New Structures
--
-- -   'VideoEncodeH265FrameSizeKHR'
--
-- -   'VideoEncodeH265NaluSliceSegmentInfoKHR'
--
-- -   'VideoEncodeH265QpKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR':
--
--     -   'VideoEncodeH265GopRemainingFrameInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoEncodeH265CapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR':
--
--     -   'VideoEncodeH265RateControlInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR':
--
--     -   'VideoEncodeH265PictureInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeQualityLevelPropertiesKHR':
--
--     -   'VideoEncodeH265QualityLevelPropertiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlLayerInfoKHR':
--
--     -   'VideoEncodeH265RateControlLayerInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeSessionParametersFeedbackInfoKHR':
--
--     -   'VideoEncodeH265SessionParametersFeedbackInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeSessionParametersGetInfoKHR':
--
--     -   'VideoEncodeH265SessionParametersGetInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR',
--     'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'VideoEncodeH265ProfileInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR':
--
--     -   'VideoEncodeH265DpbSlotInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR':
--
--     -   'VideoEncodeH265SessionCreateInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR':
--
--     -   'VideoEncodeH265SessionParametersCreateInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersUpdateInfoKHR':
--
--     -   'VideoEncodeH265SessionParametersAddInfoKHR'
--
-- == New Enums
--
-- -   'VideoEncodeH265CapabilityFlagBitsKHR'
--
-- -   'VideoEncodeH265CtbSizeFlagBitsKHR'
--
-- -   'VideoEncodeH265RateControlFlagBitsKHR'
--
-- -   'VideoEncodeH265StdFlagBitsKHR'
--
-- -   'VideoEncodeH265TransformBlockSizeFlagBitsKHR'
--
-- == New Bitmasks
--
-- -   'VideoEncodeH265CapabilityFlagsKHR'
--
-- -   'VideoEncodeH265CtbSizeFlagsKHR'
--
-- -   'VideoEncodeH265RateControlFlagsKHR'
--
-- -   'VideoEncodeH265StdFlagsKHR'
--
-- -   'VideoEncodeH265TransformBlockSizeFlagsKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_ENCODE_H265_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_ENCODE_H265_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_DPB_SLOT_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_GOP_REMAINING_FRAME_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_NALU_SLICE_SEGMENT_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_PICTURE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_PROFILE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_QUALITY_LEVEL_PROPERTIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_RATE_CONTROL_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_RATE_CONTROL_LAYER_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_ADD_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_FEEDBACK_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_GET_INFO_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodecOperationFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR'
--
-- == Version History
--
-- -   Revision 0, 2019-11-14 (Ahmed Abdelkhalek)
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
-- -   Revision 2, Oct 10 2021 (Srinath Kumarapuram)
--
--     -   Vulkan Video Encode h.265 update and spec edits
--
-- -   Revision 3, 2021-12-08 (Ahmed Abdelkhalek)
--
--     -   Rate control updates
--
-- -   Revision 4, 2022-01-11 (Ahmed Abdelkhalek)
--
--     -   Replace occurrences of “slice” by “slice segment” and rename
--         structures\/enums to reflect this.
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
--     -   Remove the now empty VkVideoEncodeH265SessionCreateInfoEXT.
--
-- -   Revision 7, 2022-03-24 (Ahmed Abdelkhalek)
--
--     -   Add capability flags to report support to disable transform skip
--         and support to use B frame in L1 reference list.
--
-- -   Revision 8, 2022-07-18 (Daniel Rakos)
--
--     -   Replace @VkVideoEncodeH265RateControlStructureFlagBitsEXT@ bit
--         enum with @VkVideoEncodeH265RateControlStructureEXT@ enum
--
--     -   Rename @VkVideoEncodeH265ProfileEXT@ to
--         @VkVideoEncodeH265ProfileInfoEXT@
--
--     -   Rename @VkVideoEncodeH265ReferenceListsEXT@ to
--         @VkVideoEncodeH265ReferenceListsInfoEXT@
--
--     -   Rename @VkVideoEncodeH265EmitPictureParametersEXT@ to
--         @VkVideoEncodeH265EmitPictureParametersInfoEXT@
--
--     -   Rename @VkVideoEncodeH265NaluSliceSegmentEXT@ to
--         @VkVideoEncodeH265NaluSliceSegmentInfoEXT@
--
-- -   Revision 9, 2022-09-18 (Daniel Rakos)
--
--     -   Rename @vpsStdCount@, @pVpsStd@, @spsStdCount@, @pSpsStd@,
--         @ppsStdCount@, and @pPpsStd@ to @stdVPSCount@, @pStdVPSs@,
--         @stdSPSCount@, @pStdSPSs@, @stdPPSCount@, and @pStdPPSs@,
--         respectively, in @VkVideoEncodeH265SessionParametersAddInfoEXT@
--
--     -   Rename @maxVpsStdCount@, @maxSpsStdCount@, and @maxPpsStdCount@
--         to @maxStdVPSCount@, @maxStdSPSCount@ and @maxStdPPSCount@,
--         respectively, in
--         @VkVideoEncodeH265SessionParametersCreateInfoEXT@
--
-- -   Revision 10, 2023-03-06 (Daniel Rakos)
--
--     -   Removed @VkVideoEncodeH265EmitPictureParametersInfoEXT@
--
--     -   Changed member types in @VkVideoEncodeH265CapabilitiesEXT@ and
--         @VkVideoEncodeH265ReferenceListsInfoEXT@ from @uint8_t@ to
--         @uint32_t@
--
--     -   Changed the type of
--         @VkVideoEncodeH265RateControlInfoEXT::subLayerCount@ and
--         @VkVideoEncodeH265RateControlLayerInfoEXT::temporalId@ from
--         @uint8_t@ to @uint32_t@
--
--     -   Removed @VkVideoEncodeH265InputModeFlagsEXT@ and
--         @VkVideoEncodeH265OutputModeFlagsEXT@ as we only support
--         frame-in-frame-out mode for now
--
--     -   Rename @pCurrentPictureInfo@ in
--         @VkVideoEncodeH265VclFrameInfoEXT@ to @pStdPictureInfo@
--
--     -   Rename @pSliceSegmentHeaderStd@ in
--         @VkVideoEncodeH265NaluSliceSegmentInfoEXT@ to
--         @pStdSliceSegmentHeader@
--
--     -   Rename @pReferenceFinalLists@ in
--         @VkVideoEncodeH265VclFrameInfoEXT@ and
--         @VkVideoEncodeH265NaluSliceSegmentInfoEXT@ to
--         @pStdReferenceFinalLists@
--
--     -   Removed the @slotIndex@ member of
--         @VkVideoEncodeH265DpbSlotInfoEXT@ and changed it to be chained
--         to
--         'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
--
--     -   Replaced @VkVideoEncodeH265ReferenceListsInfoEXT@ with the new
--         Video Std header structure @StdVideoEncodeH265ReferenceLists@
--
--     -   Added new capability flag
--         @VK_VIDEO_ENCODE_H265_CAPABILITY_DIFFERENT_REFERENCE_FINAL_LISTS_BIT_EXT@
--
-- -   Revision 11, 2023-05-26 (Daniel Rakos)
--
--     -   Renamed @VkVideoEncodeH265VclFrameInfoEXT@ to
--         @VkVideoEncodeH265PictureInfoEXT@
--
--     -   Removed @VkVideoEncodeH265RateControlLayerInfoEXT::temporalId@
--
--     -   Added @expectDyadicTemporalSubLayerPattern@ capability
--
--     -   Added the @VkVideoEncodeH265SessionParametersGetInfoEXT@
--         structure to identify the H.265 parameter sets to retrieve
--         encoded parameter data for, and the
--         @VkVideoEncodeH265SessionParametersFeedbackInfoEXT@ structure to
--         retrieve H.265 parameter set override information when using the
--         new
--         'Vulkan.Extensions.VK_KHR_video_encode_queue.getEncodedVideoSessionParametersKHR'
--         command
--
--     -   Added @VkVideoEncodeH265NaluSliceSegmentInfoEXT::constantQp@ to
--         specify per-slice segment constant QP when rate control mode is
--         'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR'
--
--     -   Added @VkVideoEncodeH265QualityLevelPropertiesEXT@ for
--         retrieving H.265 specific quality level recommendations
--
--     -   Replaced @VkVideoEncodeH265RateControlStructureEXT@ enum with
--         the flags type @VkVideoEncodeH265RateControlFlagsEXT@ and bits
--         defined in @VkVideoEncodeH265RateControlFlagBitsEXT@ and added
--         HRD compliance flag
--
--     -   Removed @useInitialRcQp@ and @initialRcQp@ members of
--         @VkVideoEncodeH265RateControlLayerInfoEXT@
--
--     -   Added @prefersGopRemainingFrames@ and
--         @requiresGopRemainingFrames@, and the new
--         @VkVideoEncodeH265GopRemainingFrameInfoEXT@ structure to allow
--         specifying remaining frames of each type in the rate control GOP
--
--     -   Renamed @maxSubLayersCount@ capability to @maxSubLayerCount@
--
--     -   Added @maxQp@, and @minQp@ capabilities
--
--     -   Added @maxLevelIdc@ capability and new
--         @VkVideoEncodeH265SessionCreateInfoEXT@ structure to specify
--         upper bounds on the H.265 level of the produced video bitstream
--
--     -   Moved capability flags specific to codec syntax restrictions
--         from @VkVideoEncodeH265CapabilityFlagsEXT@ to the new
--         @VkVideoEncodeH265StdFlagsEXT@ which is now included as a
--         separate @stdSyntaxFlags@ member in
--         @VkVideoEncodeH265CapabilitiesEXT@
--
--     -   Added @std@ prefix to codec syntax capabilities in
--         @VkVideoEncodeH265CapabilitiesEXT@
--
--     -   Removed @VkVideoEncodeH265NaluSliceSegmentInfoEXT::ctbCount@ and
--         @VK_VIDEO_ENCODE_H265_CAPABILITY_SLICE_SEGMENT_CTB_COUNT_BIT_EXT@
--
--     -   Replaced
--         @VK_VIDEO_ENCODE_H265_CAPABILITY_MULTIPLE_SLICE_SEGMENTS_PER_FRAME_BIT_EXT@
--         with the new @maxSliceSegmentCount@ capability
--
--     -   Added @maxTiles@ capability
--
--     -   Removed codec syntax min\/max capabilities from
--         @VkVideoEncodeH265CapabilitiesEXT@
--
--     -   Removed capability flag
--         @VK_VIDEO_ENCODE_H265_CAPABILITY_DIFFERENT_REFERENCE_FINAL_LISTS_BIT_EXT@
--         and removed @pStdReferenceFinalLists@ members from the
--         @VkVideoEncodeH265PictureInfoEXT@ and
--         @VkVideoEncodeH265NaluSliceSegmentInfoEXT@ structures as
--         reference lists info is now included in @pStdPictureInfo@
--
--     -   Added capability flag
--         @VK_VIDEO_ENCODE_H265_CAPABILITY_B_FRAME_IN_L0_LIST_BIT_EXT@
--
-- -   Revision 12, 2023-07-19 (Daniel Rakos)
--
--     -   Added video std capability flags
--         @VK_VIDEO_ENCODE_H265_STD_SLICE_QP_DELTA_BIT_EXT@ and
--         @VK_VIDEO_ENCODE_H265_STD_DIFFERENT_SLICE_QP_DELTA_BIT_EXT@
--
--     -   Fixed optionality of the array members of
--         @VkVideoEncodeH265SessionParametersAddInfoEXT@
--
--     -   Fixed optionality of
--         @VkVideoEncodeH265RateControlInfoEXT::flags@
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
--         @StdVideoEncodeH265PictureInfo::flags.is_reference@
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_encode_h265 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_encode_h265  ( VideoEncodeH265CapabilitiesKHR(..)
                                                   , VideoEncodeH265QualityLevelPropertiesKHR(..)
                                                   , VideoEncodeH265SessionCreateInfoKHR(..)
                                                   , VideoEncodeH265SessionParametersAddInfoKHR(..)
                                                   , VideoEncodeH265SessionParametersCreateInfoKHR(..)
                                                   , VideoEncodeH265SessionParametersGetInfoKHR(..)
                                                   , VideoEncodeH265SessionParametersFeedbackInfoKHR(..)
                                                   , VideoEncodeH265PictureInfoKHR(..)
                                                   , VideoEncodeH265NaluSliceSegmentInfoKHR(..)
                                                   , VideoEncodeH265RateControlInfoKHR(..)
                                                   , VideoEncodeH265QpKHR(..)
                                                   , VideoEncodeH265FrameSizeKHR(..)
                                                   , VideoEncodeH265GopRemainingFrameInfoKHR(..)
                                                   , VideoEncodeH265RateControlLayerInfoKHR(..)
                                                   , VideoEncodeH265ProfileInfoKHR(..)
                                                   , VideoEncodeH265DpbSlotInfoKHR(..)
                                                   , VideoEncodeH265CapabilityFlagsKHR
                                                   , VideoEncodeH265CapabilityFlagBitsKHR( VIDEO_ENCODE_H265_CAPABILITY_HRD_COMPLIANCE_BIT_KHR
                                                                                         , VIDEO_ENCODE_H265_CAPABILITY_PREDICTION_WEIGHT_TABLE_GENERATED_BIT_KHR
                                                                                         , VIDEO_ENCODE_H265_CAPABILITY_ROW_UNALIGNED_SLICE_SEGMENT_BIT_KHR
                                                                                         , VIDEO_ENCODE_H265_CAPABILITY_DIFFERENT_SLICE_SEGMENT_TYPE_BIT_KHR
                                                                                         , VIDEO_ENCODE_H265_CAPABILITY_B_FRAME_IN_L0_LIST_BIT_KHR
                                                                                         , VIDEO_ENCODE_H265_CAPABILITY_B_FRAME_IN_L1_LIST_BIT_KHR
                                                                                         , VIDEO_ENCODE_H265_CAPABILITY_PER_PICTURE_TYPE_MIN_MAX_QP_BIT_KHR
                                                                                         , VIDEO_ENCODE_H265_CAPABILITY_PER_SLICE_SEGMENT_CONSTANT_QP_BIT_KHR
                                                                                         , VIDEO_ENCODE_H265_CAPABILITY_MULTIPLE_TILES_PER_SLICE_SEGMENT_BIT_KHR
                                                                                         , VIDEO_ENCODE_H265_CAPABILITY_MULTIPLE_SLICE_SEGMENTS_PER_TILE_BIT_KHR
                                                                                         , VIDEO_ENCODE_H265_CAPABILITY_CU_QP_DIFF_WRAPAROUND_BIT_KHR
                                                                                         , VIDEO_ENCODE_H265_CAPABILITY_B_PICTURE_INTRA_REFRESH_BIT_KHR
                                                                                         , ..
                                                                                         )
                                                   , VideoEncodeH265StdFlagsKHR
                                                   , VideoEncodeH265StdFlagBitsKHR( VIDEO_ENCODE_H265_STD_SEPARATE_COLOR_PLANE_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_SAMPLE_ADAPTIVE_OFFSET_ENABLED_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_SCALING_LIST_DATA_PRESENT_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_PCM_ENABLED_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_SPS_TEMPORAL_MVP_ENABLED_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_INIT_QP_MINUS26_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_WEIGHTED_PRED_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_WEIGHTED_BIPRED_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_LOG2_PARALLEL_MERGE_LEVEL_MINUS2_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_SIGN_DATA_HIDING_ENABLED_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_TRANSFORM_SKIP_ENABLED_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_TRANSFORM_SKIP_ENABLED_FLAG_UNSET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_PPS_SLICE_CHROMA_QP_OFFSETS_PRESENT_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_TRANSQUANT_BYPASS_ENABLED_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_CONSTRAINED_INTRA_PRED_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_ENTROPY_CODING_SYNC_ENABLED_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_DEBLOCKING_FILTER_OVERRIDE_ENABLED_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_DEPENDENT_SLICE_SEGMENTS_ENABLED_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_DEPENDENT_SLICE_SEGMENT_FLAG_SET_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_SLICE_QP_DELTA_BIT_KHR
                                                                                  , VIDEO_ENCODE_H265_STD_DIFFERENT_SLICE_QP_DELTA_BIT_KHR
                                                                                  , ..
                                                                                  )
                                                   , VideoEncodeH265RateControlFlagsKHR
                                                   , VideoEncodeH265RateControlFlagBitsKHR( VIDEO_ENCODE_H265_RATE_CONTROL_ATTEMPT_HRD_COMPLIANCE_BIT_KHR
                                                                                          , VIDEO_ENCODE_H265_RATE_CONTROL_REGULAR_GOP_BIT_KHR
                                                                                          , VIDEO_ENCODE_H265_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR
                                                                                          , VIDEO_ENCODE_H265_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR
                                                                                          , VIDEO_ENCODE_H265_RATE_CONTROL_TEMPORAL_SUB_LAYER_PATTERN_DYADIC_BIT_KHR
                                                                                          , ..
                                                                                          )
                                                   , VideoEncodeH265CtbSizeFlagsKHR
                                                   , VideoEncodeH265CtbSizeFlagBitsKHR( VIDEO_ENCODE_H265_CTB_SIZE_16_BIT_KHR
                                                                                      , VIDEO_ENCODE_H265_CTB_SIZE_32_BIT_KHR
                                                                                      , VIDEO_ENCODE_H265_CTB_SIZE_64_BIT_KHR
                                                                                      , ..
                                                                                      )
                                                   , VideoEncodeH265TransformBlockSizeFlagsKHR
                                                   , VideoEncodeH265TransformBlockSizeFlagBitsKHR( VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_4_BIT_KHR
                                                                                                 , VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_8_BIT_KHR
                                                                                                 , VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_16_BIT_KHR
                                                                                                 , VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_32_BIT_KHR
                                                                                                 , ..
                                                                                                 )
                                                   , KHR_VIDEO_ENCODE_H265_SPEC_VERSION
                                                   , pattern KHR_VIDEO_ENCODE_H265_SPEC_VERSION
                                                   , KHR_VIDEO_ENCODE_H265_EXTENSION_NAME
                                                   , pattern KHR_VIDEO_ENCODE_H265_EXTENSION_NAME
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
                                                   , StdVideoEncodeH265WeightTableFlags(..)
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
                                                   , VideoCodecOperationFlagBitsKHR(..)
                                                   , VideoCodecOperationFlagsKHR
                                                   , StdVideoH265ChromaFormatIdc(..)
                                                   , StdVideoH265ProfileIdc(..)
                                                   , StdVideoH265LevelIdc(..)
                                                   , StdVideoH265SliceType(..)
                                                   , StdVideoH265PictureType(..)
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
                                                   , STD_VIDEO_H265_MAX_NUM_LIST_REF
                                                   , pattern STD_VIDEO_H265_MAX_NUM_LIST_REF
                                                   , STD_VIDEO_H265_MAX_CHROMA_PLANES
                                                   , pattern STD_VIDEO_H265_MAX_CHROMA_PLANES
                                                   , STD_VIDEO_H265_MAX_DPB_SIZE
                                                   , pattern STD_VIDEO_H265_MAX_DPB_SIZE
                                                   , STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS
                                                   , pattern STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS
                                                   , STD_VIDEO_H265_MAX_LONG_TERM_PICS
                                                   , pattern STD_VIDEO_H265_MAX_LONG_TERM_PICS
                                                   , STD_VIDEO_H265_MAX_DELTA_POC
                                                   , pattern STD_VIDEO_H265_MAX_DELTA_POC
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
import Vulkan.Core10.FundamentalTypes (Extent2D)
import Vulkan.Core10.FundamentalTypes (Flags)
import Vulkan.Core10.Query (QueryPoolCreateInfo)
import Vulkan.Video.H265Encode (StdVideoEncodeH265PictureInfo)
import Vulkan.Video.H265Encode (StdVideoEncodeH265ReferenceInfo)
import Vulkan.Video.H265Encode (StdVideoEncodeH265SliceSegmentHeader)
import Vulkan.Video.H265 (StdVideoH265LevelIdc)
import Vulkan.Video.H265 (StdVideoH265PictureParameterSet)
import Vulkan.Video.H265 (StdVideoH265ProfileIdc)
import Vulkan.Video.H265 (StdVideoH265SequenceParameterSet)
import Vulkan.Video.H265 (StdVideoH265VideoParameterSet)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_DPB_SLOT_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_GOP_REMAINING_FRAME_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_NALU_SLICE_SEGMENT_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_PICTURE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_PROFILE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_QUALITY_LEVEL_PROPERTIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_RATE_CONTROL_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_RATE_CONTROL_LAYER_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_ADD_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_FEEDBACK_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_GET_INFO_KHR))
import Vulkan.Video.H265 (STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE)
import Vulkan.Video.H265 (STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_COLS_LIST_SIZE)
import Vulkan.Video.H265 (STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_ROWS_LIST_SIZE)
import Vulkan.Video.H265 (STD_VIDEO_H265_CPB_CNT_LIST_SIZE)
import Vulkan.Video.H265 (STD_VIDEO_H265_MAX_CHROMA_PLANES)
import Vulkan.Video.H265 (STD_VIDEO_H265_MAX_DELTA_POC)
import Vulkan.Video.H265 (STD_VIDEO_H265_MAX_DPB_SIZE)
import Vulkan.Video.H265 (STD_VIDEO_H265_MAX_LONG_TERM_PICS)
import Vulkan.Video.H265 (STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS)
import Vulkan.Video.H265 (STD_VIDEO_H265_MAX_NUM_LIST_REF)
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
import Vulkan.Video.H265Encode (StdVideoEncodeH265LongTermRefPics(..))
import Vulkan.Video.H265Encode (StdVideoEncodeH265PictureInfo(..))
import Vulkan.Video.H265Encode (StdVideoEncodeH265PictureInfoFlags(..))
import Vulkan.Video.H265Encode (StdVideoEncodeH265ReferenceInfo(..))
import Vulkan.Video.H265Encode (StdVideoEncodeH265ReferenceInfoFlags(..))
import Vulkan.Video.H265Encode (StdVideoEncodeH265ReferenceListsInfo(..))
import Vulkan.Video.H265Encode (StdVideoEncodeH265ReferenceListsInfoFlags(..))
import Vulkan.Video.H265Encode (StdVideoEncodeH265SliceSegmentHeader(..))
import Vulkan.Video.H265Encode (StdVideoEncodeH265SliceSegmentHeaderFlags(..))
import Vulkan.Video.H265Encode (StdVideoEncodeH265WeightTable(..))
import Vulkan.Video.H265Encode (StdVideoEncodeH265WeightTableFlags(..))
import Vulkan.Video.H265 (StdVideoH265AspectRatioIdc(..))
import Vulkan.Video.H265 (StdVideoH265ChromaFormatIdc(..))
import Vulkan.Video.H265 (StdVideoH265DecPicBufMgr(..))
import Vulkan.Video.H265 (StdVideoH265HrdFlags(..))
import Vulkan.Video.H265 (StdVideoH265HrdParameters(..))
import Vulkan.Video.H265 (StdVideoH265LevelIdc(..))
import Vulkan.Video.H265 (StdVideoH265LongTermRefPicsSps(..))
import Vulkan.Video.H265 (StdVideoH265PictureParameterSet(..))
import Vulkan.Video.H265 (StdVideoH265PictureType(..))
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
import Vulkan.Video.H265 (StdVideoH265SliceType(..))
import Vulkan.Video.H265 (StdVideoH265SpsFlags(..))
import Vulkan.Video.H265 (StdVideoH265SpsVuiFlags(..))
import Vulkan.Video.H265 (StdVideoH265SubLayerHrdParameters(..))
import Vulkan.Video.H265 (StdVideoH265VideoParameterSet(..))
import Vulkan.Video.H265 (StdVideoH265VpsFlags(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodecOperationFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodecOperationFlagsKHR)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_CHROMA_QP_OFFSET_LIST_SIZE)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_COLS_LIST_SIZE)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_CHROMA_QP_OFFSET_TILE_ROWS_LIST_SIZE)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_CPB_CNT_LIST_SIZE)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_MAX_CHROMA_PLANES)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_MAX_DELTA_POC)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_MAX_DPB_SIZE)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_MAX_LONG_TERM_PICS)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_MAX_LONG_TERM_REF_PICS_SPS)
import Vulkan.Video.H265 (pattern STD_VIDEO_H265_MAX_NUM_LIST_REF)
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
-- | VkVideoEncodeH265CapabilitiesKHR - Structure describing H.265 encode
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.FundamentalTypes.Extent2D',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeH265CapabilityFlagsKHR', 'VideoEncodeH265CtbSizeFlagsKHR',
-- 'VideoEncodeH265StdFlagsKHR',
-- 'VideoEncodeH265TransformBlockSizeFlagsKHR'
data VideoEncodeH265CapabilitiesKHR = VideoEncodeH265CapabilitiesKHR
  { -- | @flags@ is a bitmask of 'VideoEncodeH265CapabilityFlagBitsKHR'
    -- indicating supported H.265 encoding capabilities.
    flags :: VideoEncodeH265CapabilityFlagsKHR
  , -- | @maxLevelIdc@ is a 'Vulkan.Video.H265.StdVideoH265LevelIdc' value
    -- indicating the maximum H.265 level supported by the profile, where enum
    -- constant @STD_VIDEO_H265_LEVEL_IDC_\<major>_\<minor>@ identifies H.265
    -- level @\<major>.\<minor>@ as defined in section A.4 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>.
    maxLevelIdc :: StdVideoH265LevelIdc
  , -- | @maxSliceSegmentCount@ indicates the maximum number of slice segments
    -- that /can/ be encoded for a single picture. Further restrictions /may/
    -- apply to the number of slice segments that /can/ be encoded for a single
    -- picture depending on other capabilities and codec-specific rules.
    maxSliceSegmentCount :: Word32
  , -- | @maxTiles@ indicates the maximum number of H.265 tile columns and rows,
    -- as defined in sections 3.175 and 3.176 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>
    -- that /can/ be encoded for a single picture. Further restrictions /may/
    -- apply to the number of H.265 tiles that /can/ be encoded for a single
    -- picture depending on other capabilities and codec-specific rules.
    maxTiles :: Extent2D
  , -- | @ctbSizes@ is a bitmask of 'VideoEncodeH265CtbSizeFlagBitsKHR'
    -- describing the supported CTB sizes.
    ctbSizes :: VideoEncodeH265CtbSizeFlagsKHR
  , -- | @transformBlockSizes@ is a bitmask of
    -- 'VideoEncodeH265TransformBlockSizeFlagBitsKHR' describing the supported
    -- transform block sizes.
    transformBlockSizes :: VideoEncodeH265TransformBlockSizeFlagsKHR
  , -- | @maxPPictureL0ReferenceCount@ indicates the maximum number of reference
    -- pictures the implementation supports in the reference list L0 for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-p-pic P pictures>.
    --
    -- As implementations /may/
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-overrides override>
    -- the reference lists, @maxPPictureL0ReferenceCount@ does not limit the
    -- number of elements that the application /can/ specify in the L0
    -- reference list for P pictures. However, if @maxPPictureL0ReferenceCount@
    -- is zero, then the use of P pictures is not allowed. In case of H.265
    -- encoding, pictures /can/ be encoded using only forward prediction even
    -- if P pictures are not supported, as the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>
    -- supports /generalized P & B frames/ (also known as low delay B frames)
    -- whereas B frames /can/ refer to past frames through both the L0 and L1
    -- reference lists.
    maxPPictureL0ReferenceCount :: Word32
  , -- | @maxBPictureL0ReferenceCount@ indicates the maximum number of reference
    -- pictures the implementation supports in the reference list L0 for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-b-pic B pictures>.
    maxBPictureL0ReferenceCount :: Word32
  , -- | @maxL1ReferenceCount@ indicates the maximum number of reference pictures
    -- the implementation supports in the reference list L1 if encoding of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-b-pic B pictures>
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
  , -- | @maxSubLayerCount@ indicates the maximum number of H.265 sub-layers
    -- supported by the implementation.
    maxSubLayerCount :: Word32
  , -- | @expectDyadicTemporalSubLayerPattern@ indicates that the
    -- implementation’s rate control algorithms expect the application to use a
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-layer-pattern-dyadic dyadic temporal sub-layer pattern>
    -- when encoding multiple temporal sub-layers.
    expectDyadicTemporalSubLayerPattern :: Bool
  , -- | @minQp@ indicates the minimum QP value supported.
    minQp :: Int32
  , -- | @maxQp@ indicates the maximum QP value supported.
    maxQp :: Int32
  , -- | @prefersGopRemainingFrames@ indicates that the implementation’s rate
    -- control algorithm prefers the application to specify the number of
    -- frames of each type
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-gop-remaining-frames remaining>
    -- in the current
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-gop group of pictures>
    -- when beginning a
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-coding-scope video coding scope>.
    prefersGopRemainingFrames :: Bool
  , -- | @requiresGopRemainingFrames@ indicates that the implementation’s rate
    -- control algorithm requires the application to specify the number of
    -- frames of each type
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-gop-remaining-frames remaining>
    -- in the current
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-gop group of pictures>
    -- when beginning a
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-coding-scope video coding scope>.
    requiresGopRemainingFrames :: Bool
  , -- | @stdSyntaxFlags@ is a bitmask of 'VideoEncodeH265StdFlagBitsKHR'
    -- indicating capabilities related to H.265 syntax elements.
    stdSyntaxFlags :: VideoEncodeH265StdFlagsKHR
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH265CapabilitiesKHR)
#endif
deriving instance Show VideoEncodeH265CapabilitiesKHR

instance ToCStruct VideoEncodeH265CapabilitiesKHR where
  withCStruct x f = allocaBytes 88 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH265CapabilitiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeH265CapabilityFlagsKHR)) (flags)
    poke ((p `plusPtr` 20 :: Ptr StdVideoH265LevelIdc)) (maxLevelIdc)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (maxSliceSegmentCount)
    poke ((p `plusPtr` 28 :: Ptr Extent2D)) (maxTiles)
    poke ((p `plusPtr` 36 :: Ptr VideoEncodeH265CtbSizeFlagsKHR)) (ctbSizes)
    poke ((p `plusPtr` 40 :: Ptr VideoEncodeH265TransformBlockSizeFlagsKHR)) (transformBlockSizes)
    poke ((p `plusPtr` 44 :: Ptr Word32)) (maxPPictureL0ReferenceCount)
    poke ((p `plusPtr` 48 :: Ptr Word32)) (maxBPictureL0ReferenceCount)
    poke ((p `plusPtr` 52 :: Ptr Word32)) (maxL1ReferenceCount)
    poke ((p `plusPtr` 56 :: Ptr Word32)) (maxSubLayerCount)
    poke ((p `plusPtr` 60 :: Ptr Bool32)) (boolToBool32 (expectDyadicTemporalSubLayerPattern))
    poke ((p `plusPtr` 64 :: Ptr Int32)) (minQp)
    poke ((p `plusPtr` 68 :: Ptr Int32)) (maxQp)
    poke ((p `plusPtr` 72 :: Ptr Bool32)) (boolToBool32 (prefersGopRemainingFrames))
    poke ((p `plusPtr` 76 :: Ptr Bool32)) (boolToBool32 (requiresGopRemainingFrames))
    poke ((p `plusPtr` 80 :: Ptr VideoEncodeH265StdFlagsKHR)) (stdSyntaxFlags)
    f
  cStructSize = 88
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeH265CapabilityFlagsKHR)) (zero)
    poke ((p `plusPtr` 20 :: Ptr StdVideoH265LevelIdc)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 28 :: Ptr Extent2D)) (zero)
    poke ((p `plusPtr` 36 :: Ptr VideoEncodeH265CtbSizeFlagsKHR)) (zero)
    poke ((p `plusPtr` 40 :: Ptr VideoEncodeH265TransformBlockSizeFlagsKHR)) (zero)
    poke ((p `plusPtr` 44 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 48 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 52 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 56 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 60 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 64 :: Ptr Int32)) (zero)
    poke ((p `plusPtr` 68 :: Ptr Int32)) (zero)
    poke ((p `plusPtr` 72 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 76 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 80 :: Ptr VideoEncodeH265StdFlagsKHR)) (zero)
    f

instance FromCStruct VideoEncodeH265CapabilitiesKHR where
  peekCStruct p = do
    flags <- peek @VideoEncodeH265CapabilityFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeH265CapabilityFlagsKHR))
    maxLevelIdc <- peek @StdVideoH265LevelIdc ((p `plusPtr` 20 :: Ptr StdVideoH265LevelIdc))
    maxSliceSegmentCount <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    maxTiles <- peekCStruct @Extent2D ((p `plusPtr` 28 :: Ptr Extent2D))
    ctbSizes <- peek @VideoEncodeH265CtbSizeFlagsKHR ((p `plusPtr` 36 :: Ptr VideoEncodeH265CtbSizeFlagsKHR))
    transformBlockSizes <- peek @VideoEncodeH265TransformBlockSizeFlagsKHR ((p `plusPtr` 40 :: Ptr VideoEncodeH265TransformBlockSizeFlagsKHR))
    maxPPictureL0ReferenceCount <- peek @Word32 ((p `plusPtr` 44 :: Ptr Word32))
    maxBPictureL0ReferenceCount <- peek @Word32 ((p `plusPtr` 48 :: Ptr Word32))
    maxL1ReferenceCount <- peek @Word32 ((p `plusPtr` 52 :: Ptr Word32))
    maxSubLayerCount <- peek @Word32 ((p `plusPtr` 56 :: Ptr Word32))
    expectDyadicTemporalSubLayerPattern <- peek @Bool32 ((p `plusPtr` 60 :: Ptr Bool32))
    minQp <- peek @Int32 ((p `plusPtr` 64 :: Ptr Int32))
    maxQp <- peek @Int32 ((p `plusPtr` 68 :: Ptr Int32))
    prefersGopRemainingFrames <- peek @Bool32 ((p `plusPtr` 72 :: Ptr Bool32))
    requiresGopRemainingFrames <- peek @Bool32 ((p `plusPtr` 76 :: Ptr Bool32))
    stdSyntaxFlags <- peek @VideoEncodeH265StdFlagsKHR ((p `plusPtr` 80 :: Ptr VideoEncodeH265StdFlagsKHR))
    pure $ VideoEncodeH265CapabilitiesKHR
             flags
             maxLevelIdc
             maxSliceSegmentCount
             maxTiles
             ctbSizes
             transformBlockSizes
             maxPPictureL0ReferenceCount
             maxBPictureL0ReferenceCount
             maxL1ReferenceCount
             maxSubLayerCount
             (bool32ToBool expectDyadicTemporalSubLayerPattern)
             minQp
             maxQp
             (bool32ToBool prefersGopRemainingFrames)
             (bool32ToBool requiresGopRemainingFrames)
             stdSyntaxFlags

instance Storable VideoEncodeH265CapabilitiesKHR where
  sizeOf ~_ = 88
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH265CapabilitiesKHR where
  zero = VideoEncodeH265CapabilitiesKHR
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


-- | VkVideoEncodeH265QualityLevelPropertiesKHR - Structure describing the
-- H.265 encode quality level properties
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeQualityLevelPropertiesKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeH265QpKHR', 'VideoEncodeH265RateControlFlagsKHR'
data VideoEncodeH265QualityLevelPropertiesKHR = VideoEncodeH265QualityLevelPropertiesKHR
  { -- | @preferredRateControlFlags@ is a bitmask of
    -- 'VideoEncodeH265RateControlFlagBitsKHR' values indicating the preferred
    -- flags to use for 'VideoEncodeH265RateControlInfoKHR'::@flags@.
    preferredRateControlFlags :: VideoEncodeH265RateControlFlagsKHR
  , -- | @preferredGopFrameCount@ indicates the preferred value to use for
    -- 'VideoEncodeH265RateControlInfoKHR'::@gopFrameCount@.
    preferredGopFrameCount :: Word32
  , -- | @preferredIdrPeriod@ indicates the preferred value to use for
    -- 'VideoEncodeH265RateControlInfoKHR'::@idrPeriod@.
    preferredIdrPeriod :: Word32
  , -- | @preferredConsecutiveBFrameCount@ indicates the preferred value to use
    -- for 'VideoEncodeH265RateControlInfoKHR'::@consecutiveBFrameCount@.
    preferredConsecutiveBFrameCount :: Word32
  , -- | @preferredSubLayerCount@ indicates the preferred value to use for
    -- 'VideoEncodeH265RateControlInfoKHR'::@subLayerCount@.
    preferredSubLayerCount :: Word32
  , -- | @preferredConstantQp@ indicates the preferred values to use for
    -- 'VideoEncodeH265NaluSliceSegmentInfoKHR'::@constantQp@ for each picture
    -- type when using
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
    -- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR'.
    preferredConstantQp :: VideoEncodeH265QpKHR
  , -- | @preferredMaxL0ReferenceCount@ indicates the preferred maximum number of
    -- reference pictures to use in the reference list L0.
    preferredMaxL0ReferenceCount :: Word32
  , -- | @preferredMaxL1ReferenceCount@ indicates the preferred maximum number of
    -- reference pictures to use in the reference list L1.
    preferredMaxL1ReferenceCount :: Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH265QualityLevelPropertiesKHR)
#endif
deriving instance Show VideoEncodeH265QualityLevelPropertiesKHR

instance ToCStruct VideoEncodeH265QualityLevelPropertiesKHR where
  withCStruct x f = allocaBytes 56 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH265QualityLevelPropertiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_QUALITY_LEVEL_PROPERTIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeH265RateControlFlagsKHR)) (preferredRateControlFlags)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (preferredGopFrameCount)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (preferredIdrPeriod)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (preferredConsecutiveBFrameCount)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (preferredSubLayerCount)
    poke ((p `plusPtr` 36 :: Ptr VideoEncodeH265QpKHR)) (preferredConstantQp)
    poke ((p `plusPtr` 48 :: Ptr Word32)) (preferredMaxL0ReferenceCount)
    poke ((p `plusPtr` 52 :: Ptr Word32)) (preferredMaxL1ReferenceCount)
    f
  cStructSize = 56
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_QUALITY_LEVEL_PROPERTIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeH265RateControlFlagsKHR)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 36 :: Ptr VideoEncodeH265QpKHR)) (zero)
    poke ((p `plusPtr` 48 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 52 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeH265QualityLevelPropertiesKHR where
  peekCStruct p = do
    preferredRateControlFlags <- peek @VideoEncodeH265RateControlFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeH265RateControlFlagsKHR))
    preferredGopFrameCount <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    preferredIdrPeriod <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    preferredConsecutiveBFrameCount <- peek @Word32 ((p `plusPtr` 28 :: Ptr Word32))
    preferredSubLayerCount <- peek @Word32 ((p `plusPtr` 32 :: Ptr Word32))
    preferredConstantQp <- peekCStruct @VideoEncodeH265QpKHR ((p `plusPtr` 36 :: Ptr VideoEncodeH265QpKHR))
    preferredMaxL0ReferenceCount <- peek @Word32 ((p `plusPtr` 48 :: Ptr Word32))
    preferredMaxL1ReferenceCount <- peek @Word32 ((p `plusPtr` 52 :: Ptr Word32))
    pure $ VideoEncodeH265QualityLevelPropertiesKHR
             preferredRateControlFlags
             preferredGopFrameCount
             preferredIdrPeriod
             preferredConsecutiveBFrameCount
             preferredSubLayerCount
             preferredConstantQp
             preferredMaxL0ReferenceCount
             preferredMaxL1ReferenceCount

instance Storable VideoEncodeH265QualityLevelPropertiesKHR where
  sizeOf ~_ = 56
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH265QualityLevelPropertiesKHR where
  zero = VideoEncodeH265QualityLevelPropertiesKHR
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero


-- | VkVideoEncodeH265SessionCreateInfoKHR - Structure specifies H.265 encode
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeH265SessionCreateInfoKHR = VideoEncodeH265SessionCreateInfoKHR
  { -- | @useMaxLevelIdc@ indicates whether the value of @maxLevelIdc@ should be
    -- used by the implementation. When it is
    -- 'Vulkan.Core10.FundamentalTypes.FALSE', the implementation ignores the
    -- value of @maxLevelIdc@ and uses the value of
    -- 'VideoEncodeH265CapabilitiesKHR'::@maxLevelIdc@, as reported by
    -- 'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
    -- for the video profile.
    useMaxLevelIdc :: Bool
  , -- | @maxLevelIdc@ is a 'Vulkan.Video.H265.StdVideoH265LevelIdc' value
    -- specifying the upper bound on the H.265 level for the video bitstreams
    -- produced by the created video session, where enum constant
    -- @STD_VIDEO_H265_LEVEL_IDC_\<major>_\<minor>@ identifies H.265 level
    -- @\<major>.\<minor>@ as defined in section A.4 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>.
    maxLevelIdc :: StdVideoH265LevelIdc
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH265SessionCreateInfoKHR)
#endif
deriving instance Show VideoEncodeH265SessionCreateInfoKHR

instance ToCStruct VideoEncodeH265SessionCreateInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH265SessionCreateInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (useMaxLevelIdc))
    poke ((p `plusPtr` 20 :: Ptr StdVideoH265LevelIdc)) (maxLevelIdc)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 20 :: Ptr StdVideoH265LevelIdc)) (zero)
    f

instance FromCStruct VideoEncodeH265SessionCreateInfoKHR where
  peekCStruct p = do
    useMaxLevelIdc <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    maxLevelIdc <- peek @StdVideoH265LevelIdc ((p `plusPtr` 20 :: Ptr StdVideoH265LevelIdc))
    pure $ VideoEncodeH265SessionCreateInfoKHR
             (bool32ToBool useMaxLevelIdc) maxLevelIdc

instance Storable VideoEncodeH265SessionCreateInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH265SessionCreateInfoKHR where
  zero = VideoEncodeH265SessionCreateInfoKHR
           zero
           zero


-- | VkVideoEncodeH265SessionParametersAddInfoKHR - Structure specifies H.265
-- encoder parameter set information
--
-- = Description
--
-- This structure /can/ be specified in the following places:
--
-- -   In the @pParametersAddInfo@ member of the
--     'VideoEncodeH265SessionParametersCreateInfoKHR' structure specified
--     in the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR'
--     used to create a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-parameters video session parameters>
--     object. In this case, if the video codec operation the video session
--     parameters object is created with is
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     then it defines the set of initial parameters to add to the created
--     object (see
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#creating-video-session-parameters Creating Video Session Parameters>).
--
-- -   In the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersUpdateInfoKHR'.
--     In this case, if the video codec operation the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-parameters video session parameters>
--     object to be updated was created with is
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     then it defines the set of parameters to add to it (see
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-parameters-update Updating Video Session Parameters>).
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeH265SessionParametersAddInfoKHR-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_ADD_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeH265SessionParametersAddInfoKHR-pStdVPSs-parameter#
--     If @stdVPSCount@ is not @0@, and @pStdVPSs@ is not @NULL@,
--     @pStdVPSs@ /must/ be a valid pointer to an array of @stdVPSCount@
--     'Vulkan.Video.H265.StdVideoH265VideoParameterSet' values
--
-- -   #VUID-VkVideoEncodeH265SessionParametersAddInfoKHR-pStdSPSs-parameter#
--     If @stdSPSCount@ is not @0@, and @pStdSPSs@ is not @NULL@,
--     @pStdSPSs@ /must/ be a valid pointer to an array of @stdSPSCount@
--     'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' values
--
-- -   #VUID-VkVideoEncodeH265SessionParametersAddInfoKHR-pStdPPSs-parameter#
--     If @stdPPSCount@ is not @0@, and @pStdPPSs@ is not @NULL@,
--     @pStdPPSs@ /must/ be a valid pointer to an array of @stdPPSCount@
--     'Vulkan.Video.H265.StdVideoH265PictureParameterSet' values
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersUpdateInfoKHR'
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeH265SessionParametersAddInfoKHR-None-06438# The
--     @vps_video_parameter_set_id@ member of each
--     'Vulkan.Video.H265.StdVideoH265VideoParameterSet' structure
--     specified in the elements of @pStdVPSs@ /must/ be unique within
--     @pStdVPSs@
--
-- -   #VUID-VkVideoEncodeH265SessionParametersAddInfoKHR-None-06439# The
--     pair constructed from the @sps_video_parameter_set_id@ and
--     @sps_seq_parameter_set_id@ members of each
--     'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' structure
--     specified in the elements of @pStdSPSs@ /must/ be unique within
--     @pStdSPSs@
--
-- -   #VUID-VkVideoEncodeH265SessionParametersAddInfoKHR-None-06440# The
--     triplet constructed from the @sps_video_parameter_set_id@,
--     @pps_seq_parameter_set_id@, and @pps_pic_parameter_set_id@ members
--     of each 'Vulkan.Video.H265.StdVideoH265PictureParameterSet'
--     structure specified in the elements of @pStdPPSs@ /must/ be unique
--     within @pStdPPSs@
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeH265SessionParametersCreateInfoKHR'
data VideoEncodeH265SessionParametersAddInfoKHR = VideoEncodeH265SessionParametersAddInfoKHR
  { -- | @stdVPSCount@ is the number of elements in the @pStdVPSs@ array.
    stdVPSCount :: Word32
  , -- | @pStdVPSs@ is a pointer to an array of
    -- 'Vulkan.Video.H265.StdVideoH265VideoParameterSet' structures describing
    -- the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-vps H.265 VPS>
    -- entries to add.
    stdVPSs :: Vector StdVideoH265VideoParameterSet
  , -- | @stdSPSCount@ is the number of elements in the @pStdSPSs@ array.
    stdSPSCount :: Word32
  , -- | @pStdSPSs@ is a pointer to an array of
    -- 'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' structures
    -- describing the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-sps H.265 SPS>
    -- entries to add.
    stdSPSs :: Vector StdVideoH265SequenceParameterSet
  , -- | @stdPPSCount@ is the number of elements in the @pStdPPSs@ array.
    stdPPSCount :: Word32
  , -- | @pStdPPSs@ is a pointer to an array of
    -- 'Vulkan.Video.H265.StdVideoH265PictureParameterSet' structures
    -- describing the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps H.265 PPS>
    -- entries to add.
    stdPPSs :: Vector StdVideoH265PictureParameterSet
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH265SessionParametersAddInfoKHR)
#endif
deriving instance Show VideoEncodeH265SessionParametersAddInfoKHR

instance ToCStruct VideoEncodeH265SessionParametersAddInfoKHR where
  withCStruct x f = allocaBytes 64 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH265SessionParametersAddInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_ADD_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    let pStdVPSsLength = Data.Vector.length $ (stdVPSs)
    stdVPSCount'' <- lift $ if (stdVPSCount) == 0
      then pure $ fromIntegral pStdVPSsLength
      else do
        unless (fromIntegral pStdVPSsLength == (stdVPSCount) || pStdVPSsLength == 0) $
          throwIO $ IOError Nothing InvalidArgument "" "pStdVPSs must be empty or have 'stdVPSCount' elements" Nothing Nothing
        pure (stdVPSCount)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word32)) (stdVPSCount'')
    pStdVPSs'' <- if Data.Vector.null (stdVPSs)
      then pure nullPtr
      else do
        pPStdVPSs <- ContT $ allocaBytes @StdVideoH265VideoParameterSet (((Data.Vector.length (stdVPSs))) * 48)
        Data.Vector.imapM_ (\i e -> ContT $ pokeCStruct (pPStdVPSs `plusPtr` (48 * (i)) :: Ptr StdVideoH265VideoParameterSet) (e) . ($ ())) ((stdVPSs))
        pure $ pPStdVPSs
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoH265VideoParameterSet))) pStdVPSs''
    let pStdSPSsLength = Data.Vector.length $ (stdSPSs)
    stdSPSCount'' <- lift $ if (stdSPSCount) == 0
      then pure $ fromIntegral pStdSPSsLength
      else do
        unless (fromIntegral pStdSPSsLength == (stdSPSCount) || pStdSPSsLength == 0) $
          throwIO $ IOError Nothing InvalidArgument "" "pStdSPSs must be empty or have 'stdSPSCount' elements" Nothing Nothing
        pure (stdSPSCount)
    lift $ poke ((p `plusPtr` 32 :: Ptr Word32)) (stdSPSCount'')
    pStdSPSs'' <- if Data.Vector.null (stdSPSs)
      then pure nullPtr
      else do
        pPStdSPSs <- ContT $ allocaBytes @StdVideoH265SequenceParameterSet (((Data.Vector.length (stdSPSs))) * 112)
        Data.Vector.imapM_ (\i e -> ContT $ pokeCStruct (pPStdSPSs `plusPtr` (112 * (i)) :: Ptr StdVideoH265SequenceParameterSet) (e) . ($ ())) ((stdSPSs))
        pure $ pPStdSPSs
    lift $ poke ((p `plusPtr` 40 :: Ptr (Ptr StdVideoH265SequenceParameterSet))) pStdSPSs''
    let pStdPPSsLength = Data.Vector.length $ (stdPPSs)
    stdPPSCount'' <- lift $ if (stdPPSCount) == 0
      then pure $ fromIntegral pStdPPSsLength
      else do
        unless (fromIntegral pStdPPSsLength == (stdPPSCount) || pStdPPSsLength == 0) $
          throwIO $ IOError Nothing InvalidArgument "" "pStdPPSs must be empty or have 'stdPPSCount' elements" Nothing Nothing
        pure (stdPPSCount)
    lift $ poke ((p `plusPtr` 48 :: Ptr Word32)) (stdPPSCount'')
    pStdPPSs'' <- if Data.Vector.null (stdPPSs)
      then pure nullPtr
      else do
        pPStdPPSs <- ContT $ allocaBytes @StdVideoH265PictureParameterSet (((Data.Vector.length (stdPPSs))) * 144)
        Data.Vector.imapM_ (\i e -> ContT $ pokeCStruct (pPStdPPSs `plusPtr` (144 * (i)) :: Ptr StdVideoH265PictureParameterSet) (e) . ($ ())) ((stdPPSs))
        pure $ pPStdPPSs
    lift $ poke ((p `plusPtr` 56 :: Ptr (Ptr StdVideoH265PictureParameterSet))) pStdPPSs''
    lift $ f
  cStructSize = 64
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_ADD_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    f

instance FromCStruct VideoEncodeH265SessionParametersAddInfoKHR where
  peekCStruct p = do
    stdVPSCount <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    pStdVPSs <- peek @(Ptr StdVideoH265VideoParameterSet) ((p `plusPtr` 24 :: Ptr (Ptr StdVideoH265VideoParameterSet)))
    let pStdVPSsLength = if pStdVPSs == nullPtr then 0 else (fromIntegral stdVPSCount)
    pStdVPSs' <- generateM pStdVPSsLength (\i -> peekCStruct @StdVideoH265VideoParameterSet ((pStdVPSs `advancePtrBytes` (48 * (i)) :: Ptr StdVideoH265VideoParameterSet)))
    stdSPSCount <- peek @Word32 ((p `plusPtr` 32 :: Ptr Word32))
    pStdSPSs <- peek @(Ptr StdVideoH265SequenceParameterSet) ((p `plusPtr` 40 :: Ptr (Ptr StdVideoH265SequenceParameterSet)))
    let pStdSPSsLength = if pStdSPSs == nullPtr then 0 else (fromIntegral stdSPSCount)
    pStdSPSs' <- generateM pStdSPSsLength (\i -> peekCStruct @StdVideoH265SequenceParameterSet ((pStdSPSs `advancePtrBytes` (112 * (i)) :: Ptr StdVideoH265SequenceParameterSet)))
    stdPPSCount <- peek @Word32 ((p `plusPtr` 48 :: Ptr Word32))
    pStdPPSs <- peek @(Ptr StdVideoH265PictureParameterSet) ((p `plusPtr` 56 :: Ptr (Ptr StdVideoH265PictureParameterSet)))
    let pStdPPSsLength = if pStdPPSs == nullPtr then 0 else (fromIntegral stdPPSCount)
    pStdPPSs' <- generateM pStdPPSsLength (\i -> peekCStruct @StdVideoH265PictureParameterSet ((pStdPPSs `advancePtrBytes` (144 * (i)) :: Ptr StdVideoH265PictureParameterSet)))
    pure $ VideoEncodeH265SessionParametersAddInfoKHR
             stdVPSCount pStdVPSs' stdSPSCount pStdSPSs' stdPPSCount pStdPPSs'

instance Zero VideoEncodeH265SessionParametersAddInfoKHR where
  zero = VideoEncodeH265SessionParametersAddInfoKHR
           zero
           mempty
           zero
           mempty
           zero
           mempty


-- | VkVideoEncodeH265SessionParametersCreateInfoKHR - Structure specifies
-- H.265 encoder parameter set information
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeH265SessionParametersCreateInfoKHR-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeH265SessionParametersCreateInfoKHR-pParametersAddInfo-parameter#
--     If @pParametersAddInfo@ is not @NULL@, @pParametersAddInfo@ /must/
--     be a valid pointer to a valid
--     'VideoEncodeH265SessionParametersAddInfoKHR' structure
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeH265SessionParametersAddInfoKHR'
data VideoEncodeH265SessionParametersCreateInfoKHR = VideoEncodeH265SessionParametersCreateInfoKHR
  { -- | @maxStdVPSCount@ is the maximum number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-vps H.265 VPS>
    -- entries the created 'Vulkan.Video.Handles.VideoSessionParametersKHR'
    -- /can/ contain.
    maxStdVPSCount :: Word32
  , -- | @maxStdSPSCount@ is the maximum number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-sps H.265 SPS>
    -- entries the created 'Vulkan.Video.Handles.VideoSessionParametersKHR'
    -- /can/ contain.
    maxStdSPSCount :: Word32
  , -- | @maxStdPPSCount@ is the maximum number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps H.265 PPS>
    -- entries the created 'Vulkan.Video.Handles.VideoSessionParametersKHR'
    -- /can/ contain.
    maxStdPPSCount :: Word32
  , -- | @pParametersAddInfo@ is @NULL@ or a pointer to a
    -- 'VideoEncodeH265SessionParametersAddInfoKHR' structure specifying H.265
    -- parameters to add upon object creation.
    parametersAddInfo :: Maybe VideoEncodeH265SessionParametersAddInfoKHR
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH265SessionParametersCreateInfoKHR)
#endif
deriving instance Show VideoEncodeH265SessionParametersCreateInfoKHR

instance ToCStruct VideoEncodeH265SessionParametersCreateInfoKHR where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH265SessionParametersCreateInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_CREATE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word32)) (maxStdVPSCount)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word32)) (maxStdSPSCount)
    lift $ poke ((p `plusPtr` 24 :: Ptr Word32)) (maxStdPPSCount)
    pParametersAddInfo'' <- case (parametersAddInfo) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr VideoEncodeH265SessionParametersAddInfoKHR))) pParametersAddInfo''
    lift $ f
  cStructSize = 40
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeH265SessionParametersCreateInfoKHR where
  peekCStruct p = do
    maxStdVPSCount <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    maxStdSPSCount <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    maxStdPPSCount <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    pParametersAddInfo <- peek @(Ptr VideoEncodeH265SessionParametersAddInfoKHR) ((p `plusPtr` 32 :: Ptr (Ptr VideoEncodeH265SessionParametersAddInfoKHR)))
    pParametersAddInfo' <- maybePeek (\j -> peekCStruct @VideoEncodeH265SessionParametersAddInfoKHR (j)) pParametersAddInfo
    pure $ VideoEncodeH265SessionParametersCreateInfoKHR
             maxStdVPSCount maxStdSPSCount maxStdPPSCount pParametersAddInfo'

instance Zero VideoEncodeH265SessionParametersCreateInfoKHR where
  zero = VideoEncodeH265SessionParametersCreateInfoKHR
           zero
           zero
           zero
           Nothing


-- | VkVideoEncodeH265SessionParametersGetInfoKHR - Structure specifying
-- parameters for retrieving encoded H.265 parameter set data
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
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-vps H.265 video parameter set>
--     identified by @stdVPSId@, if @writeStdVPS@ is
--     'Vulkan.Core10.FundamentalTypes.TRUE'.
--
-- 2.  The
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-sps H.265 sequence parameter set>
--     identified by the pair constructed from @stdVPSId@ and @stdSPSId@,
--     if @writeStdSPS@ is 'Vulkan.Core10.FundamentalTypes.TRUE'.
--
-- 3.  The
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps H.265 picture parameter set>
--     identified by the triplet constructed from @stdVPSId@, @stdSPSId@,
--     and @stdPPSId@, if @writeStdPPS@ is
--     'Vulkan.Core10.FundamentalTypes.TRUE'.
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeH265SessionParametersGetInfoKHR-writeStdVPS-08290#
--     At least one of @writeStdVPS@, @writeStdSPS@, and @writeStdPPS@
--     /must/ be 'Vulkan.Core10.FundamentalTypes.TRUE'
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeH265SessionParametersGetInfoKHR-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_GET_INFO_KHR'
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeSessionParametersGetInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeH265SessionParametersGetInfoKHR = VideoEncodeH265SessionParametersGetInfoKHR
  { -- | @writeStdVPS@ indicates whether the encoded
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-vps H.265 video parameter set>
    -- identified by @stdVPSId@ is requested to be retrieved.
    writeStdVPS :: Bool
  , -- | @writeStdSPS@ indicates whether the encoded
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-sps H.265 sequence parameter set>
    -- identified by the pair constructed from @stdVPSId@ and @stdSPSId@ is
    -- requested to be retrieved.
    writeStdSPS :: Bool
  , -- | @writeStdPPS@ indicates whether the encoded
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps H.265 picture parameter set>
    -- identified by the triplet constructed from @stdVPSId@, @stdSPSId@, and
    -- @stdPPSId@ is requested to be retrieved.
    writeStdPPS :: Bool
  , -- | @stdVPSId@ specifies the H.265 video parameter set ID used to identify
    -- the retrieved H.265 video, sequence, and\/or picture parameter set(s).
    stdVPSId :: Word32
  , -- | @stdSPSId@ specifies the H.265 sequence parameter set ID used to
    -- identify the retrieved H.265 sequence and\/or picture parameter set(s)
    -- when @writeStdSPS@ and\/or @writeStdPPS@ is
    -- 'Vulkan.Core10.FundamentalTypes.TRUE'.
    stdSPSId :: Word32
  , -- | @stdPPSId@ specifies the H.265 picture parameter set ID used to identify
    -- the retrieved H.265 picture parameter set when @writeStdPPS@ is
    -- 'Vulkan.Core10.FundamentalTypes.TRUE'.
    stdPPSId :: Word32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH265SessionParametersGetInfoKHR)
#endif
deriving instance Show VideoEncodeH265SessionParametersGetInfoKHR

instance ToCStruct VideoEncodeH265SessionParametersGetInfoKHR where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH265SessionParametersGetInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_GET_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (writeStdVPS))
    poke ((p `plusPtr` 20 :: Ptr Bool32)) (boolToBool32 (writeStdSPS))
    poke ((p `plusPtr` 24 :: Ptr Bool32)) (boolToBool32 (writeStdPPS))
    poke ((p `plusPtr` 28 :: Ptr Word32)) (stdVPSId)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (stdSPSId)
    poke ((p `plusPtr` 36 :: Ptr Word32)) (stdPPSId)
    f
  cStructSize = 40
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_GET_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 20 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 24 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 28 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 36 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeH265SessionParametersGetInfoKHR where
  peekCStruct p = do
    writeStdVPS <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    writeStdSPS <- peek @Bool32 ((p `plusPtr` 20 :: Ptr Bool32))
    writeStdPPS <- peek @Bool32 ((p `plusPtr` 24 :: Ptr Bool32))
    stdVPSId <- peek @Word32 ((p `plusPtr` 28 :: Ptr Word32))
    stdSPSId <- peek @Word32 ((p `plusPtr` 32 :: Ptr Word32))
    stdPPSId <- peek @Word32 ((p `plusPtr` 36 :: Ptr Word32))
    pure $ VideoEncodeH265SessionParametersGetInfoKHR
             (bool32ToBool writeStdVPS)
             (bool32ToBool writeStdSPS)
             (bool32ToBool writeStdPPS)
             stdVPSId
             stdSPSId
             stdPPSId

instance Storable VideoEncodeH265SessionParametersGetInfoKHR where
  sizeOf ~_ = 40
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH265SessionParametersGetInfoKHR where
  zero = VideoEncodeH265SessionParametersGetInfoKHR
           zero
           zero
           zero
           zero
           zero
           zero


-- | VkVideoEncodeH265SessionParametersFeedbackInfoKHR - Structure providing
-- feedback about the requested H.265 video session parameters
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeSessionParametersFeedbackInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeH265SessionParametersFeedbackInfoKHR = VideoEncodeH265SessionParametersFeedbackInfoKHR
  { -- | @hasStdVPSOverrides@ indicates whether any of the parameters of the
    -- requested
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-vps H.265 video parameter set>,
    -- if one was requested via
    -- 'VideoEncodeH265SessionParametersGetInfoKHR'::@writeStdVPS@, were
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-overrides overridden>
    -- by the implementation.
    hasStdVPSOverrides :: Bool
  , -- | @hasStdSPSOverrides@ indicates whether any of the parameters of the
    -- requested
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-sps H.265 sequence parameter set>,
    -- if one was requested via
    -- 'VideoEncodeH265SessionParametersGetInfoKHR'::@writeStdSPS@, were
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-overrides overridden>
    -- by the implementation.
    hasStdSPSOverrides :: Bool
  , -- | @hasStdPPSOverrides@ indicates whether any of the parameters of the
    -- requested
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps H.265 picture parameter set>,
    -- if one was requested via
    -- 'VideoEncodeH265SessionParametersGetInfoKHR'::@writeStdPPS@, were
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-overrides overridden>
    -- by the implementation.
    hasStdPPSOverrides :: Bool
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH265SessionParametersFeedbackInfoKHR)
#endif
deriving instance Show VideoEncodeH265SessionParametersFeedbackInfoKHR

instance ToCStruct VideoEncodeH265SessionParametersFeedbackInfoKHR where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH265SessionParametersFeedbackInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_FEEDBACK_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (hasStdVPSOverrides))
    poke ((p `plusPtr` 20 :: Ptr Bool32)) (boolToBool32 (hasStdSPSOverrides))
    poke ((p `plusPtr` 24 :: Ptr Bool32)) (boolToBool32 (hasStdPPSOverrides))
    f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_FEEDBACK_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 20 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 24 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct VideoEncodeH265SessionParametersFeedbackInfoKHR where
  peekCStruct p = do
    hasStdVPSOverrides <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    hasStdSPSOverrides <- peek @Bool32 ((p `plusPtr` 20 :: Ptr Bool32))
    hasStdPPSOverrides <- peek @Bool32 ((p `plusPtr` 24 :: Ptr Bool32))
    pure $ VideoEncodeH265SessionParametersFeedbackInfoKHR
             (bool32ToBool hasStdVPSOverrides)
             (bool32ToBool hasStdSPSOverrides)
             (bool32ToBool hasStdPPSOverrides)

instance Storable VideoEncodeH265SessionParametersFeedbackInfoKHR where
  sizeOf ~_ = 32
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH265SessionParametersFeedbackInfoKHR where
  zero = VideoEncodeH265SessionParametersFeedbackInfoKHR
           zero
           zero
           zero


-- | VkVideoEncodeH265PictureInfoKHR - Structure specifies H.265 encode frame
-- parameters
--
-- = Description
--
-- This structure is specified in the @pNext@ chain of the
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'
-- structure passed to
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.cmdEncodeVideoKHR' to
-- specify the codec-specific picture information for an
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265 H.265 encode operation>.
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
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-picture-data-access H.265 Encode Picture Data Access>
--         section.
--
--     -   The encode input picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-picture-info H.265 picture information>
--         provided in @pStdPictureInfo@.
--
-- [Std Picture Information]
--     The members of the
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo' structure
--     pointed to by @pStdPictureInfo@ are interpreted as follows:
--
--     -   @flags.reserved@ and @reserved1@ are used only for padding
--         purposes and are otherwise ignored;
--
--     -   @flags.is_reference@ as defined in section 3.132 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   @flags.IrapPicFlag@ as defined in section 3.73 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   @flags.used_for_long_term_reference@ is used to indicate whether
--         the picture is marked as “used for long-term reference” as
--         defined in section 8.3.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   @flags.discardable_flag@ and @cross_layer_bla_flag@ as defined
--         in section F.7.4.7.1 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   @pic_type@ as defined in section 7.4.3.5 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   @sps_video_parameter_set_id@, @pps_seq_parameter_set_id@, and
--         @pps_pic_parameter_set_id@ are used to identify the active
--         parameter sets, as described below;
--
--     -   @PicOrderCntVal@ as defined in section 8.3.1 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   @TemporalId@ as defined in section 7.4.2.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   if @pRefLists@ is not @NULL@, then it is a pointer to a
--         'Vulkan.Video.H265Encode.StdVideoEncodeH265ReferenceListsInfo'
--         structure that is interpreted as follows:
--
--         -   @flags.reserved@ is used only for padding purposes and is
--             otherwise ignored;
--
--         -   @ref_pic_list_modification_flag_l0@ and
--             @ref_pic_list_modification_flag_l1@ as defined in section
--             7.4.7.2 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--         -   @num_ref_idx_l0_active_minus1@ and
--             @num_ref_idx_l1_active_minus1@ as defined in section 7.4.7.1
--             of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--         -   @RefPicList0@ and @RefPicList1@ as defined in section 8.3.4
--             of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>
--             where each element of these arrays either identifies an
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-active-reference-picture-info active reference picture>
--             using its
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--             index or contains the value
--             'Vulkan.Video.H265.STD_VIDEO_H265_NO_REFERENCE_PICTURE' to
--             indicate “no reference picture”;
--
--         -   @list_entry_l0@ and @list_entry_l1@ as defined in section
--             7.4.7.2 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   if @flags.short_term_ref_pic_set_sps_flag@ is set, then the
--         'Vulkan.Video.H265.StdVideoH265ShortTermRefPicSet' structure
--         pointed to by @pShortTermRefPicSet@ is interpreted as defined
--         for the elements of the @pShortTermRefPicSet@ array specified in
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-sps H.265 sequence parameter sets>.
--
--     -   if @flags.long_term_ref_pics_present_flag@ is set in the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-active-sps active SPS>,
--         then the
--         'Vulkan.Video.H265Encode.StdVideoEncodeH265LongTermRefPics'
--         structure pointed to by @pLongTermRefPics@ is interpreted as
--         follows:
--
--         -   @used_by_curr_pic_lt_flag@ is a bitmask where bit index i
--             corresponds to @used_by_curr_pic_lt_flag[i]@ as defined in
--             section 7.4.7.1 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--         -   all other members of
--             'Vulkan.Video.H265Encode.StdVideoEncodeH265LongTermRefPics'
--             are interpreted as defined in section 7.4.7.1 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   all other members are interpreted as defined in section 7.4.7.1
--         of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>.
--
-- Reference picture setup is controlled by the value of
-- 'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo'::@flags.is_reference@.
-- If it is set and a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-reconstructed-picture-info reconstructed picture>
-- is specified, then the latter is used as the target of picture
-- reconstruction to
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states activate>
-- the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
-- specified in @pEncodeInfo->pSetupReferenceSlot->slotIndex@. If
-- 'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo'::@flags.is_reference@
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
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo' structure
--     pointed to by @pStdPictureInfo@ are used to select the active
--     parameter sets to use from the bound video session parameters
--     object, as follows:
--
--     -   #encode-h265-active-vps# The /active VPS/ is the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-vps VPS>
--         identified by the key specified in
--         'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo'::@sps_video_parameter_set_id@.
--
--     -   #encode-h265-active-sps# The /active SPS/ is the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-sps SPS>
--         identified by the key specified by the pair constructed from
--         'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo'::@sps_video_parameter_set_id@
--         and
--         'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo'::@pps_seq_parameter_set_id@.
--
--     -   #encode-h265-active-pps# The /active PPS/ is the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps PPS>
--         identified by the key specified by the triplet constructed from
--         'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo'::@sps_video_parameter_set_id@,
--         'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo'::@pps_seq_parameter_set_id@,
--         and
--         'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo'::@pps_pic_parameter_set_id@.
--
-- H.265 encoding uses /explicit weighted sample prediction/ for a slice
-- segment, as defined in section 8.5.3.3.4 of the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>,
-- if any of the following conditions are true for the active
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps PPS>
-- and the @pStdSliceSegmentHeader@ member of the corresponding element of
-- @pNaluSliceSegmentEntries@:
--
-- -   @pStdSliceSegmentHeader->slice_type@ is
--     'Vulkan.Video.H265.STD_VIDEO_H265_SLICE_TYPE_P' and
--     @weighted_pred_flag@ is enabled in the active PPS.
--
-- -   @pStdSliceSegmentHeader->slice_type@ is
--     'Vulkan.Video.H265.STD_VIDEO_H265_SLICE_TYPE_B' and
--     @weighted_bipred_flag@ is enabled in the active PPS.
--
-- The number of H.265 tiles, as defined in section 3.174 of the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>,
-- is derived from the @num_tile_columns_minus1@ and @num_tile_rows_minus1@
-- members of the active
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps PPS>
-- as follows:
--
-- -   (@num_tile_columns_minus1@ + 1) × (@num_tile_rows_minus1@ + 1)
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeH265PictureInfoKHR-naluSliceSegmentEntryCount-08306#
--     @naluSliceSegmentEntryCount@ /must/ be between @1@ and
--     'VideoEncodeH265CapabilitiesKHR'::@maxSliceSegmentCount@, inclusive,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile
--
-- -   #VUID-VkVideoEncodeH265PictureInfoKHR-flags-08323# If
--     'VideoEncodeH265CapabilitiesKHR'::@flags@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile, does not include
--     'VIDEO_ENCODE_H265_CAPABILITY_MULTIPLE_TILES_PER_SLICE_SEGMENT_BIT_KHR',
--     then @naluSliceSegmentEntryCount@ /must/ be greater than or equal to
--     the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-tile-count number of H.265 tiles in the picture>
--
-- -   #VUID-VkVideoEncodeH265PictureInfoKHR-flags-08324# If
--     'VideoEncodeH265CapabilitiesKHR'::@flags@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile, does not include
--     'VIDEO_ENCODE_H265_CAPABILITY_MULTIPLE_SLICE_SEGMENTS_PER_TILE_BIT_KHR',
--     then @naluSliceSegmentEntryCount@ /must/ be less than or equal to
--     the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-tile-count number of H.265 tiles in the picture>
--
-- -   #VUID-VkVideoEncodeH265PictureInfoKHR-flags-08316# If
--     'VideoEncodeH265CapabilitiesKHR'::@flags@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile, does not include
--     'VIDEO_ENCODE_H265_CAPABILITY_PREDICTION_WEIGHT_TABLE_GENERATED_BIT_KHR'
--     and the slice segment corresponding to any element of
--     @pNaluSliceSegmentEntries@ uses
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-weighted-pred explicit weighted sample prediction>,
--     then
--     'VideoEncodeH265NaluSliceSegmentInfoKHR'::@pStdSliceSegmentHeader->pWeightTable@
--     /must/ not be @NULL@ for that element of @pNaluSliceSegmentEntries@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeH265PictureInfoKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_PICTURE_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeH265PictureInfoKHR-pNaluSliceSegmentEntries-parameter#
--     @pNaluSliceSegmentEntries@ /must/ be a valid pointer to an array of
--     @naluSliceSegmentEntryCount@ valid
--     'VideoEncodeH265NaluSliceSegmentInfoKHR' structures
--
-- -   #VUID-VkVideoEncodeH265PictureInfoKHR-pStdPictureInfo-parameter#
--     @pStdPictureInfo@ /must/ be a valid pointer to a valid
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo' value
--
-- -   #VUID-VkVideoEncodeH265PictureInfoKHR-naluSliceSegmentEntryCount-arraylength#
--     @naluSliceSegmentEntryCount@ /must/ be greater than @0@
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeH265NaluSliceSegmentInfoKHR'
data VideoEncodeH265PictureInfoKHR = VideoEncodeH265PictureInfoKHR
  { -- | @pNaluSliceSegmentEntries@ is a pointer to an array of
    -- @naluSliceSegmentEntryCount@ 'VideoEncodeH265NaluSliceSegmentInfoKHR'
    -- structures specifying the parameters of the individual H.265 slice
    -- segments to encode for the input picture.
    naluSliceSegmentEntries :: Vector VideoEncodeH265NaluSliceSegmentInfoKHR
  , -- | @pStdPictureInfo@ is a pointer to a
    -- 'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo' structure
    -- specifying
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-picture-info H.265 picture information>.
    stdPictureInfo :: StdVideoEncodeH265PictureInfo
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH265PictureInfoKHR)
#endif
deriving instance Show VideoEncodeH265PictureInfoKHR

instance ToCStruct VideoEncodeH265PictureInfoKHR where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH265PictureInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_PICTURE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word32)) ((fromIntegral (Data.Vector.length $ (naluSliceSegmentEntries)) :: Word32))
    pPNaluSliceSegmentEntries' <- ContT $ allocaBytes @VideoEncodeH265NaluSliceSegmentInfoKHR ((Data.Vector.length (naluSliceSegmentEntries)) * 32)
    Data.Vector.imapM_ (\i e -> ContT $ pokeCStruct (pPNaluSliceSegmentEntries' `plusPtr` (32 * (i)) :: Ptr VideoEncodeH265NaluSliceSegmentInfoKHR) (e) . ($ ())) (naluSliceSegmentEntries)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr VideoEncodeH265NaluSliceSegmentInfoKHR))) (pPNaluSliceSegmentEntries')
    pStdPictureInfo'' <- ContT $ withCStruct (stdPictureInfo)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr StdVideoEncodeH265PictureInfo))) pStdPictureInfo''
    lift $ f
  cStructSize = 40
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_PICTURE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdPictureInfo'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr StdVideoEncodeH265PictureInfo))) pStdPictureInfo''
    lift $ f

instance FromCStruct VideoEncodeH265PictureInfoKHR where
  peekCStruct p = do
    naluSliceSegmentEntryCount <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    pNaluSliceSegmentEntries <- peek @(Ptr VideoEncodeH265NaluSliceSegmentInfoKHR) ((p `plusPtr` 24 :: Ptr (Ptr VideoEncodeH265NaluSliceSegmentInfoKHR)))
    pNaluSliceSegmentEntries' <- generateM (fromIntegral naluSliceSegmentEntryCount) (\i -> peekCStruct @VideoEncodeH265NaluSliceSegmentInfoKHR ((pNaluSliceSegmentEntries `advancePtrBytes` (32 * (i)) :: Ptr VideoEncodeH265NaluSliceSegmentInfoKHR)))
    pStdPictureInfo <- peekCStruct @StdVideoEncodeH265PictureInfo =<< peek ((p `plusPtr` 32 :: Ptr (Ptr StdVideoEncodeH265PictureInfo)))
    pure $ VideoEncodeH265PictureInfoKHR
             pNaluSliceSegmentEntries' pStdPictureInfo

instance Zero VideoEncodeH265PictureInfoKHR where
  zero = VideoEncodeH265PictureInfoKHR
           mempty
           zero


-- | VkVideoEncodeH265NaluSliceSegmentInfoKHR - Structure specifies H.265
-- encode slice segment NALU parameters
--
-- = Description
--
-- [Std Slice Segment Header Parameters]
--     The members of the
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265SliceSegmentHeader'
--     structure pointed to by @pStdSliceSegmentHeader@ are interpreted as
--     follows:
--
--     -   @flags.reserved@ and @reserved1@ are used only for padding
--         purposes and are otherwise ignored;
--
--     -   if @pWeightTable@ is not @NULL@, then it is a pointer to a
--         'Vulkan.Video.H265Encode.StdVideoEncodeH265WeightTable' that is
--         interpreted as follows:
--
--         -   @flags.luma_weight_l0_flag@, @flags.chroma_weight_l0_flag@,
--             @flags.luma_weight_l1_flag@, and
--             @flags.chroma_weight_l1_flag@ are bitmasks where bit index i
--             corresponds to @luma_weight_l0_flag[i]@,
--             @chroma_weight_l0_flag[i]@, @luma_weight_l1_flag[i]@, and
--             @chroma_weight_l1_flag[i]@, respectively, as defined in
--             section 7.4.7.3 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--         -   all other members of
--             'Vulkan.Video.H265Encode.StdVideoEncodeH265WeightTable' are
--             interpreted as defined in section 7.4.7.3 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   all other members are interpreted as defined in section 7.4.7.1
--         of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>.
--
-- == Valid Usage (Implicit)
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeH265PictureInfoKHR'
data VideoEncodeH265NaluSliceSegmentInfoKHR = VideoEncodeH265NaluSliceSegmentInfoKHR
  { -- | @constantQp@ is the QP to use for the slice segment if the current
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
    -- configured for the video session is
    -- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR'.
    constantQp :: Int32
  , -- | @pStdSliceSegmentHeader@ is a pointer to a
    -- 'Vulkan.Video.H265Encode.StdVideoEncodeH265SliceSegmentHeader' structure
    -- specifying
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-slice-segment-header-params H.265 slice segment header parameters>
    -- for the slice segment.
    --
    -- #VUID-VkVideoEncodeH265NaluSliceSegmentInfoKHR-pStdSliceSegmentHeader-parameter#
    -- @pStdSliceSegmentHeader@ /must/ be a valid pointer to a valid
    -- 'Vulkan.Video.H265Encode.StdVideoEncodeH265SliceSegmentHeader' value
    stdSliceSegmentHeader :: StdVideoEncodeH265SliceSegmentHeader
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH265NaluSliceSegmentInfoKHR)
#endif
deriving instance Show VideoEncodeH265NaluSliceSegmentInfoKHR

instance ToCStruct VideoEncodeH265NaluSliceSegmentInfoKHR where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH265NaluSliceSegmentInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_NALU_SLICE_SEGMENT_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr Int32)) (constantQp)
    pStdSliceSegmentHeader'' <- ContT $ withCStruct (stdSliceSegmentHeader)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoEncodeH265SliceSegmentHeader))) pStdSliceSegmentHeader''
    lift $ f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_NALU_SLICE_SEGMENT_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr Int32)) (zero)
    pStdSliceSegmentHeader'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoEncodeH265SliceSegmentHeader))) pStdSliceSegmentHeader''
    lift $ f

instance FromCStruct VideoEncodeH265NaluSliceSegmentInfoKHR where
  peekCStruct p = do
    constantQp <- peek @Int32 ((p `plusPtr` 16 :: Ptr Int32))
    pStdSliceSegmentHeader <- peekCStruct @StdVideoEncodeH265SliceSegmentHeader =<< peek ((p `plusPtr` 24 :: Ptr (Ptr StdVideoEncodeH265SliceSegmentHeader)))
    pure $ VideoEncodeH265NaluSliceSegmentInfoKHR
             constantQp pStdSliceSegmentHeader

instance Zero VideoEncodeH265NaluSliceSegmentInfoKHR where
  zero = VideoEncodeH265NaluSliceSegmentInfoKHR
           zero
           zero


-- | VkVideoEncodeH265RateControlInfoKHR - Structure describing H.265 stream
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
-- 'VIDEO_ENCODE_H265_RATE_CONTROL_ATTEMPT_HRD_COMPLIANCE_BIT_KHR', then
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
-- -   #VUID-VkVideoEncodeH265RateControlInfoKHR-flags-08291# If
--     'VideoEncodeH265CapabilitiesKHR'::@flags@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile, does not include
--     'VIDEO_ENCODE_H265_CAPABILITY_HRD_COMPLIANCE_BIT_KHR', then @flags@
--     /must/ not contain
--     'VIDEO_ENCODE_H265_RATE_CONTROL_ATTEMPT_HRD_COMPLIANCE_BIT_KHR'
--
-- -   #VUID-VkVideoEncodeH265RateControlInfoKHR-flags-08292# If @flags@
--     contains
--     'VIDEO_ENCODE_H265_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR' or
--     'VIDEO_ENCODE_H265_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR',
--     then it /must/ also contain
--     'VIDEO_ENCODE_H265_RATE_CONTROL_REGULAR_GOP_BIT_KHR'
--
-- -   #VUID-VkVideoEncodeH265RateControlInfoKHR-flags-08293# If @flags@
--     contains
--     'VIDEO_ENCODE_H265_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR',
--     then it /must/ not also contain
--     'VIDEO_ENCODE_H265_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR'
--
-- -   #VUID-VkVideoEncodeH265RateControlInfoKHR-flags-08294# If @flags@
--     contains 'VIDEO_ENCODE_H265_RATE_CONTROL_REGULAR_GOP_BIT_KHR', then
--     @gopFrameCount@ /must/ be greater than @0@
--
-- -   #VUID-VkVideoEncodeH265RateControlInfoKHR-idrPeriod-08295# If
--     @idrPeriod@ is not @0@, then it /must/ be greater than or equal to
--     @gopFrameCount@
--
-- -   #VUID-VkVideoEncodeH265RateControlInfoKHR-consecutiveBFrameCount-08296#
--     If @consecutiveBFrameCount@ is not @0@, then it /must/ be less than
--     @gopFrameCount@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeH265RateControlInfoKHR-sType-sType# @sType@
--     /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_RATE_CONTROL_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeH265RateControlInfoKHR-flags-parameter# If
--     @flags@ is not @0@, @flags@ /must/ be a valid combination of
--     'VideoEncodeH265RateControlFlagBitsKHR' values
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeH265RateControlFlagsKHR'
data VideoEncodeH265RateControlInfoKHR = VideoEncodeH265RateControlInfoKHR
  { -- | @flags@ is a bitmask of 'VideoEncodeH265RateControlFlagBitsKHR'
    -- specifying H.265 rate control flags.
    flags :: VideoEncodeH265RateControlFlagsKHR
  , -- | @gopFrameCount@ is the number of frames within a
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-gop group of pictures (GOP)>
    -- intended to be used by the application. If it is 0, the rate control
    -- algorithm /may/ assume an implementation-dependent GOP length. If it is
    -- @UINT32_MAX@, the GOP length is treated as infinite.
    gopFrameCount :: Word32
  , -- | @idrPeriod@ is the interval, in terms of number of frames, between two
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-idr-pic IDR frames>
    -- (see
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-idr-period IDR period>).
    -- If it is 0, the rate control algorithm /may/ assume an
    -- implementation-dependent IDR period. If it is @UINT32_MAX@, the IDR
    -- period is treated as infinite.
    idrPeriod :: Word32
  , -- | @consecutiveBFrameCount@ is the number of consecutive B frames between I
    -- and\/or P frames within the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-gop GOP>.
    consecutiveBFrameCount :: Word32
  , -- | @subLayerCount@ specifies the number of H.265 sub-layers that the
    -- application intends to use.
    subLayerCount :: Word32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH265RateControlInfoKHR)
#endif
deriving instance Show VideoEncodeH265RateControlInfoKHR

instance ToCStruct VideoEncodeH265RateControlInfoKHR where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH265RateControlInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_RATE_CONTROL_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeH265RateControlFlagsKHR)) (flags)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (gopFrameCount)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (idrPeriod)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (consecutiveBFrameCount)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (subLayerCount)
    f
  cStructSize = 40
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_RATE_CONTROL_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeH265RateControlInfoKHR where
  peekCStruct p = do
    flags <- peek @VideoEncodeH265RateControlFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeH265RateControlFlagsKHR))
    gopFrameCount <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    idrPeriod <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    consecutiveBFrameCount <- peek @Word32 ((p `plusPtr` 28 :: Ptr Word32))
    subLayerCount <- peek @Word32 ((p `plusPtr` 32 :: Ptr Word32))
    pure $ VideoEncodeH265RateControlInfoKHR
             flags gopFrameCount idrPeriod consecutiveBFrameCount subLayerCount

instance Storable VideoEncodeH265RateControlInfoKHR where
  sizeOf ~_ = 40
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH265RateControlInfoKHR where
  zero = VideoEncodeH265RateControlInfoKHR
           zero
           zero
           zero
           zero
           zero


-- | VkVideoEncodeH265QpKHR - Structure describing H.265 QP values per
-- picture type
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'VideoEncodeH265QualityLevelPropertiesKHR',
-- 'VideoEncodeH265RateControlLayerInfoKHR'
data VideoEncodeH265QpKHR = VideoEncodeH265QpKHR
  { -- | @qpI@ is the QP to be used for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-i-pic I pictures>.
    qpI :: Int32
  , -- | @qpP@ is the QP to be used for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-p-pic P pictures>.
    qpP :: Int32
  , -- | @qpB@ is the QP to be used for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-b-pic B pictures>.
    qpB :: Int32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH265QpKHR)
#endif
deriving instance Show VideoEncodeH265QpKHR

instance ToCStruct VideoEncodeH265QpKHR where
  withCStruct x f = allocaBytes 12 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH265QpKHR{..} f = do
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

instance FromCStruct VideoEncodeH265QpKHR where
  peekCStruct p = do
    qpI <- peek @Int32 ((p `plusPtr` 0 :: Ptr Int32))
    qpP <- peek @Int32 ((p `plusPtr` 4 :: Ptr Int32))
    qpB <- peek @Int32 ((p `plusPtr` 8 :: Ptr Int32))
    pure $ VideoEncodeH265QpKHR
             qpI qpP qpB

instance Storable VideoEncodeH265QpKHR where
  sizeOf ~_ = 12
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH265QpKHR where
  zero = VideoEncodeH265QpKHR
           zero
           zero
           zero


-- | VkVideoEncodeH265FrameSizeKHR - Structure describing frame size values
-- per H.265 picture type
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'VideoEncodeH265RateControlLayerInfoKHR'
data VideoEncodeH265FrameSizeKHR = VideoEncodeH265FrameSizeKHR
  { -- | @frameISize@ is the size in bytes to be used for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-i-pic I frames>.
    frameISize :: Word32
  , -- | @framePSize@ is the size in bytes to be used for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-p-pic P frames>.
    framePSize :: Word32
  , -- | @frameBSize@ is the size in bytes to be used for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-b-pic B frames>.
    frameBSize :: Word32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH265FrameSizeKHR)
#endif
deriving instance Show VideoEncodeH265FrameSizeKHR

instance ToCStruct VideoEncodeH265FrameSizeKHR where
  withCStruct x f = allocaBytes 12 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH265FrameSizeKHR{..} f = do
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

instance FromCStruct VideoEncodeH265FrameSizeKHR where
  peekCStruct p = do
    frameISize <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    framePSize <- peek @Word32 ((p `plusPtr` 4 :: Ptr Word32))
    frameBSize <- peek @Word32 ((p `plusPtr` 8 :: Ptr Word32))
    pure $ VideoEncodeH265FrameSizeKHR
             frameISize framePSize frameBSize

instance Storable VideoEncodeH265FrameSizeKHR where
  sizeOf ~_ = 12
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH265FrameSizeKHR where
  zero = VideoEncodeH265FrameSizeKHR
           zero
           zero
           zero


-- | VkVideoEncodeH265GopRemainingFrameInfoKHR - Structure specifying H.265
-- encode rate control GOP remaining frame counts
--
-- = Description
--
-- Setting @useGopRemainingFrames@ to 'Vulkan.Core10.FundamentalTypes.TRUE'
-- and including this structure in the @pNext@ chain of
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR' is only
-- mandatory if the
-- 'VideoEncodeH265CapabilitiesKHR'::@requiresGopRemainingFrames@ reported
-- for the used
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profiles video profile>
-- is 'Vulkan.Core10.FundamentalTypes.TRUE'. However, implementations /may/
-- use these remaining frame counts, when specified, even when it is not
-- required. In particular, when the application does not use a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-regular-gop regular GOP structure>,
-- these values /may/ provide additional guidance for the implementation’s
-- rate control algorithm.
--
-- The 'VideoEncodeH265CapabilitiesKHR'::@prefersGopRemainingFrames@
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeH265GopRemainingFrameInfoKHR = VideoEncodeH265GopRemainingFrameInfoKHR
  { -- | @useGopRemainingFrames@ indicates whether the implementation’s rate
    -- control algorithm /should/ use the values specified in @gopRemainingI@,
    -- @gopRemainingP@, and @gopRemainingB@. If @useGopRemainingFrames@ is
    -- 'Vulkan.Core10.FundamentalTypes.FALSE', then the values of
    -- @gopRemainingI@, @gopRemainingP@, and @gopRemainingB@ are ignored.
    useGopRemainingFrames :: Bool
  , -- | @gopRemainingI@ specifies the number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-i-pic I frames>
    -- the implementation’s rate control algorithm /should/ assume to be
    -- remaining in the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-gop GOP>
    -- prior to executing the video encode operation.
    gopRemainingI :: Word32
  , -- | @gopRemainingP@ specifies the number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-p-pic P frames>
    -- the implementation’s rate control algorithm /should/ assume to be
    -- remaining in the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-gop GOP>
    -- prior to executing the video encode operation.
    gopRemainingP :: Word32
  , -- | @gopRemainingB@ specifies the number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-b-pic B frames>
    -- the implementation’s rate control algorithm /should/ assume to be
    -- remaining in the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-gop GOP>
    -- prior to executing the video encode operation.
    gopRemainingB :: Word32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH265GopRemainingFrameInfoKHR)
#endif
deriving instance Show VideoEncodeH265GopRemainingFrameInfoKHR

instance ToCStruct VideoEncodeH265GopRemainingFrameInfoKHR where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH265GopRemainingFrameInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_GOP_REMAINING_FRAME_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (useGopRemainingFrames))
    poke ((p `plusPtr` 20 :: Ptr Word32)) (gopRemainingI)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (gopRemainingP)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (gopRemainingB)
    f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_GOP_REMAINING_FRAME_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeH265GopRemainingFrameInfoKHR where
  peekCStruct p = do
    useGopRemainingFrames <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    gopRemainingI <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    gopRemainingP <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    gopRemainingB <- peek @Word32 ((p `plusPtr` 28 :: Ptr Word32))
    pure $ VideoEncodeH265GopRemainingFrameInfoKHR
             (bool32ToBool useGopRemainingFrames)
             gopRemainingI
             gopRemainingP
             gopRemainingB

instance Storable VideoEncodeH265GopRemainingFrameInfoKHR where
  sizeOf ~_ = 32
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH265GopRemainingFrameInfoKHR where
  zero = VideoEncodeH265GopRemainingFrameInfoKHR
           zero
           zero
           zero
           zero


-- | VkVideoEncodeH265RateControlLayerInfoKHR - Structure describing H.265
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
--     'VideoEncodeH265RateControlLayerInfoKHR'.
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
-- 'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
-- it specifies the H.265-specific rate control parameters of the rate
-- control layer corresponding to that element of @pLayers@.
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeH265RateControlLayerInfoKHR-useMinQp-08297# If
--     @useMinQp@ is 'Vulkan.Core10.FundamentalTypes.TRUE', then the @qpI@,
--     @qpP@, and @qpB@ members of @minQp@ /must/ all be between
--     'VideoEncodeH265CapabilitiesKHR'::@minQp@ and
--     'VideoEncodeH265CapabilitiesKHR'::@maxQp@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile
--
-- -   #VUID-VkVideoEncodeH265RateControlLayerInfoKHR-useMaxQp-08298# If
--     @useMaxQp@ is 'Vulkan.Core10.FundamentalTypes.TRUE', then the @qpI@,
--     @qpP@, and @qpB@ members of @maxQp@ /must/ all be between
--     'VideoEncodeH265CapabilitiesKHR'::@minQp@ and
--     'VideoEncodeH265CapabilitiesKHR'::@maxQp@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile
--
-- -   #VUID-VkVideoEncodeH265RateControlLayerInfoKHR-useMinQp-08299# If
--     @useMinQp@ is 'Vulkan.Core10.FundamentalTypes.TRUE' and
--     'VideoEncodeH265CapabilitiesKHR'::@flags@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile, does not include
--     'VIDEO_ENCODE_H265_CAPABILITY_PER_PICTURE_TYPE_MIN_MAX_QP_BIT_KHR',
--     then the @qpI@, @qpP@, and @qpB@ members of @minQp@ /must/ all
--     specify the same value
--
-- -   #VUID-VkVideoEncodeH265RateControlLayerInfoKHR-useMaxQp-08300# If
--     @useMaxQp@ is 'Vulkan.Core10.FundamentalTypes.TRUE' and
--     'VideoEncodeH265CapabilitiesKHR'::@flags@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile, does not include
--     'VIDEO_ENCODE_H265_CAPABILITY_PER_PICTURE_TYPE_MIN_MAX_QP_BIT_KHR',
--     then the @qpI@, @qpP@, and @qpB@ members of @maxQp@ /must/ all
--     specify the same value
--
-- -   #VUID-VkVideoEncodeH265RateControlLayerInfoKHR-useMinQp-08375# If
--     @useMinQp@ and @useMaxQp@ are both
--     'Vulkan.Core10.FundamentalTypes.TRUE', then the @qpI@, @qpP@, and
--     @qpB@ members of @minQp@ /must/ all be less than or equal to the
--     respective members of @maxQp@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeH265RateControlLayerInfoKHR-sType-sType# @sType@
--     /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_RATE_CONTROL_LAYER_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeH265RateControlLayerInfoKHR-minQp-parameter#
--     @minQp@ /must/ be a valid 'VideoEncodeH265QpKHR' structure
--
-- -   #VUID-VkVideoEncodeH265RateControlLayerInfoKHR-maxQp-parameter#
--     @maxQp@ /must/ be a valid 'VideoEncodeH265QpKHR' structure
--
-- -   #VUID-VkVideoEncodeH265RateControlLayerInfoKHR-maxFrameSize-parameter#
--     @maxFrameSize@ /must/ be a valid 'VideoEncodeH265FrameSizeKHR'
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeH265FrameSizeKHR', 'VideoEncodeH265QpKHR'
data VideoEncodeH265RateControlLayerInfoKHR = VideoEncodeH265RateControlLayerInfoKHR
  { -- | @useMinQp@ indicates whether the QP values determined by rate control
    -- will be clamped to the lower bounds on the QP values specified in
    -- @minQp@.
    useMinQp :: Bool
  , -- | @minQp@ specifies the lower bounds on the QP values, for each picture
    -- type, that the implementation’s rate control algorithm will use when
    -- @useMinQp@ is 'Vulkan.Core10.FundamentalTypes.TRUE'.
    minQp :: VideoEncodeH265QpKHR
  , -- | @useMaxQp@ indicates whether the QP values determined by rate control
    -- will be clamped to the upper bounds on the QP values specified in
    -- @maxQp@.
    useMaxQp :: Bool
  , -- | @maxQp@ specifies the upper bounds on the QP values, for each picture
    -- type, that the implementation’s rate control algorithm will use when
    -- @useMaxQp@ is 'Vulkan.Core10.FundamentalTypes.TRUE'.
    maxQp :: VideoEncodeH265QpKHR
  , -- | @useMaxFrameSize@ indicates whether the implementation’s rate control
    -- algorithm /should/ use the values specified in @maxFrameSize@ as the
    -- upper bounds on the encoded frame size for each picture type.
    useMaxFrameSize :: Bool
  , -- | @maxFrameSize@ specifies the upper bounds on the encoded frame size, for
    -- each picture type, when @useMaxFrameSize@ is
    -- 'Vulkan.Core10.FundamentalTypes.TRUE'.
    maxFrameSize :: VideoEncodeH265FrameSizeKHR
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH265RateControlLayerInfoKHR)
#endif
deriving instance Show VideoEncodeH265RateControlLayerInfoKHR

instance ToCStruct VideoEncodeH265RateControlLayerInfoKHR where
  withCStruct x f = allocaBytes 64 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH265RateControlLayerInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_RATE_CONTROL_LAYER_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (useMinQp))
    poke ((p `plusPtr` 20 :: Ptr VideoEncodeH265QpKHR)) (minQp)
    poke ((p `plusPtr` 32 :: Ptr Bool32)) (boolToBool32 (useMaxQp))
    poke ((p `plusPtr` 36 :: Ptr VideoEncodeH265QpKHR)) (maxQp)
    poke ((p `plusPtr` 48 :: Ptr Bool32)) (boolToBool32 (useMaxFrameSize))
    poke ((p `plusPtr` 52 :: Ptr VideoEncodeH265FrameSizeKHR)) (maxFrameSize)
    f
  cStructSize = 64
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_RATE_CONTROL_LAYER_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 20 :: Ptr VideoEncodeH265QpKHR)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 36 :: Ptr VideoEncodeH265QpKHR)) (zero)
    poke ((p `plusPtr` 48 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 52 :: Ptr VideoEncodeH265FrameSizeKHR)) (zero)
    f

instance FromCStruct VideoEncodeH265RateControlLayerInfoKHR where
  peekCStruct p = do
    useMinQp <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    minQp <- peekCStruct @VideoEncodeH265QpKHR ((p `plusPtr` 20 :: Ptr VideoEncodeH265QpKHR))
    useMaxQp <- peek @Bool32 ((p `plusPtr` 32 :: Ptr Bool32))
    maxQp <- peekCStruct @VideoEncodeH265QpKHR ((p `plusPtr` 36 :: Ptr VideoEncodeH265QpKHR))
    useMaxFrameSize <- peek @Bool32 ((p `plusPtr` 48 :: Ptr Bool32))
    maxFrameSize <- peekCStruct @VideoEncodeH265FrameSizeKHR ((p `plusPtr` 52 :: Ptr VideoEncodeH265FrameSizeKHR))
    pure $ VideoEncodeH265RateControlLayerInfoKHR
             (bool32ToBool useMinQp)
             minQp
             (bool32ToBool useMaxQp)
             maxQp
             (bool32ToBool useMaxFrameSize)
             maxFrameSize

instance Storable VideoEncodeH265RateControlLayerInfoKHR where
  sizeOf ~_ = 64
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH265RateControlLayerInfoKHR where
  zero = VideoEncodeH265RateControlLayerInfoKHR
           zero
           zero
           zero
           zero
           zero
           zero


-- | VkVideoEncodeH265ProfileInfoKHR - Structure specifying H.265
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeH265ProfileInfoKHR = VideoEncodeH265ProfileInfoKHR
  { -- | @stdProfileIdc@ is a 'Vulkan.Video.H265.StdVideoH265ProfileIdc' value
    -- specifying the H.265 codec profile IDC, as defined in section A.3 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>.
    stdProfileIdc :: StdVideoH265ProfileIdc }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH265ProfileInfoKHR)
#endif
deriving instance Show VideoEncodeH265ProfileInfoKHR

instance Extends QueryPoolCreateInfo VideoEncodeH265ProfileInfoKHR

instance ToCStruct VideoEncodeH265ProfileInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH265ProfileInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_PROFILE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoH265ProfileIdc)) (stdProfileIdc)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_PROFILE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoH265ProfileIdc)) (zero)
    f

instance FromCStruct VideoEncodeH265ProfileInfoKHR where
  peekCStruct p = do
    stdProfileIdc <- peek @StdVideoH265ProfileIdc ((p `plusPtr` 16 :: Ptr StdVideoH265ProfileIdc))
    pure $ VideoEncodeH265ProfileInfoKHR
             stdProfileIdc

instance Storable VideoEncodeH265ProfileInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH265ProfileInfoKHR where
  zero = VideoEncodeH265ProfileInfoKHR
           zero


-- | VkVideoEncodeH265DpbSlotInfoKHR - Structure specifies H.265 encode DPB
-- picture information
--
-- = Description
--
-- This structure is specified in the @pNext@ chain of
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pSetupReferenceSlot@,
-- if not @NULL@, and the @pNext@ chain of the elements of
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pReferenceSlots@
-- to specify the codec-specific reference picture information for an
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265 H.265 encode operation>.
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
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-picture-data-access H.265 Encode Picture Data Access>
--         section.
--
--     -   The reference picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--         index specified in the @slotIndex@ member of the corresponding
--         element of
--         'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pReferenceSlots@.
--
--     -   The reference picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-reference-info H.265 reference information>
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
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-picture-data-access H.265 Encode Picture Data Access>
--         section.
--
--     -   If
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-ref-pic-setup reference picture setup>
--         is requested, then the reconstructed picture is used to
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states activate>
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--         with the index specified in
--         'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pSetupReferenceSlot->slotIndex@.
--
--     -   The reconstructed picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-reference-info H.265 reference information>
--         provided in @pStdReferenceInfo@.
--
-- [Std Reference Information]
--     The members of the
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265ReferenceInfo' structure
--     pointed to by @pStdReferenceInfo@ are interpreted as follows:
--
--     -   @flags.reserved@ is used only for padding purposes and is
--         otherwise ignored;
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
--     -   @pic_type@ as defined in section 7.4.3.5 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   @PicOrderCntVal@ as defined in section 8.3.1 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>;
--
--     -   @TemporalId@ as defined in section 7.4.2.2 of the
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeH265DpbSlotInfoKHR = VideoEncodeH265DpbSlotInfoKHR
  { -- | @pStdReferenceInfo@ is a pointer to a
    -- 'Vulkan.Video.H265Encode.StdVideoEncodeH265ReferenceInfo' structure
    -- specifying
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-reference-info H.265 reference information>.
    --
    -- #VUID-VkVideoEncodeH265DpbSlotInfoKHR-pStdReferenceInfo-parameter#
    -- @pStdReferenceInfo@ /must/ be a valid pointer to a valid
    -- 'Vulkan.Video.H265Encode.StdVideoEncodeH265ReferenceInfo' value
    stdReferenceInfo :: StdVideoEncodeH265ReferenceInfo }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH265DpbSlotInfoKHR)
#endif
deriving instance Show VideoEncodeH265DpbSlotInfoKHR

instance ToCStruct VideoEncodeH265DpbSlotInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH265DpbSlotInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_DPB_SLOT_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdReferenceInfo'' <- ContT $ withCStruct (stdReferenceInfo)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoEncodeH265ReferenceInfo))) pStdReferenceInfo''
    lift $ f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_DPB_SLOT_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdReferenceInfo'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoEncodeH265ReferenceInfo))) pStdReferenceInfo''
    lift $ f

instance FromCStruct VideoEncodeH265DpbSlotInfoKHR where
  peekCStruct p = do
    pStdReferenceInfo <- peekCStruct @StdVideoEncodeH265ReferenceInfo =<< peek ((p `plusPtr` 16 :: Ptr (Ptr StdVideoEncodeH265ReferenceInfo)))
    pure $ VideoEncodeH265DpbSlotInfoKHR
             pStdReferenceInfo

instance Zero VideoEncodeH265DpbSlotInfoKHR where
  zero = VideoEncodeH265DpbSlotInfoKHR
           zero


type VideoEncodeH265CapabilityFlagsKHR = VideoEncodeH265CapabilityFlagBitsKHR

-- | VkVideoEncodeH265CapabilityFlagBitsKHR - Video encode H.265 capability
-- flags
--
-- = Description
--
-- -   'VIDEO_ENCODE_H265_CAPABILITY_HRD_COMPLIANCE_BIT_KHR' specifies
--     whether the implementation /may/ be able to generate HRD compliant
--     bitstreams if any of the @nal_hrd_parameters_present_flag@,
--     @vcl_hrd_parameters_present_flag@, or
--     @sub_pic_hrd_params_present_flag@ members of
--     'Vulkan.Video.H265.StdVideoH265HrdFlags' are set to @1@ in the HRD
--     parameters of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-active-vps active VPS>
--     or
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-active-sps active SPS>,
--     or if
--     'Vulkan.Video.H265.StdVideoH265SpsVuiFlags'::@vui_hrd_parameters_present_flag@
--     is set to @1@ in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-active-sps active SPS>.
--
-- -   'VIDEO_ENCODE_H265_CAPABILITY_PREDICTION_WEIGHT_TABLE_GENERATED_BIT_KHR'
--     specifies that if the @weighted_pred_flag@ or the
--     @weighted_bipred_flag@ member of
--     'Vulkan.Video.H265.StdVideoH265PpsFlags' is set to @1@ in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-active-pps active PPS>
--     when encoding a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-p-pic P picture>
--     or
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-b-pic B picture>,
--     respectively, then the implementation is able to internally decide
--     syntax for @pred_weight_table@, as defined in section 7.4.7.3 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>,
--     and the application is not /required/ to provide a weight table in
--     the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-slice-segment-header-params H.265 slice segment header parameters>.
--
-- -   'VIDEO_ENCODE_H265_CAPABILITY_ROW_UNALIGNED_SLICE_SEGMENT_BIT_KHR'
--     specifies that each slice segment in a frame with a single or
--     multiple tiles per slice may begin or finish at any offset in a CTB
--     row. If not supported, all slice segments in such a frame /must/
--     begin at the start of a CTB row (and hence each slice segment /must/
--     finish at the end of a CTB row). Also indicates that each slice
--     segment in a frame with multiple slices per tile may begin or finish
--     at any offset within the enclosing tile’s CTB row. If not supported,
--     slice segments in such a frame /must/ begin at the start of the
--     enclosing tile’s CTB row (and hence each slice segment /must/ finish
--     at the end of the enclosing tile’s CTB row). When a picture is
--     encoded with
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh intra refresh>,
--     encoding non-rectangular slice segments also requires: support for
--     the
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshCapabilitiesKHR'::@nonRectangularIntraRefreshRegions@
--     capability.
--
-- -   'VIDEO_ENCODE_H265_CAPABILITY_DIFFERENT_SLICE_SEGMENT_TYPE_BIT_KHR'
--     specifies that when a frame is encoded with multiple slice segments,
--     the implementation allows encoding each slice segment with a
--     different
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265SliceSegmentHeader'::@slice_type@
--     specified in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-slice-segment-header-params H.265 slice segment header parameters>.
--     If not supported, all slice segments of the frame /must/ be encoded
--     with the same @slice_type@ which corresponds to the picture type of
--     the frame. There is one exception to this rule: if the picture is
--     encoded with the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-modes intra refresh mode>
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VIDEO_ENCODE_INTRA_REFRESH_MODE_PER_PICTURE_PARTITION_BIT_KHR',
--     then the currently refreshed slice segment /must/ specify the
--     @slice_type@ 'Vulkan.Video.H265.STD_VIDEO_H265_SLICE_TYPE_I' and
--     /can/ differ from the @slice_type@ of the other slice segments
--     regardless of whether
--     'VIDEO_ENCODE_H265_CAPABILITY_DIFFERENT_SLICE_SEGMENT_TYPE_BIT_KHR'
--     is supported.
--
-- -   'VIDEO_ENCODE_H265_CAPABILITY_B_FRAME_IN_L0_LIST_BIT_KHR' specifies
--     support for using a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-b-pic B frame>
--     as L0 reference, as specified in
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265ReferenceListsInfo'::@RefPicList0@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-picture-info H.265 picture information>.
--
-- -   'VIDEO_ENCODE_H265_CAPABILITY_B_FRAME_IN_L1_LIST_BIT_KHR' specifies
--     support for using a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-b-pic B frame>
--     as L1 reference, as specified in
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265ReferenceListsInfo'::@RefPicList1@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-picture-info H.265 picture information>.
--
-- -   'VIDEO_ENCODE_H265_CAPABILITY_PER_PICTURE_TYPE_MIN_MAX_QP_BIT_KHR'
--     specifies support for specifying different QP values in the members
--     of 'VideoEncodeH265QpKHR'.
--
-- -   'VIDEO_ENCODE_H265_CAPABILITY_PER_SLICE_SEGMENT_CONSTANT_QP_BIT_KHR'
--     specifies support for specifying different constant QP values for
--     each slice segment.
--
-- -   'VIDEO_ENCODE_H265_CAPABILITY_MULTIPLE_TILES_PER_SLICE_SEGMENT_BIT_KHR'
--     specifies whether encoding multiple tiles per slice segment, as
--     defined in section 6.3.1 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>,
--     is supported. If this capability flag is not present, then the
--     implementation is only able to encode a single tile for each slice
--     segment.
--
-- -   'VIDEO_ENCODE_H265_CAPABILITY_MULTIPLE_SLICE_SEGMENTS_PER_TILE_BIT_KHR'
--     specifies whether encoding multiple slice segments per tile, as
--     defined in section 6.3.1 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>,
--     is supported. If this capability flag is not present, then the
--     implementation is only able to encode a single slice segment for
--     each tile.
--
-- -   #encode-h265-cu-qp-delta-wraparound#
--     'VIDEO_ENCODE_H265_CAPABILITY_CU_QP_DIFF_WRAPAROUND_BIT_KHR'
--     indicates support for wraparound during the calculation of the QP
--     values of subsequently encoded coding units, as defined in section
--     7.4.9.14 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>.
--     If not supported, equation 8-283 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>
--     is effectively reduced to the following:
--
--     QpY = qPY_PRED + @CuQpDeltaVal@
--
--     The effect of this is that the maximum QP difference across
--     subsequent coding units is limited to the [-(26 + QpBdOffsetY \/ 2),
--     25 + QpBdOffsetY \/ 2] range.
--
-- -   'VIDEO_ENCODE_H265_CAPABILITY_B_PICTURE_INTRA_REFRESH_BIT_KHR'
--     specifies support for encoding
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-b-pic B pictures>
--     with
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh intra refresh>
--     enabled.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'VideoEncodeH265CapabilityFlagsKHR'
newtype VideoEncodeH265CapabilityFlagBitsKHR = VideoEncodeH265CapabilityFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeH265CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H265_CAPABILITY_HRD_COMPLIANCE_BIT_KHR"
pattern VIDEO_ENCODE_H265_CAPABILITY_HRD_COMPLIANCE_BIT_KHR = VideoEncodeH265CapabilityFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeH265CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H265_CAPABILITY_PREDICTION_WEIGHT_TABLE_GENERATED_BIT_KHR"
pattern VIDEO_ENCODE_H265_CAPABILITY_PREDICTION_WEIGHT_TABLE_GENERATED_BIT_KHR = VideoEncodeH265CapabilityFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeH265CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H265_CAPABILITY_ROW_UNALIGNED_SLICE_SEGMENT_BIT_KHR"
pattern VIDEO_ENCODE_H265_CAPABILITY_ROW_UNALIGNED_SLICE_SEGMENT_BIT_KHR = VideoEncodeH265CapabilityFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoEncodeH265CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H265_CAPABILITY_DIFFERENT_SLICE_SEGMENT_TYPE_BIT_KHR"
pattern VIDEO_ENCODE_H265_CAPABILITY_DIFFERENT_SLICE_SEGMENT_TYPE_BIT_KHR = VideoEncodeH265CapabilityFlagBitsKHR 0x00000008

-- No documentation found for Nested "VkVideoEncodeH265CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H265_CAPABILITY_B_FRAME_IN_L0_LIST_BIT_KHR"
pattern VIDEO_ENCODE_H265_CAPABILITY_B_FRAME_IN_L0_LIST_BIT_KHR = VideoEncodeH265CapabilityFlagBitsKHR 0x00000010

-- No documentation found for Nested "VkVideoEncodeH265CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H265_CAPABILITY_B_FRAME_IN_L1_LIST_BIT_KHR"
pattern VIDEO_ENCODE_H265_CAPABILITY_B_FRAME_IN_L1_LIST_BIT_KHR = VideoEncodeH265CapabilityFlagBitsKHR 0x00000020

-- No documentation found for Nested "VkVideoEncodeH265CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H265_CAPABILITY_PER_PICTURE_TYPE_MIN_MAX_QP_BIT_KHR"
pattern VIDEO_ENCODE_H265_CAPABILITY_PER_PICTURE_TYPE_MIN_MAX_QP_BIT_KHR = VideoEncodeH265CapabilityFlagBitsKHR 0x00000040

-- No documentation found for Nested "VkVideoEncodeH265CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H265_CAPABILITY_PER_SLICE_SEGMENT_CONSTANT_QP_BIT_KHR"
pattern VIDEO_ENCODE_H265_CAPABILITY_PER_SLICE_SEGMENT_CONSTANT_QP_BIT_KHR = VideoEncodeH265CapabilityFlagBitsKHR 0x00000080

-- No documentation found for Nested "VkVideoEncodeH265CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H265_CAPABILITY_MULTIPLE_TILES_PER_SLICE_SEGMENT_BIT_KHR"
pattern VIDEO_ENCODE_H265_CAPABILITY_MULTIPLE_TILES_PER_SLICE_SEGMENT_BIT_KHR = VideoEncodeH265CapabilityFlagBitsKHR 0x00000100

-- No documentation found for Nested "VkVideoEncodeH265CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H265_CAPABILITY_MULTIPLE_SLICE_SEGMENTS_PER_TILE_BIT_KHR"
pattern VIDEO_ENCODE_H265_CAPABILITY_MULTIPLE_SLICE_SEGMENTS_PER_TILE_BIT_KHR = VideoEncodeH265CapabilityFlagBitsKHR 0x00000200

-- No documentation found for Nested "VkVideoEncodeH265CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H265_CAPABILITY_CU_QP_DIFF_WRAPAROUND_BIT_KHR"
pattern VIDEO_ENCODE_H265_CAPABILITY_CU_QP_DIFF_WRAPAROUND_BIT_KHR = VideoEncodeH265CapabilityFlagBitsKHR 0x00000400

-- No documentation found for Nested "VkVideoEncodeH265CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_H265_CAPABILITY_B_PICTURE_INTRA_REFRESH_BIT_KHR"
pattern VIDEO_ENCODE_H265_CAPABILITY_B_PICTURE_INTRA_REFRESH_BIT_KHR = VideoEncodeH265CapabilityFlagBitsKHR 0x00000800

conNameVideoEncodeH265CapabilityFlagBitsKHR :: String
conNameVideoEncodeH265CapabilityFlagBitsKHR = "VideoEncodeH265CapabilityFlagBitsKHR"

enumPrefixVideoEncodeH265CapabilityFlagBitsKHR :: String
enumPrefixVideoEncodeH265CapabilityFlagBitsKHR = "VIDEO_ENCODE_H265_CAPABILITY_"

showTableVideoEncodeH265CapabilityFlagBitsKHR :: [(VideoEncodeH265CapabilityFlagBitsKHR, String)]
showTableVideoEncodeH265CapabilityFlagBitsKHR =
  [
    ( VIDEO_ENCODE_H265_CAPABILITY_HRD_COMPLIANCE_BIT_KHR
    , "HRD_COMPLIANCE_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_CAPABILITY_PREDICTION_WEIGHT_TABLE_GENERATED_BIT_KHR
    , "PREDICTION_WEIGHT_TABLE_GENERATED_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_CAPABILITY_ROW_UNALIGNED_SLICE_SEGMENT_BIT_KHR
    , "ROW_UNALIGNED_SLICE_SEGMENT_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_CAPABILITY_DIFFERENT_SLICE_SEGMENT_TYPE_BIT_KHR
    , "DIFFERENT_SLICE_SEGMENT_TYPE_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_CAPABILITY_B_FRAME_IN_L0_LIST_BIT_KHR
    , "B_FRAME_IN_L0_LIST_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_CAPABILITY_B_FRAME_IN_L1_LIST_BIT_KHR
    , "B_FRAME_IN_L1_LIST_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_CAPABILITY_PER_PICTURE_TYPE_MIN_MAX_QP_BIT_KHR
    , "PER_PICTURE_TYPE_MIN_MAX_QP_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_CAPABILITY_PER_SLICE_SEGMENT_CONSTANT_QP_BIT_KHR
    , "PER_SLICE_SEGMENT_CONSTANT_QP_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_CAPABILITY_MULTIPLE_TILES_PER_SLICE_SEGMENT_BIT_KHR
    , "MULTIPLE_TILES_PER_SLICE_SEGMENT_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_CAPABILITY_MULTIPLE_SLICE_SEGMENTS_PER_TILE_BIT_KHR
    , "MULTIPLE_SLICE_SEGMENTS_PER_TILE_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_CAPABILITY_CU_QP_DIFF_WRAPAROUND_BIT_KHR
    , "CU_QP_DIFF_WRAPAROUND_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_CAPABILITY_B_PICTURE_INTRA_REFRESH_BIT_KHR
    , "B_PICTURE_INTRA_REFRESH_BIT_KHR"
    )
  ]

instance Show VideoEncodeH265CapabilityFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeH265CapabilityFlagBitsKHR
      showTableVideoEncodeH265CapabilityFlagBitsKHR
      conNameVideoEncodeH265CapabilityFlagBitsKHR
      (\(VideoEncodeH265CapabilityFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeH265CapabilityFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeH265CapabilityFlagBitsKHR
      showTableVideoEncodeH265CapabilityFlagBitsKHR
      conNameVideoEncodeH265CapabilityFlagBitsKHR
      VideoEncodeH265CapabilityFlagBitsKHR

type VideoEncodeH265StdFlagsKHR = VideoEncodeH265StdFlagBitsKHR

-- | VkVideoEncodeH265StdFlagBitsKHR - Video encode H.265 syntax capability
-- flags
--
-- = Description
--
-- -   'VIDEO_ENCODE_H265_STD_SEPARATE_COLOR_PLANE_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H265.StdVideoH265SpsFlags'::@separate_colour_plane_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-sps SPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H265_STD_SAMPLE_ADAPTIVE_OFFSET_ENABLED_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H265.StdVideoH265SpsFlags'::@sample_adaptive_offset_enabled_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-sps SPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H265_STD_SCALING_LIST_DATA_PRESENT_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for the @scaling_list_enabled_flag@ and
--     @sps_scaling_list_data_present_flag@ members of
--     'Vulkan.Video.H265.StdVideoH265SpsFlags' in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-sps SPS>,
--     and the application-provided value for
--     'Vulkan.Video.H265.StdVideoH265PpsFlags'::@pps_scaling_list_data_present_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps PPS>
--     when those values are @1@.
--
-- -   'VIDEO_ENCODE_H265_STD_PCM_ENABLED_FLAG_SET_BIT_KHR' specifies
--     whether the implementation supports using the application-provided
--     value for
--     'Vulkan.Video.H265.StdVideoH265SpsFlags'::@pcm_enable_flag@ in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-sps SPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H265_STD_SPS_TEMPORAL_MVP_ENABLED_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H265.StdVideoH265SpsFlags'::@sps_temporal_mvp_enabled_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-sps SPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H265_STD_INIT_QP_MINUS26_BIT_KHR' specifies whether
--     the implementation supports using the application-provided value for
--     'Vulkan.Video.H265.StdVideoH265PictureParameterSet'::@init_qp_minus26@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps PPS>
--     when that value is non-zero.
--
-- -   'VIDEO_ENCODE_H265_STD_WEIGHTED_PRED_FLAG_SET_BIT_KHR' specifies
--     whether the implementation supports using the application-provided
--     value for
--     'Vulkan.Video.H265.StdVideoH265PpsFlags'::@weighted_pred_flag@ in
--     the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps PPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H265_STD_WEIGHTED_BIPRED_FLAG_SET_BIT_KHR' specifies
--     whether the implementation supports using the application-provided
--     value for
--     'Vulkan.Video.H265.StdVideoH265PpsFlags'::@weighted_bipred_flag@ in
--     the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps PPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H265_STD_LOG2_PARALLEL_MERGE_LEVEL_MINUS2_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H265.StdVideoH265PictureParameterSet'::@log2_parallel_merge_level_minus2@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps PPS>
--     when that value is non-zero.
--
-- -   'VIDEO_ENCODE_H265_STD_SIGN_DATA_HIDING_ENABLED_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H265.StdVideoH265PpsFlags'::@sign_data_hiding_enabled_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps PPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H265_STD_TRANSFORM_SKIP_ENABLED_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H265.StdVideoH265PpsFlags'::@transform_skip_enabled_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps PPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H265_STD_TRANSFORM_SKIP_ENABLED_FLAG_UNSET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H265.StdVideoH265PpsFlags'::@transform_skip_enabled_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps PPS>
--     when that value is @0@.
--
-- -   'VIDEO_ENCODE_H265_STD_PPS_SLICE_CHROMA_QP_OFFSETS_PRESENT_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H265.StdVideoH265PpsFlags'::@pps_slice_chroma_qp_offsets_present_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps PPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H265_STD_TRANSQUANT_BYPASS_ENABLED_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H265.StdVideoH265PpsFlags'::@transquant_bypass_enabled_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps PPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H265_STD_CONSTRAINED_INTRA_PRED_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H265.StdVideoH265PpsFlags'::@constrained_intra_pred_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps PPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H265_STD_ENTROPY_CODING_SYNC_ENABLED_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H265.StdVideoH265PpsFlags'::@entropy_coding_sync_enabled_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps PPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H265_STD_DEBLOCKING_FILTER_OVERRIDE_ENABLED_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H265.StdVideoH265PpsFlags'::@deblocking_filter_override_enabled_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps PPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H265_STD_DEPENDENT_SLICE_SEGMENTS_ENABLED_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H265.StdVideoH265PpsFlags'::@dependent_slice_segments_enabled_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps PPS>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H265_STD_DEPENDENT_SLICE_SEGMENT_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265SliceSegmentHeader'::@dependent_slice_segment_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-slice-segment-header-params H.265 slice segment header parameters>
--     when that value is @1@.
--
-- -   'VIDEO_ENCODE_H265_STD_SLICE_QP_DELTA_BIT_KHR' specifies whether the
--     implementation supports using the application-provided value for
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265SliceSegmentHeader'::@slice_qp_delta@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-slice-segment-header-params H.265 slice segment header parameters>
--     when that value is identical across the slice segments of the
--     encoded frame.
--
-- -   'VIDEO_ENCODE_H265_STD_DIFFERENT_SLICE_QP_DELTA_BIT_KHR' specifies
--     whether the implementation supports using the application-provided
--     value for
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265SliceSegmentHeader'::@slice_qp_delta@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-slice-segment-header-params H.265 slice segment header parameters>
--     when that value is different across the slice segments of the
--     encoded frame.
--
-- These capability flags provide information to the application about
-- specific H.265 syntax element values that the implementation supports
-- without having to
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-overrides override>
-- them and do not otherwise restrict the values that the application /can/
-- specify for any of the mentioned H.265 syntax elements.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'VideoEncodeH265StdFlagsKHR'
newtype VideoEncodeH265StdFlagBitsKHR = VideoEncodeH265StdFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_SEPARATE_COLOR_PLANE_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_SEPARATE_COLOR_PLANE_FLAG_SET_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_SAMPLE_ADAPTIVE_OFFSET_ENABLED_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_SAMPLE_ADAPTIVE_OFFSET_ENABLED_FLAG_SET_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_SCALING_LIST_DATA_PRESENT_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_SCALING_LIST_DATA_PRESENT_FLAG_SET_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_PCM_ENABLED_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_PCM_ENABLED_FLAG_SET_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00000008

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_SPS_TEMPORAL_MVP_ENABLED_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_SPS_TEMPORAL_MVP_ENABLED_FLAG_SET_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00000010

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_INIT_QP_MINUS26_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_INIT_QP_MINUS26_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00000020

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_WEIGHTED_PRED_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_WEIGHTED_PRED_FLAG_SET_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00000040

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_WEIGHTED_BIPRED_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_WEIGHTED_BIPRED_FLAG_SET_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00000080

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_LOG2_PARALLEL_MERGE_LEVEL_MINUS2_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_LOG2_PARALLEL_MERGE_LEVEL_MINUS2_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00000100

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_SIGN_DATA_HIDING_ENABLED_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_SIGN_DATA_HIDING_ENABLED_FLAG_SET_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00000200

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_TRANSFORM_SKIP_ENABLED_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_TRANSFORM_SKIP_ENABLED_FLAG_SET_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00000400

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_TRANSFORM_SKIP_ENABLED_FLAG_UNSET_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_TRANSFORM_SKIP_ENABLED_FLAG_UNSET_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00000800

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_PPS_SLICE_CHROMA_QP_OFFSETS_PRESENT_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_PPS_SLICE_CHROMA_QP_OFFSETS_PRESENT_FLAG_SET_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00001000

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_TRANSQUANT_BYPASS_ENABLED_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_TRANSQUANT_BYPASS_ENABLED_FLAG_SET_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00002000

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_CONSTRAINED_INTRA_PRED_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_CONSTRAINED_INTRA_PRED_FLAG_SET_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00004000

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_ENTROPY_CODING_SYNC_ENABLED_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_ENTROPY_CODING_SYNC_ENABLED_FLAG_SET_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00008000

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_DEBLOCKING_FILTER_OVERRIDE_ENABLED_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_DEBLOCKING_FILTER_OVERRIDE_ENABLED_FLAG_SET_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00010000

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_DEPENDENT_SLICE_SEGMENTS_ENABLED_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_DEPENDENT_SLICE_SEGMENTS_ENABLED_FLAG_SET_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00020000

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_DEPENDENT_SLICE_SEGMENT_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_DEPENDENT_SLICE_SEGMENT_FLAG_SET_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00040000

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_SLICE_QP_DELTA_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_SLICE_QP_DELTA_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00080000

-- No documentation found for Nested "VkVideoEncodeH265StdFlagBitsKHR" "VK_VIDEO_ENCODE_H265_STD_DIFFERENT_SLICE_QP_DELTA_BIT_KHR"
pattern VIDEO_ENCODE_H265_STD_DIFFERENT_SLICE_QP_DELTA_BIT_KHR = VideoEncodeH265StdFlagBitsKHR 0x00100000

conNameVideoEncodeH265StdFlagBitsKHR :: String
conNameVideoEncodeH265StdFlagBitsKHR = "VideoEncodeH265StdFlagBitsKHR"

enumPrefixVideoEncodeH265StdFlagBitsKHR :: String
enumPrefixVideoEncodeH265StdFlagBitsKHR = "VIDEO_ENCODE_H265_STD_"

showTableVideoEncodeH265StdFlagBitsKHR :: [(VideoEncodeH265StdFlagBitsKHR, String)]
showTableVideoEncodeH265StdFlagBitsKHR =
  [
    ( VIDEO_ENCODE_H265_STD_SEPARATE_COLOR_PLANE_FLAG_SET_BIT_KHR
    , "SEPARATE_COLOR_PLANE_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_SAMPLE_ADAPTIVE_OFFSET_ENABLED_FLAG_SET_BIT_KHR
    , "SAMPLE_ADAPTIVE_OFFSET_ENABLED_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_SCALING_LIST_DATA_PRESENT_FLAG_SET_BIT_KHR
    , "SCALING_LIST_DATA_PRESENT_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_PCM_ENABLED_FLAG_SET_BIT_KHR
    , "PCM_ENABLED_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_SPS_TEMPORAL_MVP_ENABLED_FLAG_SET_BIT_KHR
    , "SPS_TEMPORAL_MVP_ENABLED_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_INIT_QP_MINUS26_BIT_KHR
    , "INIT_QP_MINUS26_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_WEIGHTED_PRED_FLAG_SET_BIT_KHR
    , "WEIGHTED_PRED_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_WEIGHTED_BIPRED_FLAG_SET_BIT_KHR
    , "WEIGHTED_BIPRED_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_LOG2_PARALLEL_MERGE_LEVEL_MINUS2_BIT_KHR
    , "LOG2_PARALLEL_MERGE_LEVEL_MINUS2_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_SIGN_DATA_HIDING_ENABLED_FLAG_SET_BIT_KHR
    , "SIGN_DATA_HIDING_ENABLED_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_TRANSFORM_SKIP_ENABLED_FLAG_SET_BIT_KHR
    , "TRANSFORM_SKIP_ENABLED_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_TRANSFORM_SKIP_ENABLED_FLAG_UNSET_BIT_KHR
    , "TRANSFORM_SKIP_ENABLED_FLAG_UNSET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_PPS_SLICE_CHROMA_QP_OFFSETS_PRESENT_FLAG_SET_BIT_KHR
    , "PPS_SLICE_CHROMA_QP_OFFSETS_PRESENT_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_TRANSQUANT_BYPASS_ENABLED_FLAG_SET_BIT_KHR
    , "TRANSQUANT_BYPASS_ENABLED_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_CONSTRAINED_INTRA_PRED_FLAG_SET_BIT_KHR
    , "CONSTRAINED_INTRA_PRED_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_ENTROPY_CODING_SYNC_ENABLED_FLAG_SET_BIT_KHR
    , "ENTROPY_CODING_SYNC_ENABLED_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_DEBLOCKING_FILTER_OVERRIDE_ENABLED_FLAG_SET_BIT_KHR
    , "DEBLOCKING_FILTER_OVERRIDE_ENABLED_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_DEPENDENT_SLICE_SEGMENTS_ENABLED_FLAG_SET_BIT_KHR
    , "DEPENDENT_SLICE_SEGMENTS_ENABLED_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_DEPENDENT_SLICE_SEGMENT_FLAG_SET_BIT_KHR
    , "DEPENDENT_SLICE_SEGMENT_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_SLICE_QP_DELTA_BIT_KHR
    , "SLICE_QP_DELTA_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_STD_DIFFERENT_SLICE_QP_DELTA_BIT_KHR
    , "DIFFERENT_SLICE_QP_DELTA_BIT_KHR"
    )
  ]

instance Show VideoEncodeH265StdFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeH265StdFlagBitsKHR
      showTableVideoEncodeH265StdFlagBitsKHR
      conNameVideoEncodeH265StdFlagBitsKHR
      (\(VideoEncodeH265StdFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeH265StdFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeH265StdFlagBitsKHR
      showTableVideoEncodeH265StdFlagBitsKHR
      conNameVideoEncodeH265StdFlagBitsKHR
      VideoEncodeH265StdFlagBitsKHR

type VideoEncodeH265RateControlFlagsKHR = VideoEncodeH265RateControlFlagBitsKHR

-- | VkVideoEncodeH265RateControlFlagBitsKHR - H.265 encode rate control bits
--
-- = Description
--
-- -   'VIDEO_ENCODE_H265_RATE_CONTROL_ATTEMPT_HRD_COMPLIANCE_BIT_KHR'
--     specifies that rate control /should/ attempt to produce an HRD
--     compliant bitstream, as defined in annex C of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#itu-t-h265 ITU-T H.265 Specification>.
--
-- -   'VIDEO_ENCODE_H265_RATE_CONTROL_REGULAR_GOP_BIT_KHR' specifies that
--     the application intends to use a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-regular-gop regular GOP structure>
--     according to the parameters specified in the @gopFrameCount@,
--     @idrPeriod@, and @consecutiveBFrameCount@ members of the
--     'VideoEncodeH265RateControlInfoKHR' structure.
--
-- -   'VIDEO_ENCODE_H265_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR'
--     specifies that the application intends to follow a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-ref-pattern-flat flat reference pattern>
--     in the GOP.
--
-- -   'VIDEO_ENCODE_H265_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR'
--     specifies that the application intends to follow a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-ref-pattern-dyadic dyadic reference pattern>
--     in the GOP.
--
-- -   'VIDEO_ENCODE_H265_RATE_CONTROL_TEMPORAL_SUB_LAYER_PATTERN_DYADIC_BIT_KHR'
--     specifies that the application intends to follow a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-layer-pattern-dyadic dyadic temporal sub-layer pattern>.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'VideoEncodeH265RateControlFlagsKHR'
newtype VideoEncodeH265RateControlFlagBitsKHR = VideoEncodeH265RateControlFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeH265RateControlFlagBitsKHR" "VK_VIDEO_ENCODE_H265_RATE_CONTROL_ATTEMPT_HRD_COMPLIANCE_BIT_KHR"
pattern VIDEO_ENCODE_H265_RATE_CONTROL_ATTEMPT_HRD_COMPLIANCE_BIT_KHR = VideoEncodeH265RateControlFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeH265RateControlFlagBitsKHR" "VK_VIDEO_ENCODE_H265_RATE_CONTROL_REGULAR_GOP_BIT_KHR"
pattern VIDEO_ENCODE_H265_RATE_CONTROL_REGULAR_GOP_BIT_KHR = VideoEncodeH265RateControlFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeH265RateControlFlagBitsKHR" "VK_VIDEO_ENCODE_H265_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR"
pattern VIDEO_ENCODE_H265_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR = VideoEncodeH265RateControlFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoEncodeH265RateControlFlagBitsKHR" "VK_VIDEO_ENCODE_H265_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR"
pattern VIDEO_ENCODE_H265_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR = VideoEncodeH265RateControlFlagBitsKHR 0x00000008

-- No documentation found for Nested "VkVideoEncodeH265RateControlFlagBitsKHR" "VK_VIDEO_ENCODE_H265_RATE_CONTROL_TEMPORAL_SUB_LAYER_PATTERN_DYADIC_BIT_KHR"
pattern VIDEO_ENCODE_H265_RATE_CONTROL_TEMPORAL_SUB_LAYER_PATTERN_DYADIC_BIT_KHR = VideoEncodeH265RateControlFlagBitsKHR 0x00000010

conNameVideoEncodeH265RateControlFlagBitsKHR :: String
conNameVideoEncodeH265RateControlFlagBitsKHR = "VideoEncodeH265RateControlFlagBitsKHR"

enumPrefixVideoEncodeH265RateControlFlagBitsKHR :: String
enumPrefixVideoEncodeH265RateControlFlagBitsKHR = "VIDEO_ENCODE_H265_RATE_CONTROL_"

showTableVideoEncodeH265RateControlFlagBitsKHR :: [(VideoEncodeH265RateControlFlagBitsKHR, String)]
showTableVideoEncodeH265RateControlFlagBitsKHR =
  [
    ( VIDEO_ENCODE_H265_RATE_CONTROL_ATTEMPT_HRD_COMPLIANCE_BIT_KHR
    , "ATTEMPT_HRD_COMPLIANCE_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_RATE_CONTROL_REGULAR_GOP_BIT_KHR
    , "REGULAR_GOP_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR
    , "REFERENCE_PATTERN_FLAT_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR
    , "REFERENCE_PATTERN_DYADIC_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_RATE_CONTROL_TEMPORAL_SUB_LAYER_PATTERN_DYADIC_BIT_KHR
    , "TEMPORAL_SUB_LAYER_PATTERN_DYADIC_BIT_KHR"
    )
  ]

instance Show VideoEncodeH265RateControlFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeH265RateControlFlagBitsKHR
      showTableVideoEncodeH265RateControlFlagBitsKHR
      conNameVideoEncodeH265RateControlFlagBitsKHR
      (\(VideoEncodeH265RateControlFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeH265RateControlFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeH265RateControlFlagBitsKHR
      showTableVideoEncodeH265RateControlFlagBitsKHR
      conNameVideoEncodeH265RateControlFlagBitsKHR
      VideoEncodeH265RateControlFlagBitsKHR

type VideoEncodeH265CtbSizeFlagsKHR = VideoEncodeH265CtbSizeFlagBitsKHR

-- | VkVideoEncodeH265CtbSizeFlagBitsKHR - Supported CTB sizes for H.265
-- video encode
--
-- = Description
--
-- -   'VIDEO_ENCODE_H265_CTB_SIZE_16_BIT_KHR' specifies that a CTB size of
--     16x16 is supported.
--
-- -   'VIDEO_ENCODE_H265_CTB_SIZE_32_BIT_KHR' specifies that a CTB size of
--     32x32 is supported.
--
-- -   'VIDEO_ENCODE_H265_CTB_SIZE_64_BIT_KHR' specifies that a CTB size of
--     64x64 is supported.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'VideoEncodeH265CtbSizeFlagsKHR'
newtype VideoEncodeH265CtbSizeFlagBitsKHR = VideoEncodeH265CtbSizeFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeH265CtbSizeFlagBitsKHR" "VK_VIDEO_ENCODE_H265_CTB_SIZE_16_BIT_KHR"
pattern VIDEO_ENCODE_H265_CTB_SIZE_16_BIT_KHR = VideoEncodeH265CtbSizeFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeH265CtbSizeFlagBitsKHR" "VK_VIDEO_ENCODE_H265_CTB_SIZE_32_BIT_KHR"
pattern VIDEO_ENCODE_H265_CTB_SIZE_32_BIT_KHR = VideoEncodeH265CtbSizeFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeH265CtbSizeFlagBitsKHR" "VK_VIDEO_ENCODE_H265_CTB_SIZE_64_BIT_KHR"
pattern VIDEO_ENCODE_H265_CTB_SIZE_64_BIT_KHR = VideoEncodeH265CtbSizeFlagBitsKHR 0x00000004

conNameVideoEncodeH265CtbSizeFlagBitsKHR :: String
conNameVideoEncodeH265CtbSizeFlagBitsKHR = "VideoEncodeH265CtbSizeFlagBitsKHR"

enumPrefixVideoEncodeH265CtbSizeFlagBitsKHR :: String
enumPrefixVideoEncodeH265CtbSizeFlagBitsKHR = "VIDEO_ENCODE_H265_CTB_SIZE_"

showTableVideoEncodeH265CtbSizeFlagBitsKHR :: [(VideoEncodeH265CtbSizeFlagBitsKHR, String)]
showTableVideoEncodeH265CtbSizeFlagBitsKHR =
  [
    ( VIDEO_ENCODE_H265_CTB_SIZE_16_BIT_KHR
    , "16_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_CTB_SIZE_32_BIT_KHR
    , "32_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_CTB_SIZE_64_BIT_KHR
    , "64_BIT_KHR"
    )
  ]

instance Show VideoEncodeH265CtbSizeFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeH265CtbSizeFlagBitsKHR
      showTableVideoEncodeH265CtbSizeFlagBitsKHR
      conNameVideoEncodeH265CtbSizeFlagBitsKHR
      (\(VideoEncodeH265CtbSizeFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeH265CtbSizeFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeH265CtbSizeFlagBitsKHR
      showTableVideoEncodeH265CtbSizeFlagBitsKHR
      conNameVideoEncodeH265CtbSizeFlagBitsKHR
      VideoEncodeH265CtbSizeFlagBitsKHR

type VideoEncodeH265TransformBlockSizeFlagsKHR = VideoEncodeH265TransformBlockSizeFlagBitsKHR

-- | VkVideoEncodeH265TransformBlockSizeFlagBitsKHR - Supported transform
-- block sizes for H.265 video encode
--
-- = Description
--
-- -   'VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_4_BIT_KHR' specifies that a
--     transform block size of 4x4 is supported.
--
-- -   'VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_8_BIT_KHR' specifies that a
--     transform block size of 8x8 is supported.
--
-- -   'VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_16_BIT_KHR' specifies that a
--     transform block size of 16x16 is supported.
--
-- -   'VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_32_BIT_KHR' specifies that a
--     transform block size of 32x32 is supported.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- 'VideoEncodeH265TransformBlockSizeFlagsKHR'
newtype VideoEncodeH265TransformBlockSizeFlagBitsKHR = VideoEncodeH265TransformBlockSizeFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeH265TransformBlockSizeFlagBitsKHR" "VK_VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_4_BIT_KHR"
pattern VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_4_BIT_KHR = VideoEncodeH265TransformBlockSizeFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeH265TransformBlockSizeFlagBitsKHR" "VK_VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_8_BIT_KHR"
pattern VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_8_BIT_KHR = VideoEncodeH265TransformBlockSizeFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeH265TransformBlockSizeFlagBitsKHR" "VK_VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_16_BIT_KHR"
pattern VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_16_BIT_KHR = VideoEncodeH265TransformBlockSizeFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoEncodeH265TransformBlockSizeFlagBitsKHR" "VK_VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_32_BIT_KHR"
pattern VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_32_BIT_KHR = VideoEncodeH265TransformBlockSizeFlagBitsKHR 0x00000008

conNameVideoEncodeH265TransformBlockSizeFlagBitsKHR :: String
conNameVideoEncodeH265TransformBlockSizeFlagBitsKHR = "VideoEncodeH265TransformBlockSizeFlagBitsKHR"

enumPrefixVideoEncodeH265TransformBlockSizeFlagBitsKHR :: String
enumPrefixVideoEncodeH265TransformBlockSizeFlagBitsKHR = "VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_"

showTableVideoEncodeH265TransformBlockSizeFlagBitsKHR :: [(VideoEncodeH265TransformBlockSizeFlagBitsKHR, String)]
showTableVideoEncodeH265TransformBlockSizeFlagBitsKHR =
  [
    ( VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_4_BIT_KHR
    , "4_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_8_BIT_KHR
    , "8_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_16_BIT_KHR
    , "16_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_H265_TRANSFORM_BLOCK_SIZE_32_BIT_KHR
    , "32_BIT_KHR"
    )
  ]

instance Show VideoEncodeH265TransformBlockSizeFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeH265TransformBlockSizeFlagBitsKHR
      showTableVideoEncodeH265TransformBlockSizeFlagBitsKHR
      conNameVideoEncodeH265TransformBlockSizeFlagBitsKHR
      (\(VideoEncodeH265TransformBlockSizeFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeH265TransformBlockSizeFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeH265TransformBlockSizeFlagBitsKHR
      showTableVideoEncodeH265TransformBlockSizeFlagBitsKHR
      conNameVideoEncodeH265TransformBlockSizeFlagBitsKHR
      VideoEncodeH265TransformBlockSizeFlagBitsKHR

type KHR_VIDEO_ENCODE_H265_SPEC_VERSION = 14

-- No documentation found for TopLevel "VK_KHR_VIDEO_ENCODE_H265_SPEC_VERSION"
pattern KHR_VIDEO_ENCODE_H265_SPEC_VERSION :: forall a . Integral a => a
pattern KHR_VIDEO_ENCODE_H265_SPEC_VERSION = 14


type KHR_VIDEO_ENCODE_H265_EXTENSION_NAME = "VK_KHR_video_encode_h265"

-- No documentation found for TopLevel "VK_KHR_VIDEO_ENCODE_H265_EXTENSION_NAME"
pattern KHR_VIDEO_ENCODE_H265_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern KHR_VIDEO_ENCODE_H265_EXTENSION_NAME = "VK_KHR_video_encode_h265"

