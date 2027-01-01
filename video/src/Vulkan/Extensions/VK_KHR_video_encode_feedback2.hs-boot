{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_encode_feedback2 - device extension
--
-- = VK_KHR_video_encode_feedback2
--
-- [__Name String__]
--     @VK_KHR_video_encode_feedback2@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     599
--
-- [__Revision__]
--     1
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
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_encode_feedback2] @aabdelkh%0A*Here describe the issue or question you have about the VK_KHR_video_encode_feedback2 extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_encode_feedback2.adoc VK_KHR_video_encode_feedback2>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2026-02-04
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Sreerenj Balachandran, Amazon
--
--     -   Ahmed Abdelkhalek, AMD
--
--     -   Benjamin Cheng, AMD
--
--     -   Aidan Fabius, Core Avionics & Industrial Inc.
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
-- This extension builds upon the
-- 'Vulkan.Core10.Enums.QueryType.QUERY_TYPE_VIDEO_ENCODE_FEEDBACK_KHR'
-- queries introduced by the @VK_KHR_video_encode_queue@ extension and
-- extends the set of supported video encode feedback values with
-- additional statistics about the encoded picture, including per picture
-- partition feedback values.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceVideoEncodeFeedback2FeaturesKHR'
--
-- -   Extending 'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoEncodeFeedback2CapabilitiesKHR'
--
-- == New Enums
--
-- -   'VideoEncodePerPartitionFeedbackFlagBitsKHR'
--
-- == New Bitmasks
--
-- -   'VideoEncodePerPartitionFeedbackFlagsKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_ENCODE_FEEDBACK_2_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_ENCODE_FEEDBACK_2_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_FEEDBACK_2_FEATURES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_QUERY_POOL_VIDEO_ENCODE_PER_PARTITION_FEEDBACK_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_FEEDBACK_2_CAPABILITIES_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeFeedbackFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_AVERAGE_QUANTIZATION_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_INTER_PIXELS_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_INTRA_PIXELS_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_MAX_QUANTIZATION_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_MIN_QUANTIZATION_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_PICTURE_PARTITION_COUNT_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_SKIPPED_PIXELS_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2026-02-04 (Daniel Rakos)
--
--     -   Internal revisions
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_encode_feedback2 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_encode_feedback2  ( PhysicalDeviceVideoEncodeFeedback2FeaturesKHR
                                                        , QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR
                                                        , VideoEncodeFeedback2CapabilitiesKHR
                                                        ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data PhysicalDeviceVideoEncodeFeedback2FeaturesKHR

instance ToCStruct PhysicalDeviceVideoEncodeFeedback2FeaturesKHR
instance Show PhysicalDeviceVideoEncodeFeedback2FeaturesKHR

instance FromCStruct PhysicalDeviceVideoEncodeFeedback2FeaturesKHR


data QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR

instance ToCStruct QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR
instance Show QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR

instance FromCStruct QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR


data VideoEncodeFeedback2CapabilitiesKHR

instance ToCStruct VideoEncodeFeedback2CapabilitiesKHR
instance Show VideoEncodeFeedback2CapabilitiesKHR

instance FromCStruct VideoEncodeFeedback2CapabilitiesKHR

