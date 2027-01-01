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
module Vulkan.Extensions.VK_KHR_video_maintenance2  ( VideoDecodeAV1InlineSessionParametersInfoKHR
                                                    , VideoDecodeH264InlineSessionParametersInfoKHR
                                                    , VideoDecodeH265InlineSessionParametersInfoKHR
                                                    , PhysicalDeviceVideoMaintenance2FeaturesKHR
                                                    ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data VideoDecodeAV1InlineSessionParametersInfoKHR

instance ToCStruct VideoDecodeAV1InlineSessionParametersInfoKHR
instance Show VideoDecodeAV1InlineSessionParametersInfoKHR

instance FromCStruct VideoDecodeAV1InlineSessionParametersInfoKHR


data VideoDecodeH264InlineSessionParametersInfoKHR

instance ToCStruct VideoDecodeH264InlineSessionParametersInfoKHR
instance Show VideoDecodeH264InlineSessionParametersInfoKHR

instance FromCStruct VideoDecodeH264InlineSessionParametersInfoKHR


data VideoDecodeH265InlineSessionParametersInfoKHR

instance ToCStruct VideoDecodeH265InlineSessionParametersInfoKHR
instance Show VideoDecodeH265InlineSessionParametersInfoKHR

instance FromCStruct VideoDecodeH265InlineSessionParametersInfoKHR


data PhysicalDeviceVideoMaintenance2FeaturesKHR

instance ToCStruct PhysicalDeviceVideoMaintenance2FeaturesKHR
instance Show PhysicalDeviceVideoMaintenance2FeaturesKHR

instance FromCStruct PhysicalDeviceVideoMaintenance2FeaturesKHR

