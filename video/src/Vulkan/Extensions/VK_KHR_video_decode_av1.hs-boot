{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_decode_av1 - device extension
--
-- = VK_KHR_video_decode_av1
--
-- [__Name String__]
--     @VK_KHR_video_decode_av1@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     513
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
--     -   Daniel Rakos
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_decode_av1] @aqnuep%0A*Here describe the issue or question you have about the VK_KHR_video_decode_av1 extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_decode_av1.adoc VK_KHR_video_decode_av1>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2024-01-02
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
-- This extension builds upon the @VK_KHR_video_decode_queue@ extension by
-- adding support for decoding elementary video stream sequences compliant
-- with the AV1 video compression standard.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoDecodeAV1CapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR':
--
--     -   'VideoDecodeAV1PictureInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR',
--     'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'VideoDecodeAV1ProfileInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR':
--
--     -   'VideoDecodeAV1DpbSlotInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR':
--
--     -   'VideoDecodeAV1SessionParametersCreateInfoKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_DECODE_AV1_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_DECODE_AV1_SPEC_VERSION'
--
-- -   'Vulkan.Core10.APIConstants.MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_AV1_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_AV1_DPB_SLOT_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_AV1_PICTURE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_AV1_PROFILE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_AV1_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodecOperationFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2024-01-02 (Daniel Rakos)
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
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_decode_av1 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_decode_av1  ( VideoDecodeAV1ProfileInfoKHR
                                                  , VideoDecodeAV1PictureInfoKHR
                                                  , VideoDecodeAV1CapabilitiesKHR
                                                  , VideoDecodeAV1DpbSlotInfoKHR
                                                  , VideoDecodeAV1SessionParametersCreateInfoKHR
                                                  ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data VideoDecodeAV1ProfileInfoKHR

instance ToCStruct VideoDecodeAV1ProfileInfoKHR
instance Show VideoDecodeAV1ProfileInfoKHR

instance FromCStruct VideoDecodeAV1ProfileInfoKHR


data VideoDecodeAV1PictureInfoKHR

instance ToCStruct VideoDecodeAV1PictureInfoKHR
instance Show VideoDecodeAV1PictureInfoKHR

instance FromCStruct VideoDecodeAV1PictureInfoKHR


data VideoDecodeAV1CapabilitiesKHR

instance ToCStruct VideoDecodeAV1CapabilitiesKHR
instance Show VideoDecodeAV1CapabilitiesKHR

instance FromCStruct VideoDecodeAV1CapabilitiesKHR


data VideoDecodeAV1DpbSlotInfoKHR

instance ToCStruct VideoDecodeAV1DpbSlotInfoKHR
instance Show VideoDecodeAV1DpbSlotInfoKHR

instance FromCStruct VideoDecodeAV1DpbSlotInfoKHR


data VideoDecodeAV1SessionParametersCreateInfoKHR

instance ToCStruct VideoDecodeAV1SessionParametersCreateInfoKHR
instance Show VideoDecodeAV1SessionParametersCreateInfoKHR

instance FromCStruct VideoDecodeAV1SessionParametersCreateInfoKHR

