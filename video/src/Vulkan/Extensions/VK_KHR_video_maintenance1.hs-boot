{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_maintenance1 - device extension
--
-- = VK_KHR_video_maintenance1
--
-- [__Name String__]
--     @VK_KHR_video_maintenance1@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     516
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
-- [__Contact__]
--
--     -   Daniel Rakos
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_maintenance1] @aqnuep%0A*Here describe the issue or question you have about the VK_KHR_video_maintenance1 extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_maintenance1.adoc VK_KHR_video_maintenance1>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2023-07-27
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Ahmed Abdelkhalek, AMD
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
-- @VK_KHR_video_maintenance1@ adds a collection of minor video coding
-- features, none of which would warrant an entire extension of their own.
--
-- The new features are as follows:
--
-- -   Allow creating buffers that can be used in video coding operations,
--     independent of the used video profile, using the new buffer creation
--     flag
--     'Vulkan.Core10.Enums.BufferCreateFlagBits.BUFFER_CREATE_VIDEO_PROFILE_INDEPENDENT_BIT_KHR'.
--
-- -   Allow creating images that can be used as decode output or encode
--     input pictures, independent of the used video profile, using the new
--     image creation flag
--     'Vulkan.Core10.Enums.ImageCreateFlagBits.IMAGE_CREATE_VIDEO_PROFILE_INDEPENDENT_BIT_KHR'.
--
-- -   Allow specifying queries used by video coding operations as part of
--     the video coding command parameters, instead of using begin\/end
--     query when the video session is created using the new video session
--     creation flag
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR'.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceVideoMaintenance1FeaturesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR':
--
--     -   'VideoInlineQueryInfoKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_MAINTENANCE_1_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_MAINTENANCE_1_SPEC_VERSION'
--
-- -   Extending
--     'Vulkan.Core10.Enums.BufferCreateFlagBits.BufferCreateFlagBits':
--
--     -   'Vulkan.Core10.Enums.BufferCreateFlagBits.BUFFER_CREATE_VIDEO_PROFILE_INDEPENDENT_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Core10.Enums.ImageCreateFlagBits.ImageCreateFlagBits':
--
--     -   'Vulkan.Core10.Enums.ImageCreateFlagBits.IMAGE_CREATE_VIDEO_PROFILE_INDEPENDENT_BIT_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_MAINTENANCE_1_FEATURES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_INLINE_QUERY_INFO_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2023-07-27 (Daniel Rakos)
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
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_maintenance1 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_maintenance1  ( VideoInlineQueryInfoKHR
                                                    , PhysicalDeviceVideoMaintenance1FeaturesKHR
                                                    ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data VideoInlineQueryInfoKHR

instance ToCStruct VideoInlineQueryInfoKHR
instance Show VideoInlineQueryInfoKHR

instance FromCStruct VideoInlineQueryInfoKHR


data PhysicalDeviceVideoMaintenance1FeaturesKHR

instance ToCStruct PhysicalDeviceVideoMaintenance1FeaturesKHR
instance Show PhysicalDeviceVideoMaintenance1FeaturesKHR

instance FromCStruct PhysicalDeviceVideoMaintenance1FeaturesKHR

