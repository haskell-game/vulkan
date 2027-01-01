{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_queue - device extension
--
-- = VK_KHR_video_queue
--
-- [__Name String__]
--     @VK_KHR_video_queue@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     24
--
-- [__Revision__]
--     8
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--         
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.1 Vulkan Version 1.1>
--          and
--         
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_synchronization2 VK_KHR_synchronization2>
--     or
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.3 Vulkan Version 1.3>
--
-- [__Contact__]
--
--     -   Tony Zlatinski
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_queue] @tzlatinski%0A*Here describe the issue or question you have about the VK_KHR_video_queue extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_queue.adoc VK_KHR_video_queue>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2022-09-29
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Ahmed Abdelkhalek, AMD
--
--     -   George Hao, AMD
--
--     -   Jake Beju, AMD
--
--     -   Piers Daniell, NVIDIA
--
--     -   Srinath Kumarapuram, NVIDIA
--
--     -   Tobias Hector, AMD
--
--     -   Tony Zlatinski, NVIDIA
--
--     -   Daniel Rakos, RasterGrid
--
-- == Description
--
-- This extension provides common APIs to enable exposing queue families
-- with support for video codec operations by introducing the following new
-- object types and related functionalities:
--
-- -   Video session objects that represent and maintain the state needed
--     to perform video codec operations.
--
-- -   Video session parameters objects that act as a container for codec
--     specific parameters.
--
-- In addition, it also introduces query commands that allow applications
-- to determine video coding related capabilities, and command buffer
-- commands that enable recording video coding operations against a video
-- session.
--
-- This extension is to be used in conjunction with other extensions that
-- enable specific video coding operations.
--
-- == New Object Types
--
-- -   'Vulkan.Video.Handles.VideoSessionKHR'
--
-- -   'Vulkan.Video.Handles.VideoSessionParametersKHR'
--
-- == New Commands
--
-- -   'bindVideoSessionMemoryKHR'
--
-- -   'cmdBeginVideoCodingKHR'
--
-- -   'cmdControlVideoCodingKHR'
--
-- -   'cmdEndVideoCodingKHR'
--
-- -   'createVideoSessionKHR'
--
-- -   'createVideoSessionParametersKHR'
--
-- -   'destroyVideoSessionKHR'
--
-- -   'destroyVideoSessionParametersKHR'
--
-- -   'getPhysicalDeviceVideoCapabilitiesKHR'
--
-- -   'getPhysicalDeviceVideoFormatPropertiesKHR'
--
-- -   'getVideoSessionMemoryRequirementsKHR'
--
-- -   'updateVideoSessionParametersKHR'
--
-- == New Structures
--
-- -   'BindVideoSessionMemoryInfoKHR'
--
-- -   'PhysicalDeviceVideoFormatInfoKHR'
--
-- -   'VideoBeginCodingInfoKHR'
--
-- -   'VideoCapabilitiesKHR'
--
-- -   'VideoCodingControlInfoKHR'
--
-- -   'VideoEndCodingInfoKHR'
--
-- -   'VideoFormatPropertiesKHR'
--
-- -   'VideoPictureResourceInfoKHR'
--
-- -   'VideoReferenceSlotInfoKHR'
--
-- -   'VideoSessionCreateInfoKHR'
--
-- -   'VideoSessionMemoryRequirementsKHR'
--
-- -   'VideoSessionParametersCreateInfoKHR'
--
-- -   'VideoSessionParametersUpdateInfoKHR'
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceImageFormatInfo2',
--     'PhysicalDeviceVideoFormatInfoKHR',
--     'Vulkan.Core10.Image.ImageCreateInfo',
--     'Vulkan.Core10.Buffer.BufferCreateInfo':
--
--     -   'VideoProfileListInfoKHR'
--
-- -   Extending 'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'VideoProfileInfoKHR'
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.QueueFamilyProperties2':
--
--     -   'QueueFamilyQueryResultStatusPropertiesKHR'
--
--     -   'QueueFamilyVideoPropertiesKHR'
--
-- == New Enums
--
-- -   'QueryResultStatusKHR'
--
-- -   'VideoCapabilityFlagBitsKHR'
--
-- -   'VideoChromaSubsamplingFlagBitsKHR'
--
-- -   'VideoCodecOperationFlagBitsKHR'
--
-- -   'VideoCodingControlFlagBitsKHR'
--
-- -   'VideoComponentBitDepthFlagBitsKHR'
--
-- -   'VideoSessionCreateFlagBitsKHR'
--
-- == New Bitmasks
--
-- -   'VideoBeginCodingFlagsKHR'
--
-- -   'VideoCapabilityFlagsKHR'
--
-- -   'VideoChromaSubsamplingFlagsKHR'
--
-- -   'VideoCodecOperationFlagsKHR'
--
-- -   'VideoCodingControlFlagsKHR'
--
-- -   'VideoComponentBitDepthFlagsKHR'
--
-- -   'VideoEndCodingFlagsKHR'
--
-- -   'VideoSessionCreateFlagsKHR'
--
-- -   'VideoSessionParametersCreateFlagsKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_QUEUE_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_QUEUE_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.ObjectType.ObjectType':
--
--     -   'Vulkan.Core10.Enums.ObjectType.OBJECT_TYPE_VIDEO_SESSION_KHR'
--
--     -   'Vulkan.Core10.Enums.ObjectType.OBJECT_TYPE_VIDEO_SESSION_PARAMETERS_KHR'
--
-- -   Extending
--     'Vulkan.Core10.Enums.QueryResultFlagBits.QueryResultFlagBits':
--
--     -   'Vulkan.Core10.Enums.QueryResultFlagBits.QUERY_RESULT_WITH_STATUS_BIT_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.QueryType.QueryType':
--
--     -   'Vulkan.Core10.Enums.QueryType.QUERY_TYPE_RESULT_STATUS_ONLY_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.Result.Result':
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_IMAGE_USAGE_NOT_SUPPORTED_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PICTURE_LAYOUT_NOT_SUPPORTED_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PROFILE_CODEC_NOT_SUPPORTED_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PROFILE_FORMAT_NOT_SUPPORTED_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PROFILE_OPERATION_NOT_SUPPORTED_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_STD_VERSION_NOT_SUPPORTED_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_BIND_VIDEO_SESSION_MEMORY_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_FORMAT_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_QUEUE_FAMILY_QUERY_RESULT_STATUS_PROPERTIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_QUEUE_FAMILY_VIDEO_PROPERTIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_BEGIN_CODING_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_CODING_CONTROL_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_END_CODING_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_FORMAT_PROPERTIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_PICTURE_RESOURCE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_PROFILE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_PROFILE_LIST_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_REFERENCE_SLOT_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_SESSION_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_SESSION_MEMORY_REQUIREMENTS_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_SESSION_PARAMETERS_UPDATE_INFO_KHR'
--
-- == Version History
--
-- -   Revision 0.1, 2019-11-21 (Tony Zlatinski)
--
--     -   Initial draft
--
-- -   Revision 0.2, 2019-11-27 (Tony Zlatinski)
--
--     -   Make vulkan video core common between decode and encode
--
-- -   Revision 1, March 29 2021 (Tony Zlatinski)
--
--     -   Spec and API updates.
--
-- -   Revision 2, August 1 2021 (Srinath Kumarapuram)
--
--     -   Rename @VkVideoCapabilitiesFlagBitsKHR@ to
--         'VideoCapabilityFlagBitsKHR' (along with the names of enumerants
--         it defines) and @VkVideoCapabilitiesFlagsKHR@ to
--         'VideoCapabilityFlagsKHR', following Vulkan naming conventions.
--
-- -   Revision 3, 2022-03-16 (Ahmed Abdelkhalek)
--
--     -   Relocate Std header version reporting\/requesting from
--         codec-operation specific extensions to this extension.
--
--     -   Make Std header versions codec-operation specific instead of
--         only codec-specific.
--
-- -   Revision 4, 2022-05-30 (Daniel Rakos)
--
--     -   Refactor the video format query APIs and related language
--
--     -   Extend VkResult with video-specific error codes
--
-- -   Revision 5, 2022-08-11 (Daniel Rakos)
--
--     -   Add 'VideoSessionParametersCreateFlagsKHR'
--
--     -   Remove @VkVideoCodingQualityPresetFlagsKHR@
--
--     -   Rename @VkQueueFamilyQueryResultStatusProperties2KHR@ to
--         'QueueFamilyQueryResultStatusPropertiesKHR'
--
--     -   Rename @VkVideoQueueFamilyProperties2KHR@ to
--         'QueueFamilyVideoPropertiesKHR'
--
--     -   Rename @VkVideoProfileKHR@ to 'VideoProfileInfoKHR'
--
--     -   Rename @VkVideoProfilesKHR@ to 'VideoProfileListInfoKHR'
--
--     -   Rename @VkVideoGetMemoryPropertiesKHR@ to
--         'VideoSessionMemoryRequirementsKHR'
--
--     -   Rename @VkVideoBindMemoryKHR@ to 'BindVideoSessionMemoryInfoKHR'
--
--     -   Fix @pNext@ constness of 'PhysicalDeviceVideoFormatInfoKHR' and
--         'VideoSessionMemoryRequirementsKHR'
--
--     -   Fix incorrectly named value enums in bit enum types
--         'VideoCodecOperationFlagBitsKHR' and
--         'VideoChromaSubsamplingFlagBitsKHR'
--
--     -   Remove unnecessary default values from
--         'VideoSessionCreateFlagBitsKHR' and
--         'VideoCodingControlFlagBitsKHR'
--
--     -   Eliminate nested pointer in 'VideoSessionMemoryRequirementsKHR'
--
--     -   Rename @VkVideoPictureResourceKHR@ to
--         'VideoPictureResourceInfoKHR'
--
--     -   Rename @VkVideoReferenceSlotKHR@ to 'VideoReferenceSlotInfoKHR'
--
-- -   Revision 6, 2022-09-18 (Daniel Rakos)
--
--     -   Rename the @maxReferencePicturesSlotsCount@ and
--         @maxReferencePicturesActiveCount@ fields of
--         'VideoCapabilitiesKHR' and 'VideoSessionCreateInfoKHR' to
--         @maxDpbSlots@ and @maxActiveReferencePictures@, respectively, to
--         clarify their meaning
--
--     -   Rename @capabilityFlags@ to @flags@ in 'VideoCapabilitiesKHR'
--
--     -   Rename @videoPictureExtentGranularity@ to
--         @pictureAccessGranularity@ in 'VideoCapabilitiesKHR'
--
--     -   Rename @minExtent@ and @maxExtent@ to @minCodedExtent@ and
--         @maxCodedExtent@, respectively, in 'VideoCapabilitiesKHR'
--
--     -   Rename @referencePicturesFormat@ to @referencePictureFormat@ in
--         'VideoSessionCreateInfoKHR'
--
-- -   Revision 7, 2022-09-26 (Daniel Rakos)
--
--     -   Change type of @VkVideoReferenceSlotInfoKHR::slotIndex@ from
--         @int8_t@ to @int32_t@
--
-- -   Revision 8, 2022-09-29 (Daniel Rakos)
--
--     -   Extension is no longer provisional
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_queue Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_queue  ( QueueFamilyVideoPropertiesKHR
                                             , QueueFamilyQueryResultStatusPropertiesKHR
                                             , VideoProfileListInfoKHR
                                             , PhysicalDeviceVideoFormatInfoKHR
                                             , VideoFormatPropertiesKHR
                                             , VideoProfileInfoKHR
                                             , VideoCapabilitiesKHR
                                             , VideoReferenceSlotInfoKHR
                                             , VideoSessionCreateInfoKHR
                                             , VideoSessionParametersCreateInfoKHR
                                             , VideoSessionParametersUpdateInfoKHR
                                             , VideoBeginCodingInfoKHR
                                             , VideoCodingControlInfoKHR
                                             , BindVideoSessionMemoryInfoKHR
                                             , VideoEndCodingInfoKHR
                                             , VideoSessionMemoryRequirementsKHR
                                             ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)
import Vulkan.CStruct.Extends (Chain)
import Vulkan.CStruct.Extends (Extendss)
import Vulkan.CStruct.Extends (PeekChain)
import Vulkan.CStruct.Extends (PokeChain)
data QueueFamilyVideoPropertiesKHR

instance ToCStruct QueueFamilyVideoPropertiesKHR
instance Show QueueFamilyVideoPropertiesKHR

instance FromCStruct QueueFamilyVideoPropertiesKHR


data QueueFamilyQueryResultStatusPropertiesKHR

instance ToCStruct QueueFamilyQueryResultStatusPropertiesKHR
instance Show QueueFamilyQueryResultStatusPropertiesKHR

instance FromCStruct QueueFamilyQueryResultStatusPropertiesKHR


data VideoProfileListInfoKHR

instance ToCStruct VideoProfileListInfoKHR
instance Show VideoProfileListInfoKHR

instance FromCStruct VideoProfileListInfoKHR


type role PhysicalDeviceVideoFormatInfoKHR nominal
data PhysicalDeviceVideoFormatInfoKHR (es :: [Type])

instance ( Extendss PhysicalDeviceVideoFormatInfoKHR es
         , PokeChain es ) => ToCStruct (PhysicalDeviceVideoFormatInfoKHR es)
instance Show (Chain es) => Show (PhysicalDeviceVideoFormatInfoKHR es)

instance ( Extendss PhysicalDeviceVideoFormatInfoKHR es
         , PeekChain es ) => FromCStruct (PhysicalDeviceVideoFormatInfoKHR es)


type role VideoFormatPropertiesKHR nominal
data VideoFormatPropertiesKHR (es :: [Type])

instance ( Extendss VideoFormatPropertiesKHR es
         , PokeChain es ) => ToCStruct (VideoFormatPropertiesKHR es)
instance Show (Chain es) => Show (VideoFormatPropertiesKHR es)

instance ( Extendss VideoFormatPropertiesKHR es
         , PeekChain es ) => FromCStruct (VideoFormatPropertiesKHR es)


type role VideoProfileInfoKHR nominal
data VideoProfileInfoKHR (es :: [Type])

instance ( Extendss VideoProfileInfoKHR es
         , PokeChain es ) => ToCStruct (VideoProfileInfoKHR es)
instance Show (Chain es) => Show (VideoProfileInfoKHR es)

instance ( Extendss VideoProfileInfoKHR es
         , PeekChain es ) => FromCStruct (VideoProfileInfoKHR es)


type role VideoCapabilitiesKHR nominal
data VideoCapabilitiesKHR (es :: [Type])

instance ( Extendss VideoCapabilitiesKHR es
         , PokeChain es ) => ToCStruct (VideoCapabilitiesKHR es)
instance Show (Chain es) => Show (VideoCapabilitiesKHR es)

instance ( Extendss VideoCapabilitiesKHR es
         , PeekChain es ) => FromCStruct (VideoCapabilitiesKHR es)


type role VideoReferenceSlotInfoKHR nominal
data VideoReferenceSlotInfoKHR (es :: [Type])

instance ( Extendss VideoReferenceSlotInfoKHR es
         , PokeChain es ) => ToCStruct (VideoReferenceSlotInfoKHR es)
instance Show (Chain es) => Show (VideoReferenceSlotInfoKHR es)

instance ( Extendss VideoReferenceSlotInfoKHR es
         , PeekChain es ) => FromCStruct (VideoReferenceSlotInfoKHR es)


type role VideoSessionCreateInfoKHR nominal
data VideoSessionCreateInfoKHR (es :: [Type])

instance ( Extendss VideoSessionCreateInfoKHR es
         , PokeChain es ) => ToCStruct (VideoSessionCreateInfoKHR es)
instance Show (Chain es) => Show (VideoSessionCreateInfoKHR es)

instance ( Extendss VideoSessionCreateInfoKHR es
         , PeekChain es ) => FromCStruct (VideoSessionCreateInfoKHR es)


type role VideoSessionParametersCreateInfoKHR nominal
data VideoSessionParametersCreateInfoKHR (es :: [Type])

instance ( Extendss VideoSessionParametersCreateInfoKHR es
         , PokeChain es ) => ToCStruct (VideoSessionParametersCreateInfoKHR es)
instance Show (Chain es) => Show (VideoSessionParametersCreateInfoKHR es)

instance ( Extendss VideoSessionParametersCreateInfoKHR es
         , PeekChain es ) => FromCStruct (VideoSessionParametersCreateInfoKHR es)


type role VideoSessionParametersUpdateInfoKHR nominal
data VideoSessionParametersUpdateInfoKHR (es :: [Type])

instance ( Extendss VideoSessionParametersUpdateInfoKHR es
         , PokeChain es ) => ToCStruct (VideoSessionParametersUpdateInfoKHR es)
instance Show (Chain es) => Show (VideoSessionParametersUpdateInfoKHR es)

instance ( Extendss VideoSessionParametersUpdateInfoKHR es
         , PeekChain es ) => FromCStruct (VideoSessionParametersUpdateInfoKHR es)


type role VideoBeginCodingInfoKHR nominal
data VideoBeginCodingInfoKHR (es :: [Type])

instance ( Extendss VideoBeginCodingInfoKHR es
         , PokeChain es ) => ToCStruct (VideoBeginCodingInfoKHR es)
instance Show (Chain es) => Show (VideoBeginCodingInfoKHR es)

instance ( Extendss VideoBeginCodingInfoKHR es
         , PeekChain es ) => FromCStruct (VideoBeginCodingInfoKHR es)


type role VideoCodingControlInfoKHR nominal
data VideoCodingControlInfoKHR (es :: [Type])

instance ( Extendss VideoCodingControlInfoKHR es
         , PokeChain es ) => ToCStruct (VideoCodingControlInfoKHR es)
instance Show (Chain es) => Show (VideoCodingControlInfoKHR es)

instance ( Extendss VideoCodingControlInfoKHR es
         , PeekChain es ) => FromCStruct (VideoCodingControlInfoKHR es)


data BindVideoSessionMemoryInfoKHR

instance ToCStruct BindVideoSessionMemoryInfoKHR
instance Show BindVideoSessionMemoryInfoKHR

instance FromCStruct BindVideoSessionMemoryInfoKHR


data VideoEndCodingInfoKHR

instance ToCStruct VideoEndCodingInfoKHR
instance Show VideoEndCodingInfoKHR

instance FromCStruct VideoEndCodingInfoKHR


data VideoSessionMemoryRequirementsKHR

instance ToCStruct VideoSessionMemoryRequirementsKHR
instance Show VideoSessionMemoryRequirementsKHR

instance FromCStruct VideoSessionMemoryRequirementsKHR

