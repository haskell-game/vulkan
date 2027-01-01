{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_encode_intra_refresh - device extension
--
-- = VK_KHR_video_encode_intra_refresh
--
-- [__Name String__]
--     @VK_KHR_video_encode_intra_refresh@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     553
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
-- [__API Interactions__]
--
--     -   Interacts with VK_KHR_video_encode_av1
--
--     -   Interacts with VK_KHR_video_encode_h264
--
--     -   Interacts with VK_KHR_video_encode_h265
--
-- [__Contact__]
--
--     -   Ahmed Abdelkhalek
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_encode_intra_refresh] @aabdelkh%0A*Here describe the issue or question you have about the VK_KHR_video_encode_intra_refresh extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_encode_intra_refresh.adoc VK_KHR_video_encode_intra_refresh>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2025-03-28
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
--     -   Srinath Kumarapuram, NVIDIA
--
--     -   Tony Zlatinski, NVIDIA
--
--     -   Ping Liu, Intel
--
--     -   Daniel Rakos, RasterGrid
--
--     -   Lynne Iribarren, Independent
--
-- == Description
--
-- This extension builds upon the @VK_KHR_video_encode_queue@ extension by
-- enabling the application to perform intra refresh in video encode
-- operations.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoEncodeIntraRefreshCapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR':
--
--     -   'VideoEncodeIntraRefreshInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR':
--
--     -   'VideoReferenceIntraRefreshInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR':
--
--     -   'VideoEncodeSessionIntraRefreshCreateInfoKHR'
--
-- == New Enums
--
-- -   'VideoEncodeIntraRefreshModeFlagBitsKHR'
--
-- == New Bitmasks
--
-- -   'VideoEncodeIntraRefreshModeFlagsKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_ENCODE_INTRA_REFRESH_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_ENCODE_INTRA_REFRESH_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_INTRA_REFRESH_FEATURES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_INTRA_REFRESH_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_INTRA_REFRESH_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_INTRA_REFRESH_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_REFERENCE_INTRA_REFRESH_INFO_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilityFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_av1.VIDEO_ENCODE_AV1_CAPABILITY_COMPOUND_PREDICTION_INTRA_REFRESH_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilityFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_h264.VIDEO_ENCODE_H264_CAPABILITY_B_PICTURE_INTRA_REFRESH_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilityFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_h265.VIDEO_ENCODE_H265_CAPABILITY_B_PICTURE_INTRA_REFRESH_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2025-03-28 (Daniel Rakos)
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
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_encode_intra_refresh Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_encode_intra_refresh  ( PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR
                                                            , VideoEncodeIntraRefreshInfoKHR
                                                            , VideoEncodeIntraRefreshCapabilitiesKHR
                                                            , VideoReferenceIntraRefreshInfoKHR
                                                            , VideoEncodeSessionIntraRefreshCreateInfoKHR
                                                            ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR

instance ToCStruct PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR
instance Show PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR

instance FromCStruct PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR


data VideoEncodeIntraRefreshInfoKHR

instance ToCStruct VideoEncodeIntraRefreshInfoKHR
instance Show VideoEncodeIntraRefreshInfoKHR

instance FromCStruct VideoEncodeIntraRefreshInfoKHR


data VideoEncodeIntraRefreshCapabilitiesKHR

instance ToCStruct VideoEncodeIntraRefreshCapabilitiesKHR
instance Show VideoEncodeIntraRefreshCapabilitiesKHR

instance FromCStruct VideoEncodeIntraRefreshCapabilitiesKHR


data VideoReferenceIntraRefreshInfoKHR

instance ToCStruct VideoReferenceIntraRefreshInfoKHR
instance Show VideoReferenceIntraRefreshInfoKHR

instance FromCStruct VideoReferenceIntraRefreshInfoKHR


data VideoEncodeSessionIntraRefreshCreateInfoKHR

instance ToCStruct VideoEncodeSessionIntraRefreshCreateInfoKHR
instance Show VideoEncodeSessionIntraRefreshCreateInfoKHR

instance FromCStruct VideoEncodeSessionIntraRefreshCreateInfoKHR

