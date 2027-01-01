{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_encode_queue - device extension
--
-- = VK_KHR_video_encode_queue
--
-- [__Name String__]
--     @VK_KHR_video_encode_queue@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     300
--
-- [__Revision__]
--     12
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>
--     and
--         
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_synchronization2 VK_KHR_synchronization2>
--          or
--         
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.3 Vulkan Version 1.3>
--
-- [__API Interactions__]
--
--     -   Interacts with VK_VERSION_1_3
--
--     -   Interacts with VK_KHR_format_feature_flags2
--
-- [__Contact__]
--
--     -   Ahmed Abdelkhalek
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_encode_queue] @aabdelkh%0A*Here describe the issue or question you have about the VK_KHR_video_encode_queue extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_encode_queue.adoc VK_KHR_video_encode_queue>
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
--     -   Damien Kessler, NVIDIA
--
--     -   George Hao, AMD
--
--     -   Jake Beju, AMD
--
--     -   Peter Fang, AMD
--
--     -   Piers Daniell, NVIDIA
--
--     -   Srinath Kumarapuram, NVIDIA
--
--     -   Thomas J. Meier, NVIDIA
--
--     -   Tony Zlatinski, NVIDIA
--
--     -   Ravi Chaudhary, NVIDIA
--
--     -   Yang Liu, AMD
--
--     -   Daniel Rakos, RasterGrid
--
--     -   Ping Liu, Intel
--
--     -   Aidan Fabius, Lynx
--
--     -   Lynne Iribarren, Independent
--
-- == Description
--
-- This extension builds upon the @VK_KHR_video_queue@ extension by adding
-- common APIs specific to video encoding and thus enabling implementations
-- to expose queue families supporting video encode operations.
--
-- More specifically, it adds video encode specific capabilities and a new
-- command buffer command that allows recording video encode operations
-- against a video session.
--
-- This extension is to be used in conjunction with other codec specific
-- video encode extensions that enable encoding video sequences of specific
-- video compression standards.
--
-- == New Commands
--
-- -   'cmdEncodeVideoKHR'
--
-- -   'getEncodedVideoSessionParametersKHR'
--
-- -   'getPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR'
--
-- == New Structures
--
-- -   'PhysicalDeviceVideoEncodeQualityLevelInfoKHR'
--
-- -   'VideoEncodeInfoKHR'
--
-- -   'VideoEncodeQualityLevelPropertiesKHR'
--
-- -   'VideoEncodeRateControlLayerInfoKHR'
--
-- -   'VideoEncodeSessionParametersFeedbackInfoKHR'
--
-- -   'VideoEncodeSessionParametersGetInfoKHR'
--
-- -   Extending 'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'QueryPoolVideoEncodeFeedbackCreateInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoEncodeCapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR':
--
--     -   'VideoEncodeRateControlInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR':
--
--     -   'VideoEncodeQualityLevelInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR',
--     'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'VideoEncodeUsageInfoKHR'
--
-- == New Enums
--
-- -   'VideoEncodeCapabilityFlagBitsKHR'
--
-- -   'VideoEncodeContentFlagBitsKHR'
--
-- -   'VideoEncodeFeedbackFlagBitsKHR'
--
-- -   'VideoEncodeRateControlModeFlagBitsKHR'
--
-- -   'VideoEncodeTuningModeKHR'
--
-- -   'VideoEncodeUsageFlagBitsKHR'
--
-- == New Bitmasks
--
-- -   'VideoEncodeCapabilityFlagsKHR'
--
-- -   'VideoEncodeContentFlagsKHR'
--
-- -   'VideoEncodeFeedbackFlagsKHR'
--
-- -   'VideoEncodeFlagsKHR'
--
-- -   'VideoEncodeRateControlFlagsKHR'
--
-- -   'VideoEncodeRateControlModeFlagsKHR'
--
-- -   'VideoEncodeUsageFlagsKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_ENCODE_QUEUE_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_ENCODE_QUEUE_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core13.Enums.AccessFlags2.AccessFlagBits2':
--
--     -   'Vulkan.Core13.Enums.AccessFlags2.ACCESS_2_VIDEO_ENCODE_READ_BIT_KHR'
--
--     -   'Vulkan.Core13.Enums.AccessFlags2.ACCESS_2_VIDEO_ENCODE_WRITE_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Core10.Enums.BufferUsageFlagBits.BufferUsageFlagBits':
--
--     -   'Vulkan.Core10.Enums.BufferUsageFlagBits.BUFFER_USAGE_VIDEO_ENCODE_DST_BIT_KHR'
--
--     -   'Vulkan.Core10.Enums.BufferUsageFlagBits.BUFFER_USAGE_VIDEO_ENCODE_SRC_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Core10.Enums.FormatFeatureFlagBits.FormatFeatureFlagBits':
--
--     -   'Vulkan.Core10.Enums.FormatFeatureFlagBits.FORMAT_FEATURE_VIDEO_ENCODE_DPB_BIT_KHR'
--
--     -   'Vulkan.Core10.Enums.FormatFeatureFlagBits.FORMAT_FEATURE_VIDEO_ENCODE_INPUT_BIT_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.ImageLayout.ImageLayout':
--
--     -   'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_VIDEO_ENCODE_DPB_KHR'
--
--     -   'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_VIDEO_ENCODE_DST_KHR'
--
--     -   'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_VIDEO_ENCODE_SRC_KHR'
--
-- -   Extending
--     'Vulkan.Core10.Enums.ImageUsageFlagBits.ImageUsageFlagBits':
--
--     -   'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_DPB_BIT_KHR'
--
--     -   'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_DST_BIT_KHR'
--
--     -   'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_SRC_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Core13.Enums.PipelineStageFlags2.PipelineStageFlagBits2':
--
--     -   'Vulkan.Core13.Enums.PipelineStageFlags2.PIPELINE_STAGE_2_VIDEO_ENCODE_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.QueryResultStatusKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.QUERY_RESULT_STATUS_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.QueryType.QueryType':
--
--     -   'Vulkan.Core10.Enums.QueryType.QUERY_TYPE_VIDEO_ENCODE_FEEDBACK_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.QueueFlagBits.QueueFlagBits':
--
--     -   'Vulkan.Core10.Enums.QueueFlagBits.QUEUE_VIDEO_ENCODE_BIT_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.Result.Result':
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_INVALID_VIDEO_STD_PARAMETERS_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_QUALITY_LEVEL_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_QUERY_POOL_VIDEO_ENCODE_FEEDBACK_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_QUALITY_LEVEL_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_QUALITY_LEVEL_PROPERTIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_RATE_CONTROL_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_RATE_CONTROL_LAYER_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_PARAMETERS_FEEDBACK_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_PARAMETERS_GET_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_USAGE_INFO_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODING_CONTROL_ENCODE_QUALITY_LEVEL_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_ALLOW_ENCODE_PARAMETER_OPTIMIZATIONS_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_format_feature_flags2 VK_KHR_format_feature_flags2>
-- or
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.3 Vulkan Version 1.3>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core13.Enums.FormatFeatureFlags2.FormatFeatureFlagBits2':
--
--     -   'Vulkan.Core13.Enums.FormatFeatureFlags2.FORMAT_FEATURE_2_VIDEO_ENCODE_DPB_BIT_KHR'
--
--     -   'Vulkan.Core13.Enums.FormatFeatureFlags2.FORMAT_FEATURE_2_VIDEO_ENCODE_INPUT_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2018-07-23 (Ahmed Abdelkhalek)
--
--     -   Initial draft
--
-- -   Revision 1.1, 10\/29\/2019 (Tony Zlatinski)
--
--     -   Updated the reserved spec tokens and renamed VkVideoEncoderKHR
--         to VkVideoSessionKHR
--
-- -   Revision 1.6, Jan 08 2020 (Tony Zlatinski)
--
--     -   API unify with the video_decode_queue spec
--
-- -   Revision 2, March 29 2021 (Tony Zlatinski)
--
--     -   Spec and API updates.
--
-- -   Revision 3, 2021-09-30 (Jon Leech)
--
--     -   Add interaction with @VK_KHR_format_feature_flags2@ to @vk.xml@
--
-- -   Revision 4, 2022-02-10 (Ahmed Abdelkhalek)
--
--     -   Updates to encode capability interface
--
-- -   Revision 5, 2022-03-31 (Ahmed Abdelkhalek)
--
--     -   Remove redundant VkVideoEncodeInfoKHR.codedExtent
--
-- -   Revision 6, 2022-07-18 (Daniel Rakos)
--
--     -   Remove @VkVideoEncodeRateControlFlagBitsKHR@ and
--         'VideoEncodeFlagBitsKHR' as they contain no defined flags for
--         now
--
--     -   Add
--         'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_BIT_KHR'
--         and @VK_VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_LAYER_BIT_KHR@
--         to indicate rate control and rate control layer change requests,
--         respectively, in video coding control operations
--
-- -   Revision 7, 2022-08-12 (Daniel Rakos)
--
--     -   Add VkVideoEncodeUsageInfoKHR structure and related flags
--
-- -   Revision 8, 2023-03-06 (Daniel Rakos)
--
--     -   Replace @VK_QUERY_TYPE_VIDEO_ENCODE_BITSTREAM_BUFFER_RANGE_KHR@
--         queries with more generic
--         'Vulkan.Core10.Enums.QueryType.QUERY_TYPE_VIDEO_ENCODE_FEEDBACK_KHR'
--         queries that can be extended in the future with more feedback
--         values
--
--     -   Rename @dstBitstreamBuffer@, @dstBitstreamBufferOffset@, and
--         @dstBitstreamBufferMaxRange@ in 'VideoEncodeInfoKHR' to
--         @dstBuffer@, @dstBufferOffset@, and @dstBufferRange@,
--         respectively, for consistency with the naming convention in the
--         video decode extensions
--
--     -   Change the type of @rateControlLayerCount@ and
--         @qualityLevelCount@ in 'VideoEncodeCapabilitiesKHR' from
--         @uint8_t@ to @uint32_t@ and rename them to
--         @maxRateControlLayers@ and @maxQualityLevels@, respectively
--
--     -   Change the type of @averageBitrate@ and @maxBitrate@ in
--         'VideoEncodeRateControlLayerInfoKHR' from @uint32_t@ to
--         @uint64_t@
--
--     -   Fixed the definition of rate control flag bits and added the new
--         'VIDEO_ENCODE_RATE_CONTROL_MODE_DEFAULT_KHR' constant to
--         indicate implementation-specific automatic rate control
--
--     -   Change the type of @VkVideoEncodeRateControlInfoKHR::layerCount@
--         from @uint8_t@ to @uint32_t@
--
--     -   Rename @pLayerConfigs@ to @pLayers@ in
--         'VideoEncodeRateControlInfoKHR'
--
-- -   Revision 9, 2023-03-28 (Daniel Rakos)
--
--     -   Removed
--         @VK_VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_LAYER_BIT_KHR@ and
--         the ability to change the state of individual rate control
--         layers
--
--     -   Added new
--         'VIDEO_ENCODE_FEEDBACK_BITSTREAM_HAS_OVERRIDES_BIT_KHR' flag to
--         video encode feedback queries
--
--     -   Added new video session create flag
--         'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_ALLOW_ENCODE_PARAMETER_OPTIMIZATIONS_BIT_KHR'
--         to opt-in to video session and encoding parameter optimizations
--
--     -   Added the 'getEncodedVideoSessionParametersKHR' command to
--         enable retrieving encoded video session parameter data
--
--     -   Moved @virtualBufferSizeInMs@ and @initialVirtualBufferSizeInMs@
--         from 'VideoEncodeRateControlLayerInfoKHR' to
--         'VideoEncodeRateControlInfoKHR'
--
--     -   Added @maxBitrate@ capability
--
--     -   Renamed @inputImageDataFillAlignment@ capability to
--         @encodeInputPictureGranularity@ to better reflect its purpose
--
--     -   Added new
--         'getPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR' command
--         and related structures to enable querying recommended settings
--         for video encode quality levels
--
--     -   Added
--         'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODING_CONTROL_ENCODE_QUALITY_LEVEL_BIT_KHR'
--         flag and 'VideoEncodeQualityLevelInfoKHR' structure to allow
--         controlling video encode quality level and removed
--         @qualityLevel@ from the encode operation parameters
--
-- -   Revision 10, 2023-07-19 (Daniel Rakos)
--
--     -   Added
--         'Vulkan.Extensions.VK_KHR_video_queue.QUERY_RESULT_STATUS_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_KHR'
--         query result status code and the related capability flag
--         'VIDEO_ENCODE_CAPABILITY_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_DETECTION_BIT_KHR'
--
-- -   Revision 11, 2023-09-04 (Daniel Rakos)
--
--     -   Extension is no longer provisional
--
-- -   Revision 12, 2023-12-05 (Daniel Rakos)
--
--     -   Require the specification of a reconstructed picture in all
--         cases, except when the video session was created with no DPB
--         slots to match shipping implementations
--
--     -   Make DPB slot activation behavior codec-specific to continue
--         allowing application control over reference picture setup now
--         that a reconstructed picture is always mandatory
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_encode_queue Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_encode_queue  ( VideoEncodeSessionParametersGetInfoKHR
                                                    , VideoEncodeSessionParametersFeedbackInfoKHR
                                                    , VideoEncodeUsageInfoKHR
                                                    , VideoEncodeInfoKHR
                                                    , QueryPoolVideoEncodeFeedbackCreateInfoKHR
                                                    , VideoEncodeQualityLevelPropertiesKHR
                                                    , VideoEncodeRateControlLayerInfoKHR
                                                    , VideoEncodeCapabilitiesKHR
                                                    , VideoEncodeQualityLevelInfoKHR
                                                    , VideoEncodeRateControlInfoKHR
                                                    , PhysicalDeviceVideoEncodeQualityLevelInfoKHR
                                                    ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)
import Vulkan.CStruct.Extends (Chain)
import Vulkan.CStruct.Extends (Extendss)
import Vulkan.CStruct.Extends (PeekChain)
import Vulkan.CStruct.Extends (PokeChain)
type role VideoEncodeSessionParametersGetInfoKHR nominal
data VideoEncodeSessionParametersGetInfoKHR (es :: [Type])

instance ( Extendss VideoEncodeSessionParametersGetInfoKHR es
         , PokeChain es ) => ToCStruct (VideoEncodeSessionParametersGetInfoKHR es)
instance Show (Chain es) => Show (VideoEncodeSessionParametersGetInfoKHR es)

instance ( Extendss VideoEncodeSessionParametersGetInfoKHR es
         , PeekChain es ) => FromCStruct (VideoEncodeSessionParametersGetInfoKHR es)


type role VideoEncodeSessionParametersFeedbackInfoKHR nominal
data VideoEncodeSessionParametersFeedbackInfoKHR (es :: [Type])

instance ( Extendss VideoEncodeSessionParametersFeedbackInfoKHR es
         , PokeChain es ) => ToCStruct (VideoEncodeSessionParametersFeedbackInfoKHR es)
instance Show (Chain es) => Show (VideoEncodeSessionParametersFeedbackInfoKHR es)

instance ( Extendss VideoEncodeSessionParametersFeedbackInfoKHR es
         , PeekChain es ) => FromCStruct (VideoEncodeSessionParametersFeedbackInfoKHR es)


data VideoEncodeUsageInfoKHR

instance ToCStruct VideoEncodeUsageInfoKHR
instance Show VideoEncodeUsageInfoKHR

instance FromCStruct VideoEncodeUsageInfoKHR


type role VideoEncodeInfoKHR nominal
data VideoEncodeInfoKHR (es :: [Type])

instance ( Extendss VideoEncodeInfoKHR es
         , PokeChain es ) => ToCStruct (VideoEncodeInfoKHR es)
instance Show (Chain es) => Show (VideoEncodeInfoKHR es)

instance ( Extendss VideoEncodeInfoKHR es
         , PeekChain es ) => FromCStruct (VideoEncodeInfoKHR es)


data QueryPoolVideoEncodeFeedbackCreateInfoKHR

instance ToCStruct QueryPoolVideoEncodeFeedbackCreateInfoKHR
instance Show QueryPoolVideoEncodeFeedbackCreateInfoKHR

instance FromCStruct QueryPoolVideoEncodeFeedbackCreateInfoKHR


type role VideoEncodeQualityLevelPropertiesKHR nominal
data VideoEncodeQualityLevelPropertiesKHR (es :: [Type])

instance ( Extendss VideoEncodeQualityLevelPropertiesKHR es
         , PokeChain es ) => ToCStruct (VideoEncodeQualityLevelPropertiesKHR es)
instance Show (Chain es) => Show (VideoEncodeQualityLevelPropertiesKHR es)

instance ( Extendss VideoEncodeQualityLevelPropertiesKHR es
         , PeekChain es ) => FromCStruct (VideoEncodeQualityLevelPropertiesKHR es)


type role VideoEncodeRateControlLayerInfoKHR nominal
data VideoEncodeRateControlLayerInfoKHR (es :: [Type])

instance ( Extendss VideoEncodeRateControlLayerInfoKHR es
         , PokeChain es ) => ToCStruct (VideoEncodeRateControlLayerInfoKHR es)
instance Show (Chain es) => Show (VideoEncodeRateControlLayerInfoKHR es)

instance ( Extendss VideoEncodeRateControlLayerInfoKHR es
         , PeekChain es ) => FromCStruct (VideoEncodeRateControlLayerInfoKHR es)


data VideoEncodeCapabilitiesKHR

instance ToCStruct VideoEncodeCapabilitiesKHR
instance Show VideoEncodeCapabilitiesKHR

instance FromCStruct VideoEncodeCapabilitiesKHR


data VideoEncodeQualityLevelInfoKHR

instance ToCStruct VideoEncodeQualityLevelInfoKHR
instance Show VideoEncodeQualityLevelInfoKHR

instance FromCStruct VideoEncodeQualityLevelInfoKHR


data VideoEncodeRateControlInfoKHR

instance ToCStruct VideoEncodeRateControlInfoKHR
instance Show VideoEncodeRateControlInfoKHR

instance FromCStruct VideoEncodeRateControlInfoKHR


data PhysicalDeviceVideoEncodeQualityLevelInfoKHR

instance ToCStruct PhysicalDeviceVideoEncodeQualityLevelInfoKHR
instance Show PhysicalDeviceVideoEncodeQualityLevelInfoKHR

instance FromCStruct PhysicalDeviceVideoEncodeQualityLevelInfoKHR

