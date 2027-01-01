{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_decode_h265 - device extension
--
-- = VK_KHR_video_decode_h265
--
-- [__Name String__]
--     @VK_KHR_video_decode_h265@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     188
--
-- [__Revision__]
--     8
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
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_decode_h265.adoc VK_KHR_video_decode_h265>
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
-- with the H.265\/HEVC video compression standard.
--
-- This extension was promoted to @KHR@ from the provisional extension
-- @VK_EXT_video_decode_h265@.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoDecodeH265CapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR':
--
--     -   'VideoDecodeH265PictureInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR',
--     'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'VideoDecodeH265ProfileInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR':
--
--     -   'VideoDecodeH265DpbSlotInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR':
--
--     -   'VideoDecodeH265SessionParametersCreateInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersUpdateInfoKHR':
--
--     -   'VideoDecodeH265SessionParametersAddInfoKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_DECODE_H265_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_DECODE_H265_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H265_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H265_DPB_SLOT_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H265_PICTURE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H265_PROFILE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H265_SESSION_PARAMETERS_ADD_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_H265_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodecOperationFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2018-6-11 (Peter Fang)
--
--     -   Initial draft
--
-- -   Revision 1.6, March 29 2021 (Tony Zlatinski)
--
--     -   Spec and API updates.
--
-- -   Revision 2, 2022-03-16 (Ahmed Abdelkhalek)
--
--     -   Relocate Std header version reporting\/requesting from this
--         extension to VK_KHR_video_queue extension.
--
--     -   Remove the now empty VkVideoDecodeH265SessionCreateInfoEXT.
--
-- -   Revision 3, 2022-03-31 (Ahmed Abdelkhalek)
--
--     -   Use type StdVideoH265Level for
--         VkVideoDecodeH265Capabilities.maxLevel
--
-- -   Revision 4, 2022-08-09 (Daniel Rakos)
--
--     -   Rename @VkVideoDecodeH265ProfileEXT@ to
--         @VkVideoDecodeH265ProfileInfoEXT@
--
-- -   Revision 5, 2022-09-18 (Daniel Rakos)
--
--     -   Rename @vpsStdCount@, @pVpsStd@, @spsStdCount@, @pSpsStd@,
--         @ppsStdCount@, and @pPpsStd@ to @stdVPSCount@, @pStdVPSs@,
--         @stdSPSCount@, @pStdSPSs@, @stdPPSCount@, and @pStdPPSs@,
--         respectively, in @VkVideoDecodeH265SessionParametersAddInfoEXT@
--
--     -   Rename @maxVpsStdCount@, @maxSpsStdCount@, and @maxPpsStdCount@
--         to @maxStdVPSCount@, @maxStdSPSCount@ and @maxStdPPSCount@,
--         respectively, in
--         @VkVideoDecodeH265SessionParametersCreateInfoEXT@
--
--     -   Rename @slicesCount@ and @pSlicesDataOffsets@ to @sliceCount@
--         and @pSliceOffsets@, respectively, in
--         @VkVideoDecodeH265PictureInfoEXT@
--
-- -   Revision 6, 2022-11-14 (Daniel Rakos)
--
--     -   Rename @slice@ to @sliceSegment@ in the APIs for better clarity
--
-- -   Revision 7, 2022-11-14 (Daniel Rakos)
--
--     -   Change extension from @EXT@ to @KHR@
--
--     -   Extension is no longer provisional
--
-- -   Revision 8, 2023-12-05 (Daniel Rakos)
--
--     -   Condition reference picture setup based on the value of
--         @StdVideoDecodeH265PictureInfo::flags.IsReference@
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_decode_h265 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_decode_h265  ( VideoDecodeH265ProfileInfoKHR
                                                   , VideoDecodeH265PictureInfoKHR
                                                   , VideoDecodeH265CapabilitiesKHR
                                                   , VideoDecodeH265DpbSlotInfoKHR
                                                   , VideoDecodeH265SessionParametersCreateInfoKHR
                                                   , VideoDecodeH265SessionParametersAddInfoKHR
                                                   ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data VideoDecodeH265ProfileInfoKHR

instance ToCStruct VideoDecodeH265ProfileInfoKHR
instance Show VideoDecodeH265ProfileInfoKHR

instance FromCStruct VideoDecodeH265ProfileInfoKHR


data VideoDecodeH265PictureInfoKHR

instance ToCStruct VideoDecodeH265PictureInfoKHR
instance Show VideoDecodeH265PictureInfoKHR

instance FromCStruct VideoDecodeH265PictureInfoKHR


data VideoDecodeH265CapabilitiesKHR

instance ToCStruct VideoDecodeH265CapabilitiesKHR
instance Show VideoDecodeH265CapabilitiesKHR

instance FromCStruct VideoDecodeH265CapabilitiesKHR


data VideoDecodeH265DpbSlotInfoKHR

instance ToCStruct VideoDecodeH265DpbSlotInfoKHR
instance Show VideoDecodeH265DpbSlotInfoKHR

instance FromCStruct VideoDecodeH265DpbSlotInfoKHR


data VideoDecodeH265SessionParametersCreateInfoKHR

instance ToCStruct VideoDecodeH265SessionParametersCreateInfoKHR
instance Show VideoDecodeH265SessionParametersCreateInfoKHR

instance FromCStruct VideoDecodeH265SessionParametersCreateInfoKHR


data VideoDecodeH265SessionParametersAddInfoKHR

instance ToCStruct VideoDecodeH265SessionParametersAddInfoKHR
instance Show VideoDecodeH265SessionParametersAddInfoKHR

instance FromCStruct VideoDecodeH265SessionParametersAddInfoKHR

