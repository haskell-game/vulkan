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
module Vulkan.Extensions.VK_KHR_video_encode_queue  ( getPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR
                                                    , getEncodedVideoSessionParametersKHR
                                                    , cmdEncodeVideoKHR
                                                    , VideoEncodeSessionParametersGetInfoKHR(..)
                                                    , VideoEncodeSessionParametersFeedbackInfoKHR(..)
                                                    , VideoEncodeUsageInfoKHR(..)
                                                    , VideoEncodeInfoKHR(..)
                                                    , QueryPoolVideoEncodeFeedbackCreateInfoKHR(..)
                                                    , VideoEncodeQualityLevelInfoKHR(..)
                                                    , PhysicalDeviceVideoEncodeQualityLevelInfoKHR(..)
                                                    , VideoEncodeQualityLevelPropertiesKHR(..)
                                                    , VideoEncodeRateControlInfoKHR(..)
                                                    , VideoEncodeRateControlLayerInfoKHR(..)
                                                    , VideoEncodeCapabilitiesKHR(..)
                                                    , VideoEncodeRateControlFlagsKHR(..)
                                                    , VideoEncodeFlagsKHR
                                                    , VideoEncodeFlagBitsKHR( VIDEO_ENCODE_WITH_EMPHASIS_MAP_BIT_KHR
                                                                            , VIDEO_ENCODE_WITH_QUANTIZATION_DELTA_MAP_BIT_KHR
                                                                            , VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR
                                                                            , ..
                                                                            )
                                                    , VideoEncodeUsageFlagsKHR
                                                    , VideoEncodeUsageFlagBitsKHR( VIDEO_ENCODE_USAGE_DEFAULT_KHR
                                                                                 , VIDEO_ENCODE_USAGE_TRANSCODING_BIT_KHR
                                                                                 , VIDEO_ENCODE_USAGE_STREAMING_BIT_KHR
                                                                                 , VIDEO_ENCODE_USAGE_RECORDING_BIT_KHR
                                                                                 , VIDEO_ENCODE_USAGE_CONFERENCING_BIT_KHR
                                                                                 , ..
                                                                                 )
                                                    , VideoEncodeContentFlagsKHR
                                                    , VideoEncodeContentFlagBitsKHR( VIDEO_ENCODE_CONTENT_DEFAULT_KHR
                                                                                   , VIDEO_ENCODE_CONTENT_CAMERA_BIT_KHR
                                                                                   , VIDEO_ENCODE_CONTENT_DESKTOP_BIT_KHR
                                                                                   , VIDEO_ENCODE_CONTENT_RENDERED_BIT_KHR
                                                                                   , ..
                                                                                   )
                                                    , VideoEncodeTuningModeKHR( VIDEO_ENCODE_TUNING_MODE_DEFAULT_KHR
                                                                              , VIDEO_ENCODE_TUNING_MODE_HIGH_QUALITY_KHR
                                                                              , VIDEO_ENCODE_TUNING_MODE_LOW_LATENCY_KHR
                                                                              , VIDEO_ENCODE_TUNING_MODE_ULTRA_LOW_LATENCY_KHR
                                                                              , VIDEO_ENCODE_TUNING_MODE_LOSSLESS_KHR
                                                                              , ..
                                                                              )
                                                    , VideoEncodeCapabilityFlagsKHR
                                                    , VideoEncodeCapabilityFlagBitsKHR( VIDEO_ENCODE_CAPABILITY_PRECEDING_EXTERNALLY_ENCODED_BYTES_BIT_KHR
                                                                                      , VIDEO_ENCODE_CAPABILITY_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_DETECTION_BIT_KHR
                                                                                      , VIDEO_ENCODE_CAPABILITY_EMPHASIS_MAP_BIT_KHR
                                                                                      , VIDEO_ENCODE_CAPABILITY_QUANTIZATION_DELTA_MAP_BIT_KHR
                                                                                      , ..
                                                                                      )
                                                    , VideoEncodeFeedbackFlagsKHR
                                                    , VideoEncodeFeedbackFlagBitsKHR( VIDEO_ENCODE_FEEDBACK_BITSTREAM_BUFFER_OFFSET_BIT_KHR
                                                                                    , VIDEO_ENCODE_FEEDBACK_BITSTREAM_BYTES_WRITTEN_BIT_KHR
                                                                                    , VIDEO_ENCODE_FEEDBACK_BITSTREAM_HAS_OVERRIDES_BIT_KHR
                                                                                    , VIDEO_ENCODE_FEEDBACK_PICTURE_PARTITION_COUNT_BIT_KHR
                                                                                    , VIDEO_ENCODE_FEEDBACK_SKIPPED_PIXELS_BIT_KHR
                                                                                    , VIDEO_ENCODE_FEEDBACK_INTER_PIXELS_BIT_KHR
                                                                                    , VIDEO_ENCODE_FEEDBACK_INTRA_PIXELS_BIT_KHR
                                                                                    , VIDEO_ENCODE_FEEDBACK_MAX_QUANTIZATION_BIT_KHR
                                                                                    , VIDEO_ENCODE_FEEDBACK_MIN_QUANTIZATION_BIT_KHR
                                                                                    , VIDEO_ENCODE_FEEDBACK_AVERAGE_QUANTIZATION_BIT_KHR
                                                                                    , ..
                                                                                    )
                                                    , VideoEncodeRateControlModeFlagsKHR
                                                    , VideoEncodeRateControlModeFlagBitsKHR( VIDEO_ENCODE_RATE_CONTROL_MODE_DEFAULT_KHR
                                                                                           , VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR
                                                                                           , VIDEO_ENCODE_RATE_CONTROL_MODE_CBR_BIT_KHR
                                                                                           , VIDEO_ENCODE_RATE_CONTROL_MODE_VBR_BIT_KHR
                                                                                           , ..
                                                                                           )
                                                    , KHR_VIDEO_ENCODE_QUEUE_SPEC_VERSION
                                                    , pattern KHR_VIDEO_ENCODE_QUEUE_SPEC_VERSION
                                                    , KHR_VIDEO_ENCODE_QUEUE_EXTENSION_NAME
                                                    , pattern KHR_VIDEO_ENCODE_QUEUE_EXTENSION_NAME
                                                    , VideoSessionParametersKHR(..)
                                                    , VideoProfileInfoKHR(..)
                                                    , VideoPictureResourceInfoKHR(..)
                                                    , VideoReferenceSlotInfoKHR(..)
                                                    , VideoCodecOperationFlagBitsKHR(..)
                                                    , VideoCodecOperationFlagsKHR
                                                    , VideoChromaSubsamplingFlagBitsKHR(..)
                                                    , VideoChromaSubsamplingFlagsKHR
                                                    , VideoComponentBitDepthFlagBitsKHR(..)
                                                    , VideoComponentBitDepthFlagsKHR
                                                    , VideoSessionCreateFlagBitsKHR(..)
                                                    , VideoSessionCreateFlagsKHR
                                                    , VideoCodingControlFlagBitsKHR(..)
                                                    , VideoCodingControlFlagsKHR
                                                    , QueryResultStatusKHR(..)
                                                    ) where

import Data.Bits (Bits)
import Data.Bits (FiniteBits)
import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import Vulkan.Internal.Utils (traceAroundEvent)
import Control.Exception.Base (bracket)
import Control.Monad (unless)
import Control.Monad.IO.Class (liftIO)
import Data.Typeable (eqT)
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Alloc (callocBytes)
import Foreign.Marshal.Alloc (free)
import Foreign.Marshal.Utils (maybePeek)
import GHC.Base (when)
import GHC.IO (throwIO)
import GHC.Ptr (castPtr)
import GHC.Ptr (nullFunPtr)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import GHC.Show (showString)
import GHC.Show (showsPrec)
import Numeric (showHex)
import Data.ByteString (packCStringLen)
import Data.Coerce (coerce)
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
import Control.Monad.IO.Class (MonadIO)
import Data.Proxy (Proxy(Proxy))
import Data.String (IsString)
import Data.Type.Equality ((:~:)(Refl))
import Data.Typeable (Typeable)
import Foreign.C.Types (CChar)
import Foreign.C.Types (CSize)
import Foreign.C.Types (CSize(..))
import Foreign.Storable (Storable)
import Foreign.Storable (Storable(peek))
import Foreign.Storable (Storable(poke))
import qualified Foreign.Storable (Storable(..))
import GHC.Generics (Generic)
import GHC.IO.Exception (IOErrorType(..))
import GHC.IO.Exception (IOException(..))
import Data.Int (Int32)
import Foreign.Ptr (FunPtr)
import Foreign.Ptr (Ptr)
import GHC.Read (Read(readPrec))
import GHC.Show (Show(showsPrec))
import Data.Word (Word32)
import Data.Word (Word64)
import Data.ByteString (ByteString)
import Data.Kind (Type)
import Control.Monad.Trans.Cont (ContT(..))
import Data.Vector (Vector)
import Vulkan.CStruct.Utils (advancePtrBytes)
import Vulkan.Core10.FundamentalTypes (bool32ToBool)
import Vulkan.Core10.FundamentalTypes (boolToBool32)
import Vulkan.CStruct.Extends (forgetExtensions)
import Vulkan.Video.Dynamic (getVideoDeviceCmds)
import Vulkan.Video.Dynamic (getVideoInstanceCmds)
import Vulkan.CStruct.Extends (peekSomeCStruct)
import Vulkan.CStruct.Extends (pokeSomeCStruct)
import Vulkan.CStruct.Extends (withSomeCStruct)
import Vulkan.NamedType ((:::))
import Vulkan.Core10.FundamentalTypes (Bool32)
import Vulkan.Core10.Handles (Buffer)
import Vulkan.CStruct.Extends (Chain)
import Vulkan.Core10.Handles (CommandBuffer)
import Vulkan.Core10.Handles (CommandBuffer(..))
import Vulkan.Core10.Handles (CommandBuffer(CommandBuffer))
import Vulkan.Core10.Handles (CommandBuffer_T)
import Vulkan.Core10.Handles (Device)
import Vulkan.Core10.Handles (Device(..))
import Vulkan.Core10.Handles (Device(Device))
import Vulkan.Core10.FundamentalTypes (DeviceSize)
import Vulkan.Core10.Handles (Device_T)
import Vulkan.CStruct.Extends (Extends)
import Vulkan.CStruct.Extends (Extendss)
import Vulkan.CStruct.Extends (Extensible(..))
import Vulkan.Core10.FundamentalTypes (Extent2D)
import Vulkan.Core10.FundamentalTypes (Flags)
import Vulkan.CStruct.Extends (PeekChain)
import Vulkan.CStruct.Extends (PeekChain(..))
import Vulkan.Core10.Handles (PhysicalDevice)
import Vulkan.Core10.Handles (PhysicalDevice(..))
import Vulkan.Core10.Handles (PhysicalDevice(PhysicalDevice))
import Vulkan.Core10.Handles (PhysicalDevice_T)
import Vulkan.CStruct.Extends (PokeChain)
import Vulkan.CStruct.Extends (PokeChain(..))
import Vulkan.Core10.Query (QueryPoolCreateInfo)
import Vulkan.Core10.Enums.Result (Result)
import Vulkan.Core10.Enums.Result (Result(..))
import Vulkan.CStruct.Extends (SomeExtension(..))
import Vulkan.CStruct.Extends (SomeStruct)
import Vulkan.CStruct.Extends (SomeStruct(..))
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Video.Dynamic (VideoDeviceCmds(pVkCmdEncodeVideoKHR))
import Vulkan.Video.Dynamic (VideoDeviceCmds(pVkGetEncodedVideoSessionParametersKHR))
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_av1 (VideoEncodeAV1PictureInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_av1 (VideoEncodeAV1QualityLevelPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_av1 (VideoEncodeAV1RateControlLayerInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h264 (VideoEncodeH264PictureInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h264 (VideoEncodeH264QualityLevelPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h264 (VideoEncodeH264RateControlLayerInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h264 (VideoEncodeH264SessionParametersFeedbackInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h264 (VideoEncodeH264SessionParametersGetInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265PictureInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265QualityLevelPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265RateControlLayerInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265SessionParametersFeedbackInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265SessionParametersGetInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_intra_refresh (VideoEncodeIntraRefreshInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_quantization_map (VideoEncodeQuantizationMapInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_maintenance1 (VideoInlineQueryInfoKHR)
import Vulkan.Video.Dynamic (VideoInstanceCmds(pVkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR))
import Vulkan.Extensions.VK_KHR_video_queue (VideoPictureResourceInfoKHR)
import Vulkan.Extensions.VK_KHR_video_queue (VideoProfileInfoKHR)
import Vulkan.Extensions.VK_KHR_video_queue (VideoReferenceSlotInfoKHR)
import Vulkan.Video.Handles (VideoSessionParametersKHR)
import Vulkan.Exception (VulkanException(..))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_QUALITY_LEVEL_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_QUERY_POOL_VIDEO_ENCODE_FEEDBACK_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_PICTURE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_QUALITY_LEVEL_PROPERTIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_RATE_CONTROL_LAYER_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_PICTURE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_QUALITY_LEVEL_PROPERTIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_RATE_CONTROL_LAYER_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_FEEDBACK_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_GET_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_PICTURE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_QUALITY_LEVEL_PROPERTIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_RATE_CONTROL_LAYER_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_FEEDBACK_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_GET_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_INTRA_REFRESH_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_QUALITY_LEVEL_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_QUALITY_LEVEL_PROPERTIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_RATE_CONTROL_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_RATE_CONTROL_LAYER_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_PARAMETERS_FEEDBACK_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_PARAMETERS_GET_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_USAGE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_INLINE_QUERY_INFO_KHR))
import Vulkan.Core10.Enums.Result (Result(SUCCESS))
import Vulkan.Extensions.VK_KHR_video_queue (QueryResultStatusKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoChromaSubsamplingFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoChromaSubsamplingFlagsKHR)
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodecOperationFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodecOperationFlagsKHR)
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodingControlFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodingControlFlagsKHR)
import Vulkan.Extensions.VK_KHR_video_queue (VideoComponentBitDepthFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoComponentBitDepthFlagsKHR)
import Vulkan.Extensions.VK_KHR_video_queue (VideoPictureResourceInfoKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoProfileInfoKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoReferenceSlotInfoKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoSessionCreateFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoSessionCreateFlagsKHR)
import Vulkan.Video.Handles (VideoSessionParametersKHR(..))
foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR
  :: FunPtr (Ptr PhysicalDevice_T -> Ptr PhysicalDeviceVideoEncodeQualityLevelInfoKHR -> Ptr (SomeStruct VideoEncodeQualityLevelPropertiesKHR) -> IO Result) -> Ptr PhysicalDevice_T -> Ptr PhysicalDeviceVideoEncodeQualityLevelInfoKHR -> Ptr (SomeStruct VideoEncodeQualityLevelPropertiesKHR) -> IO Result

-- | vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR - Query video
-- encode quality level properties
--
-- == Valid Usage
--
-- -   #VUID-vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR-pQualityLevelInfo-08257#
--     If @pQualityLevelInfo->pVideoProfile->videoCodecOperation@ is
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
--     then the @pNext@ chain of @pQualityLevelProperties@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264QualityLevelPropertiesKHR'
--     structure
--
-- -   #VUID-vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR-pQualityLevelInfo-08258#
--     If @pQualityLevelInfo->pVideoProfile->videoCodecOperation@ is
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     then the @pNext@ chain of @pQualityLevelProperties@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265QualityLevelPropertiesKHR'
--     structure
--
-- -   #VUID-vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR-pQualityLevelInfo-10305#
--     If @pQualityLevelInfo->pVideoProfile->videoCodecOperation@ is
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR',
--     then the @pNext@ chain of @pQualityLevelProperties@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1QualityLevelPropertiesKHR'
--     structure
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR-physicalDevice-parameter#
--     @physicalDevice@ /must/ be a valid
--     'Vulkan.Core10.Handles.PhysicalDevice' handle
--
-- -   #VUID-vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR-pQualityLevelInfo-parameter#
--     @pQualityLevelInfo@ /must/ be a valid pointer to a valid
--     'PhysicalDeviceVideoEncodeQualityLevelInfoKHR' structure
--
-- -   #VUID-vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR-pQualityLevelProperties-parameter#
--     @pQualityLevelProperties@ /must/ be a valid pointer to a
--     'VideoEncodeQualityLevelPropertiesKHR' structure
--
-- == Return Codes
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-successcodes Success>]
--
--     -   'Vulkan.Core10.Enums.Result.SUCCESS'
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-errorcodes Failure>]
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_DEVICE_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_HOST_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_UNKNOWN'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VALIDATION_FAILED'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PICTURE_LAYOUT_NOT_SUPPORTED_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PROFILE_CODEC_NOT_SUPPORTED_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PROFILE_FORMAT_NOT_SUPPORTED_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PROFILE_OPERATION_NOT_SUPPORTED_KHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'Vulkan.Core10.Handles.PhysicalDevice',
-- 'PhysicalDeviceVideoEncodeQualityLevelInfoKHR',
-- 'VideoEncodeQualityLevelPropertiesKHR'
getPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR :: forall a io
                                                       . ( Extendss VideoEncodeQualityLevelPropertiesKHR a
                                                         , PokeChain a
                                                         , PeekChain a
                                                         , MonadIO io )
                                                      => -- | @physicalDevice@ is the physical device to query the video encode
                                                         -- quality level properties for.
                                                         PhysicalDevice
                                                      -> -- | @pQualityLevelInfo@ is a pointer to a
                                                         -- 'PhysicalDeviceVideoEncodeQualityLevelInfoKHR' structure specifying the
                                                         -- video encode profile and quality level to query properties for.
                                                         PhysicalDeviceVideoEncodeQualityLevelInfoKHR
                                                      -> io (VideoEncodeQualityLevelPropertiesKHR a)
getPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR physicalDevice
                                                        qualityLevelInfo = liftIO . evalContT $ do
  vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHRPtr <- lift $ pVkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR <$> getVideoInstanceCmds (case physicalDevice of PhysicalDevice{instanceCmds} -> instanceCmds)
  lift $ unless (vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHRPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR is null" Nothing Nothing
  let vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR' = mkVkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHRPtr
  pQualityLevelInfo <- ContT $ withCStruct (qualityLevelInfo)
  pPQualityLevelProperties <- ContT (withZeroCStruct @(VideoEncodeQualityLevelPropertiesKHR _))
  r <- lift $ traceAroundEvent "vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR" (vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR'
                                                                                            (physicalDeviceHandle (physicalDevice))
                                                                                            pQualityLevelInfo
                                                                                            (forgetExtensions (pPQualityLevelProperties)))
  lift $ when (r < SUCCESS) (throwIO (VulkanException r))
  pQualityLevelProperties <- lift $ peekCStruct @(VideoEncodeQualityLevelPropertiesKHR _) pPQualityLevelProperties
  pure $ (pQualityLevelProperties)


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkGetEncodedVideoSessionParametersKHR
  :: FunPtr (Ptr Device_T -> Ptr (SomeStruct VideoEncodeSessionParametersGetInfoKHR) -> Ptr (SomeStruct VideoEncodeSessionParametersFeedbackInfoKHR) -> Ptr CSize -> Ptr () -> IO Result) -> Ptr Device_T -> Ptr (SomeStruct VideoEncodeSessionParametersGetInfoKHR) -> Ptr (SomeStruct VideoEncodeSessionParametersFeedbackInfoKHR) -> Ptr CSize -> Ptr () -> IO Result

-- | vkGetEncodedVideoSessionParametersKHR - Get encoded parameter sets from
-- a video session parameters object
--
-- = Description
--
-- If @pData@ is @NULL@, then the size of the encoded parameter data, in
-- bytes, that /can/ be retrieved is returned in @pDataSize@. Otherwise,
-- @pDataSize@ /must/ point to a variable set by the application to the
-- size of the buffer, in bytes, pointed to by @pData@, and on return the
-- variable is overwritten with the number of bytes actually written to
-- @pData@. If @pDataSize@ is less than the size of the encoded parameter
-- data that /can/ be retrieved, then no data will be written to @pData@,
-- zero will be written to @pDataSize@, and
-- 'Vulkan.Core10.Enums.Result.INCOMPLETE' will be returned instead of
-- 'Vulkan.Core10.Enums.Result.SUCCESS', to indicate that no encoded
-- parameter data was returned.
--
-- If @pFeedbackInfo@ is not @NULL@ then the members of the
-- 'VideoEncodeSessionParametersFeedbackInfoKHR' structure and any
-- additional structures included in its @pNext@ chain that are applicable
-- to the video session parameters object specified in
-- @pVideoSessionParametersInfo->videoSessionParameters@ will be filled
-- with feedback about the requested parameter data on all successful calls
-- to this command.
--
-- This includes the cases when @pData@ is @NULL@ or when
-- 'Vulkan.Core10.Enums.Result.INCOMPLETE' is returned by the command, and
-- enables the application to determine whether the implementation
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-overrides overrode>
-- any of the requested video session parameters without actually needing
-- to retrieve the encoded parameter data itself.
--
-- This query does not behave consistently with the behavior described in
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#fundamentals-binaryresults Opaque Binary Data Results>,
-- for historical reasons.
--
-- If the amount of data available is larger than the passed @pDataSize@,
-- the query returns a 'Vulkan.Core10.Enums.Result.INCOMPLETE' success
-- status instead of a
-- 'Vulkan.Core10.Enums.Result.ERROR_NOT_ENOUGH_SPACE_KHR' error status,
-- and writes zero to @pDataSize@.
--
-- == Valid Usage
--
-- -   #VUID-vkGetEncodedVideoSessionParametersKHR-pVideoSessionParametersInfo-08359#
--     @pVideoSessionParametersInfo->videoSessionParameters@ /must/ have
--     been created with an encode operation
--
-- -   #VUID-vkGetEncodedVideoSessionParametersKHR-pVideoSessionParametersInfo-08262#
--     If @pVideoSessionParametersInfo->videoSessionParameters@ was created
--     with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
--     then the @pNext@ chain of @pVideoSessionParametersInfo@ /must/
--     include a
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersGetInfoKHR'
--     structure
--
-- -   #VUID-vkGetEncodedVideoSessionParametersKHR-pVideoSessionParametersInfo-08263#
--     If @pVideoSessionParametersInfo->videoSessionParameters@ was created
--     with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
--     then for the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersGetInfoKHR'
--     structure included in the @pNext@ chain of
--     @pVideoSessionParametersInfo@, if its @writeStdSPS@ member is
--     'Vulkan.Core10.FundamentalTypes.TRUE', then
--     @pVideoSessionParametersInfo->videoSessionParameters@ /must/ contain
--     a 'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' entry with
--     @seq_parameter_set_id@ matching
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersGetInfoKHR'::@stdSPSId@
--
-- -   #VUID-vkGetEncodedVideoSessionParametersKHR-pVideoSessionParametersInfo-08264#
--     If @pVideoSessionParametersInfo->videoSessionParameters@ was created
--     with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
--     then for the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersGetInfoKHR'
--     structure included in the @pNext@ chain of
--     @pVideoSessionParametersInfo@, if its @writeStdPPS@ member is
--     'Vulkan.Core10.FundamentalTypes.TRUE', then
--     @pVideoSessionParametersInfo->videoSessionParameters@ /must/ contain
--     a 'Vulkan.Video.H264.StdVideoH264PictureParameterSet' entry with
--     @seq_parameter_set_id@ and @pic_parameter_set_id@ matching
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersGetInfoKHR'::@stdSPSId@
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersGetInfoKHR'::@stdPPSId@,
--     respectively
--
-- -   #VUID-vkGetEncodedVideoSessionParametersKHR-pVideoSessionParametersInfo-08265#
--     If @pVideoSessionParametersInfo->videoSessionParameters@ was created
--     with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     then the @pNext@ chain of @pVideoSessionParametersInfo@ /must/
--     include a
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersGetInfoKHR'
--     structure
--
-- -   #VUID-vkGetEncodedVideoSessionParametersKHR-pVideoSessionParametersInfo-08266#
--     If @pVideoSessionParametersInfo->videoSessionParameters@ was created
--     with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     then for the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersGetInfoKHR'
--     structure included in the @pNext@ chain of
--     @pVideoSessionParametersInfo@, if its @writeStdVPS@ member is
--     'Vulkan.Core10.FundamentalTypes.TRUE', then
--     @pVideoSessionParametersInfo->videoSessionParameters@ /must/ contain
--     a 'Vulkan.Video.H265.StdVideoH265VideoParameterSet' entry with
--     @vps_video_parameter_set_id@ matching
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersGetInfoKHR'::@stdVPSId@
--
-- -   #VUID-vkGetEncodedVideoSessionParametersKHR-pVideoSessionParametersInfo-08267#
--     If @pVideoSessionParametersInfo->videoSessionParameters@ was created
--     with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     then for the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersGetInfoKHR'
--     structure included in the @pNext@ chain of
--     @pVideoSessionParametersInfo@, if its @writeStdSPS@ member is
--     'Vulkan.Core10.FundamentalTypes.TRUE', then
--     @pVideoSessionParametersInfo->videoSessionParameters@ /must/ contain
--     a 'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' entry with
--     @sps_video_parameter_set_id@ and @sps_seq_parameter_set_id@ matching
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersGetInfoKHR'::@stdVPSId@
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersGetInfoKHR'::@stdSPSId@,
--     respectively
--
-- -   #VUID-vkGetEncodedVideoSessionParametersKHR-pVideoSessionParametersInfo-08268#
--     If @pVideoSessionParametersInfo->videoSessionParameters@ was created
--     with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     then for the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersGetInfoKHR'
--     structure included in the @pNext@ chain of
--     @pVideoSessionParametersInfo@, if its @writeStdPPS@ member is
--     'Vulkan.Core10.FundamentalTypes.TRUE', then
--     @pVideoSessionParametersInfo->videoSessionParameters@ /must/ contain
--     a 'Vulkan.Video.H265.StdVideoH265PictureParameterSet' entry with
--     @sps_video_parameter_set_id@, @pps_seq_parameter_set_id@, and
--     @pps_pic_parameter_set_id@ matching
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersGetInfoKHR'::@stdVPSId@,
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersGetInfoKHR'::@stdSPSId@,
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersGetInfoKHR'::@stdPPSId@,
--     respectively
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-vkGetEncodedVideoSessionParametersKHR-device-parameter#
--     @device@ /must/ be a valid 'Vulkan.Core10.Handles.Device' handle
--
-- -   #VUID-vkGetEncodedVideoSessionParametersKHR-pVideoSessionParametersInfo-parameter#
--     @pVideoSessionParametersInfo@ /must/ be a valid pointer to a valid
--     'VideoEncodeSessionParametersGetInfoKHR' structure
--
-- -   #VUID-vkGetEncodedVideoSessionParametersKHR-pFeedbackInfo-parameter#
--     If @pFeedbackInfo@ is not @NULL@, @pFeedbackInfo@ /must/ be a valid
--     pointer to a 'VideoEncodeSessionParametersFeedbackInfoKHR' structure
--
-- -   #VUID-vkGetEncodedVideoSessionParametersKHR-pDataSize-parameter#
--     @pDataSize@ /must/ be a valid pointer to a @size_t@ value
--
-- -   #VUID-vkGetEncodedVideoSessionParametersKHR-pData-parameter# If the
--     value referenced by @pDataSize@ is not @0@, and @pData@ is not
--     @NULL@, @pData@ /must/ be a valid pointer to an array of @pDataSize@
--     bytes
--
-- == Return Codes
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-successcodes Success>]
--
--     -   'Vulkan.Core10.Enums.Result.INCOMPLETE'
--
--     -   'Vulkan.Core10.Enums.Result.SUCCESS'
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-errorcodes Failure>]
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_DEVICE_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_HOST_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_UNKNOWN'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VALIDATION_FAILED'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'Vulkan.Core10.Handles.Device',
-- 'VideoEncodeSessionParametersFeedbackInfoKHR',
-- 'VideoEncodeSessionParametersGetInfoKHR'
getEncodedVideoSessionParametersKHR :: forall a b io
                                     . ( Extendss VideoEncodeSessionParametersGetInfoKHR a
                                       , PokeChain a
                                       , Extendss VideoEncodeSessionParametersFeedbackInfoKHR b
                                       , PokeChain b
                                       , PeekChain b
                                       , MonadIO io )
                                    => -- | @device@ is the logical device that owns the video session parameters
                                       -- object.
                                       Device
                                    -> -- | @pVideoSessionParametersInfo@ is a pointer to a
                                       -- 'VideoEncodeSessionParametersGetInfoKHR' structure specifying the
                                       -- parameters of the encoded parameter data to retrieve.
                                       ("videoSessionParametersInfo" ::: VideoEncodeSessionParametersGetInfoKHR a)
                                    -> io (Result, VideoEncodeSessionParametersFeedbackInfoKHR b, ("data" ::: ByteString))
getEncodedVideoSessionParametersKHR device
                                      videoSessionParametersInfo = liftIO . evalContT $ do
  vkGetEncodedVideoSessionParametersKHRPtr <- lift $ pVkGetEncodedVideoSessionParametersKHR <$> getVideoDeviceCmds (case device of Device{deviceCmds} -> deviceCmds)
  lift $ unless (vkGetEncodedVideoSessionParametersKHRPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkGetEncodedVideoSessionParametersKHR is null" Nothing Nothing
  let vkGetEncodedVideoSessionParametersKHR' = mkVkGetEncodedVideoSessionParametersKHR vkGetEncodedVideoSessionParametersKHRPtr
  let device' = deviceHandle (device)
  pVideoSessionParametersInfo <- ContT $ withCStruct (videoSessionParametersInfo)
  let x10 = forgetExtensions pVideoSessionParametersInfo
  pPFeedbackInfo <- ContT (withZeroCStruct @(VideoEncodeSessionParametersFeedbackInfoKHR _))
  let x15 = forgetExtensions (pPFeedbackInfo)
  pPDataSize <- ContT $ bracket (callocBytes @CSize 8) free
  r <- lift $ traceAroundEvent "vkGetEncodedVideoSessionParametersKHR" (vkGetEncodedVideoSessionParametersKHR'
                                                                          device'
                                                                          x10
                                                                          x15
                                                                          (pPDataSize)
                                                                          (nullPtr))
  lift $ when (r < SUCCESS) (throwIO (VulkanException r))
  pDataSize <- lift $ peek @CSize pPDataSize
  pPData <- ContT $ bracket (callocBytes @(()) (fromIntegral ((coerce @CSize @Word64 pDataSize)))) free
  r' <- lift $ traceAroundEvent "vkGetEncodedVideoSessionParametersKHR" (vkGetEncodedVideoSessionParametersKHR'
                                                                           device'
                                                                           x10
                                                                           x15
                                                                           (pPDataSize)
                                                                           (pPData))
  lift $ when (r' < SUCCESS) (throwIO (VulkanException r'))
  pFeedbackInfo <- lift $ peekCStruct @(VideoEncodeSessionParametersFeedbackInfoKHR _) pPFeedbackInfo
  pDataSize'' <- lift $ peek @CSize pPDataSize
  pData' <- lift $ packCStringLen  ( castPtr @() @CChar pPData
                                   , (fromIntegral ((coerce @CSize @Word64 pDataSize''))) )
  pure $ ((r'), pFeedbackInfo, pData')


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkCmdEncodeVideoKHR
  :: FunPtr (Ptr CommandBuffer_T -> Ptr (SomeStruct VideoEncodeInfoKHR) -> IO ()) -> Ptr CommandBuffer_T -> Ptr (SomeStruct VideoEncodeInfoKHR) -> IO ()

-- | vkCmdEncodeVideoKHR - Launch video encode operations
--
-- = Description
--
-- Each call issues one or more video encode operations. The implicit
-- parameter @opCount@ corresponds to the number of video encode operations
-- issued by the command. After calling this command, the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-operation-active-query-index active query index>
-- of each
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-operation-active active>
-- query is incremented by @opCount@.
--
-- Currently each call to this command results in the issue of a single
-- video encode operation.
--
-- If the bound video session was created with
-- 'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR'
-- and the @pNext@ chain of @pEncodeInfo@ includes a
-- 'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'
-- structure with its @queryPool@ member specifying a valid
-- 'Vulkan.Core10.Handles.QueryPool' handle, then this command will execute
-- a query for each video encode operation issued by it.
--
-- [Active Reference Picture Information]
--     The list of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#active-reference-pictures active reference pictures>
--     used by a video encode operation is a list of image subregions used
--     as the source of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reference-picture reference picture>
--     data and related parameters, and is derived from the
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
--     structures provided as the elements of the
--     @pEncodeInfo->pReferenceSlots@ array. For each element of
--     @pEncodeInfo->pReferenceSlots@, one or more elements are added to
--     the active reference picture list, as defined by the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-codec-specific-semantics codec-specific semantics>.
--     Each element of this list contains the following information:
--
--     -   The image subregion within the image subresource
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-image-subresource-reference referred>
--         to by the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resources video picture resource>
--         used as the reference picture.
--
--     -   The
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--         index the reference picture is associated with.
--
--     -   The codec-specific reference information related to the
--         reference picture.
--
-- [Reconstructed Picture Information]
--     Information related to the optional
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reconstructed-picture reconstructed picture>
--     used by a video encode operation is derived from the
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
--     structure pointed to by @pEncodeInfo->pSetupReferenceSlot@, if not
--     @NULL@, as defined by the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-codec-specific-semantics codec-specific semantics>,
--     and consists of the following:
--
--     -   The image subregion within the image subresource
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-image-subresource-reference referred>
--         to by the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resources video picture resource>
--         used as the reconstructed picture.
--
--     -   The
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--         index to use for picture reconstruction.
--
--     -   The codec-specific reference information related to the
--         reconstructed picture.
--
-- Specifying a valid
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
-- structure in @pEncodeInfo->pSetupReferenceSlot@ is always required,
-- unless the video session was created with
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@maxDpbSlots@
-- equal to zero. However, the DPB slot identified by
-- @pEncodeInfo->pSetupReferenceSlot->slotIndex@ is only
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states activated>
-- with the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reconstructed-picture reconstructed picture>
-- specified in @pEncodeInfo->pSetupReferenceSlot->pPictureResource@ if
-- reference picture setup is requested according to the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-codec-specific-semantics codec-specific semantics>.
--
-- If reconstructed picture information is specified, but reference picture
-- setup is not requested, according to the codec-specific semantics, the
-- contents of the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resources video picture resource>
-- corresponding to the reconstructed picture will be undefined after the
-- video encode operation.
--
-- Some implementations may always output the reconstructed picture or use
-- it as temporary storage during the video encode operation even when the
-- reconstructed picture is not marked for future reference.
--
-- [Encode Input Picture Information]
--     Information related to the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-input-picture encode input picture>
--     used by a video encode operation is derived from
--     @pEncodeInfo->srcPictureResource@ and any codec-specific parameters
--     provided in the @pEncodeInfo->pNext@ chain, as defined by the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-codec-specific-semantics codec-specific semantics>,
--     and consists of the following:
--
--     -   The image subregion within the image subresource
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-image-subresource-reference referred>
--         to by the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resources video picture resource>
--         used as the encode input picture.
--
--     -   The codec-specific picture information related to the encoded
--         picture.
--
-- Several limiting values are defined below that are referenced by the
-- relevant valid usage statements of this command.
--
-- -   Let @uint32_t activeReferencePictureCount@ be the size of the list
--     of active reference pictures used by the video encode operation.
--     Unless otherwise defined, @activeReferencePictureCount@ is set to
--     the value of @pEncodeInfo->referenceSlotCount@.
--
-- -   Let @VkOffset2D codedOffsetGranularity@ be the minimum alignment
--     requirement for the coded offset of video picture resources. Unless
--     otherwise defined, the value of the @x@ and @y@ members of
--     @codedOffsetGranularity@ are @0@.
--
-- -   Let @uint32_t dpbFrameUseCount[]@ be an array of size @maxDpbSlots@,
--     where @maxDpbSlots@ is the
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@maxDpbSlots@
--     the bound video session was created with, with each element
--     indicating the number of times a frame associated with the
--     corresponding DPB slot index is referred to by the video coding
--     operation. Let the initial value of each element of the array be
--     @0@.
--
--     -   If @pEncodeInfo->pSetupReferenceSlot@ is not @NULL@, then
--         @dpbFrameUseCount[i]@ is incremented by one, where @i@ equals
--         @pEncodeInfo->pSetupReferenceSlot->slotIndex@.
--
--     -   For each element of @pEncodeInfo->pReferenceSlots@,
--         @dpbFrameUseCount[i]@ is incremented by one, where @i@ equals
--         the @slotIndex@ member of the corresponding element.
--
-- -   If there is a bound video session parameters object created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR',
--     then let @VkExtent2D quantizationMapTexelSize@ be the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quantization-map-texel-size quantization map texel size>
--     the bound video session parameters object was created with.
--
-- -   Let @VkExtent2D maxCodingBlockSize@ be the maximum codec-specific
--     coding block size that /may/ be used by the video encode operation.
--
--     -   If the bound video session object was created with an
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-profile H.264 encode profile>,
--         then let @maxCodingBlockSize@ be equal to the size of an H.264
--         macroblock, i.e. @{16,16}@.
--
--     -   If the bound video session object was created with an
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-profile H.265 encode profile>,
--         then let @maxCodingBlockSize@ be equal to the maximum H.265
--         coding block size that /may/ be used by the video encode
--         operation derived as the maximum of the CTB sizes corresponding
--         to the
--         'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CtbSizeFlagBitsKHR'
--         bits set in
--         'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@ctbSizes@,
--         as returned by
--         'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--         for the video profile the bound video session was created with.
--
--     -   If the bound video session object was created with an
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-profile AV1 encode profile>,
--         then let @maxCodingBlockSize@ be equal to the maximum AV1
--         superblock size that /may/ be used by the video encode operation
--         derived as the maximum of the superblock sizes corresponding to
--         the
--         'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1SuperblockSizeFlagBitsKHR'
--         bits set in
--         'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@superblockSizes@,
--         as returned by
--         'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--         for the video profile the bound video session was created with.
--
--     -   Otherwise, @maxCodingBlockSize@ is undefined.
--
-- -   If @maxCodingBlockSize@ is defined, then let
--     @VkExtent2D minCodingBlockExtent@ be the coded extent of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-input-picture encode input picture>
--     expressed in terms of codec-specific coding blocks, assuming the
--     maximum size of such coding blocks, as defined by
--     @maxCodingBlockSize@, calculated from the value of the @codedExtent@
--     member of @pEncodeInfo->srcPictureResource@ as follows:
--
--     -   @minCodingBlockExtent.width@ = (@codedExtent.width@
--         @maxCodingBlockSize.width@ - 1) \/ @maxCodingBlockSize.width@
--
--     -   @minCodingBlockExtent.height@ = (@codedExtent.height@
--         @maxCodingBlockSize.height@ - 1) \/ @maxCodingBlockSize.height@
--
-- -   If the bound video session object was created with an
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-profile H.264 encode profile>,
--     then:
--
--     -   Let @StdVideoH264PictureType h264PictureType@ be the picture
--         type of the encoded picture set to the value of
--         @pStdPictureInfo->primary_pic_type@ specified in the
--         'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--         structure included in the @pEncodeInfo->pNext@ chain.
--
--     -   Let @StdVideoH264PictureType h264L0PictureTypes[]@ and
--         @StdVideoH264PictureType h264L1PictureTypes[]@ be the picture
--         types of the reference pictures in the L0 and L1 reference
--         lists, respectively. If @pStdPictureInfo->pRefLists@ specified
--         in the
--         'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--         structure included in the @pEncodeInfo->pNext@ chain is not
--         @NULL@, then for each reference index specified in the elements
--         of the @pStdPictureInfo->pRefLists->RefPicList0@ and
--         @pStdPictureInfo->pRefLists->RefPicList1@ arrays, if the
--         reference index is not
--         'Vulkan.Video.H264.STD_VIDEO_H264_NO_REFERENCE_PICTURE',
--         @pStdReferenceInfo->primary_pic_type@ is added to
--         @h264L0PictureTypes@ or @h264L1PictureTypes@, respectively,
--         where @pStdReferenceInfo@ is the member of the
--         'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264DpbSlotInfoKHR'
--         structure included in the @pNext@ chain of the element of
--         @pEncodeInfo->pReferenceSlots@ for which @slotIndex@ equals the
--         reference index in question.
--
-- -   If the bound video session was created with the video codec
--     operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR'
--     and with the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-modes intra refresh mode>
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VIDEO_ENCODE_INTRA_REFRESH_MODE_PER_PICTURE_PARTITION_BIT_KHR',
--     @pEncodeInfo->flags@ includes 'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR',
--     and the @pNext@ chain of @pEncodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshInfoKHR'
--     structure, then let @uint32_t intraRefreshH264SliceIndex@ be the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-index intra refresh index>
--     specified in
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshInfoKHR'::@intraRefreshIndex@.
--     Otherwise @intraRefreshH264SliceIndex@ is not defined.
--
-- -   If the bound video session object was created with an
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-profile H.265 encode profile>,
--     then:
--
--     -   Let @StdVideoH265PictureType h265PictureType@ be the picture
--         type of the encoded picture set to the value of
--         @pStdPictureInfo->pic_type@ specified in the
--         'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--         structure included in the @pEncodeInfo->pNext@ chain.
--
--     -   Let @StdVideoH265PictureType h265L0PictureTypes[]@ and
--         @StdVideoH265PictureType h265L1PictureTypes[]@ be the picture
--         types of the reference pictures in the L0 and L1 reference
--         lists, respectively. If @pStdPictureInfo->pRefLists@ specified
--         in the
--         'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--         structure included in the @pEncodeInfo->pNext@ chain is not
--         @NULL@, then for each reference index specified in the elements
--         of the @pStdPictureInfo->pRefLists->RefPicList0@ and
--         @pStdPictureInfo->pRefLists->RefPicList1@ arrays, if the
--         reference index is not
--         'Vulkan.Video.H265.STD_VIDEO_H265_NO_REFERENCE_PICTURE',
--         @pStdReferenceInfo->pic_type@ is added to @h265L0PictureTypes@
--         or @h265L1PictureTypes@, respectively, where @pStdReferenceInfo@
--         is the member of the
--         'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265DpbSlotInfoKHR'
--         structure included in the @pNext@ chain of the element of
--         @pEncodeInfo->pReferenceSlots@ for which @slotIndex@ equals the
--         reference index in question.
--
-- -   If the bound video session was created with the video codec
--     operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR'
--     and with the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-modes intra refresh mode>
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VIDEO_ENCODE_INTRA_REFRESH_MODE_PER_PICTURE_PARTITION_BIT_KHR',
--     @pEncodeInfo->flags@ includes 'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR',
--     and the @pNext@ chain of @pEncodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshInfoKHR'
--     structure, then let @uint32_t intraRefreshH265SliceSegmentIndex@ be
--     the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-index intra refresh index>
--     specified in
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshInfoKHR'::@intraRefreshIndex@.
--     Otherwise @intraRefreshH265SliceSegmentIndex@ is not defined.
--
-- -   If the bound video session object was created with an
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-profile AV1 encode profile>,
--     then:
--
--     -   If the @primaryReferenceCdfOnly@ member of the
--         'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--         structure included in the @pEncodeInfo->pNext@ chain is set to
--         'Vulkan.Core10.FundamentalTypes.TRUE', then let
--         @int32_t cdfOnlyReferenceIndex@ be the value of
--         'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@pStdPictureInfo->primary_ref_frame@.
--
--     -   Otherwise let @int32_t cdfOnlyReferenceIndex@ be @-1@.
--
-- == Valid Usage
--
-- -   #VUID-vkCmdEncodeVideoKHR-None-08250# The bound video session /must/
--     have been created with an encode operation
--
-- -   #VUID-vkCmdEncodeVideoKHR-None-07012# The bound video session /must/
--     not be in
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-uninitialized uninitialized>
--     state at the time the command is executed on the device
--
-- -   #VUID-vkCmdEncodeVideoKHR-None-08318# If there is a bound video
--     session parameters object, then it /must/ have been created with the
--     currently set
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quality-level video encode quality level>
--     for the bound video session at the time the command is executed on
--     the device
--
-- -   #VUID-vkCmdEncodeVideoKHR-opCount-07174# For each
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-operation-active active>
--     query, the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-operation-active-query-index active query index>
--     corresponding to the query type of that query plus @opCount@ /must/
--     be less than or equal to the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-operation-last-activatable-query-index last activatable query index>
--     corresponding to the query type of that query plus one
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-08360# If the bound video session
--     was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR',
--     and the @pNext@ chain of @pEncodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'
--     structure with its @queryPool@ member specifying a valid
--     'Vulkan.Core10.Handles.QueryPool' handle, then
--     'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'::@queryCount@
--     /must/ equal @opCount@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-08361# If the bound video session
--     was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR',
--     and the @pNext@ chain of @pEncodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'
--     structure with its @queryPool@ member specifying a valid
--     'Vulkan.Core10.Handles.QueryPool' handle, then all the queries used
--     by the command, as specified by the
--     'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'
--     structure, /must/ be /unavailable/
--
-- -   #VUID-vkCmdEncodeVideoKHR-queryType-08362# If the bound video
--     session was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR',
--     then the @queryType@ used to create the @queryPool@ specified in the
--     'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ be
--     'Vulkan.Core10.Enums.QueryType.QUERY_TYPE_RESULT_STATUS_ONLY_KHR' or
--     'Vulkan.Core10.Enums.QueryType.QUERY_TYPE_VIDEO_ENCODE_FEEDBACK_KHR'
--
-- -   #VUID-vkCmdEncodeVideoKHR-queryPool-08363# If the bound video
--     session was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR',
--     then the @queryPool@ specified in the
--     'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ have
--     been created with a
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR' structure
--     included in the @pNext@ chain of
--     'Vulkan.Core10.Query.QueryPoolCreateInfo' identical to the one
--     specified in
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@pVideoProfile@
--     the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-queryType-08364# If the bound video
--     session was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR',
--     and the @queryType@ used to create the @queryPool@ specified in the
--     'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ is
--     'Vulkan.Core10.Enums.QueryType.QUERY_TYPE_RESULT_STATUS_ONLY_KHR',
--     then the 'Vulkan.Core10.Handles.CommandPool' that @commandBuffer@
--     was allocated from /must/ have been created with a queue family
--     index that supports
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-result-status-only result status queries>,
--     as indicated by
--     'Vulkan.Extensions.VK_KHR_video_queue.QueueFamilyQueryResultStatusPropertiesKHR'::@queryResultStatusSupport@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-08201#
--     @pEncodeInfo->dstBuffer@ /must/ be
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profile-compatibility compatible>
--     with the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-commandBuffer-08202# If @commandBuffer@ is
--     an unprotected command buffer and
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-protectedNoFault protectedNoFault>
--     is not supported, then @pEncodeInfo->dstBuffer@ /must/ not be a
--     protected buffer
--
-- -   #VUID-vkCmdEncodeVideoKHR-commandBuffer-08203# If @commandBuffer@ is
--     a protected command buffer and
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-protectedNoFault protectedNoFault>
--     is not supported, then @pEncodeInfo->dstBuffer@ /must/ be a
--     protected buffer
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-08204#
--     @pEncodeInfo->dstBufferOffset@ /must/ be an integer multiple of
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR'::@minBitstreamBufferOffsetAlignment@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-08205#
--     @pEncodeInfo->dstBufferRange@ /must/ be an integer multiple of
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR'::@minBitstreamBufferSizeAlignment@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-08206#
--     @pEncodeInfo->srcPictureResource.imageViewBinding@ /must/ be
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profile-compatibility compatible>
--     with the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-08207# The format of
--     @pEncodeInfo->srcPictureResource.imageViewBinding@ /must/ match the
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@pictureFormat@
--     the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-08208#
--     @pEncodeInfo->srcPictureResource.codedOffset@ /must/ be an integer
--     multiple of @codedOffsetGranularity@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-08209#
--     @pEncodeInfo->srcPictureResource.codedExtent@ /must/ be between
--     @minCodedExtent@ and @maxCodedExtent@, inclusive, the bound video
--     session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-08210#
--     @pEncodeInfo->srcPictureResource.imageViewBinding@ /must/ have been
--     created with the
--     'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_SRC_BIT_KHR'
--     usage flag set
--
-- -   #VUID-vkCmdEncodeVideoKHR-commandBuffer-08211# If @commandBuffer@ is
--     an unprotected command buffer and
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-protectedNoFault protectedNoFault>
--     is not supported, then
--     @pEncodeInfo->srcPictureResource.imageViewBinding@ /must/ not have
--     been created from a protected image
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-08377#
--     @pEncodeInfo->pSetupReferenceSlot@ /must/ not be @NULL@ unless the
--     bound video session was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@maxDpbSlots@
--     equal to zero
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-08213# If
--     @pEncodeInfo->pSetupReferenceSlot@ is not @NULL@, then
--     @pEncodeInfo->pSetupReferenceSlot->slotIndex@ /must/ be less than
--     the
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@maxDpbSlots@
--     specified when the bound video session was created
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-08214# If
--     @pEncodeInfo->pSetupReferenceSlot@ is not @NULL@, then
--     @pEncodeInfo->pSetupReferenceSlot->pPictureResource->codedOffset@
--     /must/ be an integer multiple of @codedOffsetGranularity@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-08215# If
--     @pEncodeInfo->pSetupReferenceSlot@ is not @NULL@, then
--     @pEncodeInfo->pSetupReferenceSlot->pPictureResource@ /must/
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resource-matching match>
--     one of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#bound-reference-picture-resources bound reference picture resource>
--
-- -   #VUID-vkCmdEncodeVideoKHR-activeReferencePictureCount-08216#
--     @activeReferencePictureCount@ /must/ be less than or equal to the
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@maxActiveReferencePictures@
--     specified when the bound video session was created
--
-- -   #VUID-vkCmdEncodeVideoKHR-slotIndex-08217# The @slotIndex@ member of
--     each element of @pEncodeInfo->pReferenceSlots@ /must/ be less than
--     the
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@maxDpbSlots@
--     specified when the bound video session was created
--
-- -   #VUID-vkCmdEncodeVideoKHR-codedOffset-08218# The @codedOffset@
--     member of the
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoPictureResourceInfoKHR'
--     structure pointed to by the @pPictureResource@ member of each
--     element of @pEncodeInfo->pReferenceSlots@ /must/ be an integer
--     multiple of @codedOffsetGranularity@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pPictureResource-08219# The
--     @pPictureResource@ member of each element of
--     @pEncodeInfo->pReferenceSlots@ /must/
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resource-matching match>
--     one of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#bound-reference-picture-resources bound reference picture resource>
--     associated with the DPB slot index specified in the @slotIndex@
--     member of that element
--
-- -   #VUID-vkCmdEncodeVideoKHR-pPictureResource-08220# Each video picture
--     resource corresponding to the @pPictureResource@ member specified in
--     the elements of @pEncodeInfo->pReferenceSlots@ /must/ be
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resource-uniqueness unique>
--     within @pEncodeInfo->pReferenceSlots@
--
-- -   #VUID-vkCmdEncodeVideoKHR-dpbFrameUseCount-08221# All elements of
--     @dpbFrameUseCount@ /must/ be less than or equal to @1@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10811# The image subresource
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-image-subresource-reference referred>
--     to by @pEncodeInfo->srcPictureResource@ /must/ be in the
--     'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_VIDEO_ENCODE_SRC_KHR'
--     layout at the time the video encode operation is executed on the
--     device , unless the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-unifiedImageLayoutsVideo unifiedImageLayoutsVideo>
--     feature is enabled, in which case it /may/ be in the
--     'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_GENERAL' layout
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10812# If
--     @pEncodeInfo->pSetupReferenceSlot@ is not @NULL@, then the image
--     subresource
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-image-subresource-reference referred>
--     to by @pEncodeInfo->pSetupReferenceSlot->pPictureResource@ /must/ be
--     in the
--     'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_VIDEO_ENCODE_DPB_KHR'
--     layout at the time the video encode operation is executed on the
--     device , unless the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-unifiedImageLayoutsVideo unifiedImageLayoutsVideo>
--     feature is enabled, in which case it /may/ be in the
--     'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_GENERAL' layout
--
-- -   #VUID-vkCmdEncodeVideoKHR-pPictureResource-10813# The image
--     subresource
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-image-subresource-reference referred>
--     to by the @pPictureResource@ member of each element of
--     @pEncodeInfo->pReferenceSlots@ /must/ be in the
--     'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_VIDEO_ENCODE_DPB_KHR'
--     layout at the time the video encode operation is executed on the
--     device , unless the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-unifiedImageLayoutsVideo unifiedImageLayoutsVideo>
--     feature is enabled, in which case it /may/ be in the
--     'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_GENERAL' layout
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10306# If @pEncodeInfo->flags@
--     includes 'VIDEO_ENCODE_WITH_QUANTIZATION_DELTA_MAP_BIT_KHR', then
--     the bound video session /must/ have been created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_ALLOW_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10307# If @pEncodeInfo->flags@
--     includes 'VIDEO_ENCODE_WITH_EMPHASIS_MAP_BIT_KHR', then the bound
--     video session /must/ have been created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_ALLOW_ENCODE_EMPHASIS_MAP_BIT_KHR'
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10308# If the current
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
--     is 'VIDEO_ENCODE_RATE_CONTROL_MODE_DEFAULT_KHR' or
--     'VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR', then
--     @pEncodeInfo->flags@ /must/ not include
--     'VIDEO_ENCODE_WITH_EMPHASIS_MAP_BIT_KHR'
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10309# If @pEncodeInfo->flags@
--     includes 'VIDEO_ENCODE_WITH_QUANTIZATION_DELTA_MAP_BIT_KHR' or
--     'VIDEO_ENCODE_WITH_EMPHASIS_MAP_BIT_KHR', then the @pNext@ chain of
--     @pEncodeInfo@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapInfoKHR'
--     structure with its @quantizationMap@ member specifying a valid
--     'Vulkan.Core10.Handles.ImageView' handle
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10310# If @pEncodeInfo->flags@
--     includes 'VIDEO_ENCODE_WITH_QUANTIZATION_DELTA_MAP_BIT_KHR' or
--     'VIDEO_ENCODE_WITH_EMPHASIS_MAP_BIT_KHR', then the
--     'Vulkan.Core10.Handles.ImageView' specified by the @quantizationMap@
--     member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapInfoKHR'
--     structure included in the @pNext@ chain /must/ be
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profile-compatibility compatible>
--     with the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10311# If @pEncodeInfo->flags@
--     includes 'VIDEO_ENCODE_WITH_QUANTIZATION_DELTA_MAP_BIT_KHR', then
--     the 'Vulkan.Core10.Handles.ImageView' specified by the
--     @quantizationMap@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ have
--     been created with the
--     'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
--     usage flag set
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10312# If @pEncodeInfo->flags@
--     includes 'VIDEO_ENCODE_WITH_EMPHASIS_MAP_BIT_KHR', then the
--     'Vulkan.Core10.Handles.ImageView' specified by the @quantizationMap@
--     member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ have
--     been created with the
--     'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_EMPHASIS_MAP_BIT_KHR'
--     usage flag set
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-10313# If an instance of the
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapInfoKHR'
--     structure is included in the @pNext@ chain of @pEncodeInfo@, its
--     @quantizationMap@ member is not
--     'Vulkan.Core10.APIConstants.NULL_HANDLE', @commandBuffer@ is an
--     unprotected command buffer, and
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-protectedNoFault protectedNoFault>
--     is not supported, then
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapInfoKHR'::@quantizationMap@
--     /must/ not have been created from a protected image
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-10314# If an instance of the
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapInfoKHR'
--     structure is included in the @pNext@ chain of @pEncodeInfo@ and its
--     @quantizationMap@ member is not
--     'Vulkan.Core10.APIConstants.NULL_HANDLE', then the image subresource
--     range referenced by @quantizationMap@ /must/ be in the
--     'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_VIDEO_ENCODE_QUANTIZATION_MAP_KHR'
--     layout at the time the video encode operation is executed on the
--     device , unless the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-unifiedImageLayoutsVideo unifiedImageLayoutsVideo>
--     feature is enabled, in which case it /may/ be in the
--     'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_GENERAL' layout
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-10315# If an instance of the
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapInfoKHR'
--     structure is included in the @pNext@ chain of @pEncodeInfo@ and its
--     @quantizationMap@ member is not
--     'Vulkan.Core10.APIConstants.NULL_HANDLE', and there is a bound video
--     session parameters object, then the bound video session parameters
--     object /must/ have been created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR'
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-10316# If an instance of the
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapInfoKHR'
--     structure is included in the @pNext@ chain of @pEncodeInfo@, its
--     @quantizationMap@ member is not
--     'Vulkan.Core10.APIConstants.NULL_HANDLE', and there is a bound video
--     session parameters object created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR',
--     then @quantizationMapExtent@ /must/ equal
--     ⌈@pEncodeInfo->srcPictureResource.codedExtent@ \/
--     @quantizationMapTexelSize@⌉
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10837# If @pEncodeInfo->flags@
--     includes 'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR', then the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-modes intra refresh mode>
--     the bound video session was created with /must/ not be
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VIDEO_ENCODE_INTRA_REFRESH_MODE_NONE_KHR'
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10838# If @pEncodeInfo->flags@
--     includes 'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR', then
--     @pEncodeInfo->activeReferencePictureCount@ /must/ be less than or
--     equal to
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshCapabilitiesKHR'::@maxIntraRefreshActiveReferencePictures@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10839# If @pEncodeInfo->flags@
--     includes 'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR', then the @pNext@
--     chain of @pEncodeInfo@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshInfoKHR'
--     structure
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10840# If @pEncodeInfo->flags@
--     includes 'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR', then the
--     @intraRefreshCycleDuration@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ not
--     be zero
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10841# If @pEncodeInfo->flags@
--     includes 'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR', then the
--     @intraRefreshIndex@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ be
--     less than
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshInfoKHR'::@intraRefreshCycleDuration@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-10842# If the @pNext@ chain of any
--     element of @pEncodeInfo->pReferenceSlots@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoReferenceIntraRefreshInfoKHR'
--     structure with a non-zero @dirtyIntraRefreshRegions@ member, then
--     @pEncodeInfo->flags@ /must/ include
--     'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR'
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-10843# If the @pNext@ chain of any
--     element of @pEncodeInfo->pReferenceSlots@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoReferenceIntraRefreshInfoKHR'
--     structure with a non-zero @dirtyIntraRefreshRegions@ member, then
--     for each such element @dirtyIntraRefreshRegions@ /must/ equal
--     @intraRefreshCycleDuration@ minus @intraRefreshIndex@ where
--     @intraRefreshCycleDuration@ and @intraRefreshIndex@ are the members
--     of the
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-10844# If the @pNext@ chain of
--     @pEncodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshInfoKHR'
--     structure, then its @intraRefreshCycleDuration@ member /must/ be
--     zero or /must/ be between @2@ and
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshCapabilitiesKHR'::@maxIntraRefreshCycleDuration@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-08225# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
--     then the @pNext@ chain of @pEncodeInfo@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--     structure
--
-- -   #VUID-vkCmdEncodeVideoKHR-StdVideoH264SequenceParameterSet-08226# If
--     the bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
--     then the bound video session parameters object /must/ contain a
--     'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' entry with
--     @seq_parameter_set_id@ matching
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264PictureInfo'::@seq_parameter_set_id@
--     that is provided in the @pStdPictureInfo@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-StdVideoH264PictureParameterSet-08227# If
--     the bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
--     then the bound video session parameters object /must/ contain a
--     'Vulkan.Video.H264.StdVideoH264PictureParameterSet' entry with
--     @seq_parameter_set_id@ and @pic_parameter_set_id@ matching
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264PictureInfo'::@seq_parameter_set_id@
--     and
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264PictureInfo'::@pic_parameter_set_id@,
--     respectively, that are provided in the @pStdPictureInfo@ member of
--     the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-08228# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR'
--     and @pEncodeInfo->pSetupReferenceSlot@ is not @NULL@, then the
--     @pNext@ chain of @pEncodeInfo->pSetupReferenceSlot@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264DpbSlotInfoKHR'
--     structure
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-08229# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
--     then the @pNext@ chain of each element of
--     @pEncodeInfo->pReferenceSlots@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264DpbSlotInfoKHR'
--     structure
--
-- -   #VUID-vkCmdEncodeVideoKHR-constantQp-08269# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR'
--     and the current
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
--     is not 'VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR', then
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264NaluSliceInfoKHR'::@constantQp@
--     /must/ be zero for each element of the @pNaluSliceEntries@ member of
--     the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-constantQp-08270# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR'
--     and the current
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
--     is 'VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR', then
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264NaluSliceInfoKHR'::@constantQp@
--     /must/ be between
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilitiesKHR'::@minQp@
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilitiesKHR'::@maxQp@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, for
--     each element of the @pNaluSliceEntries@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-constantQp-08271# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilitiesKHR'::@flags@
--     does not include
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VIDEO_ENCODE_H264_CAPABILITY_PER_SLICE_CONSTANT_QP_BIT_KHR',
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264NaluSliceInfoKHR'::@constantQp@
--     /must/ have the same value for each element of the
--     @pNaluSliceEntries@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-naluSliceEntryCount-08302# If the bound
--     video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
--     then the @naluSliceEntryCount@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ be
--     less than or equal to @minCodingBlockExtent.width@ multiplied by
--     @minCodingBlockExtent.height@
--
-- -   #VUID-vkCmdEncodeVideoKHR-naluSliceEntryCount-08312# If the bound
--     video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilitiesKHR'::@flags@
--     does not include
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VIDEO_ENCODE_H264_CAPABILITY_ROW_UNALIGNED_SLICE_BIT_KHR',
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     the @naluSliceEntryCount@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ be
--     less than or equal to @minCodingBlockExtent.height@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10845# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR'
--     and with an
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-modes intra refresh mode>
--     other than
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VIDEO_ENCODE_INTRA_REFRESH_MODE_PER_PICTURE_PARTITION_BIT_KHR',
--     @pEncodeInfo->flags@ includes 'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR',
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshCapabilitiesKHR'::@partitionIndependentIntraRefreshRegions@
--     is 'Vulkan.Core10.FundamentalTypes.FALSE', as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     the @naluSliceEntryCount@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/
--     equal @1@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10846# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR'
--     and with the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-modes intra refresh mode>
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VIDEO_ENCODE_INTRA_REFRESH_MODE_PER_PICTURE_PARTITION_BIT_KHR',
--     and @pEncodeInfo->flags@ includes
--     'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR', then the @naluSliceEntryCount@
--     member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/
--     equal the @intraRefreshCycleDuration@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-intraRefreshH264SliceIndex-10847# If
--     @intraRefreshH264SliceIndex@ is defined, then
--     @pNaluSliceEntries@[@intraRefreshH264SliceIndex@].@pStdSliceHeader->slice_type@
--     /must/ be 'Vulkan.Video.H264.STD_VIDEO_H264_SLICE_TYPE_I' in the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10848# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR'
--     and with the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-modes intra refresh mode>
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VIDEO_ENCODE_INTRA_REFRESH_MODE_PER_PICTURE_PARTITION_BIT_KHR',
--     @pEncodeInfo->flags@ includes 'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR',
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshCapabilitiesKHR'::@nonRectangularIntraRefreshRegions@
--     is 'Vulkan.Core10.FundamentalTypes.FALSE', as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     the @naluSliceEntryCount@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ be
--     less than or equal to @minCodingBlockExtent.height@
--
-- -   #VUID-vkCmdEncodeVideoKHR-h264PictureType-10849# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
--     @h264PictureType@ is
--     'Vulkan.Video.H264.STD_VIDEO_H264_PICTURE_TYPE_B', and
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilitiesKHR'::@flags@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, does
--     not include
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VIDEO_ENCODE_H264_CAPABILITY_B_PICTURE_INTRA_REFRESH_BIT_KHR',
--     then @pEncodeInfo->flags@ /must/ not include
--     'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR'
--
-- -   #VUID-vkCmdEncodeVideoKHR-flags-10850# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilitiesKHR'::@flags@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, does
--     not include
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VIDEO_ENCODE_H264_CAPABILITY_DIFFERENT_SLICE_TYPE_BIT_KHR',
--     then @pNaluSliceEntries@[i].@pStdSliceHeader->slice_type@ /must/ be
--     identical for all elements i of the @pNaluSliceEntries@ member of
--     the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ , except
--     for element index i equal to @intraRefreshH264SliceIndex@, if
--     @intraRefreshH264SliceIndex@ is defined
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-08352# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
--     the @pNext@ chain of @pEncodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--     structure, and @pEncodeInfo->referenceSlotCount@ is greater than
--     zero, then
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'::@pStdPictureInfo->pRefLists@
--     /must/ not be @NULL@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-08339# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
--     the @pNext@ chain of @pEncodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--     structure, and
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'::@pStdPictureInfo->pRefLists@
--     is not @NULL@, then each element of the @RefPicList0@ and
--     @RefPicList1@ array members of the
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264ReferenceListsInfo'
--     structure pointed to by
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'::@pStdPictureInfo->pRefLists@
--     /must/ either be
--     'Vulkan.Video.H264.STD_VIDEO_H264_NO_REFERENCE_PICTURE' or /must/
--     equal the @slotIndex@ member of one of the elements of
--     @pEncodeInfo->pReferenceSlots@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-08353# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
--     the @pNext@ chain of @pEncodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--     structure, and @pEncodeInfo->referenceSlotCount@ is greater than
--     zero, then the @slotIndex@ member of each element of
--     @pEncodeInfo->pReferenceSlots@ /must/ equal one of the elements of
--     the @RefPicList0@ or @RefPicList1@ array members of the
--     'Vulkan.Video.H264Encode.StdVideoEncodeH264ReferenceListsInfo'
--     structure pointed to by
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'::@pStdPictureInfo->pRefLists@
--
-- -   #VUID-vkCmdEncodeVideoKHR-maxPPictureL0ReferenceCount-08340# If the
--     bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilitiesKHR'::@maxPPictureL0ReferenceCount@
--     is zero, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     @h264PictureType@ and each element of @h264L0PictureTypes@ and
--     @h264L1PictureTypes@ /must/ not be
--     'Vulkan.Video.H264.STD_VIDEO_H264_PICTURE_TYPE_P'
--
-- -   #VUID-vkCmdEncodeVideoKHR-maxBPictureL0ReferenceCount-08341# If the
--     bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilitiesKHR'::@maxBPictureL0ReferenceCount@
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilitiesKHR'::@maxL1ReferenceCount@
--     are both zero, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     @h264PictureType@ and each element of @h264L0PictureTypes@ and
--     @h264L1PictureTypes@ /must/ not be
--     'Vulkan.Video.H264.STD_VIDEO_H264_PICTURE_TYPE_B'
--
-- -   #VUID-vkCmdEncodeVideoKHR-flags-08342# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilitiesKHR'::@flags@
--     does not include
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VIDEO_ENCODE_H264_CAPABILITY_B_FRAME_IN_L0_LIST_BIT_KHR',
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     each element of @h264L0PictureTypes@ /must/ not be
--     'Vulkan.Video.H264.STD_VIDEO_H264_PICTURE_TYPE_B'
--
-- -   #VUID-vkCmdEncodeVideoKHR-flags-08343# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilitiesKHR'::@flags@
--     does not include
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VIDEO_ENCODE_H264_CAPABILITY_B_FRAME_IN_L1_LIST_BIT_KHR',
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     each element of @h264L1PictureTypes@ /must/ not be
--     'Vulkan.Video.H264.STD_VIDEO_H264_PICTURE_TYPE_B'
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-08230# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     then the @pNext@ chain of @pEncodeInfo@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--     structure
--
-- -   #VUID-vkCmdEncodeVideoKHR-StdVideoH265VideoParameterSet-08231# If
--     the bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     then the bound video session parameters object /must/ contain a
--     'Vulkan.Video.H265.StdVideoH265VideoParameterSet' entry with
--     @vps_video_parameter_set_id@ matching
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo'::@sps_video_parameter_set_id@
--     that is provided in the @pStdPictureInfo@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-StdVideoH265SequenceParameterSet-08232# If
--     the bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     then the bound video session parameters object /must/ contain a
--     'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' entry with
--     @sps_video_parameter_set_id@ and @sps_seq_parameter_set_id@ matching
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo'::@sps_video_parameter_set_id@
--     and
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo'::@pps_seq_parameter_set_id@,
--     respectively, that are provided in the @pStdPictureInfo@ member of
--     the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-StdVideoH265PictureParameterSet-08233# If
--     the bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     then the bound video session parameters object /must/ contain a
--     'Vulkan.Video.H265.StdVideoH265PictureParameterSet' entry with
--     @sps_video_parameter_set_id@, @pps_seq_parameter_set_id@, and
--     @pps_pic_parameter_set_id@ matching
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo'::@sps_video_parameter_set_id@,
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo'::@pps_seq_parameter_set_id@,
--     and
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265PictureInfo'::@pps_pic_parameter_set_id@,
--     respectively, that are provided in the @pStdPictureInfo@ member of
--     the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-08234# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR'
--     and @pEncodeInfo->pSetupReferenceSlot@ is not @NULL@, then the
--     @pNext@ chain of @pEncodeInfo->pSetupReferenceSlot@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265DpbSlotInfoKHR'
--     structure
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-08235# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     then the @pNext@ chain of each element of
--     @pEncodeInfo->pReferenceSlots@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265DpbSlotInfoKHR'
--     structure
--
-- -   #VUID-vkCmdEncodeVideoKHR-constantQp-08272# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR'
--     and the current
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
--     is not 'VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR', then
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265NaluSliceSegmentInfoKHR'::@constantQp@
--     /must/ be zero for each element of the @pNaluSliceSegmentEntries@
--     member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-constantQp-08273# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR'
--     and the current
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
--     is 'VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR', then
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265NaluSliceSegmentInfoKHR'::@constantQp@
--     /must/ be between
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@minQp@
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@maxQp@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, for
--     each element of the @pNaluSliceSegmentEntries@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-constantQp-08274# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@flags@
--     does not include
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VIDEO_ENCODE_H265_CAPABILITY_PER_SLICE_SEGMENT_CONSTANT_QP_BIT_KHR',
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265NaluSliceSegmentInfoKHR'::@constantQp@
--     /must/ have the same value for each element of the
--     @pNaluSliceSegmentEntries@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-naluSliceSegmentEntryCount-08307# If the
--     bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     then the @naluSliceSegmentEntryCount@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ be
--     less than or equal to @minCodingBlockExtent.width@ multiplied by
--     @minCodingBlockExtent.height@
--
-- -   #VUID-vkCmdEncodeVideoKHR-naluSliceSegmentEntryCount-08313# If the
--     bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@flags@
--     does not include
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VIDEO_ENCODE_H265_CAPABILITY_ROW_UNALIGNED_SLICE_SEGMENT_BIT_KHR',
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     the @naluSliceSegmentEntryCount@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ be
--     less than or equal to @minCodingBlockExtent.height@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10851# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR'
--     and with an
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-modes intra refresh mode>
--     other than
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VIDEO_ENCODE_INTRA_REFRESH_MODE_PER_PICTURE_PARTITION_BIT_KHR',
--     @pEncodeInfo->flags@ includes 'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR',
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshCapabilitiesKHR'::@partitionIndependentIntraRefreshRegions@
--     is 'Vulkan.Core10.FundamentalTypes.FALSE', as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     the @naluSliceSegmentEntryCount@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/
--     equal @1@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10852# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR'
--     and with the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-modes intra refresh mode>
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VIDEO_ENCODE_INTRA_REFRESH_MODE_PER_PICTURE_PARTITION_BIT_KHR',
--     and @pEncodeInfo->flags@ includes
--     'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR', then the
--     @naluSliceSegmentEntryCount@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/
--     equal
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshInfoKHR'::@intraRefreshCycleDuration@
--
-- -   #VUID-vkCmdEncodeVideoKHR-intraRefreshH265SliceSegmentIndex-10853#
--     If @intraRefreshH265SliceSegmentIndex@ is defined, then
--     @pNaluSliceSegmentEntries@[@intraRefreshH265SliceSegmentIndex@].@pStdSliceSegmentHeader->slice_type@
--     /must/ be 'Vulkan.Video.H265.STD_VIDEO_H265_SLICE_TYPE_I' in the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10854# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR'
--     and with the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-modes intra refresh mode>
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VIDEO_ENCODE_INTRA_REFRESH_MODE_PER_PICTURE_PARTITION_BIT_KHR',
--     @pEncodeInfo->flags@ includes 'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR',
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshCapabilitiesKHR'::@nonRectangularIntraRefreshRegions@
--     is 'Vulkan.Core10.FundamentalTypes.FALSE', as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     the @naluSliceSegmentEntryCount@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ be
--     less than or equal to @minCodingBlockExtent.height@
--
-- -   #VUID-vkCmdEncodeVideoKHR-h265PictureType-10855# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     @h265PictureType@ is
--     'Vulkan.Video.H265.STD_VIDEO_H265_PICTURE_TYPE_B', and
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@flags@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, does
--     not include
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VIDEO_ENCODE_H265_CAPABILITY_B_PICTURE_INTRA_REFRESH_BIT_KHR',
--     then @pEncodeInfo->flags@ /must/ not include
--     'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR'
--
-- -   #VUID-vkCmdEncodeVideoKHR-flags-10856# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@flags@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile, does not include
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VIDEO_ENCODE_H265_CAPABILITY_DIFFERENT_SLICE_SEGMENT_TYPE_BIT_KHR',
--     then
--     @pNaluSliceSegmentEntries@[i].@pStdSliceSegmentHeader->slice_type@
--     /must/ be identical for all elements i of the
--     @pNaluSliceSegmentEntries@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ , except
--     for element index i equal to @intraRefreshH265SliceSegmentIndex@, if
--     @intraRefreshH265SliceSegmentIndex@ is defined
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-08354# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     the @pNext@ chain of @pEncodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--     structure, and @pEncodeInfo->referenceSlotCount@ is greater than
--     zero, then
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'::@pStdPictureInfo->pRefLists@
--     /must/ not be @NULL@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-08344# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     the @pNext@ chain of @pEncodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--     structure, and
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'::@pStdPictureInfo->pRefLists@
--     is not @NULL@, then each element of the @RefPicList0@ and
--     @RefPicList1@ array members of the
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265ReferenceListsInfo'
--     structure pointed to by
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'::@pStdPictureInfo->pRefLists@
--     /must/ either be
--     'Vulkan.Video.H265.STD_VIDEO_H265_NO_REFERENCE_PICTURE' or /must/
--     equal the @slotIndex@ member of one of the elements of
--     @pEncodeInfo->pReferenceSlots@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-08355# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     the @pNext@ chain of @pEncodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'
--     structure, and @pEncodeInfo->referenceSlotCount@ is greater than
--     zero, then the @slotIndex@ member of each element of
--     @pEncodeInfo->pReferenceSlots@ /must/ equal one of the elements of
--     the @RefPicList0@ or @RefPicList1@ array members of the
--     'Vulkan.Video.H265Encode.StdVideoEncodeH265ReferenceListsInfo'
--     structure pointed to by
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR'::@pStdPictureInfo->pRefLists@
--
-- -   #VUID-vkCmdEncodeVideoKHR-maxPPictureL0ReferenceCount-08345# If the
--     bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@maxPPictureL0ReferenceCount@
--     is zero, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     @h265PictureType@ and each element of @h265L0PictureTypes@ and
--     @h265L1PictureTypes@ /must/ not be
--     'Vulkan.Video.H265.STD_VIDEO_H265_PICTURE_TYPE_P'
--
-- -   #VUID-vkCmdEncodeVideoKHR-maxBPictureL0ReferenceCount-08346# If the
--     bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@maxBPictureL0ReferenceCount@
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@maxL1ReferenceCount@
--     are both zero, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     @h265PictureType@ and each element of @h265L0PictureTypes@ and
--     @h265L1PictureTypes@ /must/ not be
--     'Vulkan.Video.H265.STD_VIDEO_H265_PICTURE_TYPE_B'
--
-- -   #VUID-vkCmdEncodeVideoKHR-flags-08347# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@flags@
--     does not include
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VIDEO_ENCODE_H265_CAPABILITY_B_FRAME_IN_L0_LIST_BIT_KHR',
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     each element of @h265L0PictureTypes@ /must/ not be
--     'Vulkan.Video.H264.STD_VIDEO_H264_PICTURE_TYPE_B'
--
-- -   #VUID-vkCmdEncodeVideoKHR-flags-08348# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@flags@
--     does not include
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VIDEO_ENCODE_H265_CAPABILITY_B_FRAME_IN_L1_LIST_BIT_KHR',
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     each element of @h265L1PictureTypes@ /must/ not be
--     'Vulkan.Video.H265.STD_VIDEO_H265_PICTURE_TYPE_B'
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-10317# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR',
--     then the @pNext@ chain of @pEncodeInfo@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10318# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and @pEncodeInfo->pSetupReferenceSlot@ is not @NULL@, then the
--     @pNext@ chain of @pEncodeInfo->pSetupReferenceSlot@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1DpbSlotInfoKHR'
--     structure
--
-- -   #VUID-vkCmdEncodeVideoKHR-pNext-10319# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR',
--     then the @pNext@ chain of each element of
--     @pEncodeInfo->pReferenceSlots@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1DpbSlotInfoKHR'
--     structure
--
-- -   #VUID-vkCmdEncodeVideoKHR-constantQIndex-10320# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and the current
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
--     is not 'VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR', then the
--     @constantQIndex@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ be
--     zero
--
-- -   #VUID-vkCmdEncodeVideoKHR-constantQIndex-10321# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and the current
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
--     is 'VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR', then the
--     @constantQIndex@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ be
--     between
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@minQIndex@
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@maxQIndex@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-flags-10322# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@flags@
--     does not include
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VIDEO_ENCODE_AV1_CAPABILITY_FRAME_SIZE_OVERRIDE_BIT_KHR',
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@pStdPictureInfo->flags.frame_size_override_flag@
--     /must/ be zero for the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-flags-10323# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@flags@
--     does not include
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VIDEO_ENCODE_AV1_CAPABILITY_FRAME_SIZE_OVERRIDE_BIT_KHR',
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     @pEncodeInfo->srcPictureResource.codedExtent.width@ /must/ equal
--     'Vulkan.Video.AV1.StdVideoAV1SequenceHeader'::@max_frame_width_minus_1@
--     + 1 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-active-sequence-header active AV1 sequence header>
--
-- -   #VUID-vkCmdEncodeVideoKHR-flags-10324# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@flags@
--     does not include
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VIDEO_ENCODE_AV1_CAPABILITY_FRAME_SIZE_OVERRIDE_BIT_KHR',
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     @pEncodeInfo->srcPictureResource.codedExtent.height@ /must/ equal
--     'Vulkan.Video.AV1.StdVideoAV1SequenceHeader'::@max_frame_height_minus_1@
--     + 1 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-active-sequence-header active AV1 sequence header>
--
-- -   #VUID-vkCmdEncodeVideoKHR-flags-10325# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@flags@
--     does not include
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VIDEO_ENCODE_AV1_CAPABILITY_MOTION_VECTOR_SCALING_BIT_KHR',
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     for each element i of @pEncodeInfo->pReferenceSlots@
--     @pEncodeInfo->pReferenceSlots@[i].@pPictureResource->codedExtent@
--     /must/ match @pEncodeInfo->srcPictureResource.codedExtent@
--
-- -   #VUID-vkCmdEncodeVideoKHR-predictionMode-10326# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and the @predictionMode@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ is
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VIDEO_ENCODE_AV1_PREDICTION_MODE_INTRA_ONLY_KHR',
--     then
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@pStdPictureInfo->frame_type@
--     /must/ be 'Vulkan.Video.AV1.STD_VIDEO_AV1_FRAME_TYPE_KEY' or
--     'Vulkan.Video.AV1.STD_VIDEO_AV1_FRAME_TYPE_INTRA_ONLY'
--
-- -   #VUID-vkCmdEncodeVideoKHR-pStdPictureInfo-10327# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and @pStdPictureInfo->frame_type@ for the @pStdPictureInfo@ member
--     of the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ is
--     'Vulkan.Video.AV1.STD_VIDEO_AV1_FRAME_TYPE_KEY' or
--     'Vulkan.Video.AV1.STD_VIDEO_AV1_FRAME_TYPE_INTRA_ONLY', then
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@predictionMode@
--     /must/ be
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VIDEO_ENCODE_AV1_PREDICTION_MODE_INTRA_ONLY_KHR'
--
-- -   #VUID-vkCmdEncodeVideoKHR-maxSingleReferenceCount-10328# If the
--     bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@maxSingleReferenceCount@
--     is zero, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     the @predictionMode@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ not
--     be
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VIDEO_ENCODE_AV1_PREDICTION_MODE_SINGLE_REFERENCE_KHR'
--
-- -   #VUID-vkCmdEncodeVideoKHR-predictionMode-10329# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and the @predictionMode@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ is
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VIDEO_ENCODE_AV1_PREDICTION_MODE_SINGLE_REFERENCE_KHR',
--     then there /must/ be at least one non-negative element of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@referenceNameSlotIndices@
--     with element index i that does not equal @cdfOnlyReferenceIndex@ and
--     for which bit index i is set in
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@singleReferenceNameMask@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-maxUnidirectionalCompoundReferenceCount-10330#
--     If the bound video session was created with the video codec
--     operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@maxUnidirectionalCompoundReferenceCount@
--     is zero, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     the @predictionMode@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ not
--     be
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VIDEO_ENCODE_AV1_PREDICTION_MODE_UNIDIRECTIONAL_COMPOUND_KHR'
--
-- -   #VUID-vkCmdEncodeVideoKHR-predictionMode-10331# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and the @predictionMode@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ is
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VIDEO_ENCODE_AV1_PREDICTION_MODE_UNIDIRECTIONAL_COMPOUND_KHR',
--     then there /must/ be at least two non-negative elements of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@referenceNameSlotIndices@
--     with element indices i and j where (i,j) ∈
--     {(0,1),(0,2),(0,3),(4,6)}, such that neither element equals
--     @cdfOnlyReferenceIndex@ and for which bit indices i and j are set in
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@unidirectionalCompoundReferenceNameMask@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-maxBidirectionalCompoundReferenceCount-10332#
--     If the bound video session was created with the video codec
--     operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@maxBidirectionalCompoundReferenceCount@
--     is zero, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     the @predictionMode@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ not
--     be
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VIDEO_ENCODE_AV1_PREDICTION_MODE_BIDIRECTIONAL_COMPOUND_KHR'
--
-- -   #VUID-vkCmdEncodeVideoKHR-predictionMode-10333# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and the @predictionMode@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ is
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VIDEO_ENCODE_AV1_PREDICTION_MODE_BIDIRECTIONAL_COMPOUND_KHR',
--     then there /must/ be at least two non-negative elements of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@referenceNameSlotIndices@
--     with element indices i ∈ {0,1,2,3} and j ∈ {4,5,6}, respectively,
--     such that neither element equals @cdfOnlyReferenceIndex@, and for
--     which bit indices i and j are set in
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@bidirectionalCompoundReferenceNameMask@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-predictionMode-10857# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR',
--     the @predictionMode@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ is
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VIDEO_ENCODE_AV1_PREDICTION_MODE_UNIDIRECTIONAL_COMPOUND_KHR'
--     or
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VIDEO_ENCODE_AV1_PREDICTION_MODE_BIDIRECTIONAL_COMPOUND_KHR',
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@flags@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, does
--     not include
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VIDEO_ENCODE_AV1_CAPABILITY_COMPOUND_PREDICTION_INTRA_REFRESH_BIT_KHR',
--     then @pEncodeInfo->flags@ /must/ not include
--     'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR'
--
-- -   #VUID-vkCmdEncodeVideoKHR-referenceNameSlotIndices-10334# If the
--     bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR',
--     then each element of the @referenceNameSlotIndices@ array member of
--     the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/
--     either be negative or /must/ equal the @slotIndex@ member of one of
--     the elements of @pEncodeInfo->pReferenceSlots@
--
-- -   #VUID-vkCmdEncodeVideoKHR-slotIndex-10335# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR',
--     then the @slotIndex@ member of each element of
--     @pEncodeInfo->pReferenceSlots@ /must/ equal one of the elements of
--     the @referenceNameSlotIndices@ array member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pExtensionHeader-10336# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and the @pExtensionHeader@ member of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@pStdPictureInfo@
--     for the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ is not
--     @NULL@, then @pExtensionHeader->temporal_id@ /must/ be less than
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@maxTemporalLayerCount@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-pExtensionHeader-10337# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and the @pExtensionHeader@ member of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@pStdPictureInfo@
--     for the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ is not
--     @NULL@, then @pExtensionHeader->spatial_id@ /must/ be less than
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@maxSpatialLayerCount@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10338# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and @pEncodeInfo->pSetupReferenceSlot@ is not @NULL@, then the
--     @pExtensionHeader@ member of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1DpbSlotInfoKHR'::@pStdReferenceInfo@
--     for the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1DpbSlotInfoKHR'
--     structure included in the @pNext@ chain of
--     @pEncodeInfo->pSetupReferenceSlot@ and the @pExtensionHeader@ member
--     of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@pStdPictureInfo@
--     for the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ both
--     be @NULL@ or not @NULL@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10339# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR',
--     @pEncodeInfo->pSetupReferenceSlot@ is not @NULL@, and the
--     @pExtensionHeader@ member of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1DpbSlotInfoKHR'::@pStdReferenceInfo@
--     for the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1DpbSlotInfoKHR'
--     structure included in the @pNext@ chain of
--     @pEncodeInfo->pSetupReferenceSlot@ is not @NULL@, then
--     @pExtensionHeader->temporal_id@ /must/ equal
--     @pStdPictureInfo->pExtensionHeader->temporal_id@ in the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-10340# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR',
--     @pEncodeInfo->pSetupReferenceSlot@ is not @NULL@, and the
--     @pExtensionHeader@ member of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1DpbSlotInfoKHR'::@pStdReferenceInfo@
--     for the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1DpbSlotInfoKHR'
--     structure included in the @pNext@ chain of
--     @pEncodeInfo->pSetupReferenceSlot@ is not @NULL@, then
--     @pExtensionHeader->spatial_id@ /must/ equal
--     @pStdPictureInfo->pExtensionHeader->spatial_id@ in the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pExtensionHeader-10341# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and the @pExtensionHeader@ member of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1DpbSlotInfoKHR'::@pStdReferenceInfo@
--     for any of the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1DpbSlotInfoKHR'
--     structures included in the @pNext@ chain of any element of
--     @pEncodeInfo->pReferenceSlots@ is not @NULL@, then
--     @pExtensionHeader->temporal_id@ /must/ be less than
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@maxTemporalLayerCount@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-pExtensionHeader-10342# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and the @pExtensionHeader@ member of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1DpbSlotInfoKHR'::@pStdReferenceInfo@
--     for any of the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1DpbSlotInfoKHR'
--     structures included in the @pNext@ chain of any element of
--     @pEncodeInfo->pReferenceSlots@ is not @NULL@, then
--     @pExtensionHeader->spatial_id@ /must/ be less than
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@maxSpatialLayerCount@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-pTileInfo-10343# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and the @pTileInfo@ member of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@pStdPictureInfo@
--     for the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ is not
--     @NULL@, then @pTileInfo->TileCols@ /must/ be greater than @0@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pTileInfo-10344# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and the @pTileInfo@ member of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@pStdPictureInfo@
--     for the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ is not
--     @NULL@, then @pTileInfo->TileRows@ /must/ be greater than @0@
--
-- -   #VUID-vkCmdEncodeVideoKHR-pTileInfo-10345# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and the @pTileInfo@ member of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@pStdPictureInfo@
--     for the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ is not
--     @NULL@, then @pTileInfo->TileCols@ /must/ be less than or equal to
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@maxTiles.width@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-pTileInfo-10346# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and the @pTileInfo@ member of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@pStdPictureInfo@
--     for the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ is not
--     @NULL@, then @pTileInfo->TileRows@ /must/ be less than or equal to
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@maxTiles.height@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-pTileInfo-10347# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and the @pTileInfo@ member of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@pStdPictureInfo@
--     for the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ is not
--     @NULL@, then ⌈@pEncodeInfo->srcPictureResource.codedExtent.width@ \/
--     @pTileInfo->TileCols@⌉ /must/ be between
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@minTileSize.width@
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@maxTileSize.width@,
--     inclusive, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-pTileInfo-10348# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--     and the @pTileInfo@ member of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@pStdPictureInfo@
--     for the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ is not
--     @NULL@, then ⌈@pEncodeInfo->srcPictureResource.codedExtent.height@
--     \/ @pTileInfo->TileRows@⌉ /must/ be between
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@minTileSize.height@
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@maxTileSize.height@,
--     inclusive, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdEncodeVideoKHR-pStdPictureInfo-10349# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR',
--     then
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@pStdPictureInfo->flags.segmentation_enabled@
--     for the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ be
--     zero
--
-- -   #VUID-vkCmdEncodeVideoKHR-pStdPictureInfo-10350# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR',
--     then
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@pStdPictureInfo->pSegmentation@
--     for the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pEncodeInfo@ /must/ be
--     @NULL@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-vkCmdEncodeVideoKHR-commandBuffer-parameter# @commandBuffer@
--     /must/ be a valid 'Vulkan.Core10.Handles.CommandBuffer' handle
--
-- -   #VUID-vkCmdEncodeVideoKHR-pEncodeInfo-parameter# @pEncodeInfo@
--     /must/ be a valid pointer to a valid 'VideoEncodeInfoKHR' structure
--
-- -   #VUID-vkCmdEncodeVideoKHR-commandBuffer-recording# @commandBuffer@
--     /must/ be in the
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#commandbuffers-lifecycle recording state>
--
-- -   #VUID-vkCmdEncodeVideoKHR-commandBuffer-cmdpool# The
--     'Vulkan.Core10.Handles.CommandPool' that @commandBuffer@ was
--     allocated from /must/ support
--     'Vulkan.Core10.Enums.QueueFlagBits.QUEUE_VIDEO_ENCODE_BIT_KHR'
--     operations
--
-- -   #VUID-vkCmdEncodeVideoKHR-renderpass# This command /must/ only be
--     called outside of a render pass instance
--
-- -   #VUID-vkCmdEncodeVideoKHR-suspended# This command /must/ not be
--     called between suspended render pass instances
--
-- -   #VUID-vkCmdEncodeVideoKHR-videocoding# This command /must/ only be
--     called inside of a video coding scope
--
-- -   #VUID-vkCmdEncodeVideoKHR-bufferlevel# @commandBuffer@ /must/ be a
--     primary 'Vulkan.Core10.Handles.CommandBuffer'
--
-- == Host Synchronization
--
-- -   Host access to @commandBuffer@ /must/ be externally synchronized
--
-- -   Host access to the 'Vulkan.Core10.Handles.CommandPool' that
--     @commandBuffer@ was allocated from /must/ be externally synchronized
--
-- == Command Properties
--
-- \'
--
-- +----------------------------------------------------------------------------------------------------------------------------+------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------------------------------------------------------------------------------------------------------------------------------+
-- | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkCommandBufferLevel Command Buffer Levels> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#vkCmdBeginRenderPass Render Pass Scope> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#vkCmdBeginVideoCodingKHR Video Coding Scope> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkQueueFlagBits Supported Queue Types> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-queueoperation-command-types Command Type> |
-- +============================================================================================================================+========================================================================================================================+=============================================================================================================================+=======================================================================================================================+========================================================================================================================================+
-- | Primary                                                                                                                    | Outside                                                                                                                | Inside                                                                                                                      | VK_QUEUE_VIDEO_ENCODE_BIT_KHR                                                                                         | Action                                                                                                                                 |
-- +----------------------------------------------------------------------------------------------------------------------------+------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------------------------------------------------------------------------------------------------------------------------------+
--
-- == Conditional Rendering
--
-- vkCmdEncodeVideoKHR is not affected by
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#drawing-conditional-rendering conditional rendering>
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'Vulkan.Core10.Handles.CommandBuffer', 'VideoEncodeInfoKHR'
cmdEncodeVideoKHR :: forall a io
                   . (Extendss VideoEncodeInfoKHR a, PokeChain a, MonadIO io)
                  => -- | @commandBuffer@ is the command buffer in which to record the command.
                     CommandBuffer
                  -> -- | @pEncodeInfo@ is a pointer to a 'VideoEncodeInfoKHR' structure
                     -- specifying the parameters of the video encode operations.
                     (VideoEncodeInfoKHR a)
                  -> io ()
cmdEncodeVideoKHR commandBuffer encodeInfo = liftIO . evalContT $ do
  vkCmdEncodeVideoKHRPtr <- lift $ pVkCmdEncodeVideoKHR <$> getVideoDeviceCmds (case commandBuffer of CommandBuffer{deviceCmds} -> deviceCmds)
  lift $ unless (vkCmdEncodeVideoKHRPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkCmdEncodeVideoKHR is null" Nothing Nothing
  let vkCmdEncodeVideoKHR' = mkVkCmdEncodeVideoKHR vkCmdEncodeVideoKHRPtr
  pEncodeInfo <- ContT $ withCStruct (encodeInfo)
  lift $ traceAroundEvent "vkCmdEncodeVideoKHR" (vkCmdEncodeVideoKHR'
                                                   (commandBufferHandle (commandBuffer))
                                                   (forgetExtensions pEncodeInfo))
  pure $ ()


-- | VkVideoEncodeSessionParametersGetInfoKHR - Structure specifying
-- parameters for retrieving encoded video session parameter data
--
-- = Description
--
-- Depending on the used video encode operation, additional codec-specific
-- structures /may/ need to be included in the @pNext@ chain of this
-- structure to identify the specific video session parameters to retrieve
-- encoded parameter data for, as described in the corresponding sections.
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeSessionParametersGetInfoKHR-sType-sType# @sType@
--     /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_PARAMETERS_GET_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeSessionParametersGetInfoKHR-pNext-pNext# Each
--     @pNext@ member of any structure (including this one) in the @pNext@
--     chain /must/ be either @NULL@ or a pointer to a valid instance of
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersGetInfoKHR'
--     or
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersGetInfoKHR'
--
-- -   #VUID-VkVideoEncodeSessionParametersGetInfoKHR-sType-unique# The
--     @sType@ value of each structure in the @pNext@ chain /must/ be
--     unique
--
-- -   #VUID-VkVideoEncodeSessionParametersGetInfoKHR-videoSessionParameters-parameter#
--     @videoSessionParameters@ /must/ be a valid
--     'Vulkan.Video.Handles.VideoSessionParametersKHR' handle
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'Vulkan.Video.Handles.VideoSessionParametersKHR',
-- 'getEncodedVideoSessionParametersKHR'
data VideoEncodeSessionParametersGetInfoKHR (es :: [Type]) = VideoEncodeSessionParametersGetInfoKHR
  { -- | @pNext@ is @NULL@ or a pointer to a structure extending this structure.
    next :: Chain es
  , -- | @videoSessionParameters@ is the
    -- 'Vulkan.Video.Handles.VideoSessionParametersKHR' object to retrieve
    -- encoded parameter data from.
    videoSessionParameters :: VideoSessionParametersKHR
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeSessionParametersGetInfoKHR (es :: [Type]))
#endif
deriving instance Show (Chain es) => Show (VideoEncodeSessionParametersGetInfoKHR es)

instance Extends VideoEncodeSessionParametersGetInfoKHR VideoEncodeH265SessionParametersGetInfoKHR
instance Extends VideoEncodeSessionParametersGetInfoKHR VideoEncodeH264SessionParametersGetInfoKHR

instance Extensible VideoEncodeSessionParametersGetInfoKHR where
  extensibleTypeName = "VideoEncodeSessionParametersGetInfoKHR"
  setNext VideoEncodeSessionParametersGetInfoKHR{..} next' = VideoEncodeSessionParametersGetInfoKHR{next = next', ..}
  getNext VideoEncodeSessionParametersGetInfoKHR{..} = next
  extends :: forall e b proxy. Typeable e => proxy e -> (Extends VideoEncodeSessionParametersGetInfoKHR e => b) -> Maybe b
  extends _ f
    | Just Refl <- eqT @e @VideoEncodeH265SessionParametersGetInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH264SessionParametersGetInfoKHR = Just f
    | otherwise = Nothing
  extensionType = \case
    STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_GET_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH265SessionParametersGetInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_GET_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH264SessionParametersGetInfoKHR))
    _ -> Nothing

instance ( Extendss VideoEncodeSessionParametersGetInfoKHR es
         , PokeChain es ) => ToCStruct (VideoEncodeSessionParametersGetInfoKHR es) where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeSessionParametersGetInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_PARAMETERS_GET_INFO_KHR)
    pNext'' <- fmap castPtr . ContT $ withChain (next)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext''
    lift $ poke ((p `plusPtr` 16 :: Ptr VideoSessionParametersKHR)) (videoSessionParameters)
    lift $ f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_PARAMETERS_GET_INFO_KHR)
    pNext' <- fmap castPtr . ContT $ withZeroChain @es
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext'
    lift $ poke ((p `plusPtr` 16 :: Ptr VideoSessionParametersKHR)) (zero)
    lift $ f

instance ( Extendss VideoEncodeSessionParametersGetInfoKHR es
         , PeekChain es ) => FromCStruct (VideoEncodeSessionParametersGetInfoKHR es) where
  peekCStruct p = do
    pNext <- peek @(Ptr ()) ((p `plusPtr` 8 :: Ptr (Ptr ())))
    next <- peekChain (castPtr pNext)
    videoSessionParameters <- peek @VideoSessionParametersKHR ((p `plusPtr` 16 :: Ptr VideoSessionParametersKHR))
    pure $ VideoEncodeSessionParametersGetInfoKHR
             next videoSessionParameters

instance es ~ '[] => Zero (VideoEncodeSessionParametersGetInfoKHR es) where
  zero = VideoEncodeSessionParametersGetInfoKHR
           ()
           zero


-- | VkVideoEncodeSessionParametersFeedbackInfoKHR - Structure providing
-- feedback about the requested video session parameters
--
-- = Description
--
-- Depending on the used video encode operation, additional codec-specific
-- structures /can/ be included in the @pNext@ chain of this structure to
-- capture codec-specific feedback information about the requested
-- parameter data, as described in the corresponding sections.
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeSessionParametersFeedbackInfoKHR-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_PARAMETERS_FEEDBACK_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeSessionParametersFeedbackInfoKHR-pNext-pNext#
--     Each @pNext@ member of any structure (including this one) in the
--     @pNext@ chain /must/ be either @NULL@ or a pointer to a valid
--     instance of
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersFeedbackInfoKHR'
--     or
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersFeedbackInfoKHR'
--
-- -   #VUID-VkVideoEncodeSessionParametersFeedbackInfoKHR-sType-unique#
--     The @sType@ value of each structure in the @pNext@ chain /must/ be
--     unique
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'getEncodedVideoSessionParametersKHR'
data VideoEncodeSessionParametersFeedbackInfoKHR (es :: [Type]) = VideoEncodeSessionParametersFeedbackInfoKHR
  { -- | @pNext@ is @NULL@ or a pointer to a structure extending this structure.
    next :: Chain es
  , -- | @hasOverrides@ indicates whether any of the requested parameter data
    -- were
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-overrides overridden>
    -- by the implementation.
    hasOverrides :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeSessionParametersFeedbackInfoKHR (es :: [Type]))
#endif
deriving instance Show (Chain es) => Show (VideoEncodeSessionParametersFeedbackInfoKHR es)

instance Extends VideoEncodeSessionParametersFeedbackInfoKHR VideoEncodeH265SessionParametersFeedbackInfoKHR
instance Extends VideoEncodeSessionParametersFeedbackInfoKHR VideoEncodeH264SessionParametersFeedbackInfoKHR

instance Extensible VideoEncodeSessionParametersFeedbackInfoKHR where
  extensibleTypeName = "VideoEncodeSessionParametersFeedbackInfoKHR"
  setNext VideoEncodeSessionParametersFeedbackInfoKHR{..} next' = VideoEncodeSessionParametersFeedbackInfoKHR{next = next', ..}
  getNext VideoEncodeSessionParametersFeedbackInfoKHR{..} = next
  extends :: forall e b proxy. Typeable e => proxy e -> (Extends VideoEncodeSessionParametersFeedbackInfoKHR e => b) -> Maybe b
  extends _ f
    | Just Refl <- eqT @e @VideoEncodeH265SessionParametersFeedbackInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH264SessionParametersFeedbackInfoKHR = Just f
    | otherwise = Nothing
  extensionType = \case
    STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_FEEDBACK_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH265SessionParametersFeedbackInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_FEEDBACK_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH264SessionParametersFeedbackInfoKHR))
    _ -> Nothing

instance ( Extendss VideoEncodeSessionParametersFeedbackInfoKHR es
         , PokeChain es ) => ToCStruct (VideoEncodeSessionParametersFeedbackInfoKHR es) where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeSessionParametersFeedbackInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_PARAMETERS_FEEDBACK_INFO_KHR)
    pNext'' <- fmap castPtr . ContT $ withChain (next)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext''
    lift $ poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (hasOverrides))
    lift $ f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_PARAMETERS_FEEDBACK_INFO_KHR)
    pNext' <- fmap castPtr . ContT $ withZeroChain @es
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext'
    lift $ poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    lift $ f

instance ( Extendss VideoEncodeSessionParametersFeedbackInfoKHR es
         , PeekChain es ) => FromCStruct (VideoEncodeSessionParametersFeedbackInfoKHR es) where
  peekCStruct p = do
    pNext <- peek @(Ptr ()) ((p `plusPtr` 8 :: Ptr (Ptr ())))
    next <- peekChain (castPtr pNext)
    hasOverrides <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    pure $ VideoEncodeSessionParametersFeedbackInfoKHR
             next (bool32ToBool hasOverrides)

instance es ~ '[] => Zero (VideoEncodeSessionParametersFeedbackInfoKHR es) where
  zero = VideoEncodeSessionParametersFeedbackInfoKHR
           ()
           zero


-- | VkVideoEncodeUsageInfoKHR - Structure specifying video encode usage
-- information
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeUsageInfoKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_USAGE_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeUsageInfoKHR-videoUsageHints-parameter# If
--     @videoUsageHints@ is not @0@, @videoUsageHints@ /must/ be a valid
--     combination of 'VideoEncodeUsageFlagBitsKHR' values
--
-- -   #VUID-VkVideoEncodeUsageInfoKHR-videoContentHints-parameter# If
--     @videoContentHints@ is not @0@, @videoContentHints@ /must/ be a
--     valid combination of 'VideoEncodeContentFlagBitsKHR' values
--
-- -   #VUID-VkVideoEncodeUsageInfoKHR-tuningMode-parameter# If
--     @tuningMode@ is not @0@, @tuningMode@ /must/ be a valid
--     'VideoEncodeTuningModeKHR' value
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeContentFlagsKHR', 'VideoEncodeTuningModeKHR',
-- 'VideoEncodeUsageFlagsKHR'
data VideoEncodeUsageInfoKHR = VideoEncodeUsageInfoKHR
  { -- | @videoUsageHints@ is a bitmask of 'VideoEncodeUsageFlagBitsKHR'
    -- specifying hints about the intended use of the video encode profile.
    videoUsageHints :: VideoEncodeUsageFlagsKHR
  , -- | @videoContentHints@ is a bitmask of 'VideoEncodeContentFlagBitsKHR'
    -- specifying hints about the content to be encoded using the video encode
    -- profile.
    videoContentHints :: VideoEncodeContentFlagsKHR
  , -- | @tuningMode@ is a 'VideoEncodeTuningModeKHR' value specifying the tuning
    -- mode to use when encoding with the video profile.
    tuningMode :: VideoEncodeTuningModeKHR
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeUsageInfoKHR)
#endif
deriving instance Show VideoEncodeUsageInfoKHR

instance Extends QueryPoolCreateInfo VideoEncodeUsageInfoKHR

instance ToCStruct VideoEncodeUsageInfoKHR where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeUsageInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_USAGE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeUsageFlagsKHR)) (videoUsageHints)
    poke ((p `plusPtr` 20 :: Ptr VideoEncodeContentFlagsKHR)) (videoContentHints)
    poke ((p `plusPtr` 24 :: Ptr VideoEncodeTuningModeKHR)) (tuningMode)
    f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_USAGE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    f

instance FromCStruct VideoEncodeUsageInfoKHR where
  peekCStruct p = do
    videoUsageHints <- peek @VideoEncodeUsageFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeUsageFlagsKHR))
    videoContentHints <- peek @VideoEncodeContentFlagsKHR ((p `plusPtr` 20 :: Ptr VideoEncodeContentFlagsKHR))
    tuningMode <- peek @VideoEncodeTuningModeKHR ((p `plusPtr` 24 :: Ptr VideoEncodeTuningModeKHR))
    pure $ VideoEncodeUsageInfoKHR
             videoUsageHints videoContentHints tuningMode

instance Storable VideoEncodeUsageInfoKHR where
  sizeOf ~_ = 32
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeUsageInfoKHR where
  zero = VideoEncodeUsageInfoKHR
           zero
           zero
           zero


-- | VkVideoEncodeInfoKHR - Structure specifying video encode parameters
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeInfoKHR-dstBuffer-08236# @dstBuffer@ /must/ have
--     been created with the
--     'Vulkan.Core10.Enums.BufferUsageFlagBits.BUFFER_USAGE_VIDEO_ENCODE_DST_BIT_KHR'
--     usage flag set
--
-- -   #VUID-VkVideoEncodeInfoKHR-dstBufferOffset-08237# @dstBufferOffset@
--     /must/ be less than the size of @dstBuffer@
--
-- -   #VUID-VkVideoEncodeInfoKHR-dstBufferRange-08238# @dstBufferRange@
--     /must/ be less than or equal to the size of @dstBuffer@ minus
--     @dstBufferOffset@
--
-- -   #VUID-VkVideoEncodeInfoKHR-pSetupReferenceSlot-08239# If
--     @pSetupReferenceSlot@ is not @NULL@, then its @slotIndex@ member
--     /must/ not be negative
--
-- -   #VUID-VkVideoEncodeInfoKHR-pSetupReferenceSlot-08240# If
--     @pSetupReferenceSlot@ is not @NULL@, then its @pPictureResource@
--     /must/ not be @NULL@
--
-- -   #VUID-VkVideoEncodeInfoKHR-slotIndex-08241# The @slotIndex@ member
--     of each element of @pReferenceSlots@ /must/ not be negative
--
-- -   #VUID-VkVideoEncodeInfoKHR-pPictureResource-08242# The
--     @pPictureResource@ member of each element of @pReferenceSlots@
--     /must/ not be @NULL@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeInfoKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeInfoKHR-pNext-pNext# Each @pNext@ member of any
--     structure (including this one) in the @pNext@ chain /must/ be either
--     @NULL@ or a pointer to a valid instance of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264PictureInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265PictureInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapInfoKHR',
--     or
--     'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'
--
-- -   #VUID-VkVideoEncodeInfoKHR-sType-unique# The @sType@ value of each
--     structure in the @pNext@ chain /must/ be unique
--
-- -   #VUID-VkVideoEncodeInfoKHR-flags-parameter# If @flags@ is not @0@,
--     @flags@ /must/ be a valid combination of 'VideoEncodeFlagBitsKHR'
--     values
--
-- -   #VUID-VkVideoEncodeInfoKHR-dstBuffer-parameter# @dstBuffer@ /must/
--     be a valid 'Vulkan.Core10.Handles.Buffer' handle
--
-- -   #VUID-VkVideoEncodeInfoKHR-srcPictureResource-parameter#
--     @srcPictureResource@ /must/ be a valid
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoPictureResourceInfoKHR'
--     structure
--
-- -   #VUID-VkVideoEncodeInfoKHR-pSetupReferenceSlot-parameter# If
--     @pSetupReferenceSlot@ is not @NULL@, @pSetupReferenceSlot@ /must/ be
--     a valid pointer to a valid
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
--     structure
--
-- -   #VUID-VkVideoEncodeInfoKHR-pReferenceSlots-parameter# If
--     @referenceSlotCount@ is not @0@, @pReferenceSlots@ /must/ be a valid
--     pointer to an array of @referenceSlotCount@ valid
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
--     structures
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'Vulkan.Core10.Handles.Buffer',
-- 'Vulkan.Core10.FundamentalTypes.DeviceSize',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeFlagsKHR',
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoPictureResourceInfoKHR',
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR',
-- 'cmdEncodeVideoKHR'
data VideoEncodeInfoKHR (es :: [Type]) = VideoEncodeInfoKHR
  { -- | @pNext@ is a pointer to a structure extending this structure.
    next :: Chain es
  , -- | @flags@ is a bitmask of 'VideoEncodeFlagBitsKHR' indicating video encode
    -- command flags.
    flags :: VideoEncodeFlagsKHR
  , -- | @dstBuffer@ is the destination video bitstream buffer to write the
    -- encoded bitstream to.
    dstBuffer :: Buffer
  , -- | @dstBufferOffset@ is the starting offset in bytes from the start of
    -- @dstBuffer@ to write the encoded bitstream to.
    dstBufferOffset :: DeviceSize
  , -- | @dstBufferRange@ is the maximum bitstream size in bytes that /can/ be
    -- written to @dstBuffer@, starting from @dstBufferOffset@.
    dstBufferRange :: DeviceSize
  , -- | @srcPictureResource@ is the video picture resource to use as the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-input-picture encode input picture>.
    srcPictureResource :: VideoPictureResourceInfoKHR
  , -- | @pSetupReferenceSlot@ is @NULL@ or a pointer to a
    -- 'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
    -- structure specifying the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-reconstructed-picture-info reconstructed picture information>.
    setupReferenceSlot :: Maybe (SomeStruct VideoReferenceSlotInfoKHR)
  , -- | @pReferenceSlots@ is @NULL@ or a pointer to an array of
    -- 'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
    -- structures describing the DPB slots and corresponding
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reference-picture reference picture>
    -- resources to use in this video encode operation (the set of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#active-reference-pictures active reference pictures>).
    referenceSlots :: Vector (SomeStruct VideoReferenceSlotInfoKHR)
  , -- | @precedingExternallyEncodedBytes@ is the number of bytes externally
    -- encoded by the application to the video bitstream and is used to update
    -- the internal state of the implementation’s
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control rate control>
    -- algorithm to account for the bitrate budget consumed by these externally
    -- encoded bytes.
    precedingExternallyEncodedBytes :: Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeInfoKHR (es :: [Type]))
#endif
deriving instance Show (Chain es) => Show (VideoEncodeInfoKHR es)

instance Extends VideoEncodeInfoKHR VideoEncodeIntraRefreshInfoKHR
instance Extends VideoEncodeInfoKHR VideoEncodeAV1PictureInfoKHR
instance Extends VideoEncodeInfoKHR VideoEncodeH265PictureInfoKHR
instance Extends VideoEncodeInfoKHR VideoEncodeH264PictureInfoKHR
instance Extends VideoEncodeInfoKHR VideoEncodeQuantizationMapInfoKHR
instance Extends VideoEncodeInfoKHR VideoInlineQueryInfoKHR

instance Extensible VideoEncodeInfoKHR where
  extensibleTypeName = "VideoEncodeInfoKHR"
  setNext VideoEncodeInfoKHR{..} next' = VideoEncodeInfoKHR{next = next', ..}
  getNext VideoEncodeInfoKHR{..} = next
  extends :: forall e b proxy. Typeable e => proxy e -> (Extends VideoEncodeInfoKHR e => b) -> Maybe b
  extends _ f
    | Just Refl <- eqT @e @VideoEncodeIntraRefreshInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeAV1PictureInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH265PictureInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH264PictureInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeQuantizationMapInfoKHR = Just f
    | Just Refl <- eqT @e @VideoInlineQueryInfoKHR = Just f
    | otherwise = Nothing
  extensionType = \case
    STRUCTURE_TYPE_VIDEO_ENCODE_INTRA_REFRESH_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeIntraRefreshInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_AV1_PICTURE_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeAV1PictureInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H265_PICTURE_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH265PictureInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H264_PICTURE_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH264PictureInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeQuantizationMapInfoKHR))
    STRUCTURE_TYPE_VIDEO_INLINE_QUERY_INFO_KHR -> Just (SomeExtension (Proxy @VideoInlineQueryInfoKHR))
    _ -> Nothing

instance ( Extendss VideoEncodeInfoKHR es
         , PokeChain es ) => ToCStruct (VideoEncodeInfoKHR es) where
  withCStruct x f = allocaBytes 128 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_INFO_KHR)
    pNext'' <- fmap castPtr . ContT $ withChain (next)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext''
    lift $ poke ((p `plusPtr` 16 :: Ptr VideoEncodeFlagsKHR)) (flags)
    lift $ poke ((p `plusPtr` 24 :: Ptr Buffer)) (dstBuffer)
    lift $ poke ((p `plusPtr` 32 :: Ptr DeviceSize)) (dstBufferOffset)
    lift $ poke ((p `plusPtr` 40 :: Ptr DeviceSize)) (dstBufferRange)
    lift $ poke ((p `plusPtr` 48 :: Ptr VideoPictureResourceInfoKHR)) (srcPictureResource)
    pSetupReferenceSlot'' <- case (setupReferenceSlot) of
      Nothing -> pure nullPtr
      Just j -> ContT @_ @_ @(Ptr (VideoReferenceSlotInfoKHR '[])) $ \cont -> withSomeCStruct @VideoReferenceSlotInfoKHR (j) (cont . castPtr)
    lift $ poke ((p `plusPtr` 96 :: Ptr (Ptr (VideoReferenceSlotInfoKHR _)))) pSetupReferenceSlot''
    lift $ poke ((p `plusPtr` 104 :: Ptr Word32)) ((fromIntegral (Data.Vector.length $ (referenceSlots)) :: Word32))
    pPReferenceSlots' <- ContT $ allocaBytes @(VideoReferenceSlotInfoKHR _) ((Data.Vector.length (referenceSlots)) * 32)
    Data.Vector.imapM_ (\i e -> ContT $ pokeSomeCStruct (forgetExtensions (pPReferenceSlots' `plusPtr` (32 * (i)) :: Ptr (VideoReferenceSlotInfoKHR _))) (e) . ($ ())) (referenceSlots)
    lift $ poke ((p `plusPtr` 112 :: Ptr (Ptr (VideoReferenceSlotInfoKHR _)))) (pPReferenceSlots')
    lift $ poke ((p `plusPtr` 120 :: Ptr Word32)) (precedingExternallyEncodedBytes)
    lift $ f
  cStructSize = 128
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_INFO_KHR)
    pNext' <- fmap castPtr . ContT $ withZeroChain @es
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext'
    lift $ poke ((p `plusPtr` 24 :: Ptr Buffer)) (zero)
    lift $ poke ((p `plusPtr` 32 :: Ptr DeviceSize)) (zero)
    lift $ poke ((p `plusPtr` 40 :: Ptr DeviceSize)) (zero)
    lift $ poke ((p `plusPtr` 48 :: Ptr VideoPictureResourceInfoKHR)) (zero)
    lift $ poke ((p `plusPtr` 120 :: Ptr Word32)) (zero)
    lift $ f

instance ( Extendss VideoEncodeInfoKHR es
         , PeekChain es ) => FromCStruct (VideoEncodeInfoKHR es) where
  peekCStruct p = do
    pNext <- peek @(Ptr ()) ((p `plusPtr` 8 :: Ptr (Ptr ())))
    next <- peekChain (castPtr pNext)
    flags <- peek @VideoEncodeFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeFlagsKHR))
    dstBuffer <- peek @Buffer ((p `plusPtr` 24 :: Ptr Buffer))
    dstBufferOffset <- peek @DeviceSize ((p `plusPtr` 32 :: Ptr DeviceSize))
    dstBufferRange <- peek @DeviceSize ((p `plusPtr` 40 :: Ptr DeviceSize))
    srcPictureResource <- peekCStruct @VideoPictureResourceInfoKHR ((p `plusPtr` 48 :: Ptr VideoPictureResourceInfoKHR))
    pSetupReferenceSlot <- peek @(Ptr (VideoReferenceSlotInfoKHR _)) ((p `plusPtr` 96 :: Ptr (Ptr (VideoReferenceSlotInfoKHR _))))
    pSetupReferenceSlot' <- maybePeek (\j -> peekSomeCStruct (forgetExtensions (j))) pSetupReferenceSlot
    referenceSlotCount <- peek @Word32 ((p `plusPtr` 104 :: Ptr Word32))
    pReferenceSlots <- peek @(Ptr (VideoReferenceSlotInfoKHR _)) ((p `plusPtr` 112 :: Ptr (Ptr (VideoReferenceSlotInfoKHR _))))
    pReferenceSlots' <- generateM (fromIntegral referenceSlotCount) (\i -> peekSomeCStruct (forgetExtensions ((pReferenceSlots `advancePtrBytes` (32 * (i)) :: Ptr (VideoReferenceSlotInfoKHR _)))))
    precedingExternallyEncodedBytes <- peek @Word32 ((p `plusPtr` 120 :: Ptr Word32))
    pure $ VideoEncodeInfoKHR
             next
             flags
             dstBuffer
             dstBufferOffset
             dstBufferRange
             srcPictureResource
             pSetupReferenceSlot'
             pReferenceSlots'
             precedingExternallyEncodedBytes

instance es ~ '[] => Zero (VideoEncodeInfoKHR es) where
  zero = VideoEncodeInfoKHR
           ()
           zero
           zero
           zero
           zero
           zero
           Nothing
           mempty
           zero


-- | VkQueryPoolVideoEncodeFeedbackCreateInfoKHR - Structure specifying
-- enabled video encode feedback values
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Core10.Query.QueryPoolCreateInfo'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeFeedbackFlagsKHR'
data QueryPoolVideoEncodeFeedbackCreateInfoKHR = QueryPoolVideoEncodeFeedbackCreateInfoKHR
  { -- | @encodeFeedbackFlags@ is a bitmask of 'VideoEncodeFeedbackFlagBitsKHR'
    -- values specifying the set of enabled video encode feedback values
    -- captured by queries of the new pool.
    --
    -- #VUID-VkQueryPoolVideoEncodeFeedbackCreateInfoKHR-encodeFeedbackFlags-parameter#
    -- @encodeFeedbackFlags@ /must/ be a valid combination of
    -- 'VideoEncodeFeedbackFlagBitsKHR' values
    encodeFeedbackFlags :: VideoEncodeFeedbackFlagsKHR }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (QueryPoolVideoEncodeFeedbackCreateInfoKHR)
#endif
deriving instance Show QueryPoolVideoEncodeFeedbackCreateInfoKHR

instance Extends QueryPoolCreateInfo QueryPoolVideoEncodeFeedbackCreateInfoKHR

instance ToCStruct QueryPoolVideoEncodeFeedbackCreateInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p QueryPoolVideoEncodeFeedbackCreateInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_QUERY_POOL_VIDEO_ENCODE_FEEDBACK_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeFeedbackFlagsKHR)) (encodeFeedbackFlags)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_QUERY_POOL_VIDEO_ENCODE_FEEDBACK_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeFeedbackFlagsKHR)) (zero)
    f

instance FromCStruct QueryPoolVideoEncodeFeedbackCreateInfoKHR where
  peekCStruct p = do
    encodeFeedbackFlags <- peek @VideoEncodeFeedbackFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeFeedbackFlagsKHR))
    pure $ QueryPoolVideoEncodeFeedbackCreateInfoKHR
             encodeFeedbackFlags

instance Storable QueryPoolVideoEncodeFeedbackCreateInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero QueryPoolVideoEncodeFeedbackCreateInfoKHR where
  zero = QueryPoolVideoEncodeFeedbackCreateInfoKHR
           zero


-- | VkVideoEncodeQualityLevelInfoKHR - Structure specifying used video
-- encode quality level
--
-- = Description
--
-- This structure /can/ be specified in the following places:
--
-- -   In the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR'
--     to specify the video encode quality level to use for a video session
--     parameters object created for a video encode session. If no instance
--     of this structure is included in the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR',
--     then the video session parameters object is created with a video
--     encode quality level of zero.
--
-- -   In the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR' to
--     change the video encode quality level state of the bound video
--     session.
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeQualityLevelInfoKHR-qualityLevel-08311#
--     @qualityLevel@ /must/ be less than
--     'VideoEncodeCapabilitiesKHR'::@maxQualityLevels@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeQualityLevelInfoKHR-sType-sType# @sType@ /must/
--     be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_QUALITY_LEVEL_INFO_KHR'
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structures>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeQualityLevelInfoKHR = VideoEncodeQualityLevelInfoKHR
  { -- | @qualityLevel@ is the used video encode quality level.
    qualityLevel :: Word32 }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeQualityLevelInfoKHR)
#endif
deriving instance Show VideoEncodeQualityLevelInfoKHR

instance ToCStruct VideoEncodeQualityLevelInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeQualityLevelInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_QUALITY_LEVEL_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (qualityLevel)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_QUALITY_LEVEL_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeQualityLevelInfoKHR where
  peekCStruct p = do
    qualityLevel <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    pure $ VideoEncodeQualityLevelInfoKHR
             qualityLevel

instance Storable VideoEncodeQualityLevelInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeQualityLevelInfoKHR where
  zero = VideoEncodeQualityLevelInfoKHR
           zero


-- | VkPhysicalDeviceVideoEncodeQualityLevelInfoKHR - Structure describing
-- the video encode profile and quality level to query properties for
--
-- == Valid Usage (Implicit)
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR',
-- 'getPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR'
data PhysicalDeviceVideoEncodeQualityLevelInfoKHR = PhysicalDeviceVideoEncodeQualityLevelInfoKHR
  { -- | @pVideoProfile@ is a pointer to a
    -- 'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR' structure
    -- specifying the video profile to query the video encode quality level
    -- properties for.
    --
    -- #VUID-VkPhysicalDeviceVideoEncodeQualityLevelInfoKHR-pVideoProfile-08259#
    -- @pVideoProfile@ /must/ be a
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profile-support supported video profile>
    --
    -- #VUID-VkPhysicalDeviceVideoEncodeQualityLevelInfoKHR-pVideoProfile-parameter#
    -- @pVideoProfile@ /must/ be a valid pointer to a valid
    -- 'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR' structure
    videoProfile :: SomeStruct VideoProfileInfoKHR
  , -- | @qualityLevel@ is the video encode quality level to query properties
    -- for.
    --
    -- #VUID-VkPhysicalDeviceVideoEncodeQualityLevelInfoKHR-qualityLevel-08261#
    -- @qualityLevel@ /must/ be less than
    -- 'VideoEncodeCapabilitiesKHR'::@maxQualityLevels@, as returned by
    -- 'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
    -- for the video profile specified in @pVideoProfile@
    qualityLevel :: Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceVideoEncodeQualityLevelInfoKHR)
#endif
deriving instance Show PhysicalDeviceVideoEncodeQualityLevelInfoKHR

instance ToCStruct PhysicalDeviceVideoEncodeQualityLevelInfoKHR where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceVideoEncodeQualityLevelInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_QUALITY_LEVEL_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pVideoProfile'' <- ContT @_ @_ @(Ptr (VideoProfileInfoKHR '[])) $ \cont -> withSomeCStruct @VideoProfileInfoKHR (videoProfile) (cont . castPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr (VideoProfileInfoKHR _)))) pVideoProfile''
    lift $ poke ((p `plusPtr` 24 :: Ptr Word32)) (qualityLevel)
    lift $ f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_QUALITY_LEVEL_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pVideoProfile'' <- ContT @_ @_ @(Ptr (VideoProfileInfoKHR '[])) $ \cont -> withSomeCStruct @VideoProfileInfoKHR ((SomeStruct zero)) (cont . castPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr (VideoProfileInfoKHR _)))) pVideoProfile''
    lift $ poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    lift $ f

instance FromCStruct PhysicalDeviceVideoEncodeQualityLevelInfoKHR where
  peekCStruct p = do
    pVideoProfile <- peekSomeCStruct . forgetExtensions =<< peek ((p `plusPtr` 16 :: Ptr (Ptr (VideoProfileInfoKHR _))))
    qualityLevel <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    pure $ PhysicalDeviceVideoEncodeQualityLevelInfoKHR
             pVideoProfile qualityLevel

instance Zero PhysicalDeviceVideoEncodeQualityLevelInfoKHR where
  zero = PhysicalDeviceVideoEncodeQualityLevelInfoKHR
           (SomeStruct zero)
           zero


-- | VkVideoEncodeQualityLevelPropertiesKHR - Structure describing the video
-- encode quality level properties
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeQualityLevelPropertiesKHR-sType-sType# @sType@
--     /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_QUALITY_LEVEL_PROPERTIES_KHR'
--
-- -   #VUID-VkVideoEncodeQualityLevelPropertiesKHR-pNext-pNext# Each
--     @pNext@ member of any structure (including this one) in the @pNext@
--     chain /must/ be either @NULL@ or a pointer to a valid instance of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1QualityLevelPropertiesKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264QualityLevelPropertiesKHR',
--     or
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265QualityLevelPropertiesKHR'
--
-- -   #VUID-VkVideoEncodeQualityLevelPropertiesKHR-sType-unique# The
--     @sType@ value of each structure in the @pNext@ chain /must/ be
--     unique
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeRateControlModeFlagBitsKHR',
-- 'getPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR'
data VideoEncodeQualityLevelPropertiesKHR (es :: [Type]) = VideoEncodeQualityLevelPropertiesKHR
  { -- | @pNext@ is @NULL@ or a pointer to a structure extending this structure.
    next :: Chain es
  , -- | @preferredRateControlMode@ is a 'VideoEncodeRateControlModeFlagBitsKHR'
    -- value indicating the preferred
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
    -- to use with the video encode quality level.
    preferredRateControlMode :: VideoEncodeRateControlModeFlagBitsKHR
  , -- | @preferredRateControlLayerCount@ indicates the preferred number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-layers rate control layers>
    -- to use with the video encode quality level.
    preferredRateControlLayerCount :: Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeQualityLevelPropertiesKHR (es :: [Type]))
#endif
deriving instance Show (Chain es) => Show (VideoEncodeQualityLevelPropertiesKHR es)

instance Extends VideoEncodeQualityLevelPropertiesKHR VideoEncodeAV1QualityLevelPropertiesKHR
instance Extends VideoEncodeQualityLevelPropertiesKHR VideoEncodeH265QualityLevelPropertiesKHR
instance Extends VideoEncodeQualityLevelPropertiesKHR VideoEncodeH264QualityLevelPropertiesKHR

instance Extensible VideoEncodeQualityLevelPropertiesKHR where
  extensibleTypeName = "VideoEncodeQualityLevelPropertiesKHR"
  setNext VideoEncodeQualityLevelPropertiesKHR{..} next' = VideoEncodeQualityLevelPropertiesKHR{next = next', ..}
  getNext VideoEncodeQualityLevelPropertiesKHR{..} = next
  extends :: forall e b proxy. Typeable e => proxy e -> (Extends VideoEncodeQualityLevelPropertiesKHR e => b) -> Maybe b
  extends _ f
    | Just Refl <- eqT @e @VideoEncodeAV1QualityLevelPropertiesKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH265QualityLevelPropertiesKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH264QualityLevelPropertiesKHR = Just f
    | otherwise = Nothing
  extensionType = \case
    STRUCTURE_TYPE_VIDEO_ENCODE_AV1_QUALITY_LEVEL_PROPERTIES_KHR -> Just (SomeExtension (Proxy @VideoEncodeAV1QualityLevelPropertiesKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H265_QUALITY_LEVEL_PROPERTIES_KHR -> Just (SomeExtension (Proxy @VideoEncodeH265QualityLevelPropertiesKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H264_QUALITY_LEVEL_PROPERTIES_KHR -> Just (SomeExtension (Proxy @VideoEncodeH264QualityLevelPropertiesKHR))
    _ -> Nothing

instance ( Extendss VideoEncodeQualityLevelPropertiesKHR es
         , PokeChain es ) => ToCStruct (VideoEncodeQualityLevelPropertiesKHR es) where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeQualityLevelPropertiesKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_QUALITY_LEVEL_PROPERTIES_KHR)
    pNext'' <- fmap castPtr . ContT $ withChain (next)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext''
    lift $ poke ((p `plusPtr` 16 :: Ptr VideoEncodeRateControlModeFlagBitsKHR)) (preferredRateControlMode)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word32)) (preferredRateControlLayerCount)
    lift $ f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_QUALITY_LEVEL_PROPERTIES_KHR)
    pNext' <- fmap castPtr . ContT $ withZeroChain @es
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext'
    lift $ poke ((p `plusPtr` 16 :: Ptr VideoEncodeRateControlModeFlagBitsKHR)) (zero)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    lift $ f

instance ( Extendss VideoEncodeQualityLevelPropertiesKHR es
         , PeekChain es ) => FromCStruct (VideoEncodeQualityLevelPropertiesKHR es) where
  peekCStruct p = do
    pNext <- peek @(Ptr ()) ((p `plusPtr` 8 :: Ptr (Ptr ())))
    next <- peekChain (castPtr pNext)
    preferredRateControlMode <- peek @VideoEncodeRateControlModeFlagBitsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeRateControlModeFlagBitsKHR))
    preferredRateControlLayerCount <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    pure $ VideoEncodeQualityLevelPropertiesKHR
             next preferredRateControlMode preferredRateControlLayerCount

instance es ~ '[] => Zero (VideoEncodeQualityLevelPropertiesKHR es) where
  zero = VideoEncodeQualityLevelPropertiesKHR
           ()
           zero
           zero


-- | VkVideoEncodeRateControlInfoKHR - Structure to set encode stream rate
-- control parameters
--
-- = Description
--
-- If @layerCount@ is zero then the values of @virtualBufferSizeInMs@ and
-- @initialVirtualBufferSizeInMs@ are ignored.
--
-- This structure /can/ be specified in the following places:
--
-- -   In the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR' to
--     specify the current rate control state expected to be configured
--     when beginning a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-coding-scope video coding scope>.
--
-- -   In the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR' to
--     change the rate control configuration of the bound video session.
--
-- Including this structure in the @pNext@ chain of
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR' and
-- including
-- 'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_BIT_KHR'
-- in
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR'::@flags@
-- enables updating the rate control configuration of the bound video
-- session. This replaces the entire rate control configuration of the
-- bound video session and /may/ reset the state of all enabled rate
-- control layers to an initial state according to the codec-specific rate
-- control semantics defined in the corresponding sections listed below.
--
-- When @layerCount@ is greater than one, multiple
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-layers rate control layers>
-- are configured, and each rate control layer is applied to the
-- corresponding video coding layer identified by the index of the
-- corresponding element of @pLayer@.
--
-- -   If the video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
--     then this index specifies the H.264 temporal layer ID of the video
--     coding layer the rate control layer is applied to.
--
-- -   If the video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     then this index specifies the H.265 temporal ID of the video coding
--     layer the rate control layer is applied to.
--
-- -   If the video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR',
--     then this index specifies the AV1 temporal ID of the temporal layer
--     the rate control layer is applied to.
--
-- Additional structures providing codec-specific rate control parameters
-- /can/ be included in the @pNext@ chain of
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR'
-- depending on the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profiles video profile>
-- the bound video session was created. For further details see:
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-coding-control Video Coding Control>
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-rate-control H.264 Encode Rate Control>
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-rate-control H.265 Encode Rate Control>
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-rate-control AV1 Encode Rate Control>
--
-- The new rate control configuration takes effect when the corresponding
-- 'Vulkan.Extensions.VK_KHR_video_queue.cmdControlVideoCodingKHR' is
-- executed on the device, and only impacts video encode operations that
-- follow in execution order.
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeRateControlInfoKHR-rateControlMode-08248# If
--     @rateControlMode@ is 'VIDEO_ENCODE_RATE_CONTROL_MODE_DEFAULT_KHR' or
--     'VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR', then @layerCount@
--     /must/ be @0@
--
-- -   #VUID-VkVideoEncodeRateControlInfoKHR-rateControlMode-08275# If
--     @rateControlMode@ is 'VIDEO_ENCODE_RATE_CONTROL_MODE_CBR_BIT_KHR' or
--     'VIDEO_ENCODE_RATE_CONTROL_MODE_VBR_BIT_KHR', then @layerCount@
--     /must/ be greater than @0@
--
-- -   #VUID-VkVideoEncodeRateControlInfoKHR-rateControlMode-08244# If
--     @rateControlMode@ is not
--     'VIDEO_ENCODE_RATE_CONTROL_MODE_DEFAULT_KHR', then it /must/ specify
--     one of the bits included in
--     'VideoEncodeCapabilitiesKHR'::@rateControlModes@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile
--
-- -   #VUID-VkVideoEncodeRateControlInfoKHR-layerCount-08245# @layerCount@
--     member /must/ be less than or equal to
--     'VideoEncodeCapabilitiesKHR'::@maxRateControlLayers@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile
--
-- -   #VUID-VkVideoEncodeRateControlInfoKHR-pLayers-08276# For each
--     element of @pLayers@, its @averageBitrate@ member /must/ be between
--     @1@ and 'VideoEncodeCapabilitiesKHR'::@maxBitrate@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile
--
-- -   #VUID-VkVideoEncodeRateControlInfoKHR-pLayers-08277# For each
--     element of @pLayers@, its @maxBitrate@ member /must/ be between @1@
--     and 'VideoEncodeCapabilitiesKHR'::@maxBitrate@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile
--
-- -   #VUID-VkVideoEncodeRateControlInfoKHR-rateControlMode-08356# If
--     @rateControlMode@ is 'VIDEO_ENCODE_RATE_CONTROL_MODE_CBR_BIT_KHR',
--     then for each element of @pLayers@, its @averageBitrate@ member
--     /must/ equal its @maxBitrate@ member
--
-- -   #VUID-VkVideoEncodeRateControlInfoKHR-rateControlMode-08278# If
--     @rateControlMode@ is 'VIDEO_ENCODE_RATE_CONTROL_MODE_VBR_BIT_KHR',
--     then for each element of @pLayers@, its @averageBitrate@ member
--     /must/ be less than or equal to its @maxBitrate@ member
--
-- -   #VUID-VkVideoEncodeRateControlInfoKHR-layerCount-08357# If
--     @layerCount@ is not zero, then @virtualBufferSizeInMs@ /must/ be
--     greater than zero
--
-- -   #VUID-VkVideoEncodeRateControlInfoKHR-layerCount-08358# If
--     @layerCount@ is not zero, then @initialVirtualBufferSizeInMs@ /must/
--     be less than or equal to @virtualBufferSizeInMs@
--
-- -   #VUID-VkVideoEncodeRateControlInfoKHR-videoCodecOperation-07022# If
--     the @videoCodecOperation@ of the used video profile is
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR',
--     the @pNext@ chain this structure is included in also includes an
--     instance of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264RateControlInfoKHR'
--     structure, and @layerCount@ is greater than @1@, then @layerCount@
--     /must/ equal
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264RateControlInfoKHR'::@temporalLayerCount@
--
-- -   #VUID-VkVideoEncodeRateControlInfoKHR-videoCodecOperation-07025# If
--     the @videoCodecOperation@ of the used video profile is
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR',
--     the @pNext@ chain this structure is included in also includes an
--     instance of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265RateControlInfoKHR'
--     structure, and @layerCount@ is greater than @1@, then @layerCount@
--     /must/ equal
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265RateControlInfoKHR'::@subLayerCount@
--
-- -   #VUID-VkVideoEncodeRateControlInfoKHR-videoCodecOperation-10351# If
--     the @videoCodecOperation@ of the used video profile is
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR',
--     the @pNext@ chain this structure is included in also includes an
--     instance of the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1RateControlInfoKHR'
--     structure, and @layerCount@ is greater than @1@, then @layerCount@
--     /must/ equal
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1RateControlInfoKHR'::@temporalLayerCount@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeRateControlInfoKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_RATE_CONTROL_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeRateControlInfoKHR-flags-zerobitmask# @flags@
--     /must/ be @0@
--
-- -   #VUID-VkVideoEncodeRateControlInfoKHR-rateControlMode-parameter# If
--     @rateControlMode@ is not @0@, @rateControlMode@ /must/ be a valid
--     'VideoEncodeRateControlModeFlagBitsKHR' value
--
-- -   #VUID-VkVideoEncodeRateControlInfoKHR-pLayers-parameter# If
--     @layerCount@ is not @0@, @pLayers@ /must/ be a valid pointer to an
--     array of @layerCount@ valid 'VideoEncodeRateControlLayerInfoKHR'
--     structures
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeRateControlFlagsKHR', 'VideoEncodeRateControlLayerInfoKHR',
-- 'VideoEncodeRateControlModeFlagBitsKHR'
data VideoEncodeRateControlInfoKHR = VideoEncodeRateControlInfoKHR
  { -- | @flags@ is reserved for future use.
    flags :: VideoEncodeRateControlFlagsKHR
  , -- | @rateControlMode@ is a 'VideoEncodeRateControlModeFlagBitsKHR' value
    -- specifying the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>.
    rateControlMode :: VideoEncodeRateControlModeFlagBitsKHR
  , -- | @pLayers@ is a pointer to an array of @layerCount@
    -- 'VideoEncodeRateControlLayerInfoKHR' structures, each specifying the
    -- rate control configuration of the corresponding rate control layer.
    layers :: Vector (SomeStruct VideoEncodeRateControlLayerInfoKHR)
  , -- | @virtualBufferSizeInMs@ is the size in milliseconds of the virtual
    -- buffer used by the implementation’s rate control algorithm for the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-leaky-bucket-model leaky bucket model>,
    -- with respect to the average bitrate of the stream calculated by summing
    -- the values of the @averageBitrate@ members of the elements of the
    -- @pLayers@ array.
    virtualBufferSizeInMs :: Word32
  , -- | @initialVirtualBufferSizeInMs@ is the initial occupancy in milliseconds
    -- of the virtual buffer used by the implementation’s rate control
    -- algorithm for the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-leaky-bucket-model leaky bucket model>.
    initialVirtualBufferSizeInMs :: Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeRateControlInfoKHR)
#endif
deriving instance Show VideoEncodeRateControlInfoKHR

instance ToCStruct VideoEncodeRateControlInfoKHR where
  withCStruct x f = allocaBytes 48 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeRateControlInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_RATE_CONTROL_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr VideoEncodeRateControlFlagsKHR)) (flags)
    lift $ poke ((p `plusPtr` 20 :: Ptr VideoEncodeRateControlModeFlagBitsKHR)) (rateControlMode)
    lift $ poke ((p `plusPtr` 24 :: Ptr Word32)) ((fromIntegral (Data.Vector.length $ (layers)) :: Word32))
    pPLayers' <- ContT $ allocaBytes @(VideoEncodeRateControlLayerInfoKHR _) ((Data.Vector.length (layers)) * 40)
    Data.Vector.imapM_ (\i e -> ContT $ pokeSomeCStruct (forgetExtensions (pPLayers' `plusPtr` (40 * (i)) :: Ptr (VideoEncodeRateControlLayerInfoKHR _))) (e) . ($ ())) (layers)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr (VideoEncodeRateControlLayerInfoKHR _)))) (pPLayers')
    lift $ poke ((p `plusPtr` 40 :: Ptr Word32)) (virtualBufferSizeInMs)
    lift $ poke ((p `plusPtr` 44 :: Ptr Word32)) (initialVirtualBufferSizeInMs)
    lift $ f
  cStructSize = 48
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_RATE_CONTROL_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 40 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 44 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeRateControlInfoKHR where
  peekCStruct p = do
    flags <- peek @VideoEncodeRateControlFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeRateControlFlagsKHR))
    rateControlMode <- peek @VideoEncodeRateControlModeFlagBitsKHR ((p `plusPtr` 20 :: Ptr VideoEncodeRateControlModeFlagBitsKHR))
    layerCount <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    pLayers <- peek @(Ptr (VideoEncodeRateControlLayerInfoKHR _)) ((p `plusPtr` 32 :: Ptr (Ptr (VideoEncodeRateControlLayerInfoKHR _))))
    pLayers' <- generateM (fromIntegral layerCount) (\i -> peekSomeCStruct (forgetExtensions ((pLayers `advancePtrBytes` (40 * (i)) :: Ptr (VideoEncodeRateControlLayerInfoKHR _)))))
    virtualBufferSizeInMs <- peek @Word32 ((p `plusPtr` 40 :: Ptr Word32))
    initialVirtualBufferSizeInMs <- peek @Word32 ((p `plusPtr` 44 :: Ptr Word32))
    pure $ VideoEncodeRateControlInfoKHR
             flags
             rateControlMode
             pLayers'
             virtualBufferSizeInMs
             initialVirtualBufferSizeInMs

instance Zero VideoEncodeRateControlInfoKHR where
  zero = VideoEncodeRateControlInfoKHR
           zero
           zero
           mempty
           zero
           zero


-- | VkVideoEncodeRateControlLayerInfoKHR - Structure to set encode per-layer
-- rate control parameters
--
-- = Description
--
-- The ability of the implementation’s rate control algorithm to be able to
-- match the requested average and\/or peak bitrates /may/ be limited by
-- the set of other codec-independent and codec-specific rate control
-- parameters specified by the application, the input content, as well as
-- the application conforming to the rate control guidance provided to the
-- implementation, as described
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control earlier>.
--
-- Additional structures providing codec-specific rate control parameters
-- /can/ be included in the @pNext@ chain of
-- 'VideoEncodeRateControlLayerInfoKHR' depending on the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profiles video profile>
-- the bound video session was created with. For further details see:
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-coding-control Video Coding Control>
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-rate-control H.264 Encode Rate Control>
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-rate-control H.265 Encode Rate Control>
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-rate-control AV1 Encode Rate Control>
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeRateControlLayerInfoKHR-frameRateNumerator-08350#
--     @frameRateNumerator@ /must/ be greater than zero
--
-- -   #VUID-VkVideoEncodeRateControlLayerInfoKHR-frameRateDenominator-08351#
--     @frameRateDenominator@ /must/ be greater than zero
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeRateControlLayerInfoKHR-sType-sType# @sType@
--     /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_RATE_CONTROL_LAYER_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeRateControlLayerInfoKHR-pNext-pNext# Each @pNext@
--     member of any structure (including this one) in the @pNext@ chain
--     /must/ be either @NULL@ or a pointer to a valid instance of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1RateControlLayerInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264RateControlLayerInfoKHR',
--     or
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265RateControlLayerInfoKHR'
--
-- -   #VUID-VkVideoEncodeRateControlLayerInfoKHR-sType-unique# The @sType@
--     value of each structure in the @pNext@ chain /must/ be unique
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeRateControlInfoKHR'
data VideoEncodeRateControlLayerInfoKHR (es :: [Type]) = VideoEncodeRateControlLayerInfoKHR
  { -- | @pNext@ is a pointer to a structure extending this structure.
    next :: Chain es
  , -- | @averageBitrate@ is the average
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-bitrate bitrate>
    -- to be targeted by the implementation’s rate control algorithm.
    averageBitrate :: Word64
  , -- | @maxBitrate@ is the peak
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-bitrate bitrate>
    -- to be targeted by the implementation’s rate control algorithm.
    maxBitrate :: Word64
  , -- | @frameRateNumerator@ is the numerator of the frame rate assumed by the
    -- implementation’s rate control algorithm.
    frameRateNumerator :: Word32
  , -- | @frameRateDenominator@ is the denominator of the frame rate assumed by
    -- the implementation’s rate control algorithm.
    frameRateDenominator :: Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeRateControlLayerInfoKHR (es :: [Type]))
#endif
deriving instance Show (Chain es) => Show (VideoEncodeRateControlLayerInfoKHR es)

instance Extends VideoEncodeRateControlLayerInfoKHR VideoEncodeAV1RateControlLayerInfoKHR
instance Extends VideoEncodeRateControlLayerInfoKHR VideoEncodeH265RateControlLayerInfoKHR
instance Extends VideoEncodeRateControlLayerInfoKHR VideoEncodeH264RateControlLayerInfoKHR

instance Extensible VideoEncodeRateControlLayerInfoKHR where
  extensibleTypeName = "VideoEncodeRateControlLayerInfoKHR"
  setNext VideoEncodeRateControlLayerInfoKHR{..} next' = VideoEncodeRateControlLayerInfoKHR{next = next', ..}
  getNext VideoEncodeRateControlLayerInfoKHR{..} = next
  extends :: forall e b proxy. Typeable e => proxy e -> (Extends VideoEncodeRateControlLayerInfoKHR e => b) -> Maybe b
  extends _ f
    | Just Refl <- eqT @e @VideoEncodeAV1RateControlLayerInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH265RateControlLayerInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH264RateControlLayerInfoKHR = Just f
    | otherwise = Nothing
  extensionType = \case
    STRUCTURE_TYPE_VIDEO_ENCODE_AV1_RATE_CONTROL_LAYER_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeAV1RateControlLayerInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H265_RATE_CONTROL_LAYER_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH265RateControlLayerInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H264_RATE_CONTROL_LAYER_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH264RateControlLayerInfoKHR))
    _ -> Nothing

instance ( Extendss VideoEncodeRateControlLayerInfoKHR es
         , PokeChain es ) => ToCStruct (VideoEncodeRateControlLayerInfoKHR es) where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeRateControlLayerInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_RATE_CONTROL_LAYER_INFO_KHR)
    pNext'' <- fmap castPtr . ContT $ withChain (next)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext''
    lift $ poke ((p `plusPtr` 16 :: Ptr Word64)) (averageBitrate)
    lift $ poke ((p `plusPtr` 24 :: Ptr Word64)) (maxBitrate)
    lift $ poke ((p `plusPtr` 32 :: Ptr Word32)) (frameRateNumerator)
    lift $ poke ((p `plusPtr` 36 :: Ptr Word32)) (frameRateDenominator)
    lift $ f
  cStructSize = 40
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_RATE_CONTROL_LAYER_INFO_KHR)
    pNext' <- fmap castPtr . ContT $ withZeroChain @es
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext'
    lift $ poke ((p `plusPtr` 16 :: Ptr Word64)) (zero)
    lift $ poke ((p `plusPtr` 24 :: Ptr Word64)) (zero)
    lift $ poke ((p `plusPtr` 32 :: Ptr Word32)) (zero)
    lift $ poke ((p `plusPtr` 36 :: Ptr Word32)) (zero)
    lift $ f

instance ( Extendss VideoEncodeRateControlLayerInfoKHR es
         , PeekChain es ) => FromCStruct (VideoEncodeRateControlLayerInfoKHR es) where
  peekCStruct p = do
    pNext <- peek @(Ptr ()) ((p `plusPtr` 8 :: Ptr (Ptr ())))
    next <- peekChain (castPtr pNext)
    averageBitrate <- peek @Word64 ((p `plusPtr` 16 :: Ptr Word64))
    maxBitrate <- peek @Word64 ((p `plusPtr` 24 :: Ptr Word64))
    frameRateNumerator <- peek @Word32 ((p `plusPtr` 32 :: Ptr Word32))
    frameRateDenominator <- peek @Word32 ((p `plusPtr` 36 :: Ptr Word32))
    pure $ VideoEncodeRateControlLayerInfoKHR
             next
             averageBitrate
             maxBitrate
             frameRateNumerator
             frameRateDenominator

instance es ~ '[] => Zero (VideoEncodeRateControlLayerInfoKHR es) where
  zero = VideoEncodeRateControlLayerInfoKHR
           ()
           zero
           zero
           zero
           zero


-- | VkVideoEncodeCapabilitiesKHR - Structure describing general video encode
-- capabilities for a video profile
--
-- = Description
--
-- Implementations /must/ include support for at least
-- 'VIDEO_ENCODE_FEEDBACK_BITSTREAM_BUFFER_OFFSET_BIT_KHR' and
-- 'VIDEO_ENCODE_FEEDBACK_BITSTREAM_BYTES_WRITTEN_BIT_KHR' in
-- @supportedEncodeFeedbackFlags@.
--
-- @encodeInputPictureGranularity@ provides information about the way
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-input-picture encode input picture>
-- data is used as input to video encode operations. In particular, some
-- implementations /may/ not be able to limit the set of texels used to
-- encode the output video bitstream to the image subregion specified in
-- the 'Vulkan.Extensions.VK_KHR_video_queue.VideoPictureResourceInfoKHR'
-- structure corresponding to the encode input picture (i.e. to the
-- resolution of the image data to encode specified in its @codedExtent@
-- member).
--
-- For example, the application requests the coded extent to be 1920x1080,
-- but the implementation is only able to source the encode input picture
-- data at the granularity of the codec-specific coding block size which is
-- 16x16 pixels (or as otherwise indicated in
-- @encodeInputPictureGranularity@). In this example, the content is
-- horizontally aligned with the coding block size, but not vertically
-- aligned with it. Thus encoding of the last row of coding blocks will be
-- impacted by the contents of the input image at texel rows 1080 to 1087
-- (the latter being the next row which is vertically aligned with the
-- coding block size, assuming a zero-based texel row index).
--
-- If @codedExtent@ rounded up to the next integer multiple of
-- @encodeInputPictureGranularity@ is greater than the extent of the image
-- subresource specified for the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-input-picture encode input picture>,
-- then the texel values corresponding to texel coordinates outside of the
-- bounds of the image subresource /may/ be undefined. However,
-- implementations /should/ use well-defined default values for such texels
-- in order to maximize the encoding efficiency for the last coding block
-- row\/column, and\/or to ensure consistent encoding results across
-- repeated encoding of the same input content. Nonetheless, the values
-- used for such texels /must/ not have an effect on whether the video
-- encode operation produces a compliant bitstream, and /must/ not have any
-- other effects on the encoded picture data beyond what /may/ otherwise
-- result from using these texel values as input to any compression
-- algorithm, as defined in the used video compression standard.
--
-- While not required, it is generally a good practice for applications to
-- make sure that the image subresource used for the encode input picture
-- has an extent that is an integer multiple of the codec-specific coding
-- block size (or at least @encodeInputPictureGranularity@) and that this
-- padding area is filled with known values in order to improve encoding
-- efficiency, portability, and reproducibility.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'Vulkan.Core10.FundamentalTypes.Extent2D',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeCapabilityFlagsKHR', 'VideoEncodeFeedbackFlagsKHR',
-- 'VideoEncodeRateControlModeFlagsKHR'
data VideoEncodeCapabilitiesKHR = VideoEncodeCapabilitiesKHR
  { -- | @flags@ is a bitmask of 'VideoEncodeCapabilityFlagBitsKHR' describing
    -- supported encoding features.
    flags :: VideoEncodeCapabilityFlagsKHR
  , -- | @rateControlModes@ is a bitmask of
    -- 'VideoEncodeRateControlModeFlagBitsKHR' indicating supported
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control modes>.
    rateControlModes :: VideoEncodeRateControlModeFlagsKHR
  , -- | @maxRateControlLayers@ indicates the maximum number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-layers rate control layers>
    -- supported.
    maxRateControlLayers :: Word32
  , -- | @maxBitrate@ indicates the maximum supported bitrate.
    maxBitrate :: Word64
  , -- | @maxQualityLevels@ indicates the number of discrete
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quality-level video encode quality levels>
    -- supported. Implementations /must/ support at least one quality level.
    maxQualityLevels :: Word32
  , -- | @encodeInputPictureGranularity@ indicates the granularity at which
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-input-picture encode input picture>
    -- data is encoded and /may/ indicate a texel granularity up to the size of
    -- the largest supported codec-specific coding block. This capability does
    -- not impose any valid usage constraints on the application, however,
    -- depending on the contents of the encode input picture, it /may/ have
    -- effects on the encoded bitstream, as described in more detail below.
    encodeInputPictureGranularity :: Extent2D
  , -- | @supportedEncodeFeedbackFlags@ is a bitmask of
    -- 'VideoEncodeFeedbackFlagBitsKHR' values specifying the supported flags
    -- for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-video-encode-feedback video encode feedback queries>.
    supportedEncodeFeedbackFlags :: VideoEncodeFeedbackFlagsKHR
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeCapabilitiesKHR)
#endif
deriving instance Show VideoEncodeCapabilitiesKHR

instance ToCStruct VideoEncodeCapabilitiesKHR where
  withCStruct x f = allocaBytes 56 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeCapabilitiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeCapabilityFlagsKHR)) (flags)
    poke ((p `plusPtr` 20 :: Ptr VideoEncodeRateControlModeFlagsKHR)) (rateControlModes)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (maxRateControlLayers)
    poke ((p `plusPtr` 32 :: Ptr Word64)) (maxBitrate)
    poke ((p `plusPtr` 40 :: Ptr Word32)) (maxQualityLevels)
    poke ((p `plusPtr` 44 :: Ptr Extent2D)) (encodeInputPictureGranularity)
    poke ((p `plusPtr` 52 :: Ptr VideoEncodeFeedbackFlagsKHR)) (supportedEncodeFeedbackFlags)
    f
  cStructSize = 56
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeCapabilityFlagsKHR)) (zero)
    poke ((p `plusPtr` 20 :: Ptr VideoEncodeRateControlModeFlagsKHR)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Word64)) (zero)
    poke ((p `plusPtr` 40 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 44 :: Ptr Extent2D)) (zero)
    poke ((p `plusPtr` 52 :: Ptr VideoEncodeFeedbackFlagsKHR)) (zero)
    f

instance FromCStruct VideoEncodeCapabilitiesKHR where
  peekCStruct p = do
    flags <- peek @VideoEncodeCapabilityFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeCapabilityFlagsKHR))
    rateControlModes <- peek @VideoEncodeRateControlModeFlagsKHR ((p `plusPtr` 20 :: Ptr VideoEncodeRateControlModeFlagsKHR))
    maxRateControlLayers <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    maxBitrate <- peek @Word64 ((p `plusPtr` 32 :: Ptr Word64))
    maxQualityLevels <- peek @Word32 ((p `plusPtr` 40 :: Ptr Word32))
    encodeInputPictureGranularity <- peekCStruct @Extent2D ((p `plusPtr` 44 :: Ptr Extent2D))
    supportedEncodeFeedbackFlags <- peek @VideoEncodeFeedbackFlagsKHR ((p `plusPtr` 52 :: Ptr VideoEncodeFeedbackFlagsKHR))
    pure $ VideoEncodeCapabilitiesKHR
             flags
             rateControlModes
             maxRateControlLayers
             maxBitrate
             maxQualityLevels
             encodeInputPictureGranularity
             supportedEncodeFeedbackFlags

instance Storable VideoEncodeCapabilitiesKHR where
  sizeOf ~_ = 56
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeCapabilitiesKHR where
  zero = VideoEncodeCapabilitiesKHR
           zero
           zero
           zero
           zero
           zero
           zero
           zero


-- | VkVideoEncodeRateControlFlagsKHR - Reserved for future use
--
-- = Description
--
-- 'VideoEncodeRateControlFlagsKHR' is a bitmask type for setting a mask,
-- but currently reserved for future use.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'Vulkan.Core10.FundamentalTypes.Flags', 'VideoEncodeRateControlInfoKHR'
newtype VideoEncodeRateControlFlagsKHR = VideoEncodeRateControlFlagsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

conNameVideoEncodeRateControlFlagsKHR :: String
conNameVideoEncodeRateControlFlagsKHR = "VideoEncodeRateControlFlagsKHR"

enumPrefixVideoEncodeRateControlFlagsKHR :: String
enumPrefixVideoEncodeRateControlFlagsKHR = ""

showTableVideoEncodeRateControlFlagsKHR :: [(VideoEncodeRateControlFlagsKHR, String)]
showTableVideoEncodeRateControlFlagsKHR = []

instance Show VideoEncodeRateControlFlagsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeRateControlFlagsKHR
      showTableVideoEncodeRateControlFlagsKHR
      conNameVideoEncodeRateControlFlagsKHR
      (\(VideoEncodeRateControlFlagsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeRateControlFlagsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeRateControlFlagsKHR
      showTableVideoEncodeRateControlFlagsKHR
      conNameVideoEncodeRateControlFlagsKHR
      VideoEncodeRateControlFlagsKHR

type VideoEncodeFlagsKHR = VideoEncodeFlagBitsKHR

-- | VkVideoEncodeFlagBitsKHR - Video encode flags
--
-- = Description
--
-- -   'VIDEO_ENCODE_WITH_QUANTIZATION_DELTA_MAP_BIT_KHR' specifies the use
--     of a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quantization-delta-map quantization delta map>
--     in the issued
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-encode-operations video encode operations>.
--
-- -   'VIDEO_ENCODE_WITH_EMPHASIS_MAP_BIT_KHR' specifies the use of an
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-emphasis-map emphasis map>
--     in the issued
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-encode-operations video encode operations>.
--
-- -   'VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR' enables
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh intra refresh>
--     for the encoded picture.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_quantization_map VK_KHR_video_encode_quantization_map>,
-- 'VideoEncodeFlagsKHR'
newtype VideoEncodeFlagBitsKHR = VideoEncodeFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeFlagBitsKHR" "VK_VIDEO_ENCODE_WITH_EMPHASIS_MAP_BIT_KHR"
pattern VIDEO_ENCODE_WITH_EMPHASIS_MAP_BIT_KHR = VideoEncodeFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeFlagBitsKHR" "VK_VIDEO_ENCODE_WITH_QUANTIZATION_DELTA_MAP_BIT_KHR"
pattern VIDEO_ENCODE_WITH_QUANTIZATION_DELTA_MAP_BIT_KHR = VideoEncodeFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeFlagBitsKHR" "VK_VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR"
pattern VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR = VideoEncodeFlagBitsKHR 0x00000004

conNameVideoEncodeFlagBitsKHR :: String
conNameVideoEncodeFlagBitsKHR = "VideoEncodeFlagBitsKHR"

enumPrefixVideoEncodeFlagBitsKHR :: String
enumPrefixVideoEncodeFlagBitsKHR = "VIDEO_ENCODE_"

showTableVideoEncodeFlagBitsKHR :: [(VideoEncodeFlagBitsKHR, String)]
showTableVideoEncodeFlagBitsKHR =
  [
    ( VIDEO_ENCODE_WITH_EMPHASIS_MAP_BIT_KHR
    , "WITH_EMPHASIS_MAP_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_WITH_QUANTIZATION_DELTA_MAP_BIT_KHR
    , "WITH_QUANTIZATION_DELTA_MAP_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR
    , "INTRA_REFRESH_BIT_KHR"
    )
  ]

instance Show VideoEncodeFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeFlagBitsKHR
      showTableVideoEncodeFlagBitsKHR
      conNameVideoEncodeFlagBitsKHR
      (\(VideoEncodeFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeFlagBitsKHR
      showTableVideoEncodeFlagBitsKHR
      conNameVideoEncodeFlagBitsKHR
      VideoEncodeFlagBitsKHR

type VideoEncodeUsageFlagsKHR = VideoEncodeUsageFlagBitsKHR

-- | VkVideoEncodeUsageFlagBitsKHR - Video encode usage flags
--
-- = Description
--
-- -   'VIDEO_ENCODE_USAGE_TRANSCODING_BIT_KHR' specifies that video
--     encoding is intended to be used in conjunction with video decoding
--     to transcode a video bitstream with the same and\/or different
--     codecs.
--
-- -   'VIDEO_ENCODE_USAGE_STREAMING_BIT_KHR' specifies that video encoding
--     is intended to be used to produce a video bitstream that is expected
--     to be sent as a continuous flow over network.
--
-- -   'VIDEO_ENCODE_USAGE_RECORDING_BIT_KHR' specifies that video encoding
--     is intended to be used for real-time recording for offline
--     consumption.
--
-- -   'VIDEO_ENCODE_USAGE_CONFERENCING_BIT_KHR' specifies that video
--     encoding is intended to be used in a video conferencing scenario.
--
-- There are no restrictions on the combination of bits that /can/ be
-- specified by the application. However, applications /should/ use
-- reasonable combinations in order for the implementation to be able to
-- select the most appropriate mode of operation for the particular use
-- case.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'VideoEncodeUsageFlagsKHR'
newtype VideoEncodeUsageFlagBitsKHR = VideoEncodeUsageFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeUsageFlagBitsKHR" "VK_VIDEO_ENCODE_USAGE_DEFAULT_KHR"
pattern VIDEO_ENCODE_USAGE_DEFAULT_KHR = VideoEncodeUsageFlagBitsKHR 0x00000000

-- No documentation found for Nested "VkVideoEncodeUsageFlagBitsKHR" "VK_VIDEO_ENCODE_USAGE_TRANSCODING_BIT_KHR"
pattern VIDEO_ENCODE_USAGE_TRANSCODING_BIT_KHR = VideoEncodeUsageFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeUsageFlagBitsKHR" "VK_VIDEO_ENCODE_USAGE_STREAMING_BIT_KHR"
pattern VIDEO_ENCODE_USAGE_STREAMING_BIT_KHR = VideoEncodeUsageFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeUsageFlagBitsKHR" "VK_VIDEO_ENCODE_USAGE_RECORDING_BIT_KHR"
pattern VIDEO_ENCODE_USAGE_RECORDING_BIT_KHR = VideoEncodeUsageFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoEncodeUsageFlagBitsKHR" "VK_VIDEO_ENCODE_USAGE_CONFERENCING_BIT_KHR"
pattern VIDEO_ENCODE_USAGE_CONFERENCING_BIT_KHR = VideoEncodeUsageFlagBitsKHR 0x00000008

conNameVideoEncodeUsageFlagBitsKHR :: String
conNameVideoEncodeUsageFlagBitsKHR = "VideoEncodeUsageFlagBitsKHR"

enumPrefixVideoEncodeUsageFlagBitsKHR :: String
enumPrefixVideoEncodeUsageFlagBitsKHR = "VIDEO_ENCODE_USAGE_"

showTableVideoEncodeUsageFlagBitsKHR :: [(VideoEncodeUsageFlagBitsKHR, String)]
showTableVideoEncodeUsageFlagBitsKHR =
  [
    ( VIDEO_ENCODE_USAGE_DEFAULT_KHR
    , "DEFAULT_KHR"
    )
  ,
    ( VIDEO_ENCODE_USAGE_TRANSCODING_BIT_KHR
    , "TRANSCODING_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_USAGE_STREAMING_BIT_KHR
    , "STREAMING_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_USAGE_RECORDING_BIT_KHR
    , "RECORDING_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_USAGE_CONFERENCING_BIT_KHR
    , "CONFERENCING_BIT_KHR"
    )
  ]

instance Show VideoEncodeUsageFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeUsageFlagBitsKHR
      showTableVideoEncodeUsageFlagBitsKHR
      conNameVideoEncodeUsageFlagBitsKHR
      (\(VideoEncodeUsageFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeUsageFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeUsageFlagBitsKHR
      showTableVideoEncodeUsageFlagBitsKHR
      conNameVideoEncodeUsageFlagBitsKHR
      VideoEncodeUsageFlagBitsKHR

type VideoEncodeContentFlagsKHR = VideoEncodeContentFlagBitsKHR

-- | VkVideoEncodeContentFlagBitsKHR - Video encode content flags
--
-- = Description
--
-- -   'VIDEO_ENCODE_CONTENT_CAMERA_BIT_KHR' specifies that video encoding
--     is intended to be used to encode camera content.
--
-- -   'VIDEO_ENCODE_CONTENT_DESKTOP_BIT_KHR' specifies that video encoding
--     is intended to be used to encode desktop content.
--
-- -   'VIDEO_ENCODE_CONTENT_RENDERED_BIT_KHR' specified that video
--     encoding is intended to be used to encode rendered (e.g. game)
--     content.
--
-- There are no restrictions on the combination of bits that /can/ be
-- specified by the application. However, applications /should/ use
-- reasonable combinations in order for the implementation to be able to
-- select the most appropriate mode of operation for the particular content
-- type.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'VideoEncodeContentFlagsKHR'
newtype VideoEncodeContentFlagBitsKHR = VideoEncodeContentFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeContentFlagBitsKHR" "VK_VIDEO_ENCODE_CONTENT_DEFAULT_KHR"
pattern VIDEO_ENCODE_CONTENT_DEFAULT_KHR = VideoEncodeContentFlagBitsKHR 0x00000000

-- No documentation found for Nested "VkVideoEncodeContentFlagBitsKHR" "VK_VIDEO_ENCODE_CONTENT_CAMERA_BIT_KHR"
pattern VIDEO_ENCODE_CONTENT_CAMERA_BIT_KHR = VideoEncodeContentFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeContentFlagBitsKHR" "VK_VIDEO_ENCODE_CONTENT_DESKTOP_BIT_KHR"
pattern VIDEO_ENCODE_CONTENT_DESKTOP_BIT_KHR = VideoEncodeContentFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeContentFlagBitsKHR" "VK_VIDEO_ENCODE_CONTENT_RENDERED_BIT_KHR"
pattern VIDEO_ENCODE_CONTENT_RENDERED_BIT_KHR = VideoEncodeContentFlagBitsKHR 0x00000004

conNameVideoEncodeContentFlagBitsKHR :: String
conNameVideoEncodeContentFlagBitsKHR = "VideoEncodeContentFlagBitsKHR"

enumPrefixVideoEncodeContentFlagBitsKHR :: String
enumPrefixVideoEncodeContentFlagBitsKHR = "VIDEO_ENCODE_CONTENT_"

showTableVideoEncodeContentFlagBitsKHR :: [(VideoEncodeContentFlagBitsKHR, String)]
showTableVideoEncodeContentFlagBitsKHR =
  [
    ( VIDEO_ENCODE_CONTENT_DEFAULT_KHR
    , "DEFAULT_KHR"
    )
  ,
    ( VIDEO_ENCODE_CONTENT_CAMERA_BIT_KHR
    , "CAMERA_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_CONTENT_DESKTOP_BIT_KHR
    , "DESKTOP_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_CONTENT_RENDERED_BIT_KHR
    , "RENDERED_BIT_KHR"
    )
  ]

instance Show VideoEncodeContentFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeContentFlagBitsKHR
      showTableVideoEncodeContentFlagBitsKHR
      conNameVideoEncodeContentFlagBitsKHR
      (\(VideoEncodeContentFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeContentFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeContentFlagBitsKHR
      showTableVideoEncodeContentFlagBitsKHR
      conNameVideoEncodeContentFlagBitsKHR
      VideoEncodeContentFlagBitsKHR

-- | VkVideoEncodeTuningModeKHR - Video encode tuning mode
--
-- = Description
--
-- -   'VIDEO_ENCODE_TUNING_MODE_DEFAULT_KHR' specifies the default tuning
--     mode.
--
-- -   'VIDEO_ENCODE_TUNING_MODE_HIGH_QUALITY_KHR' specifies that video
--     encoding is tuned for high quality. When using this tuning mode, the
--     implementation /may/ compromise the latency of video encoding
--     operations to improve quality.
--
-- -   'VIDEO_ENCODE_TUNING_MODE_LOW_LATENCY_KHR' specifies that video
--     encoding is tuned for low latency. When using this tuning mode, the
--     implementation /may/ compromise quality to increase the performance
--     and lower the latency of video encode operations.
--
-- -   'VIDEO_ENCODE_TUNING_MODE_ULTRA_LOW_LATENCY_KHR' specifies that
--     video encoding is tuned for ultra-low latency. When using this
--     tuning mode, the implementation /may/ compromise quality to maximize
--     the performance and minimize the latency of video encoding
--     operations.
--
-- -   'VIDEO_ENCODE_TUNING_MODE_LOSSLESS_KHR' specifies that video
--     encoding is tuned for lossless encoding. When using this tuning
--     mode, video encode operations produce lossless output.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'VideoEncodeUsageInfoKHR'
newtype VideoEncodeTuningModeKHR = VideoEncodeTuningModeKHR Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "VkVideoEncodeTuningModeKHR" "VK_VIDEO_ENCODE_TUNING_MODE_DEFAULT_KHR"
pattern VIDEO_ENCODE_TUNING_MODE_DEFAULT_KHR = VideoEncodeTuningModeKHR 0

-- No documentation found for Nested "VkVideoEncodeTuningModeKHR" "VK_VIDEO_ENCODE_TUNING_MODE_HIGH_QUALITY_KHR"
pattern VIDEO_ENCODE_TUNING_MODE_HIGH_QUALITY_KHR = VideoEncodeTuningModeKHR 1

-- No documentation found for Nested "VkVideoEncodeTuningModeKHR" "VK_VIDEO_ENCODE_TUNING_MODE_LOW_LATENCY_KHR"
pattern VIDEO_ENCODE_TUNING_MODE_LOW_LATENCY_KHR = VideoEncodeTuningModeKHR 2

-- No documentation found for Nested "VkVideoEncodeTuningModeKHR" "VK_VIDEO_ENCODE_TUNING_MODE_ULTRA_LOW_LATENCY_KHR"
pattern VIDEO_ENCODE_TUNING_MODE_ULTRA_LOW_LATENCY_KHR = VideoEncodeTuningModeKHR 3

-- No documentation found for Nested "VkVideoEncodeTuningModeKHR" "VK_VIDEO_ENCODE_TUNING_MODE_LOSSLESS_KHR"
pattern VIDEO_ENCODE_TUNING_MODE_LOSSLESS_KHR = VideoEncodeTuningModeKHR 4

{-# COMPLETE
  VIDEO_ENCODE_TUNING_MODE_DEFAULT_KHR
  , VIDEO_ENCODE_TUNING_MODE_HIGH_QUALITY_KHR
  , VIDEO_ENCODE_TUNING_MODE_LOW_LATENCY_KHR
  , VIDEO_ENCODE_TUNING_MODE_ULTRA_LOW_LATENCY_KHR
  , VIDEO_ENCODE_TUNING_MODE_LOSSLESS_KHR ::
    VideoEncodeTuningModeKHR
  #-}

conNameVideoEncodeTuningModeKHR :: String
conNameVideoEncodeTuningModeKHR = "VideoEncodeTuningModeKHR"

enumPrefixVideoEncodeTuningModeKHR :: String
enumPrefixVideoEncodeTuningModeKHR = "VIDEO_ENCODE_TUNING_MODE_"

showTableVideoEncodeTuningModeKHR :: [(VideoEncodeTuningModeKHR, String)]
showTableVideoEncodeTuningModeKHR =
  [
    ( VIDEO_ENCODE_TUNING_MODE_DEFAULT_KHR
    , "DEFAULT_KHR"
    )
  ,
    ( VIDEO_ENCODE_TUNING_MODE_HIGH_QUALITY_KHR
    , "HIGH_QUALITY_KHR"
    )
  ,
    ( VIDEO_ENCODE_TUNING_MODE_LOW_LATENCY_KHR
    , "LOW_LATENCY_KHR"
    )
  ,
    ( VIDEO_ENCODE_TUNING_MODE_ULTRA_LOW_LATENCY_KHR
    , "ULTRA_LOW_LATENCY_KHR"
    )
  ,
    ( VIDEO_ENCODE_TUNING_MODE_LOSSLESS_KHR
    , "LOSSLESS_KHR"
    )
  ]

instance Show VideoEncodeTuningModeKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeTuningModeKHR
      showTableVideoEncodeTuningModeKHR
      conNameVideoEncodeTuningModeKHR
      (\(VideoEncodeTuningModeKHR x) -> x)
      (showsPrec 11)

instance Read VideoEncodeTuningModeKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeTuningModeKHR
      showTableVideoEncodeTuningModeKHR
      conNameVideoEncodeTuningModeKHR
      VideoEncodeTuningModeKHR

type VideoEncodeCapabilityFlagsKHR = VideoEncodeCapabilityFlagBitsKHR

-- | VkVideoEncodeCapabilityFlagBitsKHR - Video encode capability flags
--
-- = Description
--
-- -   'VIDEO_ENCODE_CAPABILITY_PRECEDING_EXTERNALLY_ENCODED_BYTES_BIT_KHR'
--     specifies that the implementation supports the use of
--     'VideoEncodeInfoKHR'::@precedingExternallyEncodedBytes@.
--
-- -   'VIDEO_ENCODE_CAPABILITY_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_DETECTION_BIT_KHR'
--     specifies that the implementation is able to detect and report when
--     the destination video bitstream buffer range provided by the
--     application is not sufficiently large to fit the encoded bitstream
--     data produced by a video encode operation by reporting the
--     'Vulkan.Extensions.VK_KHR_video_queue.QUERY_RESULT_STATUS_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_KHR'
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#query-result-status-codes query result status code>.
--
--     Some implementations /may/ not be able to reliably detect
--     insufficient bitstream buffer range conditions in all situations.
--     Such implementations will not report support for the
--     'VIDEO_ENCODE_CAPABILITY_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_DETECTION_BIT_KHR'
--     encode capability flag for the video profile, but /may/ still report
--     the
--     'Vulkan.Extensions.VK_KHR_video_queue.QUERY_RESULT_STATUS_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_KHR'
--     query result status code in certain cases. Applications /should/
--     always check for the specific query result status code
--     'Vulkan.Extensions.VK_KHR_video_queue.QUERY_RESULT_STATUS_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_KHR'
--     even when this encode capability flag is not supported by the
--     implementation for the video profile in question. However,
--     applications /must/ not assume that a different negative query
--     result status code indicating an unsuccessful completion of a video
--     encode operation is not the result of an insufficient bitstream
--     buffer condition unless this encode capability flag is supported.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'VideoEncodeCapabilityFlagsKHR'
newtype VideoEncodeCapabilityFlagBitsKHR = VideoEncodeCapabilityFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeCapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_CAPABILITY_PRECEDING_EXTERNALLY_ENCODED_BYTES_BIT_KHR"
pattern VIDEO_ENCODE_CAPABILITY_PRECEDING_EXTERNALLY_ENCODED_BYTES_BIT_KHR = VideoEncodeCapabilityFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeCapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_CAPABILITY_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_DETECTION_BIT_KHR"
pattern VIDEO_ENCODE_CAPABILITY_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_DETECTION_BIT_KHR = VideoEncodeCapabilityFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeCapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_CAPABILITY_EMPHASIS_MAP_BIT_KHR"
pattern VIDEO_ENCODE_CAPABILITY_EMPHASIS_MAP_BIT_KHR = VideoEncodeCapabilityFlagBitsKHR 0x00000008

-- No documentation found for Nested "VkVideoEncodeCapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_CAPABILITY_QUANTIZATION_DELTA_MAP_BIT_KHR"
pattern VIDEO_ENCODE_CAPABILITY_QUANTIZATION_DELTA_MAP_BIT_KHR = VideoEncodeCapabilityFlagBitsKHR 0x00000004

conNameVideoEncodeCapabilityFlagBitsKHR :: String
conNameVideoEncodeCapabilityFlagBitsKHR = "VideoEncodeCapabilityFlagBitsKHR"

enumPrefixVideoEncodeCapabilityFlagBitsKHR :: String
enumPrefixVideoEncodeCapabilityFlagBitsKHR = "VIDEO_ENCODE_CAPABILITY_"

showTableVideoEncodeCapabilityFlagBitsKHR :: [(VideoEncodeCapabilityFlagBitsKHR, String)]
showTableVideoEncodeCapabilityFlagBitsKHR =
  [
    ( VIDEO_ENCODE_CAPABILITY_PRECEDING_EXTERNALLY_ENCODED_BYTES_BIT_KHR
    , "PRECEDING_EXTERNALLY_ENCODED_BYTES_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_CAPABILITY_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_DETECTION_BIT_KHR
    , "INSUFFICIENT_BITSTREAM_BUFFER_RANGE_DETECTION_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_CAPABILITY_EMPHASIS_MAP_BIT_KHR
    , "EMPHASIS_MAP_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_CAPABILITY_QUANTIZATION_DELTA_MAP_BIT_KHR
    , "QUANTIZATION_DELTA_MAP_BIT_KHR"
    )
  ]

instance Show VideoEncodeCapabilityFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeCapabilityFlagBitsKHR
      showTableVideoEncodeCapabilityFlagBitsKHR
      conNameVideoEncodeCapabilityFlagBitsKHR
      (\(VideoEncodeCapabilityFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeCapabilityFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeCapabilityFlagBitsKHR
      showTableVideoEncodeCapabilityFlagBitsKHR
      conNameVideoEncodeCapabilityFlagBitsKHR
      VideoEncodeCapabilityFlagBitsKHR

type VideoEncodeFeedbackFlagsKHR = VideoEncodeFeedbackFlagBitsKHR

-- | VkVideoEncodeFeedbackFlagBitsKHR - Bits specifying queried video encode
-- feedback values
--
-- = Description
--
-- -   'VIDEO_ENCODE_FEEDBACK_BITSTREAM_BUFFER_OFFSET_BIT_KHR' specifies
--     that queries managed by the pool will capture the byte offset of the
--     bitstream data written by the video encode operation to the
--     bitstream buffer specified in 'VideoEncodeInfoKHR'::@dstBuffer@
--     relative to the offset specified in
--     'VideoEncodeInfoKHR'::@dstBufferOffset@. For the first video encode
--     operation issued by any
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-encode-commands video encode command>,
--     this value will always be zero, meaning that bitstream data is
--     always written to the buffer specified in
--     'VideoEncodeInfoKHR'::@dstBuffer@ starting from the offset specified
--     in 'VideoEncodeInfoKHR'::@dstBufferOffset@.
--
-- -   'VIDEO_ENCODE_FEEDBACK_BITSTREAM_BYTES_WRITTEN_BIT_KHR' specifies
--     that queries managed by the pool will capture the number of bytes
--     written by the video encode operation to the bitstream buffer
--     specified in 'VideoEncodeInfoKHR'::@dstBuffer@.
--
-- -   'VIDEO_ENCODE_FEEDBACK_BITSTREAM_HAS_OVERRIDES_BIT_KHR' specifies
--     that queries managed by the pool will capture a boolean value
--     indicating that the data written to the bitstream buffer specified
--     in 'VideoEncodeInfoKHR'::@dstBuffer@ contains
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-overrides overridden parameters>.
--
-- -   'VIDEO_ENCODE_FEEDBACK_AVERAGE_QUANTIZATION_BIT_KHR' specifies that
--     queries managed by the pool will capture the average quantization
--     used across the encoded coding blocks.
--
-- -   'VIDEO_ENCODE_FEEDBACK_MIN_QUANTIZATION_BIT_KHR' specifies that
--     queries managed by the pool will capture the minimum quantization
--     used across the encoded coding blocks.
--
-- -   'VIDEO_ENCODE_FEEDBACK_MAX_QUANTIZATION_BIT_KHR' specifies that
--     queries managed by the pool will capture the maximum quantization
--     used across the encoded coding blocks.
--
-- -   'VIDEO_ENCODE_FEEDBACK_INTRA_PIXELS_BIT_KHR' specifies that queries
--     managed by the pool will capture the number of pixels encoded as
--     intra blocks, including or excluding any skipped blocks, as
--     described below.
--
-- -   'VIDEO_ENCODE_FEEDBACK_INTER_PIXELS_BIT_KHR' specifies that queries
--     managed by the pool will capture the number of pixels encoded as
--     inter blocks, including or excluding any skipped blocks, as
--     described below.
--
-- -   'VIDEO_ENCODE_FEEDBACK_SKIPPED_PIXELS_BIT_KHR' specifies that
--     queries managed by the pool will capture the number of pixels
--     encoded as skipped blocks.
--
-- -   'VIDEO_ENCODE_FEEDBACK_PICTURE_PARTITION_COUNT_BIT_KHR' specifies
--     that queries managed by the pool will capture the number of encoded
--     picture partitions.
--
-- The average, minimum, and maximum quantization values captured when
-- 'VIDEO_ENCODE_FEEDBACK_AVERAGE_QUANTIZATION_BIT_KHR',
-- 'VIDEO_ENCODE_FEEDBACK_MIN_QUANTIZATION_BIT_KHR', and\/or
-- 'VIDEO_ENCODE_FEEDBACK_MAX_QUANTIZATION_BIT_KHR' are specified,
-- respectively, depend on the used video profile:
--
-- -   In case of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-profile H.264 encode profiles>,
--     this value is a signed integer indicating the average, minimum, or
--     maximum QP used across the encoded coding blocks, respectively.
--
-- -   In case of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-profile H.265 encode profiles>
--     this value is a signed integer indicating the average, minimum, or
--     maximum QP used across the encoded coding blocks, respectively.
--
-- -   In case of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-profile AV1 encode profiles>
--     this value is an unsigned integer indicating the average, minimum,
--     or maximum quantizer index used across the encoded coding blocks,
--     respectively.
--
-- The rounding mode used to calculate the average value captured when
-- 'VIDEO_ENCODE_FEEDBACK_AVERAGE_QUANTIZATION_BIT_KHR' is specified is
-- undefined.
--
-- The number of pixels captured when
-- 'VIDEO_ENCODE_FEEDBACK_INTRA_PIXELS_BIT_KHR',
-- 'VIDEO_ENCODE_FEEDBACK_INTER_PIXELS_BIT_KHR', and\/or
-- 'VIDEO_ENCODE_FEEDBACK_SKIPPED_PIXELS_BIT_KHR' are specified include
-- padding pixels beyond the requested coded extent that are part of the
-- complete coding blocks encoded for the picture.
--
-- If 'VIDEO_ENCODE_FEEDBACK_SKIPPED_PIXELS_BIT_KHR' is not supported for a
-- video encode profile, then the results captured for
-- 'VIDEO_ENCODE_FEEDBACK_INTRA_PIXELS_BIT_KHR' and
-- 'VIDEO_ENCODE_FEEDBACK_INTER_PIXELS_BIT_KHR' will always include pixels
-- in any intra or inter blocks, respectively, that are encoded as skipped
-- blocks. Otherwise, the behavior depends on the used video profile:
--
-- -   In case of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-profile H.264 encode profiles>,
--     skipped blocks are always inter blocks and the results captured for
--     'VIDEO_ENCODE_FEEDBACK_INTER_PIXELS_BIT_KHR' will always include
--     pixels encoded as skipped blocks.
--
--     Implementations that would otherwise not count skipped pixels as
--     inter pixels can simply sum the captured non-skipped inter pixel
--     count and skipped pixel counts in the reported value for
--     'VIDEO_ENCODE_FEEDBACK_INTER_PIXELS_BIT_KHR'.
--
-- -   In case of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-profile H.265 encode profiles>,
--     skipped blocks are always inter blocks and the results captured for
--     'VIDEO_ENCODE_FEEDBACK_INTER_PIXELS_BIT_KHR' will always include
--     pixels encoded as skipped blocks.
--
--     Implementations that would otherwise not count skipped pixels as
--     inter pixels can simply sum the captured non-skipped inter pixel
--     count and skipped pixel counts in the reported value for
--     'VIDEO_ENCODE_FEEDBACK_INTER_PIXELS_BIT_KHR'.
--
-- -   In case of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-profile AV1 encode profiles>,
--     both inter and intra blocks /can/ be skipped blocks. Implementations
--     /should/ include any pixels encoded as skipped intra or inter blocks
--     in the results captured for
--     'VIDEO_ENCODE_FEEDBACK_INTRA_PIXELS_BIT_KHR' and
--     'VIDEO_ENCODE_FEEDBACK_INTER_PIXELS_BIT_KHR', respectively, if
--     possible. However, some implementations /may/ not be able to do so
--     if they do not differentiate between skipped intra and inter blocks.
--     Therefore, in case of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-profile AV1 encode profiles>
--     that do support 'VIDEO_ENCODE_FEEDBACK_SKIPPED_PIXELS_BIT_KHR'
--     implementations /must/ either include skipped pixels part of intra
--     and inter blocks in both or neither of the results captured by
--     'VIDEO_ENCODE_FEEDBACK_INTRA_PIXELS_BIT_KHR' and
--     'VIDEO_ENCODE_FEEDBACK_INTER_PIXELS_BIT_KHR', respectively.
--
--     Applications can detect whether the reported intra and inter pixel
--     counts include the skipped pixels or not, by checking whether the
--     sum of the intra and pixel pixels adds up to the coded extent padded
--     to entire coding blocks.
--
-- When retrieving the results of video encode feedback queries, the values
-- corresponding to each enabled video encode feedback are written in the
-- order of the bits defined above, followed by an optional value
-- indicating availability or result status if
-- 'Vulkan.Core10.Enums.QueryResultFlagBits.QUERY_RESULT_WITH_AVAILABILITY_BIT'
-- or
-- 'Vulkan.Core10.Enums.QueryResultFlagBits.QUERY_RESULT_WITH_STATUS_BIT_KHR'
-- is specified, respectively. If
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-video-encode-per-partition-feedback per picture partition feedback>
-- is enabled, this is followed by the values corresponding to each enabled
-- per picture partition video encode feedback for each encoded picture
-- partition but at most for
-- 'Vulkan.Extensions.VK_KHR_video_encode_feedback2.QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR'::@maxPerPartitionFeedbackEntries@
-- number of picture partitions, in picture-partition-major order.
--
-- If the result status of a video encode feedback query is negative, then
-- the results of all enabled video encode feedback values will be
-- undefined.
--
-- Applications should always specify
-- 'Vulkan.Core10.Enums.QueryResultFlagBits.QUERY_RESULT_WITH_STATUS_BIT_KHR'
-- when retrieving the results of video encode feedback queries and ignore
-- such undefined video encode feedback values for any
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-unsuccessful unsuccessfully>
-- completed video encode operations.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'VideoEncodeFeedbackFlagsKHR'
newtype VideoEncodeFeedbackFlagBitsKHR = VideoEncodeFeedbackFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeFeedbackFlagBitsKHR" "VK_VIDEO_ENCODE_FEEDBACK_BITSTREAM_BUFFER_OFFSET_BIT_KHR"
pattern VIDEO_ENCODE_FEEDBACK_BITSTREAM_BUFFER_OFFSET_BIT_KHR = VideoEncodeFeedbackFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeFeedbackFlagBitsKHR" "VK_VIDEO_ENCODE_FEEDBACK_BITSTREAM_BYTES_WRITTEN_BIT_KHR"
pattern VIDEO_ENCODE_FEEDBACK_BITSTREAM_BYTES_WRITTEN_BIT_KHR = VideoEncodeFeedbackFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeFeedbackFlagBitsKHR" "VK_VIDEO_ENCODE_FEEDBACK_BITSTREAM_HAS_OVERRIDES_BIT_KHR"
pattern VIDEO_ENCODE_FEEDBACK_BITSTREAM_HAS_OVERRIDES_BIT_KHR = VideoEncodeFeedbackFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoEncodeFeedbackFlagBitsKHR" "VK_VIDEO_ENCODE_FEEDBACK_PICTURE_PARTITION_COUNT_BIT_KHR"
pattern VIDEO_ENCODE_FEEDBACK_PICTURE_PARTITION_COUNT_BIT_KHR = VideoEncodeFeedbackFlagBitsKHR 0x00000200

-- No documentation found for Nested "VkVideoEncodeFeedbackFlagBitsKHR" "VK_VIDEO_ENCODE_FEEDBACK_SKIPPED_PIXELS_BIT_KHR"
pattern VIDEO_ENCODE_FEEDBACK_SKIPPED_PIXELS_BIT_KHR = VideoEncodeFeedbackFlagBitsKHR 0x00000100

-- No documentation found for Nested "VkVideoEncodeFeedbackFlagBitsKHR" "VK_VIDEO_ENCODE_FEEDBACK_INTER_PIXELS_BIT_KHR"
pattern VIDEO_ENCODE_FEEDBACK_INTER_PIXELS_BIT_KHR = VideoEncodeFeedbackFlagBitsKHR 0x00000080

-- No documentation found for Nested "VkVideoEncodeFeedbackFlagBitsKHR" "VK_VIDEO_ENCODE_FEEDBACK_INTRA_PIXELS_BIT_KHR"
pattern VIDEO_ENCODE_FEEDBACK_INTRA_PIXELS_BIT_KHR = VideoEncodeFeedbackFlagBitsKHR 0x00000040

-- No documentation found for Nested "VkVideoEncodeFeedbackFlagBitsKHR" "VK_VIDEO_ENCODE_FEEDBACK_MAX_QUANTIZATION_BIT_KHR"
pattern VIDEO_ENCODE_FEEDBACK_MAX_QUANTIZATION_BIT_KHR = VideoEncodeFeedbackFlagBitsKHR 0x00000020

-- No documentation found for Nested "VkVideoEncodeFeedbackFlagBitsKHR" "VK_VIDEO_ENCODE_FEEDBACK_MIN_QUANTIZATION_BIT_KHR"
pattern VIDEO_ENCODE_FEEDBACK_MIN_QUANTIZATION_BIT_KHR = VideoEncodeFeedbackFlagBitsKHR 0x00000010

-- No documentation found for Nested "VkVideoEncodeFeedbackFlagBitsKHR" "VK_VIDEO_ENCODE_FEEDBACK_AVERAGE_QUANTIZATION_BIT_KHR"
pattern VIDEO_ENCODE_FEEDBACK_AVERAGE_QUANTIZATION_BIT_KHR = VideoEncodeFeedbackFlagBitsKHR 0x00000008

conNameVideoEncodeFeedbackFlagBitsKHR :: String
conNameVideoEncodeFeedbackFlagBitsKHR = "VideoEncodeFeedbackFlagBitsKHR"

enumPrefixVideoEncodeFeedbackFlagBitsKHR :: String
enumPrefixVideoEncodeFeedbackFlagBitsKHR = "VIDEO_ENCODE_FEEDBACK_"

showTableVideoEncodeFeedbackFlagBitsKHR :: [(VideoEncodeFeedbackFlagBitsKHR, String)]
showTableVideoEncodeFeedbackFlagBitsKHR =
  [
    ( VIDEO_ENCODE_FEEDBACK_BITSTREAM_BUFFER_OFFSET_BIT_KHR
    , "BITSTREAM_BUFFER_OFFSET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_FEEDBACK_BITSTREAM_BYTES_WRITTEN_BIT_KHR
    , "BITSTREAM_BYTES_WRITTEN_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_FEEDBACK_BITSTREAM_HAS_OVERRIDES_BIT_KHR
    , "BITSTREAM_HAS_OVERRIDES_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_FEEDBACK_PICTURE_PARTITION_COUNT_BIT_KHR
    , "PICTURE_PARTITION_COUNT_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_FEEDBACK_SKIPPED_PIXELS_BIT_KHR
    , "SKIPPED_PIXELS_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_FEEDBACK_INTER_PIXELS_BIT_KHR
    , "INTER_PIXELS_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_FEEDBACK_INTRA_PIXELS_BIT_KHR
    , "INTRA_PIXELS_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_FEEDBACK_MAX_QUANTIZATION_BIT_KHR
    , "MAX_QUANTIZATION_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_FEEDBACK_MIN_QUANTIZATION_BIT_KHR
    , "MIN_QUANTIZATION_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_FEEDBACK_AVERAGE_QUANTIZATION_BIT_KHR
    , "AVERAGE_QUANTIZATION_BIT_KHR"
    )
  ]

instance Show VideoEncodeFeedbackFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeFeedbackFlagBitsKHR
      showTableVideoEncodeFeedbackFlagBitsKHR
      conNameVideoEncodeFeedbackFlagBitsKHR
      (\(VideoEncodeFeedbackFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeFeedbackFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeFeedbackFlagBitsKHR
      showTableVideoEncodeFeedbackFlagBitsKHR
      conNameVideoEncodeFeedbackFlagBitsKHR
      VideoEncodeFeedbackFlagBitsKHR

type VideoEncodeRateControlModeFlagsKHR = VideoEncodeRateControlModeFlagBitsKHR

-- | VkVideoEncodeRateControlModeFlagBitsKHR - Video encode rate control
-- modes
--
-- = Description
--
-- -   'VIDEO_ENCODE_RATE_CONTROL_MODE_DEFAULT_KHR' specifies the use of
--     implementation-specific rate control.
--
-- -   'VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR' specifies that
--     rate control is disabled and the application will specify
--     per-operation rate control parameters controlling the encoding
--     quality. In this mode implementations will encode pictures
--     independently of the output bitrate of prior video encode
--     operations.
--
--     -   When using an
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-profile H.264 encode profile>,
--         implementations will use the QP value specified in
--         'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264NaluSliceInfoKHR'::@constantQp@
--         to control the quality of the encoded picture.
--
--     -   When using an
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-profile H.265 encode profile>,
--         implementations will use the QP value specified in
--         'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265NaluSliceSegmentInfoKHR'::@constantQp@
--         to control the quality of the encoded picture.
--
--     -   When using an
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-profile AV1 encode profile>,
--         implementations will use the quantizer index value specified in
--         'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1PictureInfoKHR'::@constantQIndex@
--         to control the quality of the encoded picture.
--
-- -   'VIDEO_ENCODE_RATE_CONTROL_MODE_CBR_BIT_KHR' specifies the use of
--     constant bitrate (CBR) rate control mode. In this mode the
--     implementation will attempt to produce the encoded bitstream at a
--     constant bitrate while conforming to the constraints of other rate
--     control parameters.
--
-- -   'VIDEO_ENCODE_RATE_CONTROL_MODE_VBR_BIT_KHR' specifies the use of
--     variable bitrate (VBR) rate control mode. In this mode the
--     implementation will produce the encoded bitstream at a variable
--     bitrate according to the constraints of other rate control
--     parameters.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>,
-- 'VideoEncodeQualityLevelPropertiesKHR', 'VideoEncodeRateControlInfoKHR',
-- 'VideoEncodeRateControlModeFlagsKHR'
newtype VideoEncodeRateControlModeFlagBitsKHR = VideoEncodeRateControlModeFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeRateControlModeFlagBitsKHR" "VK_VIDEO_ENCODE_RATE_CONTROL_MODE_DEFAULT_KHR"
pattern VIDEO_ENCODE_RATE_CONTROL_MODE_DEFAULT_KHR = VideoEncodeRateControlModeFlagBitsKHR 0x00000000

-- No documentation found for Nested "VkVideoEncodeRateControlModeFlagBitsKHR" "VK_VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR"
pattern VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR = VideoEncodeRateControlModeFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeRateControlModeFlagBitsKHR" "VK_VIDEO_ENCODE_RATE_CONTROL_MODE_CBR_BIT_KHR"
pattern VIDEO_ENCODE_RATE_CONTROL_MODE_CBR_BIT_KHR = VideoEncodeRateControlModeFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeRateControlModeFlagBitsKHR" "VK_VIDEO_ENCODE_RATE_CONTROL_MODE_VBR_BIT_KHR"
pattern VIDEO_ENCODE_RATE_CONTROL_MODE_VBR_BIT_KHR = VideoEncodeRateControlModeFlagBitsKHR 0x00000004

conNameVideoEncodeRateControlModeFlagBitsKHR :: String
conNameVideoEncodeRateControlModeFlagBitsKHR = "VideoEncodeRateControlModeFlagBitsKHR"

enumPrefixVideoEncodeRateControlModeFlagBitsKHR :: String
enumPrefixVideoEncodeRateControlModeFlagBitsKHR = "VIDEO_ENCODE_RATE_CONTROL_MODE_"

showTableVideoEncodeRateControlModeFlagBitsKHR :: [(VideoEncodeRateControlModeFlagBitsKHR, String)]
showTableVideoEncodeRateControlModeFlagBitsKHR =
  [
    ( VIDEO_ENCODE_RATE_CONTROL_MODE_DEFAULT_KHR
    , "DEFAULT_KHR"
    )
  ,
    ( VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR
    , "DISABLED_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_RATE_CONTROL_MODE_CBR_BIT_KHR
    , "CBR_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_RATE_CONTROL_MODE_VBR_BIT_KHR
    , "VBR_BIT_KHR"
    )
  ]

instance Show VideoEncodeRateControlModeFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeRateControlModeFlagBitsKHR
      showTableVideoEncodeRateControlModeFlagBitsKHR
      conNameVideoEncodeRateControlModeFlagBitsKHR
      (\(VideoEncodeRateControlModeFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeRateControlModeFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeRateControlModeFlagBitsKHR
      showTableVideoEncodeRateControlModeFlagBitsKHR
      conNameVideoEncodeRateControlModeFlagBitsKHR
      VideoEncodeRateControlModeFlagBitsKHR

type KHR_VIDEO_ENCODE_QUEUE_SPEC_VERSION = 12

-- No documentation found for TopLevel "VK_KHR_VIDEO_ENCODE_QUEUE_SPEC_VERSION"
pattern KHR_VIDEO_ENCODE_QUEUE_SPEC_VERSION :: forall a . Integral a => a
pattern KHR_VIDEO_ENCODE_QUEUE_SPEC_VERSION = 12


type KHR_VIDEO_ENCODE_QUEUE_EXTENSION_NAME = "VK_KHR_video_encode_queue"

-- No documentation found for TopLevel "VK_KHR_VIDEO_ENCODE_QUEUE_EXTENSION_NAME"
pattern KHR_VIDEO_ENCODE_QUEUE_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern KHR_VIDEO_ENCODE_QUEUE_EXTENSION_NAME = "VK_KHR_video_encode_queue"

