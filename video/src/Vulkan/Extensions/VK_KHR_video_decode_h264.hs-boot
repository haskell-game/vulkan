{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_decode_h264 - device extension
--
-- = VK_KHR_video_decode_h264
--
-- [__Name String__]
--     @VK_KHR_video_decode_h264@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     41
--
-- [__Revision__]
--     9
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_queue VK_KHR_video_decode_queue>
--
-- [__Contact__]
--
--     -   <mailto:peter.fang@amd.com peter.fang\@amd.com>
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_decode_h264.adoc VK_KHR_video_decode_h264>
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
--     -   Chunbo Chen, Intel
--
--     -   HoHin Lau, AMD
--
--     -   Jake Beju, AMD
--
--     -   Peter Fang, AMD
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
-- This extension builds upon the @VK_KHR_video_decode_queue@ extension by
-- adding support for decoding elementary video stream sequences compliant
-- with the H.264\/AVC video compression standard.
--
-- This extension was promoted to @KHR@ from the provisional extension
-- @VK_EXT_video_decode_h264@.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoDecodeH264CapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR':
--
--     -   'VideoDecodeH264PictureInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR',
--     'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'VideoDecodeH264ProfileInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR':
--
--     -   'VideoDecodeH264DpbSlotInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR':
--
--     -   'VideoDecodeH264SessionParametersCreateInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersUpdateInfoKHR':
--
--     -   'VideoDecodeH264SessionParametersAddInfoKHR'
--
-- == New Enums
--
-- -   'VideoDecodeH264PictureLayoutFlagBitsKHR'
--
-- == New Bitmasks
--
-- -   'VideoDecodeH264PictureLayoutFlagsKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_DECODE_H264_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_DECODE_H264_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H264_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H264_DPB_SLOT_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H264_PICTURE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H264_PROFILE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H264_SESSION_PARAMETERS_ADD_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H264_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodecOperationFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2018-6-11 (Peter Fang)
--
--     -   Initial draft
--
-- -   Revision 2, March 29 2021 (Tony Zlatinski)
--
--     -   Spec and API Updates
--
-- -   Revision 3, August 1 2021 (Srinath Kumarapuram)
--
--     -   Rename @VkVideoDecodeH264FieldLayoutFlagsEXT@ to
--         @VkVideoDecodeH264PictureLayoutFlagsEXT@,
--         @VkVideoDecodeH264FieldLayoutFlagBitsEXT@ to
--         @VkVideoDecodeH264PictureLayoutFlagBitsEXT@ (along with the
--         names of enumerants it defines), and
--         @VkVideoDecodeH264ProfileEXT.fieldLayout@ to
--         @VkVideoDecodeH264ProfileEXT.pictureLayout@, following Vulkan
--         naming conventions.
--
-- -   Revision 4, 2022-03-16 (Ahmed Abdelkhalek)
--
--     -   Relocate Std header version reporting\/requesting from this
--         extension to VK_KHR_video_queue extension.
--
--     -   Remove the now empty VkVideoDecodeH264SessionCreateInfoEXT.
--
-- -   Revision 5, 2022-03-31 (Ahmed Abdelkhalek)
--
--     -   Use type StdVideoH264Level for
--         VkVideoDecodeH264Capabilities.maxLevel
--
-- -   Revision 6, 2022-08-09 (Daniel Rakos)
--
--     -   Rename @VkVideoDecodeH264ProfileEXT@ to
--         @VkVideoDecodeH264ProfileInfoEXT@
--
--     -   Rename @VkVideoDecodeH264MvcEXT@ to
--         @VkVideoDecodeH264MvcInfoEXT@
--
-- -   Revision 7, 2022-09-18 (Daniel Rakos)
--
--     -   Change type of @VkVideoDecodeH264ProfileInfoEXT::pictureLayout@
--         to @VkVideoDecodeH264PictureLayoutFlagBitsEXT@
--
--     -   Remove MVC support and related @VkVideoDecodeH264MvcInfoEXT@
--         structure
--
--     -   Rename @spsStdCount@, @pSpsStd@, @ppsStdCount@, and @pPpsStd@ to
--         @stdSPSCount@, @pStdSPSs@, @stdPPSCount@, and @pStdPPSs@,
--         respectively, in @VkVideoDecodeH264SessionParametersAddInfoEXT@
--
--     -   Rename @maxSpsStdCount@ and @maxPpsStdCount@ to @maxStdSPSCount@
--         and @maxStdPPSCount@, respectively, in
--         @VkVideoDecodeH264SessionParametersCreateInfoEXT@
--
--     -   Rename @slicesCount@ and @pSlicesDataOffsets@ to @sliceCount@
--         and @pSliceOffsets@, respectively, in
--         @VkVideoDecodeH264PictureInfoEXT@
--
-- -   Revision 8, 2022-09-29 (Daniel Rakos)
--
--     -   Change extension from @EXT@ to @KHR@
--
--     -   Extension is no longer provisional
--
-- -   Revision 9, 2023-12-05 (Daniel Rakos)
--
--     -   Condition reference picture setup based on the value of
--         @StdVideoDecodeH264PictureInfo::flags.is_reference@
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_decode_h264 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_decode_h264  ( VideoDecodeH264ProfileInfoKHR
                                                   , VideoDecodeH264PictureInfoKHR
                                                   , VideoDecodeH264CapabilitiesKHR
                                                   , VideoDecodeH264DpbSlotInfoKHR
                                                   , VideoDecodeH264SessionParametersCreateInfoKHR
                                                   , VideoDecodeH264SessionParametersAddInfoKHR
                                                   ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data VideoDecodeH264ProfileInfoKHR

instance ToCStruct VideoDecodeH264ProfileInfoKHR
instance Show VideoDecodeH264ProfileInfoKHR

instance FromCStruct VideoDecodeH264ProfileInfoKHR


data VideoDecodeH264PictureInfoKHR

instance ToCStruct VideoDecodeH264PictureInfoKHR
instance Show VideoDecodeH264PictureInfoKHR

instance FromCStruct VideoDecodeH264PictureInfoKHR


data VideoDecodeH264CapabilitiesKHR

instance ToCStruct VideoDecodeH264CapabilitiesKHR
instance Show VideoDecodeH264CapabilitiesKHR

instance FromCStruct VideoDecodeH264CapabilitiesKHR


data VideoDecodeH264DpbSlotInfoKHR

instance ToCStruct VideoDecodeH264DpbSlotInfoKHR
instance Show VideoDecodeH264DpbSlotInfoKHR

instance FromCStruct VideoDecodeH264DpbSlotInfoKHR


data VideoDecodeH264SessionParametersCreateInfoKHR

instance ToCStruct VideoDecodeH264SessionParametersCreateInfoKHR
instance Show VideoDecodeH264SessionParametersCreateInfoKHR

instance FromCStruct VideoDecodeH264SessionParametersCreateInfoKHR


data VideoDecodeH264SessionParametersAddInfoKHR

instance ToCStruct VideoDecodeH264SessionParametersAddInfoKHR
instance Show VideoDecodeH264SessionParametersAddInfoKHR

instance FromCStruct VideoDecodeH264SessionParametersAddInfoKHR

