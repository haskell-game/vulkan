{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_decode_vp9 - device extension
--
-- = VK_KHR_video_decode_vp9
--
-- [__Name String__]
--     @VK_KHR_video_decode_vp9@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     515
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_queue VK_KHR_video_decode_queue>
--
-- [__Contact__]
--
--     -   Ahmed Abdelkhalek
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_decode_vp9] @aabdelkh%0A*Here describe the issue or question you have about the VK_KHR_video_decode_vp9 extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_decode_vp9.adoc VK_KHR_video_decode_vp9>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2025-04-11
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
--     -   Lynne Iribarren, Independent
--
--     -   David Airlie, Red Hat, Inc.
--
--     -   Ping Liu, Intel
--
--     -   Srinath Kumarapuram, NVIDIA
--
--     -   Vassili Nikolaev, NVIDIA
--
--     -   Tony Zlatinski, NVIDIA
--
--     -   Konda Raju, NVIDIA
--
--     -   Daniel Almeida, Collabora
--
--     -   Nicolas Dufresne, Collabora
--
--     -   Daniel Rakos, RasterGrid
--
-- == Description
--
-- This extension builds upon the @VK_KHR_video_decode_queue@ extension by
-- adding support for decoding elementary video stream sequences compliant
-- with the VP9 video compression standard.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceVideoDecodeVP9FeaturesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoDecodeVP9CapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR':
--
--     -   'VideoDecodeVP9PictureInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR',
--     'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'VideoDecodeVP9ProfileInfoKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_DECODE_VP9_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_DECODE_VP9_SPEC_VERSION'
--
-- -   'Vulkan.Core10.APIConstants.MAX_VIDEO_VP9_REFERENCES_PER_FRAME_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_DECODE_VP9_FEATURES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_VP9_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_VP9_PICTURE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_VP9_PROFILE_INFO_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodecOperationFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_VP9_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2025-04-11 (Daniel Rakos)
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
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_decode_vp9 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_decode_vp9  ( VideoDecodeVP9PictureInfoKHR
                                                  , PhysicalDeviceVideoDecodeVP9FeaturesKHR
                                                  , VideoDecodeVP9ProfileInfoKHR
                                                  , VideoDecodeVP9CapabilitiesKHR
                                                  ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data VideoDecodeVP9PictureInfoKHR

instance ToCStruct VideoDecodeVP9PictureInfoKHR
instance Show VideoDecodeVP9PictureInfoKHR

instance FromCStruct VideoDecodeVP9PictureInfoKHR


data PhysicalDeviceVideoDecodeVP9FeaturesKHR

instance ToCStruct PhysicalDeviceVideoDecodeVP9FeaturesKHR
instance Show PhysicalDeviceVideoDecodeVP9FeaturesKHR

instance FromCStruct PhysicalDeviceVideoDecodeVP9FeaturesKHR


data VideoDecodeVP9ProfileInfoKHR

instance ToCStruct VideoDecodeVP9ProfileInfoKHR
instance Show VideoDecodeVP9ProfileInfoKHR

instance FromCStruct VideoDecodeVP9ProfileInfoKHR


data VideoDecodeVP9CapabilitiesKHR

instance ToCStruct VideoDecodeVP9CapabilitiesKHR
instance Show VideoDecodeVP9CapabilitiesKHR

instance FromCStruct VideoDecodeVP9CapabilitiesKHR

