{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_encode_av1 - device extension
--
-- = VK_KHR_video_encode_av1
--
-- [__Name String__]
--     @VK_KHR_video_encode_av1@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     514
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
--     -   Daniel Rakos
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_encode_av1] @aqnuep%0A*Here describe the issue or question you have about the VK_KHR_video_encode_av1 extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_encode_av1.adoc VK_KHR_video_encode_av1>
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
--     -   Ho Hin Lau, AMD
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
--     -   Charlie Turner, Igalia
--
--     -   Daniel Almeida, Collabora
--
--     -   Nicolas Dufresne, Collabora
--
--     -   Daniel Rakos, RasterGrid
--
-- == Description
--
-- This extension builds upon the @VK_KHR_video_encode_queue@ extension by
-- adding support for encoding elementary video stream sequences compliant
-- with the AV1 video compression standard.
--
-- == New Structures
--
-- -   'VideoEncodeAV1FrameSizeKHR'
--
-- -   'VideoEncodeAV1QIndexKHR'
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceVideoEncodeAV1FeaturesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR':
--
--     -   'VideoEncodeAV1GopRemainingFrameInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoEncodeAV1CapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR':
--
--     -   'VideoEncodeAV1RateControlInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR':
--
--     -   'VideoEncodeAV1PictureInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeQualityLevelPropertiesKHR':
--
--     -   'VideoEncodeAV1QualityLevelPropertiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlLayerInfoKHR':
--
--     -   'VideoEncodeAV1RateControlLayerInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR',
--     'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'VideoEncodeAV1ProfileInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR':
--
--     -   'VideoEncodeAV1DpbSlotInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR':
--
--     -   'VideoEncodeAV1SessionCreateInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR':
--
--     -   'VideoEncodeAV1SessionParametersCreateInfoKHR'
--
-- == New Enums
--
-- -   'VideoEncodeAV1CapabilityFlagBitsKHR'
--
-- -   'VideoEncodeAV1PredictionModeKHR'
--
-- -   'VideoEncodeAV1RateControlFlagBitsKHR'
--
-- -   'VideoEncodeAV1RateControlGroupKHR'
--
-- -   'VideoEncodeAV1StdFlagBitsKHR'
--
-- -   'VideoEncodeAV1SuperblockSizeFlagBitsKHR'
--
-- == New Bitmasks
--
-- -   'VideoEncodeAV1CapabilityFlagsKHR'
--
-- -   'VideoEncodeAV1RateControlFlagsKHR'
--
-- -   'VideoEncodeAV1StdFlagsKHR'
--
-- -   'VideoEncodeAV1SuperblockSizeFlagsKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_ENCODE_AV1_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_ENCODE_AV1_SPEC_VERSION'
--
-- -   'Vulkan.Core10.APIConstants.MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_AV1_FEATURES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_DPB_SLOT_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_GOP_REMAINING_FRAME_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_PICTURE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_PROFILE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_QUALITY_LEVEL_PROPERTIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_RATE_CONTROL_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_RATE_CONTROL_LAYER_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_SESSION_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodecOperationFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2024-09-23 (Daniel Rakos)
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
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_encode_av1 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_encode_av1  ( PhysicalDeviceVideoEncodeAV1FeaturesKHR
                                                  , VideoEncodeAV1ProfileInfoKHR
                                                  , VideoEncodeAV1PictureInfoKHR
                                                  , VideoEncodeAV1QualityLevelPropertiesKHR
                                                  , VideoEncodeAV1RateControlLayerInfoKHR
                                                  , VideoEncodeAV1CapabilitiesKHR
                                                  , VideoEncodeAV1DpbSlotInfoKHR
                                                  , VideoEncodeAV1SessionCreateInfoKHR
                                                  , VideoEncodeAV1SessionParametersCreateInfoKHR
                                                  , VideoEncodeAV1GopRemainingFrameInfoKHR
                                                  , VideoEncodeAV1RateControlInfoKHR
                                                  ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data PhysicalDeviceVideoEncodeAV1FeaturesKHR

instance ToCStruct PhysicalDeviceVideoEncodeAV1FeaturesKHR
instance Show PhysicalDeviceVideoEncodeAV1FeaturesKHR

instance FromCStruct PhysicalDeviceVideoEncodeAV1FeaturesKHR


data VideoEncodeAV1ProfileInfoKHR

instance ToCStruct VideoEncodeAV1ProfileInfoKHR
instance Show VideoEncodeAV1ProfileInfoKHR

instance FromCStruct VideoEncodeAV1ProfileInfoKHR


data VideoEncodeAV1PictureInfoKHR

instance ToCStruct VideoEncodeAV1PictureInfoKHR
instance Show VideoEncodeAV1PictureInfoKHR

instance FromCStruct VideoEncodeAV1PictureInfoKHR


data VideoEncodeAV1QualityLevelPropertiesKHR

instance ToCStruct VideoEncodeAV1QualityLevelPropertiesKHR
instance Show VideoEncodeAV1QualityLevelPropertiesKHR

instance FromCStruct VideoEncodeAV1QualityLevelPropertiesKHR


data VideoEncodeAV1RateControlLayerInfoKHR

instance ToCStruct VideoEncodeAV1RateControlLayerInfoKHR
instance Show VideoEncodeAV1RateControlLayerInfoKHR

instance FromCStruct VideoEncodeAV1RateControlLayerInfoKHR


data VideoEncodeAV1CapabilitiesKHR

instance ToCStruct VideoEncodeAV1CapabilitiesKHR
instance Show VideoEncodeAV1CapabilitiesKHR

instance FromCStruct VideoEncodeAV1CapabilitiesKHR


data VideoEncodeAV1DpbSlotInfoKHR

instance ToCStruct VideoEncodeAV1DpbSlotInfoKHR
instance Show VideoEncodeAV1DpbSlotInfoKHR

instance FromCStruct VideoEncodeAV1DpbSlotInfoKHR


data VideoEncodeAV1SessionCreateInfoKHR

instance ToCStruct VideoEncodeAV1SessionCreateInfoKHR
instance Show VideoEncodeAV1SessionCreateInfoKHR

instance FromCStruct VideoEncodeAV1SessionCreateInfoKHR


data VideoEncodeAV1SessionParametersCreateInfoKHR

instance ToCStruct VideoEncodeAV1SessionParametersCreateInfoKHR
instance Show VideoEncodeAV1SessionParametersCreateInfoKHR

instance FromCStruct VideoEncodeAV1SessionParametersCreateInfoKHR


data VideoEncodeAV1GopRemainingFrameInfoKHR

instance ToCStruct VideoEncodeAV1GopRemainingFrameInfoKHR
instance Show VideoEncodeAV1GopRemainingFrameInfoKHR

instance FromCStruct VideoEncodeAV1GopRemainingFrameInfoKHR


data VideoEncodeAV1RateControlInfoKHR

instance ToCStruct VideoEncodeAV1RateControlInfoKHR
instance Show VideoEncodeAV1RateControlInfoKHR

instance FromCStruct VideoEncodeAV1RateControlInfoKHR

