{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_encode_quantization_map - device extension
--
-- = VK_KHR_video_encode_quantization_map
--
-- [__Name String__]
--     @VK_KHR_video_encode_quantization_map@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     554
--
-- [__Revision__]
--     2
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>
--     and
--         
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_format_feature_flags2 VK_KHR_format_feature_flags2>
--          or
--         
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.3 Vulkan Version 1.3>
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
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_encode_quantization_map] @aabdelkh%0A*Here describe the issue or question you have about the VK_KHR_video_encode_quantization_map extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_encode_quantization_map.adoc VK_KHR_video_encode_quantization_map>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2024-09-23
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
-- enabling fine grained control of codec-specific quantization parameters
-- in video encode operations.
--
-- More specifically, it adds support for quantization maps:
--
-- -   Quantization delta maps to directly control the relative value of
--     quantization parameter values on a per-block basis for all rate
--     control modes (including when rate control is disabled).
--
-- -   Emphasis maps to indirectly control the relative quantization
--     parameter values on a per-block basis when rate control is not
--     disabled and the rate control mode is not configured to the
--     implementation-defined default mode.
--
-- This extension is to be used in conjunction with other codec specific
-- video encode extensions that specify the codec specific quantization
-- parameters these maps control.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoEncodeQuantizationMapCapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR':
--
--     -   'VideoEncodeQuantizationMapInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoFormatPropertiesKHR':
--
--     -   'VideoFormatQuantizationMapPropertiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR':
--
--     -   'VideoEncodeQuantizationMapSessionParametersCreateInfoKHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoEncodeAV1QuantizationMapCapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoFormatPropertiesKHR':
--
--     -   'VideoFormatAV1QuantizationMapPropertiesKHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoEncodeH264QuantizationMapCapabilitiesKHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoEncodeH265QuantizationMapCapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoFormatPropertiesKHR':
--
--     -   'VideoFormatH265QuantizationMapPropertiesKHR'
--
-- == New Enums
--
-- -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeFlagBitsKHR'
--
-- -   'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateFlagBitsKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_ENCODE_QUANTIZATION_MAP_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_ENCODE_QUANTIZATION_MAP_SPEC_VERSION'
--
-- -   Extending
--     'Vulkan.Core13.Enums.FormatFeatureFlags2.FormatFeatureFlagBits2':
--
--     -   'Vulkan.Core13.Enums.FormatFeatureFlags2.FORMAT_FEATURE_2_VIDEO_ENCODE_EMPHASIS_MAP_BIT_KHR'
--
--     -   'Vulkan.Core13.Enums.FormatFeatureFlags2.FORMAT_FEATURE_2_VIDEO_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.ImageLayout.ImageLayout':
--
--     -   'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_VIDEO_ENCODE_QUANTIZATION_MAP_KHR'
--
-- -   Extending
--     'Vulkan.Core10.Enums.ImageUsageFlagBits.ImageUsageFlagBits':
--
--     -   'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_EMPHASIS_MAP_BIT_KHR'
--
--     -   'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_QUANTIZATION_MAP_FEATURES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_FORMAT_QUANTIZATION_MAP_PROPERTIES_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeCapabilityFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_CAPABILITY_EMPHASIS_MAP_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_CAPABILITY_QUANTIZATION_DELTA_MAP_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_WITH_EMPHASIS_MAP_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_WITH_QUANTIZATION_DELTA_MAP_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_ALLOW_ENCODE_EMPHASIS_MAP_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_ALLOW_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>
-- is supported:
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_QUANTIZATION_MAP_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_FORMAT_AV1_QUANTIZATION_MAP_PROPERTIES_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>
-- is supported:
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_QUANTIZATION_MAP_CAPABILITIES_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilityFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_h264.VIDEO_ENCODE_H264_CAPABILITY_MB_QP_DIFF_WRAPAROUND_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>
-- is supported:
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_QUANTIZATION_MAP_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_FORMAT_H265_QUANTIZATION_MAP_PROPERTIES_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilityFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_h265.VIDEO_ENCODE_H265_CAPABILITY_CU_QP_DIFF_WRAPAROUND_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2024-08-21 (Daniel Rakos)
--
--     -   Internal revisions
--
-- -   Revision 2, 2024-09-23 (Daniel Rakos)
--
--     -   Added interactions with VK_KHR_video_encode_av1
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_encode_quantization_map Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_encode_quantization_map  ( PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR
                                                               , VideoEncodeQuantizationMapInfoKHR
                                                               , VideoFormatAV1QuantizationMapPropertiesKHR
                                                               , VideoFormatH265QuantizationMapPropertiesKHR
                                                               , VideoFormatQuantizationMapPropertiesKHR
                                                               , VideoEncodeAV1QuantizationMapCapabilitiesKHR
                                                               , VideoEncodeH264QuantizationMapCapabilitiesKHR
                                                               , VideoEncodeH265QuantizationMapCapabilitiesKHR
                                                               , VideoEncodeQuantizationMapCapabilitiesKHR
                                                               , VideoEncodeQuantizationMapSessionParametersCreateInfoKHR
                                                               ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR

instance ToCStruct PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR
instance Show PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR

instance FromCStruct PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR


data VideoEncodeQuantizationMapInfoKHR

instance ToCStruct VideoEncodeQuantizationMapInfoKHR
instance Show VideoEncodeQuantizationMapInfoKHR

instance FromCStruct VideoEncodeQuantizationMapInfoKHR


data VideoFormatAV1QuantizationMapPropertiesKHR

instance ToCStruct VideoFormatAV1QuantizationMapPropertiesKHR
instance Show VideoFormatAV1QuantizationMapPropertiesKHR

instance FromCStruct VideoFormatAV1QuantizationMapPropertiesKHR


data VideoFormatH265QuantizationMapPropertiesKHR

instance ToCStruct VideoFormatH265QuantizationMapPropertiesKHR
instance Show VideoFormatH265QuantizationMapPropertiesKHR

instance FromCStruct VideoFormatH265QuantizationMapPropertiesKHR


data VideoFormatQuantizationMapPropertiesKHR

instance ToCStruct VideoFormatQuantizationMapPropertiesKHR
instance Show VideoFormatQuantizationMapPropertiesKHR

instance FromCStruct VideoFormatQuantizationMapPropertiesKHR


data VideoEncodeAV1QuantizationMapCapabilitiesKHR

instance ToCStruct VideoEncodeAV1QuantizationMapCapabilitiesKHR
instance Show VideoEncodeAV1QuantizationMapCapabilitiesKHR

instance FromCStruct VideoEncodeAV1QuantizationMapCapabilitiesKHR


data VideoEncodeH264QuantizationMapCapabilitiesKHR

instance ToCStruct VideoEncodeH264QuantizationMapCapabilitiesKHR
instance Show VideoEncodeH264QuantizationMapCapabilitiesKHR

instance FromCStruct VideoEncodeH264QuantizationMapCapabilitiesKHR


data VideoEncodeH265QuantizationMapCapabilitiesKHR

instance ToCStruct VideoEncodeH265QuantizationMapCapabilitiesKHR
instance Show VideoEncodeH265QuantizationMapCapabilitiesKHR

instance FromCStruct VideoEncodeH265QuantizationMapCapabilitiesKHR


data VideoEncodeQuantizationMapCapabilitiesKHR

instance ToCStruct VideoEncodeQuantizationMapCapabilitiesKHR
instance Show VideoEncodeQuantizationMapCapabilitiesKHR

instance FromCStruct VideoEncodeQuantizationMapCapabilitiesKHR


data VideoEncodeQuantizationMapSessionParametersCreateInfoKHR

instance ToCStruct VideoEncodeQuantizationMapSessionParametersCreateInfoKHR
instance Show VideoEncodeQuantizationMapSessionParametersCreateInfoKHR

instance FromCStruct VideoEncodeQuantizationMapSessionParametersCreateInfoKHR

