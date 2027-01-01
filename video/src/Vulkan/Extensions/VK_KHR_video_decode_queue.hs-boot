{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_decode_queue - device extension
--
-- = VK_KHR_video_decode_queue
--
-- [__Name String__]
--     @VK_KHR_video_decode_queue@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     25
--
-- [__Revision__]
--     8
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>
--     and
--         
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_synchronization2 VK_KHR_synchronization2>
--          or
--         
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.3 Vulkan Version 1.3>
--
-- [__API Interactions__]
--
--     -   Interacts with VK_VERSION_1_3
--
--     -   Interacts with VK_KHR_format_feature_flags2
--
-- [__Contact__]
--
--     -   <mailto:jake.beju@amd.com jake.beju\@amd.com>
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_decode_queue.adoc VK_KHR_video_decode_queue>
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
--     -   Jake Beju, AMD
--
--     -   Olivier Lapicque, NVIDIA
--
--     -   Peter Fang, AMD
--
--     -   Piers Daniell, NVIDIA
--
--     -   Srinath Kumarapuram, NVIDIA
--
--     -   Tony Zlatinski, NVIDIA
--
--     -   Daniel Rakos, RasterGrid
--
-- == Description
--
-- This extension builds upon the @VK_KHR_video_queue@ extension by adding
-- common APIs specific to video decoding and thus enabling implementations
-- to expose queue families supporting video decode operations.
--
-- More specifically, it adds video decode specific capabilities and a new
-- command buffer command that allows recording video decode operations
-- against a video session.
--
-- This extension is to be used in conjunction with other codec specific
-- video decode extensions that enable decoding video sequences of specific
-- video compression standards.
--
-- == New Commands
--
-- -   'cmdDecodeVideoKHR'
--
-- == New Structures
--
-- -   'VideoDecodeInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoDecodeCapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR',
--     'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'VideoDecodeUsageInfoKHR'
--
-- == New Enums
--
-- -   'VideoDecodeCapabilityFlagBitsKHR'
--
-- -   'VideoDecodeUsageFlagBitsKHR'
--
-- == New Bitmasks
--
-- -   'VideoDecodeCapabilityFlagsKHR'
--
-- -   'VideoDecodeFlagsKHR'
--
-- -   'VideoDecodeUsageFlagsKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_DECODE_QUEUE_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_DECODE_QUEUE_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core13.Enums.AccessFlags2.AccessFlagBits2':
--
--     -   'Vulkan.Core13.Enums.AccessFlags2.ACCESS_2_VIDEO_DECODE_READ_BIT_KHR'
--
--     -   'Vulkan.Core13.Enums.AccessFlags2.ACCESS_2_VIDEO_DECODE_WRITE_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Core10.Enums.BufferUsageFlagBits.BufferUsageFlagBits':
--
--     -   'Vulkan.Core10.Enums.BufferUsageFlagBits.BUFFER_USAGE_VIDEO_DECODE_DST_BIT_KHR'
--
--     -   'Vulkan.Core10.Enums.BufferUsageFlagBits.BUFFER_USAGE_VIDEO_DECODE_SRC_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Core10.Enums.FormatFeatureFlagBits.FormatFeatureFlagBits':
--
--     -   'Vulkan.Core10.Enums.FormatFeatureFlagBits.FORMAT_FEATURE_VIDEO_DECODE_DPB_BIT_KHR'
--
--     -   'Vulkan.Core10.Enums.FormatFeatureFlagBits.FORMAT_FEATURE_VIDEO_DECODE_OUTPUT_BIT_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.ImageLayout.ImageLayout':
--
--     -   'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_VIDEO_DECODE_DPB_KHR'
--
--     -   'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_VIDEO_DECODE_DST_KHR'
--
--     -   'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_VIDEO_DECODE_SRC_KHR'
--
-- -   Extending
--     'Vulkan.Core10.Enums.ImageUsageFlagBits.ImageUsageFlagBits':
--
--     -   'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_DECODE_DPB_BIT_KHR'
--
--     -   'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_DECODE_DST_BIT_KHR'
--
--     -   'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_DECODE_SRC_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Core13.Enums.PipelineStageFlags2.PipelineStageFlagBits2':
--
--     -   'Vulkan.Core13.Enums.PipelineStageFlags2.PIPELINE_STAGE_2_VIDEO_DECODE_BIT_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.QueueFlagBits.QueueFlagBits':
--
--     -   'Vulkan.Core10.Enums.QueueFlagBits.QUEUE_VIDEO_DECODE_BIT_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_USAGE_INFO_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_format_feature_flags2 VK_KHR_format_feature_flags2>
-- or
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.3 Vulkan Version 1.3>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core13.Enums.FormatFeatureFlags2.FormatFeatureFlagBits2':
--
--     -   'Vulkan.Core13.Enums.FormatFeatureFlags2.FORMAT_FEATURE_2_VIDEO_DECODE_DPB_BIT_KHR'
--
--     -   'Vulkan.Core13.Enums.FormatFeatureFlags2.FORMAT_FEATURE_2_VIDEO_DECODE_OUTPUT_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2018-6-11 (Peter Fang)
--
--     -   Initial draft
--
-- -   Revision 1.5, Nov 09 2018 (Tony Zlatinski)
--
--     -   API Updates
--
-- -   Revision 1.6, Jan 08 2020 (Tony Zlatinski)
--
--     -   API unify with the video_encode_queue spec
--
-- -   Revision 1.7, March 29 2021 (Tony Zlatinski)
--
--     -   Spec and API updates.
--
-- -   Revision 2, September 30 2021 (Jon Leech)
--
--     -   Add interaction with @VK_KHR_format_feature_flags2@ to @vk.xml@
--
-- -   Revision 3, 2022-02-25 (Ahmed Abdelkhalek)
--
--     -   Add VkVideoDecodeCapabilitiesKHR with new flags to report
--         support for decode DPB and output coinciding in the same image,
--         or in distinct images.
--
-- -   Revision 4, 2022-03-31 (Ahmed Abdelkhalek)
--
--     -   Remove redundant VkVideoDecodeInfoKHR.coded{Offset|Extent}
--
-- -   Revision 5, 2022-07-18 (Daniel Rakos)
--
--     -   Remove @VkVideoDecodeFlagBitsKHR@ as it contains no defined
--         flags for now
--
-- -   Revision 6, 2022-08-12 (Daniel Rakos)
--
--     -   Add VkVideoDecodeUsageInfoKHR structure and related flags
--
-- -   Revision 7, 2022-09-29 (Daniel Rakos)
--
--     -   Extension is no longer provisional
--
-- -   Revision 8, 2023-12-05 (Daniel Rakos)
--
--     -   Require the specification of a reconstructed picture in all
--         cases, except when the video session was created with no DPB
--         slots to match shipping implementations
--
--     -   Make DPB slot activation behavior codec-specific to continue
--         allowing application control over reference picture setup now
--         that a reconstructed picture is always mandatory
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_decode_queue Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_decode_queue  ( VideoDecodeUsageInfoKHR
                                                    , VideoDecodeInfoKHR
                                                    , VideoDecodeCapabilitiesKHR
                                                    ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)
import Vulkan.CStruct.Extends (Chain)
import Vulkan.CStruct.Extends (Extendss)
import Vulkan.CStruct.Extends (PeekChain)
import Vulkan.CStruct.Extends (PokeChain)
data VideoDecodeUsageInfoKHR

instance ToCStruct VideoDecodeUsageInfoKHR
instance Show VideoDecodeUsageInfoKHR

instance FromCStruct VideoDecodeUsageInfoKHR


type role VideoDecodeInfoKHR nominal
data VideoDecodeInfoKHR (es :: [Type])

instance ( Extendss VideoDecodeInfoKHR es
         , PokeChain es ) => ToCStruct (VideoDecodeInfoKHR es)
instance Show (Chain es) => Show (VideoDecodeInfoKHR es)

instance ( Extendss VideoDecodeInfoKHR es
         , PeekChain es ) => FromCStruct (VideoDecodeInfoKHR es)


data VideoDecodeCapabilitiesKHR

instance ToCStruct VideoDecodeCapabilitiesKHR
instance Show VideoDecodeCapabilitiesKHR

instance FromCStruct VideoDecodeCapabilitiesKHR

