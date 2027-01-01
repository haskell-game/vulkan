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
module Vulkan.Extensions.VK_KHR_video_queue  ( getPhysicalDeviceVideoCapabilitiesKHR
                                             , getPhysicalDeviceVideoFormatPropertiesKHR
                                             , createVideoSessionKHR
                                             , withVideoSessionKHR
                                             , destroyVideoSessionKHR
                                             , createVideoSessionParametersKHR
                                             , withVideoSessionParametersKHR
                                             , updateVideoSessionParametersKHR
                                             , destroyVideoSessionParametersKHR
                                             , getVideoSessionMemoryRequirementsKHR
                                             , bindVideoSessionMemoryKHR
                                             , cmdBeginVideoCodingKHR
                                             , cmdUseVideoCodingKHR
                                             , cmdControlVideoCodingKHR
                                             , cmdEndVideoCodingKHR
                                             , QueueFamilyVideoPropertiesKHR(..)
                                             , QueueFamilyQueryResultStatusPropertiesKHR(..)
                                             , VideoProfileListInfoKHR(..)
                                             , PhysicalDeviceVideoFormatInfoKHR(..)
                                             , VideoFormatPropertiesKHR(..)
                                             , VideoProfileInfoKHR(..)
                                             , VideoCapabilitiesKHR(..)
                                             , VideoSessionMemoryRequirementsKHR(..)
                                             , BindVideoSessionMemoryInfoKHR(..)
                                             , VideoPictureResourceInfoKHR(..)
                                             , VideoReferenceSlotInfoKHR(..)
                                             , VideoSessionCreateInfoKHR(..)
                                             , VideoSessionParametersCreateInfoKHR(..)
                                             , VideoSessionParametersUpdateInfoKHR(..)
                                             , VideoBeginCodingInfoKHR(..)
                                             , VideoEndCodingInfoKHR(..)
                                             , VideoCodingControlInfoKHR(..)
                                             , VideoBeginCodingFlagsKHR(..)
                                             , VideoEndCodingFlagsKHR(..)
                                             , VideoCodecOperationFlagsKHR
                                             , VideoCodecOperationFlagBitsKHR( VIDEO_CODEC_OPERATION_NONE_KHR
                                                                             , VIDEO_CODEC_OPERATION_DECODE_VP9_BIT_KHR
                                                                             , VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR
                                                                             , VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR
                                                                             , VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR
                                                                             , VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR
                                                                             , VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR
                                                                             , VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR
                                                                             , ..
                                                                             )
                                             , VideoChromaSubsamplingFlagsKHR
                                             , VideoChromaSubsamplingFlagBitsKHR( VIDEO_CHROMA_SUBSAMPLING_INVALID_KHR
                                                                                , VIDEO_CHROMA_SUBSAMPLING_MONOCHROME_BIT_KHR
                                                                                , VIDEO_CHROMA_SUBSAMPLING_420_BIT_KHR
                                                                                , VIDEO_CHROMA_SUBSAMPLING_422_BIT_KHR
                                                                                , VIDEO_CHROMA_SUBSAMPLING_444_BIT_KHR
                                                                                , ..
                                                                                )
                                             , VideoComponentBitDepthFlagsKHR
                                             , VideoComponentBitDepthFlagBitsKHR( VIDEO_COMPONENT_BIT_DEPTH_INVALID_KHR
                                                                                , VIDEO_COMPONENT_BIT_DEPTH_8_BIT_KHR
                                                                                , VIDEO_COMPONENT_BIT_DEPTH_10_BIT_KHR
                                                                                , VIDEO_COMPONENT_BIT_DEPTH_12_BIT_KHR
                                                                                , ..
                                                                                )
                                             , VideoCapabilityFlagsKHR
                                             , VideoCapabilityFlagBitsKHR( VIDEO_CAPABILITY_PROTECTED_CONTENT_BIT_KHR
                                                                         , VIDEO_CAPABILITY_SEPARATE_REFERENCE_IMAGES_BIT_KHR
                                                                         , ..
                                                                         )
                                             , VideoSessionCreateFlagsKHR
                                             , VideoSessionCreateFlagBitsKHR( VIDEO_SESSION_CREATE_PROTECTED_CONTENT_BIT_KHR
                                                                            , VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR
                                                                            , VIDEO_SESSION_CREATE_ALLOW_ENCODE_EMPHASIS_MAP_BIT_KHR
                                                                            , VIDEO_SESSION_CREATE_ALLOW_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR
                                                                            , VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR
                                                                            , VIDEO_SESSION_CREATE_ALLOW_ENCODE_PARAMETER_OPTIMIZATIONS_BIT_KHR
                                                                            , ..
                                                                            )
                                             , VideoSessionParametersCreateFlagsKHR
                                             , VideoSessionParametersCreateFlagBitsKHR( VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR
                                                                                      , ..
                                                                                      )
                                             , VideoCodingControlFlagsKHR
                                             , VideoCodingControlFlagBitsKHR( VIDEO_CODING_CONTROL_RESET_BIT_KHR
                                                                            , VIDEO_CODING_CONTROL_ENCODE_QUALITY_LEVEL_BIT_KHR
                                                                            , VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_BIT_KHR
                                                                            , ..
                                                                            )
                                             , QueryResultStatusKHR( QUERY_RESULT_STATUS_ERROR_KHR
                                                                   , QUERY_RESULT_STATUS_NOT_READY_KHR
                                                                   , QUERY_RESULT_STATUS_COMPLETE_KHR
                                                                   , QUERY_RESULT_STATUS_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_KHR
                                                                   , ..
                                                                   )
                                             , KHR_VIDEO_QUEUE_SPEC_VERSION
                                             , pattern KHR_VIDEO_QUEUE_SPEC_VERSION
                                             , KHR_VIDEO_QUEUE_EXTENSION_NAME
                                             , pattern KHR_VIDEO_QUEUE_EXTENSION_NAME
                                             , VideoSessionKHR(..)
                                             , VideoSessionParametersKHR(..)
                                             ) where

import Data.Bits (Bits)
import Data.Bits (FiniteBits)
import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import Vulkan.Internal.Utils (traceAroundEvent)
import Control.Exception.Base (bracket)
import Control.Monad (unless)
import Control.Monad.IO.Class (liftIO)
import Data.Typeable (eqT)
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Alloc (callocBytes)
import Foreign.Marshal.Alloc (free)
import Foreign.Marshal.Utils (maybePeek)
import GHC.Base (when)
import GHC.IO (throwIO)
import GHC.Ptr (castPtr)
import GHC.Ptr (nullFunPtr)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import GHC.Show (showString)
import GHC.Show (showsPrec)
import Numeric (showHex)
import Control.Monad.Trans.Class (lift)
import Control.Monad.Trans.Cont (evalContT)
import Data.Vector (generateM)
import qualified Data.Vector (imapM_)
import qualified Data.Vector (length)
import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (FromCStruct(..))
import Vulkan.CStruct (ToCStruct)
import Vulkan.CStruct (ToCStruct(..))
import Vulkan.Zero (Zero)
import Vulkan.Zero (Zero(..))
import Control.Monad.IO.Class (MonadIO)
import Data.Proxy (Proxy(Proxy))
import Data.String (IsString)
import Data.Type.Equality ((:~:)(Refl))
import Data.Typeable (Typeable)
import Foreign.Storable (Storable)
import Foreign.Storable (Storable(peek))
import Foreign.Storable (Storable(poke))
import qualified Foreign.Storable (Storable(..))
import GHC.Generics (Generic)
import GHC.IO.Exception (IOErrorType(..))
import GHC.IO.Exception (IOException(..))
import Data.Int (Int32)
import Foreign.Ptr (FunPtr)
import Foreign.Ptr (Ptr)
import GHC.Read (Read(readPrec))
import GHC.Show (Show(showsPrec))
import Data.Word (Word32)
import Data.Kind (Type)
import Control.Monad.Trans.Cont (ContT(..))
import Data.Vector (Vector)
import Vulkan.CStruct.Utils (advancePtrBytes)
import Vulkan.Core10.FundamentalTypes (bool32ToBool)
import Vulkan.Core10.FundamentalTypes (boolToBool32)
import Vulkan.CStruct.Extends (forgetExtensions)
import Vulkan.Video.Dynamic (getVideoDeviceCmds)
import Vulkan.Video.Dynamic (getVideoInstanceCmds)
import Vulkan.CStruct.Extends (peekSomeCStruct)
import Vulkan.CStruct.Extends (pokeSomeCStruct)
import Vulkan.CStruct.Extends (withSomeCStruct)
import Vulkan.NamedType ((:::))
import Vulkan.Core10.AllocationCallbacks (AllocationCallbacks)
import Vulkan.Core10.FundamentalTypes (Bool32)
import Vulkan.Core10.Buffer (BufferCreateInfo)
import Vulkan.CStruct.Extends (Chain)
import Vulkan.Core10.Handles (CommandBuffer)
import Vulkan.Core10.Handles (CommandBuffer(..))
import Vulkan.Core10.Handles (CommandBuffer(CommandBuffer))
import Vulkan.Core10.Handles (CommandBuffer_T)
import Vulkan.Core10.ImageView (ComponentMapping)
import Vulkan.Core10.Handles (Device)
import Vulkan.Core10.Handles (Device(..))
import Vulkan.Core10.Handles (Device(Device))
import Vulkan.Core10.Handles (DeviceMemory)
import Vulkan.Core10.FundamentalTypes (DeviceSize)
import Vulkan.Core10.Handles (Device_T)
import Vulkan.CStruct.Extends (Extends)
import Vulkan.CStruct.Extends (Extendss)
import Vulkan.CStruct.Extends (Extensible(..))
import Vulkan.Core10.ExtensionDiscovery (ExtensionProperties)
import Vulkan.Core10.FundamentalTypes (Extent2D)
import Vulkan.Core10.FundamentalTypes (Flags)
import Vulkan.Core10.Enums.Format (Format)
import Vulkan.Core10.Enums.ImageCreateFlagBits (ImageCreateFlags)
import Vulkan.Extensions.VK_KHR_extended_flags (ImageCreateFlags2CreateInfoKHR)
import Vulkan.Core10.Image (ImageCreateInfo)
import Vulkan.Core10.Enums.ImageTiling (ImageTiling)
import Vulkan.Core10.Enums.ImageType (ImageType)
import Vulkan.Core10.Enums.ImageUsageFlagBits (ImageUsageFlags)
import Vulkan.Extensions.VK_KHR_extended_flags (ImageUsageFlags2CreateInfoKHR)
import Vulkan.Core10.Handles (ImageView)
import Vulkan.Core10.MemoryManagement (MemoryRequirements)
import Vulkan.Core10.FundamentalTypes (Offset2D)
import Vulkan.CStruct.Extends (PeekChain)
import Vulkan.CStruct.Extends (PeekChain(..))
import Vulkan.Core10.Handles (PhysicalDevice)
import Vulkan.Core10.Handles (PhysicalDevice(..))
import Vulkan.Core10.Handles (PhysicalDevice(PhysicalDevice))
import Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2 (PhysicalDeviceImageFormatInfo2)
import Vulkan.Core10.Handles (PhysicalDevice_T)
import Vulkan.CStruct.Extends (PokeChain)
import Vulkan.CStruct.Extends (PokeChain(..))
import Vulkan.Core10.Query (QueryPoolCreateInfo)
import Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2 (QueueFamilyProperties2)
import Vulkan.Core10.Enums.Result (Result)
import Vulkan.Core10.Enums.Result (Result(..))
import Vulkan.CStruct.Extends (SomeExtension(..))
import Vulkan.CStruct.Extends (SomeStruct)
import Vulkan.CStruct.Extends (SomeStruct(..))
import Vulkan.Core10.Enums.StructureType (StructureType)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_av1 (VideoDecodeAV1CapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_av1 (VideoDecodeAV1DpbSlotInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_av1 (VideoDecodeAV1ProfileInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_av1 (VideoDecodeAV1SessionParametersCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_queue (VideoDecodeCapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_h264 (VideoDecodeH264CapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_h264 (VideoDecodeH264DpbSlotInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_h264 (VideoDecodeH264ProfileInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_h264 (VideoDecodeH264SessionParametersAddInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_h264 (VideoDecodeH264SessionParametersCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_h265 (VideoDecodeH265CapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_h265 (VideoDecodeH265DpbSlotInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_h265 (VideoDecodeH265ProfileInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_h265 (VideoDecodeH265SessionParametersAddInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_h265 (VideoDecodeH265SessionParametersCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_queue (VideoDecodeUsageInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_vp9 (VideoDecodeVP9CapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_vp9 (VideoDecodeVP9ProfileInfoKHR)
import Vulkan.Video.Dynamic (VideoDeviceCmds(pVkBindVideoSessionMemoryKHR))
import Vulkan.Video.Dynamic (VideoDeviceCmds(pVkCmdBeginVideoCodingKHR))
import Vulkan.Video.Dynamic (VideoDeviceCmds(pVkCmdControlVideoCodingKHR))
import Vulkan.Video.Dynamic (VideoDeviceCmds(pVkCmdEndVideoCodingKHR))
import Vulkan.Video.Dynamic (VideoDeviceCmds(pVkCreateVideoSessionKHR))
import Vulkan.Video.Dynamic (VideoDeviceCmds(pVkCreateVideoSessionParametersKHR))
import Vulkan.Video.Dynamic (VideoDeviceCmds(pVkDestroyVideoSessionKHR))
import Vulkan.Video.Dynamic (VideoDeviceCmds(pVkDestroyVideoSessionParametersKHR))
import Vulkan.Video.Dynamic (VideoDeviceCmds(pVkGetVideoSessionMemoryRequirementsKHR))
import Vulkan.Video.Dynamic (VideoDeviceCmds(pVkUpdateVideoSessionParametersKHR))
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_av1 (VideoEncodeAV1CapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_av1 (VideoEncodeAV1DpbSlotInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_av1 (VideoEncodeAV1GopRemainingFrameInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_av1 (VideoEncodeAV1ProfileInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_quantization_map (VideoEncodeAV1QuantizationMapCapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_av1 (VideoEncodeAV1RateControlInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_av1 (VideoEncodeAV1SessionCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_av1 (VideoEncodeAV1SessionParametersCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_queue (VideoEncodeCapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_feedback2 (VideoEncodeFeedback2CapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h264 (VideoEncodeH264CapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h264 (VideoEncodeH264DpbSlotInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h264 (VideoEncodeH264GopRemainingFrameInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h264 (VideoEncodeH264ProfileInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_quantization_map (VideoEncodeH264QuantizationMapCapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h264 (VideoEncodeH264RateControlInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h264 (VideoEncodeH264SessionCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h264 (VideoEncodeH264SessionParametersAddInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h264 (VideoEncodeH264SessionParametersCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265CapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265DpbSlotInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265GopRemainingFrameInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265ProfileInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_quantization_map (VideoEncodeH265QuantizationMapCapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265RateControlInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265SessionCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265SessionParametersAddInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265SessionParametersCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_intra_refresh (VideoEncodeIntraRefreshCapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_queue (VideoEncodeQualityLevelInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_quantization_map (VideoEncodeQuantizationMapCapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_quantization_map (VideoEncodeQuantizationMapSessionParametersCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_queue (VideoEncodeRateControlInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_intra_refresh (VideoEncodeSessionIntraRefreshCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_queue (VideoEncodeUsageInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_quantization_map (VideoFormatAV1QuantizationMapPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_quantization_map (VideoFormatH265QuantizationMapPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_quantization_map (VideoFormatQuantizationMapPropertiesKHR)
import Vulkan.Video.Dynamic (VideoInstanceCmds(pVkGetPhysicalDeviceVideoCapabilitiesKHR))
import Vulkan.Video.Dynamic (VideoInstanceCmds(pVkGetPhysicalDeviceVideoFormatPropertiesKHR))
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_intra_refresh (VideoReferenceIntraRefreshInfoKHR)
import Vulkan.Video.Handles (VideoSessionKHR)
import Vulkan.Video.Handles (VideoSessionKHR(..))
import Vulkan.Video.Handles (VideoSessionParametersKHR)
import Vulkan.Video.Handles (VideoSessionParametersKHR(..))
import Vulkan.Exception (VulkanException(..))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_BIND_VIDEO_SESSION_MEMORY_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_IMAGE_CREATE_FLAGS_2_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_IMAGE_USAGE_FLAGS_2_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_FORMAT_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_QUEUE_FAMILY_QUERY_RESULT_STATUS_PROPERTIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_QUEUE_FAMILY_VIDEO_PROPERTIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_BEGIN_CODING_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_CODING_CONTROL_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_AV1_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_AV1_DPB_SLOT_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_AV1_PROFILE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_AV1_SESSION_PARAMETERS_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H264_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H264_DPB_SLOT_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H264_PROFILE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H264_SESSION_PARAMETERS_ADD_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H264_SESSION_PARAMETERS_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H265_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H265_DPB_SLOT_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H265_PROFILE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H265_SESSION_PARAMETERS_ADD_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H265_SESSION_PARAMETERS_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_USAGE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_VP9_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_VP9_PROFILE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_DPB_SLOT_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_GOP_REMAINING_FRAME_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_PROFILE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_QUANTIZATION_MAP_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_RATE_CONTROL_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_SESSION_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_SESSION_PARAMETERS_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_FEEDBACK_2_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_DPB_SLOT_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_GOP_REMAINING_FRAME_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_PROFILE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_QUANTIZATION_MAP_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_RATE_CONTROL_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_ADD_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_DPB_SLOT_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_GOP_REMAINING_FRAME_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_PROFILE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_QUANTIZATION_MAP_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_RATE_CONTROL_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_ADD_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_INTRA_REFRESH_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_QUALITY_LEVEL_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_SESSION_PARAMETERS_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_RATE_CONTROL_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_INTRA_REFRESH_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_USAGE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_END_CODING_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_FORMAT_AV1_QUANTIZATION_MAP_PROPERTIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_FORMAT_H265_QUANTIZATION_MAP_PROPERTIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_FORMAT_PROPERTIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_FORMAT_QUANTIZATION_MAP_PROPERTIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_PICTURE_RESOURCE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_PROFILE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_PROFILE_LIST_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_REFERENCE_INTRA_REFRESH_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_REFERENCE_SLOT_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_SESSION_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_SESSION_MEMORY_REQUIREMENTS_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_SESSION_PARAMETERS_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_SESSION_PARAMETERS_UPDATE_INFO_KHR))
import Vulkan.Core10.Enums.Result (Result(SUCCESS))
foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkGetPhysicalDeviceVideoCapabilitiesKHR
  :: FunPtr (Ptr PhysicalDevice_T -> Ptr (SomeStruct VideoProfileInfoKHR) -> Ptr (SomeStruct VideoCapabilitiesKHR) -> IO Result) -> Ptr PhysicalDevice_T -> Ptr (SomeStruct VideoProfileInfoKHR) -> Ptr (SomeStruct VideoCapabilitiesKHR) -> IO Result

-- | vkGetPhysicalDeviceVideoCapabilitiesKHR - Query video coding
-- capabilities
--
-- = Description
--
-- If the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profiles video profile>
-- described by @pVideoProfile@ is supported by the implementation, then
-- this command returns 'Vulkan.Core10.Enums.Result.SUCCESS' and
-- @pCapabilities@ is filled with the capabilities supported with the
-- specified video profile. Otherwise, one of the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profile-error-codes video-profile-specific error codes>
-- are returned.
--
-- == Valid Usage
--
-- -   #VUID-vkGetPhysicalDeviceVideoCapabilitiesKHR-pVideoProfile-07183#
--     If @pVideoProfile->videoCodecOperation@ specifies a decode
--     operation, then the @pNext@ chain of @pCapabilities@ /must/ include
--     a
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeCapabilitiesKHR'
--     structure
--
-- -   #VUID-vkGetPhysicalDeviceVideoCapabilitiesKHR-pVideoProfile-07184#
--     If @pVideoProfile->videoCodecOperation@ is
--     'VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR', then the @pNext@ chain
--     of @pCapabilities@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264CapabilitiesKHR'
--     structure
--
-- -   #VUID-vkGetPhysicalDeviceVideoCapabilitiesKHR-pVideoProfile-07185#
--     If @pVideoProfile->videoCodecOperation@ is
--     'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR', then the @pNext@ chain
--     of @pCapabilities@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265CapabilitiesKHR'
--     structure
--
-- -   #VUID-vkGetPhysicalDeviceVideoCapabilitiesKHR-pVideoProfile-10792#
--     If @pVideoProfile->videoCodecOperation@ is
--     'VIDEO_CODEC_OPERATION_DECODE_VP9_BIT_KHR', then the @pNext@ chain
--     of @pCapabilities@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_vp9.VideoDecodeVP9CapabilitiesKHR'
--     structure
--
-- -   #VUID-vkGetPhysicalDeviceVideoCapabilitiesKHR-pVideoProfile-09257#
--     If @pVideoProfile->videoCodecOperation@ is
--     'VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR', then the @pNext@ chain
--     of @pCapabilities@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1CapabilitiesKHR'
--     structure
--
-- -   #VUID-vkGetPhysicalDeviceVideoCapabilitiesKHR-pVideoProfile-07186#
--     If @pVideoProfile->videoCodecOperation@ specifies an encode
--     operation, then the @pNext@ chain of @pCapabilities@ /must/ include
--     a
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeCapabilitiesKHR'
--     structure
--
-- -   #VUID-vkGetPhysicalDeviceVideoCapabilitiesKHR-pVideoProfile-07187#
--     If @pVideoProfile->videoCodecOperation@ is
--     'VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR', then the @pNext@ chain
--     of @pCapabilities@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilitiesKHR'
--     structure
--
-- -   #VUID-vkGetPhysicalDeviceVideoCapabilitiesKHR-pVideoProfile-07188#
--     If @pVideoProfile->videoCodecOperation@ is
--     'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR', then the @pNext@ chain
--     of @pCapabilities@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'
--     structure
--
-- -   #VUID-vkGetPhysicalDeviceVideoCapabilitiesKHR-pVideoProfile-10263#
--     If @pVideoProfile->videoCodecOperation@ is
--     'VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR', then the @pNext@ chain
--     of @pCapabilities@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'
--     structure
--
-- -   #VUID-vkGetPhysicalDeviceVideoCapabilitiesKHR-pNext-10921# If the
--     @pNext@ chain of @pVideoProfile@ includes a
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkVideoEncodeProfileRgbConversionInfoVALVE VkVideoEncodeProfileRgbConversionInfoVALVE>
--     structure, then the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-videoEncodeRgbConversion videoEncodeRgbConversion>
--     feature /must/ be supported
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-vkGetPhysicalDeviceVideoCapabilitiesKHR-physicalDevice-parameter#
--     @physicalDevice@ /must/ be a valid
--     'Vulkan.Core10.Handles.PhysicalDevice' handle
--
-- -   #VUID-vkGetPhysicalDeviceVideoCapabilitiesKHR-pVideoProfile-parameter#
--     @pVideoProfile@ /must/ be a valid pointer to a valid
--     'VideoProfileInfoKHR' structure
--
-- -   #VUID-vkGetPhysicalDeviceVideoCapabilitiesKHR-pCapabilities-parameter#
--     @pCapabilities@ /must/ be a valid pointer to a
--     'VideoCapabilitiesKHR' structure
--
-- == Return Codes
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-successcodes Success>]
--
--     -   'Vulkan.Core10.Enums.Result.SUCCESS'
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-errorcodes Failure>]
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_DEVICE_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_HOST_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_UNKNOWN'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VALIDATION_FAILED'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PICTURE_LAYOUT_NOT_SUPPORTED_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PROFILE_CODEC_NOT_SUPPORTED_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PROFILE_FORMAT_NOT_SUPPORTED_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PROFILE_OPERATION_NOT_SUPPORTED_KHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.Handles.PhysicalDevice', 'VideoCapabilitiesKHR',
-- 'VideoProfileInfoKHR'
getPhysicalDeviceVideoCapabilitiesKHR :: forall a b io
                                       . ( Extendss VideoProfileInfoKHR a
                                         , PokeChain a
                                         , Extendss VideoCapabilitiesKHR b
                                         , PokeChain b
                                         , PeekChain b
                                         , MonadIO io )
                                      => -- | @physicalDevice@ is the physical device from which to query the video
                                         -- decode or encode capabilities.
                                         PhysicalDevice
                                      -> -- | @pVideoProfile@ is a pointer to a 'VideoProfileInfoKHR' structure.
                                         (VideoProfileInfoKHR a)
                                      -> io (VideoCapabilitiesKHR b)
getPhysicalDeviceVideoCapabilitiesKHR physicalDevice
                                        videoProfile = liftIO . evalContT $ do
  vkGetPhysicalDeviceVideoCapabilitiesKHRPtr <- lift $ pVkGetPhysicalDeviceVideoCapabilitiesKHR <$> getVideoInstanceCmds (case physicalDevice of PhysicalDevice{instanceCmds} -> instanceCmds)
  lift $ unless (vkGetPhysicalDeviceVideoCapabilitiesKHRPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkGetPhysicalDeviceVideoCapabilitiesKHR is null" Nothing Nothing
  let vkGetPhysicalDeviceVideoCapabilitiesKHR' = mkVkGetPhysicalDeviceVideoCapabilitiesKHR vkGetPhysicalDeviceVideoCapabilitiesKHRPtr
  pVideoProfile <- ContT $ withCStruct (videoProfile)
  pPCapabilities <- ContT (withZeroCStruct @(VideoCapabilitiesKHR _))
  r <- lift $ traceAroundEvent "vkGetPhysicalDeviceVideoCapabilitiesKHR" (vkGetPhysicalDeviceVideoCapabilitiesKHR'
                                                                            (physicalDeviceHandle (physicalDevice))
                                                                            (forgetExtensions pVideoProfile)
                                                                            (forgetExtensions (pPCapabilities)))
  lift $ when (r < SUCCESS) (throwIO (VulkanException r))
  pCapabilities <- lift $ peekCStruct @(VideoCapabilitiesKHR _) pPCapabilities
  pure $ (pCapabilities)


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkGetPhysicalDeviceVideoFormatPropertiesKHR
  :: FunPtr (Ptr PhysicalDevice_T -> Ptr (SomeStruct PhysicalDeviceVideoFormatInfoKHR) -> Ptr Word32 -> Ptr (SomeStruct VideoFormatPropertiesKHR) -> IO Result) -> Ptr PhysicalDevice_T -> Ptr (SomeStruct PhysicalDeviceVideoFormatInfoKHR) -> Ptr Word32 -> Ptr (SomeStruct VideoFormatPropertiesKHR) -> IO Result

-- | vkGetPhysicalDeviceVideoFormatPropertiesKHR - Query supported video
-- decode and encode image formats and capabilities
--
-- = Description
--
-- If @pVideoFormatProperties@ is @NULL@, then the number of video format
-- properties supported for the given @physicalDevice@ is returned in
-- @pVideoFormatPropertyCount@. Otherwise, @pVideoFormatPropertyCount@
-- /must/ point to a variable set by the application to the number of
-- elements in the @pVideoFormatProperties@ array, and on return the
-- variable is overwritten with the number of values actually written to
-- @pVideoFormatProperties@. If the value of @pVideoFormatPropertyCount@ is
-- less than the number of video format properties supported, at most
-- @pVideoFormatPropertyCount@ values will be written to
-- @pVideoFormatProperties@, and 'Vulkan.Core10.Enums.Result.INCOMPLETE'
-- will be returned instead of 'Vulkan.Core10.Enums.Result.SUCCESS', to
-- indicate that not all the available values were returned.
--
-- Video format properties are always queried with respect to a specific
-- set of video profiles. These are specified by chaining the
-- 'VideoProfileListInfoKHR' structure to @pVideoFormatInfo@.
--
-- For most use cases, the images are used by a single video session and a
-- single video profile is provided. For a use case such as video
-- transcoding, where a decode session output image /can/ be used as encode
-- input in one or more encode sessions, multiple video profiles
-- corresponding to the video sessions that will share the image /must/ be
-- provided.
--
-- If any of the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profiles video profiles>
-- specified via 'VideoProfileListInfoKHR'::@pProfiles@ are not supported,
-- then this command returns one of the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profile-error-codes video-profile-specific error codes>.
-- Furthermore, if 'PhysicalDeviceVideoFormatInfoKHR'::@imageUsage@
-- includes any image usage flags not supported by the specified video
-- profiles, then this command returns
-- 'Vulkan.Core10.Enums.Result.ERROR_IMAGE_USAGE_NOT_SUPPORTED_KHR'.
--
-- If the decode capability flags include
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_COINCIDE_BIT_KHR',
-- then querying video format properties that support both decode DPB and
-- output usage /can/ be done by including both
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_DECODE_DPB_BIT_KHR'
-- and
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_DECODE_DST_BIT_KHR'
-- in 'PhysicalDeviceVideoFormatInfoKHR'::@imageUsage@. However, even in
-- this case, querying video format properties with
-- 'PhysicalDeviceVideoFormatInfoKHR'::@imageUsage@ including only
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_DECODE_DPB_BIT_KHR'
-- or
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_DECODE_DST_BIT_KHR'
-- will also return formats supporting both.
--
-- This enables application to be able to query all formats supporting
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_DECODE_DPB_BIT_KHR'
-- and\/or
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_DECODE_DST_BIT_KHR'
-- by just including one of the flags, respectively, regardless of whether
-- the implementation supports
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_COINCIDE_BIT_KHR',
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_DISTINCT_BIT_KHR',
-- or both. This makes enumerating decode DPB and output formats simpler
-- and unified.
--
-- The @imageUsage@ member of the 'PhysicalDeviceVideoFormatInfoKHR'
-- structure specifies the expected video usage flags that the returned
-- video formats /must/ support. Correspondingly, the @imageUsageFlags@
-- member of each 'VideoFormatPropertiesKHR' structure returned will
-- contain at least the same set of image usage flags.
--
-- If the @pNext@ chain includes a
-- 'Vulkan.Extensions.VK_KHR_extended_flags.ImageUsageFlags2CreateInfoKHR'
-- structure, @usage@ from that structure specifies the expected video
-- usage flags instead of 'PhysicalDeviceVideoFormatInfoKHR'::@imageUsage@.
--
-- If the implementation supports using images of a particular format in
-- operations other than video decode\/encode then the @imageUsageFlags@
-- member of the corresponding 'VideoFormatPropertiesKHR' structure
-- returned will include additional image usage flags indicating that.
--
-- For most use cases, only decode or encode related usage flags are going
-- to be specified. For a use case such as transcode, if the image were to
-- be shared between decode and encode session(s), then both decode and
-- encode related usage flags /can/ be set.
--
-- Multiple 'VideoFormatPropertiesKHR' entries /may/ be returned with the
-- same @format@ member with different @componentMapping@, @imageType@, or
-- @imageTiling@ values, as described later.
--
-- If 'PhysicalDeviceVideoFormatInfoKHR'::@imageUsage@ includes
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
-- or
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_EMPHASIS_MAP_BIT_KHR',
-- multiple 'VideoFormatPropertiesKHR' entries /may/ be returned with the
-- same @format@, @componentMapping@, @imageType@, and @imageTiling@ member
-- values, but different @quantizationMapTexelSize@ returned in the
-- 'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoFormatQuantizationMapPropertiesKHR'
-- structure, if one is included in the 'VideoFormatPropertiesKHR'::@pNext@
-- chain, when the queried
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quantization-map quantization map type>
-- supports multiple distinct
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quantization-map-texel-size quantization map texel sizes>.
--
-- In addition, a different set of 'VideoFormatPropertiesKHR' entries /may/
-- be returned depending on the @imageUsage@ member of the
-- 'PhysicalDeviceVideoFormatInfoKHR' structure, even for the same set of
-- video profiles, for example, based on whether encode input, encode DPB,
-- decode output, and\/or decode DPB usage is requested.
--
-- The application /can/ select the parameters returned in the
-- 'VideoFormatPropertiesKHR' entries and use compatible parameters when
-- creating the input, output, and DPB images. The implementation will
-- report all image creation and usage flags that are valid for images used
-- with the requested video profiles but applications /should/ create
-- images only with those that are necessary for the particular use case.
--
-- Before creating an image, the application /can/ obtain the complete set
-- of supported image format features by calling
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceImageFormatProperties2'
-- using parameters derived from the members of one of the reported
-- 'VideoFormatPropertiesKHR' entries and adding the same
-- 'VideoProfileListInfoKHR' structure to the @pNext@ chain of
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceImageFormatInfo2'.
--
-- The following applies to all 'VideoFormatPropertiesKHR' entries returned
-- by 'getPhysicalDeviceVideoFormatPropertiesKHR':
--
-- -   'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFormatProperties2'
--     /must/ succeed when called with 'VideoFormatPropertiesKHR'::@format@
--
-- -   If 'VideoFormatPropertiesKHR'::@imageTiling@ is
--     'Vulkan.Core10.Enums.ImageTiling.IMAGE_TILING_OPTIMAL', then the
--     @optimalTilingFeatures@ returned by
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFormatProperties2'
--     /must/ include all format features required by the image usage flags
--     reported in 'VideoFormatPropertiesKHR'::@imageUsageFlags@ for the
--     format, as indicated in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#format-feature-dependent-usage-flags Format Feature Dependent Usage Flags>
--     section.
--
-- -   If 'VideoFormatPropertiesKHR'::@imageTiling@ is
--     'Vulkan.Core10.Enums.ImageTiling.IMAGE_TILING_LINEAR', then the
--     @linearTilingFeatures@ returned by
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFormatProperties2'
--     /must/ include all format features required by the image usage flags
--     reported in 'VideoFormatPropertiesKHR'::@imageUsageFlags@ for the
--     format, as indicated in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#format-feature-dependent-usage-flags Format Feature Dependent Usage Flags>
--     section.
--
-- -   'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceImageFormatProperties2'
--     /must/ succeed when called with a
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceImageFormatInfo2'
--     structure containing the following information:
--
--     -   The @pNext@ chain including the same 'VideoProfileListInfoKHR'
--         structure used to call
--         'getPhysicalDeviceVideoFormatPropertiesKHR'.
--
--     -   @format@ set to the value of
--         'VideoFormatPropertiesKHR'::@format@.
--
--     -   @type@ set to the value of
--         'VideoFormatPropertiesKHR'::@imageType@.
--
--     -   @tiling@ set to the value of
--         'VideoFormatPropertiesKHR'::@imageTiling@.
--
--     -   @usage@ set to the value of
--         'VideoFormatPropertiesKHR'::@imageUsageFlags@.
--
--     -   @flags@ set to the value of
--         'VideoFormatPropertiesKHR'::@imageCreateFlags@.
--
-- The @componentMapping@ member of 'VideoFormatPropertiesKHR' defines the
-- ordering of the Y′CBCR color channels from the perspective of the video
-- codec operations specified in 'VideoProfileListInfoKHR'. For example, if
-- the implementation produces video decode output with the format
-- 'Vulkan.Core10.Enums.Format.FORMAT_G8_B8R8_2PLANE_420_UNORM' where the
-- blue and red chrominance channels are swapped then the
-- @componentMapping@ member of the corresponding
-- 'VideoFormatPropertiesKHR' structure will have the following member
-- values:
--
-- > components.r = VK_COMPONENT_SWIZZLE_B;        // Cb component
-- > components.g = VK_COMPONENT_SWIZZLE_IDENTITY; // Y component
-- > components.b = VK_COMPONENT_SWIZZLE_R;        // Cr component
-- > components.a = VK_COMPONENT_SWIZZLE_IDENTITY; // unused, defaults to 1.0
--
-- == Valid Usage
--
-- -   #VUID-vkGetPhysicalDeviceVideoFormatPropertiesKHR-pNext-06812# The
--     @pNext@ chain of @pVideoFormatInfo@ /must/ include a
--     'VideoProfileListInfoKHR' structure with @profileCount@ greater than
--     @0@
--
-- -   #VUID-vkGetPhysicalDeviceVideoFormatPropertiesKHR-pNext-10922# If
--     the @pNext@ chain of @pVideoFormatInfo@ includes a
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkVideoEncodeProfileRgbConversionInfoVALVE VkVideoEncodeProfileRgbConversionInfoVALVE>
--     structure, then the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-videoEncodeRgbConversion videoEncodeRgbConversion>
--     feature /must/ be supported
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-vkGetPhysicalDeviceVideoFormatPropertiesKHR-physicalDevice-parameter#
--     @physicalDevice@ /must/ be a valid
--     'Vulkan.Core10.Handles.PhysicalDevice' handle
--
-- -   #VUID-vkGetPhysicalDeviceVideoFormatPropertiesKHR-pVideoFormatInfo-parameter#
--     @pVideoFormatInfo@ /must/ be a valid pointer to a valid
--     'PhysicalDeviceVideoFormatInfoKHR' structure
--
-- -   #VUID-vkGetPhysicalDeviceVideoFormatPropertiesKHR-pVideoFormatPropertyCount-parameter#
--     @pVideoFormatPropertyCount@ /must/ be a valid pointer to a
--     @uint32_t@ value
--
-- -   #VUID-vkGetPhysicalDeviceVideoFormatPropertiesKHR-pVideoFormatProperties-parameter#
--     If the value referenced by @pVideoFormatPropertyCount@ is not @0@,
--     and @pVideoFormatProperties@ is not @NULL@, @pVideoFormatProperties@
--     /must/ be a valid pointer to an array of @pVideoFormatPropertyCount@
--     'VideoFormatPropertiesKHR' structures
--
-- == Return Codes
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-successcodes Success>]
--
--     -   'Vulkan.Core10.Enums.Result.INCOMPLETE'
--
--     -   'Vulkan.Core10.Enums.Result.SUCCESS'
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-errorcodes Failure>]
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_IMAGE_USAGE_NOT_SUPPORTED_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_DEVICE_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_HOST_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_UNKNOWN'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VALIDATION_FAILED'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PICTURE_LAYOUT_NOT_SUPPORTED_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PROFILE_CODEC_NOT_SUPPORTED_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PROFILE_FORMAT_NOT_SUPPORTED_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PROFILE_OPERATION_NOT_SUPPORTED_KHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.Handles.PhysicalDevice',
-- 'PhysicalDeviceVideoFormatInfoKHR', 'VideoFormatPropertiesKHR'
getPhysicalDeviceVideoFormatPropertiesKHR :: forall a b io
                                           . ( Extendss PhysicalDeviceVideoFormatInfoKHR a
                                             , PokeChain a
                                             , Extendss VideoFormatPropertiesKHR b
                                             , PokeChain b
                                             , PeekChain b
                                             , MonadIO io )
                                          => -- | @physicalDevice@ is the physical device from which to query the video
                                             -- format properties.
                                             PhysicalDevice
                                          -> -- | @pVideoFormatInfo@ is a pointer to a 'PhysicalDeviceVideoFormatInfoKHR'
                                             -- structure specifying the usage and video profiles for which supported
                                             -- image formats and capabilities are returned.
                                             (PhysicalDeviceVideoFormatInfoKHR a)
                                          -> io (Result, ("videoFormatProperties" ::: Vector (VideoFormatPropertiesKHR b)))
getPhysicalDeviceVideoFormatPropertiesKHR physicalDevice
                                            videoFormatInfo = liftIO . evalContT $ do
  vkGetPhysicalDeviceVideoFormatPropertiesKHRPtr <- lift $ pVkGetPhysicalDeviceVideoFormatPropertiesKHR <$> getVideoInstanceCmds (case physicalDevice of PhysicalDevice{instanceCmds} -> instanceCmds)
  lift $ unless (vkGetPhysicalDeviceVideoFormatPropertiesKHRPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkGetPhysicalDeviceVideoFormatPropertiesKHR is null" Nothing Nothing
  let vkGetPhysicalDeviceVideoFormatPropertiesKHR' = mkVkGetPhysicalDeviceVideoFormatPropertiesKHR vkGetPhysicalDeviceVideoFormatPropertiesKHRPtr
  let physicalDevice' = physicalDeviceHandle (physicalDevice)
  pVideoFormatInfo <- ContT $ withCStruct (videoFormatInfo)
  let x9 = forgetExtensions pVideoFormatInfo
  pPVideoFormatPropertyCount <- ContT $ bracket (callocBytes @Word32 4) free
  r <- lift $ traceAroundEvent "vkGetPhysicalDeviceVideoFormatPropertiesKHR" (vkGetPhysicalDeviceVideoFormatPropertiesKHR'
                                                                                physicalDevice'
                                                                                x9
                                                                                (pPVideoFormatPropertyCount)
                                                                                (forgetExtensions (nullPtr)))
  lift $ when (r < SUCCESS) (throwIO (VulkanException r))
  pVideoFormatPropertyCount <- lift $ peek @Word32 pPVideoFormatPropertyCount
  pPVideoFormatProperties <- ContT $ bracket (callocBytes @(VideoFormatPropertiesKHR _) ((fromIntegral (pVideoFormatPropertyCount)) * 56)) free
  _ <- traverse (\i -> ContT $ pokeZeroCStruct (pPVideoFormatProperties `advancePtrBytes` (i * 56) :: Ptr (VideoFormatPropertiesKHR _)) . ($ ())) [0..(fromIntegral (pVideoFormatPropertyCount)) - 1]
  r' <- lift $ traceAroundEvent "vkGetPhysicalDeviceVideoFormatPropertiesKHR" (vkGetPhysicalDeviceVideoFormatPropertiesKHR'
                                                                                 physicalDevice'
                                                                                 x9
                                                                                 (pPVideoFormatPropertyCount)
                                                                                 (forgetExtensions ((pPVideoFormatProperties))))
  lift $ when (r' < SUCCESS) (throwIO (VulkanException r'))
  pVideoFormatPropertyCount' <- lift $ peek @Word32 pPVideoFormatPropertyCount
  pVideoFormatProperties' <- lift $ generateM (fromIntegral (pVideoFormatPropertyCount')) (\i -> peekCStruct @(VideoFormatPropertiesKHR _) (((pPVideoFormatProperties) `advancePtrBytes` (56 * (i)) :: Ptr (VideoFormatPropertiesKHR _))))
  pure $ ((r'), pVideoFormatProperties')


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkCreateVideoSessionKHR
  :: FunPtr (Ptr Device_T -> Ptr (SomeStruct VideoSessionCreateInfoKHR) -> Ptr AllocationCallbacks -> Ptr VideoSessionKHR -> IO Result) -> Ptr Device_T -> Ptr (SomeStruct VideoSessionCreateInfoKHR) -> Ptr AllocationCallbacks -> Ptr VideoSessionKHR -> IO Result

-- | vkCreateVideoSessionKHR - Creates a video session object
--
-- = Description
--
-- The resulting video session object is said to be created with the video
-- codec operation specified in
-- @pCreateInfo->pVideoProfile->videoCodecOperation@.
--
-- The name and version of the codec-specific Video Std header to be used
-- with the video session is specified by the
-- 'Vulkan.Core10.ExtensionDiscovery.ExtensionProperties' structure pointed
-- to by @pCreateInfo->pStdHeaderVersion@. If a non-existent or unsupported
-- Video Std header version is specified in
-- @pCreateInfo->pStdHeaderVersion->specVersion@, then this command returns
-- 'Vulkan.Core10.Enums.Result.ERROR_VIDEO_STD_VERSION_NOT_SUPPORTED_KHR'.
--
-- Video session objects are created in /uninitialized/ state. In order to
-- transition the video session into /initial/ state, the application
-- /must/ issue a 'cmdControlVideoCodingKHR' command with
-- 'VideoCodingControlInfoKHR'::@flags@ including
-- 'VIDEO_CODING_CONTROL_RESET_BIT_KHR'.
--
-- Video session objects also maintain the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-state-and-backing-store state>
-- of the DPB. The number of DPB slots usable with the created video
-- session is specified in @pCreateInfo->maxDpbSlots@, and each slot is
-- initially in the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states inactive state>.
--
-- Each
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
-- maintained by the created video session /can/ refer to a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reference-picture reference picture>
-- representing a video frame.
--
-- In addition, if the @videoCodecOperation@ member of the
-- 'VideoProfileInfoKHR' structure pointed to by
-- @pCreateInfo->pVideoProfile@ is
-- 'VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR' and the @pictureLayout@
-- member of the
-- 'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264ProfileInfoKHR'
-- structure provided in the 'VideoProfileInfoKHR'::@pNext@ chain is not
-- 'Vulkan.Extensions.VK_KHR_video_decode_h264.VIDEO_DECODE_H264_PICTURE_LAYOUT_PROGRESSIVE_KHR',
-- then the created video session supports /interlaced/ frames and each
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
-- maintained by the created video session /can/ instead refer to separate
-- top field and bottom field
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reference-picture reference pictures>
-- that together /can/ represent a full video frame. In this case, it is up
-- to the application, driven by the video content, whether it associates
-- any individual DPB slot with separate top and\/or bottom field pictures
-- or a single picture representing a full frame.
--
-- The created video session /can/ be used to perform video coding
-- operations using video frames up to the maximum size specified in
-- @pCreateInfo->maxCodedExtent@. The minimum frame size allowed is
-- implicitly derived from 'VideoCapabilitiesKHR'::@minCodedExtent@, as
-- returned by 'getPhysicalDeviceVideoCapabilitiesKHR' for the video
-- profile specified by @pCreateInfo->pVideoProfile@. Accordingly, the
-- created video session is said to be created with a @minCodedExtent@
-- equal to that.
--
-- In case of video session objects created with a video encode operation,
-- implementations /may/ return the
-- 'Vulkan.Core10.Enums.Result.ERROR_INVALID_VIDEO_STD_PARAMETERS_KHR'
-- error if any of the specified Video Std parameters do not adhere to the
-- syntactic or semantic requirements of the used video compression
-- standard, or if values derived from parameters according to the rules
-- defined by the used video compression standard do not adhere to the
-- capabilities of the video compression standard or the implementation.
--
-- Applications /should/ not rely on the
-- 'Vulkan.Core10.Enums.Result.ERROR_INVALID_VIDEO_STD_PARAMETERS_KHR'
-- error being returned by any command as a means to verify Video Std
-- parameters, as implementations are not required to report the error in
-- any specific set of cases.
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-vkCreateVideoSessionKHR-device-parameter# @device@ /must/ be a
--     valid 'Vulkan.Core10.Handles.Device' handle
--
-- -   #VUID-vkCreateVideoSessionKHR-pCreateInfo-parameter# @pCreateInfo@
--     /must/ be a valid pointer to a valid 'VideoSessionCreateInfoKHR'
--     structure
--
-- -   #VUID-vkCreateVideoSessionKHR-pAllocator-parameter# If @pAllocator@
--     is not @NULL@, @pAllocator@ /must/ be a valid pointer to a valid
--     'Vulkan.Core10.AllocationCallbacks.AllocationCallbacks' structure
--
-- -   #VUID-vkCreateVideoSessionKHR-pVideoSession-parameter#
--     @pVideoSession@ /must/ be a valid pointer to a
--     'Vulkan.Video.Handles.VideoSessionKHR' handle
--
-- -   #VUID-vkCreateVideoSessionKHR-device-queuecount# The device /must/
--     have been created with at least @1@ queue
--
-- == Return Codes
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-successcodes Success>]
--
--     -   'Vulkan.Core10.Enums.Result.SUCCESS'
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-errorcodes Failure>]
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_INITIALIZATION_FAILED'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_INVALID_VIDEO_STD_PARAMETERS_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_DEVICE_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_HOST_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_UNKNOWN'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VALIDATION_FAILED'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_STD_VERSION_NOT_SUPPORTED_KHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.AllocationCallbacks.AllocationCallbacks',
-- 'Vulkan.Core10.Handles.Device', 'VideoSessionCreateInfoKHR',
-- 'Vulkan.Video.Handles.VideoSessionKHR'
createVideoSessionKHR :: forall a io
                       . ( Extendss VideoSessionCreateInfoKHR a
                         , PokeChain a
                         , MonadIO io )
                      => -- | @device@ is the logical device that creates the video session.
                         Device
                      -> -- | @pCreateInfo@ is a pointer to a 'VideoSessionCreateInfoKHR' structure
                         -- containing parameters to be used to create the video session.
                         (VideoSessionCreateInfoKHR a)
                      -> -- | @pAllocator@ controls host memory allocation as described in the
                         -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#memory-allocation Memory Allocation>
                         -- chapter.
                         ("allocator" ::: Maybe AllocationCallbacks)
                      -> io (VideoSessionKHR)
createVideoSessionKHR device createInfo allocator = liftIO . evalContT $ do
  vkCreateVideoSessionKHRPtr <- lift $ pVkCreateVideoSessionKHR <$> getVideoDeviceCmds (case device of Device{deviceCmds} -> deviceCmds)
  lift $ unless (vkCreateVideoSessionKHRPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkCreateVideoSessionKHR is null" Nothing Nothing
  let vkCreateVideoSessionKHR' = mkVkCreateVideoSessionKHR vkCreateVideoSessionKHRPtr
  pCreateInfo <- ContT $ withCStruct (createInfo)
  pAllocator <- case (allocator) of
    Nothing -> pure nullPtr
    Just j -> ContT $ withCStruct (j)
  pPVideoSession <- ContT $ bracket (callocBytes @VideoSessionKHR 8) free
  r <- lift $ traceAroundEvent "vkCreateVideoSessionKHR" (vkCreateVideoSessionKHR'
                                                            (deviceHandle (device))
                                                            (forgetExtensions pCreateInfo)
                                                            pAllocator
                                                            (pPVideoSession))
  lift $ when (r < SUCCESS) (throwIO (VulkanException r))
  pVideoSession <- lift $ peek @VideoSessionKHR pPVideoSession
  pure $ (pVideoSession)

-- | A convenience wrapper to make a compatible pair of calls to
-- 'createVideoSessionKHR' and 'destroyVideoSessionKHR'
--
-- To ensure that 'destroyVideoSessionKHR' is always called: pass
-- 'Control.Exception.bracket' (or the allocate function from your
-- favourite resource management library) as the last argument.
-- To just extract the pair pass '(,)' as the last argument.
--
withVideoSessionKHR :: forall a io r . (Extendss VideoSessionCreateInfoKHR a, PokeChain a, MonadIO io) => Device -> VideoSessionCreateInfoKHR a -> Maybe AllocationCallbacks -> (io VideoSessionKHR -> (VideoSessionKHR -> io ()) -> r) -> r
withVideoSessionKHR device pCreateInfo pAllocator b =
  b (createVideoSessionKHR device pCreateInfo pAllocator)
    (\(o0) -> destroyVideoSessionKHR device o0 pAllocator)


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkDestroyVideoSessionKHR
  :: FunPtr (Ptr Device_T -> VideoSessionKHR -> Ptr AllocationCallbacks -> IO ()) -> Ptr Device_T -> VideoSessionKHR -> Ptr AllocationCallbacks -> IO ()

-- | vkDestroyVideoSessionKHR - Destroy video session object
--
-- == Valid Usage
--
-- -   #VUID-vkDestroyVideoSessionKHR-videoSession-07192# All submitted
--     commands that refer to @videoSession@ /must/ have completed
--     execution
--
-- -   #VUID-vkDestroyVideoSessionKHR-videoSession-07193# If
--     'Vulkan.Core10.AllocationCallbacks.AllocationCallbacks' were
--     provided when @videoSession@ was created, a compatible set of
--     callbacks /must/ be provided here
--
-- -   #VUID-vkDestroyVideoSessionKHR-videoSession-07194# If no
--     'Vulkan.Core10.AllocationCallbacks.AllocationCallbacks' were
--     provided when @videoSession@ was created, @pAllocator@ /must/ be
--     @NULL@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-vkDestroyVideoSessionKHR-device-parameter# @device@ /must/ be
--     a valid 'Vulkan.Core10.Handles.Device' handle
--
-- -   #VUID-vkDestroyVideoSessionKHR-videoSession-parameter# If
--     @videoSession@ is not 'Vulkan.Core10.APIConstants.NULL_HANDLE',
--     @videoSession@ /must/ be a valid
--     'Vulkan.Video.Handles.VideoSessionKHR' handle
--
-- -   #VUID-vkDestroyVideoSessionKHR-pAllocator-parameter# If @pAllocator@
--     is not @NULL@, @pAllocator@ /must/ be a valid pointer to a valid
--     'Vulkan.Core10.AllocationCallbacks.AllocationCallbacks' structure
--
-- -   #VUID-vkDestroyVideoSessionKHR-videoSession-parent# If
--     @videoSession@ is a valid handle, it /must/ have been created,
--     allocated, or retrieved from @device@
--
-- == Host Synchronization
--
-- -   Host access to @videoSession@ /must/ be externally synchronized
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.AllocationCallbacks.AllocationCallbacks',
-- 'Vulkan.Core10.Handles.Device', 'Vulkan.Video.Handles.VideoSessionKHR'
destroyVideoSessionKHR :: forall io
                        . (MonadIO io)
                       => -- | @device@ is the logical device that destroys the video session.
                          Device
                       -> -- | @videoSession@ is the video session to destroy.
                          VideoSessionKHR
                       -> -- | @pAllocator@ controls host memory allocation as described in the
                          -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#memory-allocation Memory Allocation>
                          -- chapter.
                          ("allocator" ::: Maybe AllocationCallbacks)
                       -> io ()
destroyVideoSessionKHR device videoSession allocator = liftIO . evalContT $ do
  vkDestroyVideoSessionKHRPtr <- lift $ pVkDestroyVideoSessionKHR <$> getVideoDeviceCmds (case device of Device{deviceCmds} -> deviceCmds)
  lift $ unless (vkDestroyVideoSessionKHRPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkDestroyVideoSessionKHR is null" Nothing Nothing
  let vkDestroyVideoSessionKHR' = mkVkDestroyVideoSessionKHR vkDestroyVideoSessionKHRPtr
  pAllocator <- case (allocator) of
    Nothing -> pure nullPtr
    Just j -> ContT $ withCStruct (j)
  lift $ traceAroundEvent "vkDestroyVideoSessionKHR" (vkDestroyVideoSessionKHR'
                                                        (deviceHandle (device))
                                                        (videoSession)
                                                        pAllocator)
  pure $ ()


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkCreateVideoSessionParametersKHR
  :: FunPtr (Ptr Device_T -> Ptr (SomeStruct VideoSessionParametersCreateInfoKHR) -> Ptr AllocationCallbacks -> Ptr VideoSessionParametersKHR -> IO Result) -> Ptr Device_T -> Ptr (SomeStruct VideoSessionParametersCreateInfoKHR) -> Ptr AllocationCallbacks -> Ptr VideoSessionParametersKHR -> IO Result

-- | vkCreateVideoSessionParametersKHR - Creates video session parameters
-- object
--
-- = Description
--
-- The resulting video session parameters object is said to be created with
-- the video codec operation @pCreateInfo->videoSession@ was created with.
--
-- Video session parameters objects created with an encode operation are
-- always created with respect to a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quality-level video encode quality level>.
-- By default, the created video session parameters objects are created
-- with quality level zero, unless otherwise specified by including a
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeQualityLevelInfoKHR'
-- structure in the @pCreateInfo->pNext@ chain, in which case the video
-- session parameters object is created with the quality level specified in
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeQualityLevelInfoKHR'::@qualityLevel@.
--
-- If @pCreateInfo->videoSessionParametersTemplate@ is not
-- 'Vulkan.Core10.APIConstants.NULL_HANDLE', then it will be used as a
-- template for constructing the new video session parameters object. This
-- happens by first adding any parameters according to the additional
-- creation parameters provided in the @pCreateInfo->pNext@ chain, followed
-- by adding any parameters from the template object that have a key that
-- does not match the key of any of the already added parameters.
--
-- For video session parameters objects created with an encode operation,
-- the template object specified in
-- @pCreateInfo->videoSessionParametersTemplate@ /must/ have been created
-- with the same
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quality-level video encode quality level>
-- as the newly created object.
--
-- This means that codec-specific parameters stored in video session
-- parameters objects /can/ only be reused across different video encode
-- quality levels by re-specifying them, as previously created video
-- session parameters against other quality levels /cannot/ be used as
-- template because the original codec-specific parameters (before the
-- implementation /may/ have applied
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-overrides parameter overrides>)
-- /may/ no longer be available in them for the purposes of constructing
-- the derived object.
--
-- Video session parameters objects are only compatible with
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quantization-map quantization maps>
-- if they are created with @pCreateInfo->flags@ including
-- 'VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR'.
--
-- Video session parameters objects created with
-- 'VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR'
-- against a video session object that was created with
-- 'VIDEO_SESSION_CREATE_ALLOW_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR' or
-- 'VIDEO_SESSION_CREATE_ALLOW_ENCODE_EMPHASIS_MAP_BIT_KHR' are created
-- with a specific compatible
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quantization-map-texel-size quantization map texel size>
-- specified in the @quantizationMapTexelSize@ member of the
-- 'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapSessionParametersCreateInfoKHR'
-- structure included in the @pNext@ chain of @pCreateInfo@.
--
-- This means that the quantization map texel size that such a video
-- session parameters object is compatible with is fixed for the lifetime
-- of the object. Applications have to create separate video session
-- parameters objects to use different quantization map texel sizes with a
-- single video session object. This is necessary because the used
-- quantization map texel size may affect the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-overrides parameter overrides>
-- the implementation has to perform and thus the final values of the used
-- codec-specific parameters.
--
-- For video session parameters objects created with
-- 'VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR',
-- the template object specified in
-- @pCreateInfo->videoSessionParametersTemplate@ /must/ also have been
-- created with
-- 'VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR'
-- and the same compatible
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quantization-map-texel-size quantization map texel size>
-- specified in
-- 'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapSessionParametersCreateInfoKHR'::@quantizationMapTexelSize@.
--
-- This means that codec-specific parameters stored in video session
-- parameters objects /can/ only be reused with different quantization map
-- texel sizes by re-specifying them, as previously created video session
-- parameters against other quantization map texel sizes /cannot/ be used
-- as template because the original codec-specific parameters (before the
-- implementation /may/ have applied
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-overrides parameter overrides>)
-- /may/ no longer be available in them for the purposes of constructing
-- the derived object.
--
-- For video session parameters objects created without
-- 'VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR',
-- the template object specified in
-- @pCreateInfo->videoSessionParametersTemplate@ /must/ also have been
-- created without
-- 'VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR'.
--
-- If @pCreateInfo->videoSession@ was created with the video codec
-- operation 'VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR', then the created
-- video session parameters object will initially contain the following
-- sets of parameter entries:
--
-- -   'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' structures
--     representing
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-sps H.264 SPS>
--     entries, as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersCreateInfoKHR'
--         structure provided in the @pCreateInfo->pNext@ chain is not
--         @NULL@, then the set of
--         'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' entries
--         specified in @pParametersAddInfo->pStdSPSs@ are added first;
--
--     -   If @pCreateInfo->videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' entry
--         stored in it is copied to the created video session parameters
--         object if the created object does not already contain such an
--         entry with the same @seq_parameter_set_id@.
--
-- -   'Vulkan.Video.H264.StdVideoH264PictureParameterSet' structures
--     representing
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-pps H.264 PPS>
--     entries, as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersCreateInfoKHR'
--         structure provided in the @pCreateInfo->pNext@ chain is not
--         @NULL@, then the set of
--         'Vulkan.Video.H264.StdVideoH264PictureParameterSet' entries
--         specified in @pParametersAddInfo->pStdPPSs@ are added first;
--
--     -   If @pCreateInfo->videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H264.StdVideoH264PictureParameterSet' entry stored
--         in it is copied to the created video session parameters object
--         if the created object does not already contain such an entry
--         with the same @seq_parameter_set_id@ and @pic_parameter_set_id@.
--
-- If @pCreateInfo->videoSession@ was created with the video codec
-- operation 'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR', then the created
-- video session parameters object will initially contain the following
-- sets of parameter entries:
--
-- -   'Vulkan.Video.H265.StdVideoH265VideoParameterSet' structures
--     representing
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-vps H.265 VPS>
--     entries, as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersCreateInfoKHR'
--         structure provided in the @pCreateInfo->pNext@ chain is not
--         @NULL@, then the set of
--         'Vulkan.Video.H265.StdVideoH265VideoParameterSet' entries
--         specified in @pParametersAddInfo->pStdVPSs@ are added first;
--
--     -   If @pCreateInfo->videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H265.StdVideoH265VideoParameterSet' entry stored
--         in it is copied to the created video session parameters object
--         if the created object does not already contain such an entry
--         with the same @vps_video_parameter_set_id@.
--
-- -   'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' structures
--     representing
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-sps H.265 SPS>
--     entries, as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersCreateInfoKHR'
--         structure provided in the @pCreateInfo->pNext@ chain is not
--         @NULL@, then the set of
--         'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' entries
--         specified in @pParametersAddInfo->pStdSPSs@ are added first;
--
--     -   If @pCreateInfo->videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' entry
--         stored in it is copied to the created video session parameters
--         object if the created object does not already contain such an
--         entry with the same @sps_video_parameter_set_id@ and
--         @sps_seq_parameter_set_id@.
--
-- -   'Vulkan.Video.H265.StdVideoH265PictureParameterSet' structures
--     representing
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-pps H.265 PPS>
--     entries, as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersCreateInfoKHR'
--         structure provided in the @pCreateInfo->pNext@ chain is not
--         @NULL@, then the set of
--         'Vulkan.Video.H265.StdVideoH265PictureParameterSet' entries
--         specified in @pParametersAddInfo->pStdPPSs@ are added first;
--
--     -   If @pCreateInfo->videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H265.StdVideoH265PictureParameterSet' entry stored
--         in it is copied to the created video session parameters object
--         if the created object does not already contain such an entry
--         with the same @sps_video_parameter_set_id@,
--         @pps_seq_parameter_set_id@, and @pps_pic_parameter_set_id@.
--
-- If @pCreateInfo->videoSession@ was created with the video codec
-- operation 'VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR', then the created
-- video session parameters object will contain a single
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-sequence-header AV1 sequence header>
-- represented by a 'Vulkan.Video.AV1.StdVideoAV1SequenceHeader' structure
-- specified through the @pStdSequenceHeader@ member of the
-- 'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1SessionParametersCreateInfoKHR'
-- structure provided in the @pCreateInfo->pNext@ chain. As such video
-- session parameters objects /can/ only contain a single
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-sequence-header AV1 sequence header>,
-- it is not possible to use a previously created object as a template or
-- subsequently update the created video session parameters object.
--
-- If @pCreateInfo->videoSession@ was created with the video codec
-- operation 'VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR', then the created
-- video session parameters object will initially contain the following
-- sets of parameter entries:
--
-- -   'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' structures
--     representing
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-sps H.264 SPS>
--     entries, as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersCreateInfoKHR'
--         structure provided in the @pCreateInfo->pNext@ chain is not
--         @NULL@, then the set of
--         'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' entries
--         specified in @pParametersAddInfo->pStdSPSs@ are added first;
--
--     -   If @pCreateInfo->videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' entry
--         stored in it is copied to the created video session parameters
--         object if the created object does not already contain such an
--         entry with the same @seq_parameter_set_id@.
--
-- -   'Vulkan.Video.H264.StdVideoH264PictureParameterSet' structures
--     representing
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps H.264 PPS>
--     entries, as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersCreateInfoKHR'
--         structure provided in the @pCreateInfo->pNext@ chain is not
--         @NULL@, then the set of
--         'Vulkan.Video.H264.StdVideoH264PictureParameterSet' entries
--         specified in @pParametersAddInfo->pStdPPSs@ are added first;
--
--     -   If @pCreateInfo->videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H264.StdVideoH264PictureParameterSet' entry stored
--         in it is copied to the created video session parameters object
--         if the created object does not already contain such an entry
--         with the same @seq_parameter_set_id@ and @pic_parameter_set_id@.
--
-- If @pCreateInfo->videoSession@ was created with the video codec
-- operation 'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR', then the created
-- video session parameters object will initially contain the following
-- sets of parameter entries:
--
-- -   'Vulkan.Video.H265.StdVideoH265VideoParameterSet' structures
--     representing
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-vps H.265 VPS>
--     entries, as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersCreateInfoKHR'
--         structure provided in the @pCreateInfo->pNext@ chain is not
--         @NULL@, then the set of
--         'Vulkan.Video.H265.StdVideoH265VideoParameterSet' entries
--         specified in @pParametersAddInfo->pStdVPSs@ are added first;
--
--     -   If @pCreateInfo->videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H265.StdVideoH265VideoParameterSet' entry stored
--         in it is copied to the created video session parameters object
--         if the created object does not already contain such an entry
--         with the same @vps_video_parameter_set_id@.
--
-- -   'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' structures
--     representing
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-sps H.265 SPS>
--     entries, as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersCreateInfoKHR'
--         structure provided in the @pCreateInfo->pNext@ chain is not
--         @NULL@, then the set of
--         'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' entries
--         specified in @pParametersAddInfo->pStdSPSs@ are added first;
--
--     -   If @pCreateInfo->videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' entry
--         stored in it is copied to the created video session parameters
--         object if the created object does not already contain such an
--         entry with the same @sps_video_parameter_set_id@ and
--         @sps_seq_parameter_set_id@.
--
-- -   'Vulkan.Video.H265.StdVideoH265PictureParameterSet' structures
--     representing
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps H.265 PPS>
--     entries, as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersCreateInfoKHR'
--         structure provided in the @pCreateInfo->pNext@ chain is not
--         @NULL@, then the set of
--         'Vulkan.Video.H265.StdVideoH265PictureParameterSet' entries
--         specified in @pParametersAddInfo->pStdPPSs@ are added first;
--
--     -   If @pCreateInfo->videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H265.StdVideoH265PictureParameterSet' entry stored
--         in it is copied to the created video session parameters object
--         if the created object does not already contain such an entry
--         with the same @sps_video_parameter_set_id@,
--         @pps_seq_parameter_set_id@, and @pps_pic_parameter_set_id@.
--
-- If @pCreateInfo->videoSession@ was created with the video codec
-- operation 'VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR', then the created
-- video session parameters object will contain a single
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-sequence-header AV1 sequence header>
-- specified through the members of the
-- 'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1SessionParametersCreateInfoKHR'
-- structure provided in the @pCreateInfo->pNext@ chain. As such video
-- session parameters objects /can/ only contain a single
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-sequence-header AV1 sequence header>,
-- it is not possible to use a previously created object as a template or
-- subsequently update the created video session parameters object.
--
-- In case of video session parameters objects created with a video encode
-- operation, implementations /may/ return the
-- 'Vulkan.Core10.Enums.Result.ERROR_INVALID_VIDEO_STD_PARAMETERS_KHR'
-- error if any of the specified Video Std parameters do not adhere to the
-- syntactic or semantic requirements of the used video compression
-- standard, or if values derived from parameters according to the rules
-- defined by the used video compression standard do not adhere to the
-- capabilities of the video compression standard or the implementation.
--
-- Applications /should/ not rely on the
-- 'Vulkan.Core10.Enums.Result.ERROR_INVALID_VIDEO_STD_PARAMETERS_KHR'
-- error being returned by any command as a means to verify Video Std
-- parameters, as implementations are not required to report the error in
-- any specific set of cases.
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-vkCreateVideoSessionParametersKHR-device-parameter# @device@
--     /must/ be a valid 'Vulkan.Core10.Handles.Device' handle
--
-- -   #VUID-vkCreateVideoSessionParametersKHR-pCreateInfo-parameter#
--     @pCreateInfo@ /must/ be a valid pointer to a valid
--     'VideoSessionParametersCreateInfoKHR' structure
--
-- -   #VUID-vkCreateVideoSessionParametersKHR-pAllocator-parameter# If
--     @pAllocator@ is not @NULL@, @pAllocator@ /must/ be a valid pointer
--     to a valid 'Vulkan.Core10.AllocationCallbacks.AllocationCallbacks'
--     structure
--
-- -   #VUID-vkCreateVideoSessionParametersKHR-pVideoSessionParameters-parameter#
--     @pVideoSessionParameters@ /must/ be a valid pointer to a
--     'Vulkan.Video.Handles.VideoSessionParametersKHR' handle
--
-- -   #VUID-vkCreateVideoSessionParametersKHR-device-queuecount# The
--     device /must/ have been created with at least @1@ queue
--
-- == Return Codes
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-successcodes Success>]
--
--     -   'Vulkan.Core10.Enums.Result.SUCCESS'
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-errorcodes Failure>]
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_INITIALIZATION_FAILED'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_INVALID_VIDEO_STD_PARAMETERS_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_DEVICE_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_HOST_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_UNKNOWN'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VALIDATION_FAILED'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.AllocationCallbacks.AllocationCallbacks',
-- 'Vulkan.Core10.Handles.Device', 'VideoSessionParametersCreateInfoKHR',
-- 'Vulkan.Video.Handles.VideoSessionParametersKHR'
createVideoSessionParametersKHR :: forall a io
                                 . ( Extendss VideoSessionParametersCreateInfoKHR a
                                   , PokeChain a
                                   , MonadIO io )
                                => -- | @device@ is the logical device that creates the video session parameters
                                   -- object.
                                   Device
                                -> -- | @pCreateInfo@ is a pointer to 'VideoSessionParametersCreateInfoKHR'
                                   -- structure containing parameters to be used to create the video session
                                   -- parameters object.
                                   (VideoSessionParametersCreateInfoKHR a)
                                -> -- | @pAllocator@ controls host memory allocation as described in the
                                   -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#memory-allocation Memory Allocation>
                                   -- chapter.
                                   ("allocator" ::: Maybe AllocationCallbacks)
                                -> io (VideoSessionParametersKHR)
createVideoSessionParametersKHR device
                                  createInfo
                                  allocator = liftIO . evalContT $ do
  vkCreateVideoSessionParametersKHRPtr <- lift $ pVkCreateVideoSessionParametersKHR <$> getVideoDeviceCmds (case device of Device{deviceCmds} -> deviceCmds)
  lift $ unless (vkCreateVideoSessionParametersKHRPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkCreateVideoSessionParametersKHR is null" Nothing Nothing
  let vkCreateVideoSessionParametersKHR' = mkVkCreateVideoSessionParametersKHR vkCreateVideoSessionParametersKHRPtr
  pCreateInfo <- ContT $ withCStruct (createInfo)
  pAllocator <- case (allocator) of
    Nothing -> pure nullPtr
    Just j -> ContT $ withCStruct (j)
  pPVideoSessionParameters <- ContT $ bracket (callocBytes @VideoSessionParametersKHR 8) free
  r <- lift $ traceAroundEvent "vkCreateVideoSessionParametersKHR" (vkCreateVideoSessionParametersKHR'
                                                                      (deviceHandle (device))
                                                                      (forgetExtensions pCreateInfo)
                                                                      pAllocator
                                                                      (pPVideoSessionParameters))
  lift $ when (r < SUCCESS) (throwIO (VulkanException r))
  pVideoSessionParameters <- lift $ peek @VideoSessionParametersKHR pPVideoSessionParameters
  pure $ (pVideoSessionParameters)

-- | A convenience wrapper to make a compatible pair of calls to
-- 'createVideoSessionParametersKHR' and 'destroyVideoSessionParametersKHR'
--
-- To ensure that 'destroyVideoSessionParametersKHR' is always called: pass
-- 'Control.Exception.bracket' (or the allocate function from your
-- favourite resource management library) as the last argument.
-- To just extract the pair pass '(,)' as the last argument.
--
withVideoSessionParametersKHR :: forall a io r . (Extendss VideoSessionParametersCreateInfoKHR a, PokeChain a, MonadIO io) => Device -> VideoSessionParametersCreateInfoKHR a -> Maybe AllocationCallbacks -> (io VideoSessionParametersKHR -> (VideoSessionParametersKHR -> io ()) -> r) -> r
withVideoSessionParametersKHR device pCreateInfo pAllocator b =
  b (createVideoSessionParametersKHR device pCreateInfo pAllocator)
    (\(o0) -> destroyVideoSessionParametersKHR device o0 pAllocator)


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkUpdateVideoSessionParametersKHR
  :: FunPtr (Ptr Device_T -> VideoSessionParametersKHR -> Ptr (SomeStruct VideoSessionParametersUpdateInfoKHR) -> IO Result) -> Ptr Device_T -> VideoSessionParametersKHR -> Ptr (SomeStruct VideoSessionParametersUpdateInfoKHR) -> IO Result

-- | vkUpdateVideoSessionParametersKHR - Update video session parameters
-- object
--
-- = Description
--
-- After a successful call to this command, the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-parameters update sequence counter>
-- of @videoSessionParameters@ is changed to the value specified in
-- @pUpdateInfo->updateSequenceCount@.
--
-- As each update issued to a video session parameters object needs to
-- specify the next available update sequence count value, concurrent
-- updates of the same video session parameters object are inherently
-- disallowed. However, recording video coding operations to command
-- buffers referring to parameters previously added to the video session
-- parameters object is allowed, even if there is a concurrent update in
-- progress adding some new entries to the object.
--
-- If @videoSessionParameters@ was created with the video codec operation
-- 'VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR' and the @pUpdateInfo->pNext@
-- chain includes a
-- 'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersAddInfoKHR'
-- structure, then this command adds the following parameter entries to
-- @videoSessionParameters@:
--
-- -   The
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-sps H.264 SPS>
--     entries specified in
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersAddInfoKHR'::@pStdSPSs@.
--
-- -   The
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-pps H.264 PPS>
--     entries specified in
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersAddInfoKHR'::@pStdPPSs@.
--
-- If @videoSessionParameters@ was created with the video codec operation
-- 'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR' and the @pUpdateInfo->pNext@
-- chain includes a
-- 'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersAddInfoKHR'
-- structure, then this command adds the following parameter entries to
-- @videoSessionParameters@:
--
-- -   The
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-vps H.265 VPS>
--     entries specified in
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersAddInfoKHR'::@pStdVPSs@.
--
-- -   The
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-sps H.265 SPS>
--     entries specified in
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersAddInfoKHR'::@pStdSPSs@.
--
-- -   The
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-pps H.265 PPS>
--     entries specified in
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersAddInfoKHR'::@pStdPPSs@.
--
-- If @videoSessionParameters@ was created with the video codec operation
-- 'VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR' and the @pUpdateInfo->pNext@
-- chain includes a
-- 'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersAddInfoKHR'
-- structure, then this command adds the following parameter entries to
-- @videoSessionParameters@:
--
-- -   The
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-sps H.264 SPS>
--     entries specified in
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersAddInfoKHR'::@pStdSPSs@.
--
-- -   The
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps H.264 PPS>
--     entries specified in
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersAddInfoKHR'::@pStdPPSs@.
--
-- If @videoSessionParameters@ was created with the video codec operation
-- 'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR' and the @pUpdateInfo->pNext@
-- chain includes a
-- 'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'
-- structure, then this command adds the following parameter entries to
-- @videoSessionParameters@:
--
-- -   The
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-vps H.265 VPS>
--     entries specified in
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'::@pStdVPSs@.
--
-- -   The
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-sps H.265 SPS>
--     entries specified in
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'::@pStdSPSs@.
--
-- -   The
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps H.265 PPS>
--     entries specified in
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'::@pStdPPSs@.
--
-- In case of video session parameters objects created with a video encode
-- operation, implementations /may/ return the
-- 'Vulkan.Core10.Enums.Result.ERROR_INVALID_VIDEO_STD_PARAMETERS_KHR'
-- error if any of the specified Video Std parameters do not adhere to the
-- syntactic or semantic requirements of the used video compression
-- standard, or if values derived from parameters according to the rules
-- defined by the used video compression standard do not adhere to the
-- capabilities of the video compression standard or the implementation.
--
-- Applications /should/ not rely on the
-- 'Vulkan.Core10.Enums.Result.ERROR_INVALID_VIDEO_STD_PARAMETERS_KHR'
-- error being returned by any command as a means to verify Video Std
-- parameters, as implementations are not required to report the error in
-- any specific set of cases.
--
-- == Valid Usage
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-pUpdateInfo-07215#
--     @pUpdateInfo->updateSequenceCount@ /must/ equal the current
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-parameters update sequence counter>
--     of @videoSessionParameters@ plus one
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-07216#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR' and the
--     @pNext@ chain of @pUpdateInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersAddInfoKHR'
--     structure, then @videoSessionParameters@ /must/ not already contain
--     a 'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' entry with
--     @seq_parameter_set_id@ matching any of the elements of
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersAddInfoKHR'::@pStdSPSs@
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-07217#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR', then the
--     number of 'Vulkan.Video.H264.StdVideoH264SequenceParameterSet'
--     entries already stored in it plus the value of the @stdSPSCount@
--     member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersAddInfoKHR'
--     structure included in the @pUpdateInfo->pNext@ chain /must/ be less
--     than or equal to the
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersCreateInfoKHR'::@maxStdSPSCount@
--     @videoSessionParameters@ was created with
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-07218#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR' and the
--     @pNext@ chain of @pUpdateInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersAddInfoKHR'
--     structure, then @videoSessionParameters@ /must/ not already contain
--     a 'Vulkan.Video.H264.StdVideoH264PictureParameterSet' entry with
--     both @seq_parameter_set_id@ and @pic_parameter_set_id@ matching any
--     of the elements of
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersAddInfoKHR'::@pStdPPSs@
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-07219#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR', then the
--     number of 'Vulkan.Video.H264.StdVideoH264PictureParameterSet'
--     entries already stored in it plus the value of the @stdPPSCount@
--     member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersAddInfoKHR'
--     structure included in the @pUpdateInfo->pNext@ chain /must/ be less
--     than or equal to the
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersCreateInfoKHR'::@maxStdPPSCount@
--     @videoSessionParameters@ was created with
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-07220#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR' and the
--     @pNext@ chain of @pUpdateInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersAddInfoKHR'
--     structure, then @videoSessionParameters@ /must/ not already contain
--     a 'Vulkan.Video.H265.StdVideoH265VideoParameterSet' entry with
--     @vps_video_parameter_set_id@ matching any of the elements of
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersAddInfoKHR'::@pStdVPSs@
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-07221#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR', then the
--     number of 'Vulkan.Video.H265.StdVideoH265VideoParameterSet' entries
--     already stored in it plus the value of the @stdVPSCount@ member of
--     the
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersAddInfoKHR'
--     structure included in the @pUpdateInfo->pNext@ chain /must/ be less
--     than or equal to the
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersCreateInfoKHR'::@maxStdVPSCount@
--     @videoSessionParameters@ was created with
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-07222#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR' and the
--     @pNext@ chain of @pUpdateInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersAddInfoKHR'
--     structure, then @videoSessionParameters@ /must/ not already contain
--     a 'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' entry with
--     both @sps_video_parameter_set_id@ and @sps_seq_parameter_set_id@
--     matching any of the elements of
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersAddInfoKHR'::@pStdSPSs@
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-07223#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR', then the
--     number of 'Vulkan.Video.H265.StdVideoH265SequenceParameterSet'
--     entries already stored in it plus the value of the @stdSPSCount@
--     member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersAddInfoKHR'
--     structure included in the @pUpdateInfo->pNext@ chain /must/ be less
--     than or equal to the
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersCreateInfoKHR'::@maxStdSPSCount@
--     @videoSessionParameters@ was created with
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-07224#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR' and the
--     @pNext@ chain of @pUpdateInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersAddInfoKHR'
--     structure, then @videoSessionParameters@ /must/ not already contain
--     a 'Vulkan.Video.H265.StdVideoH265PictureParameterSet' entry with
--     @sps_video_parameter_set_id@, @pps_seq_parameter_set_id@, and
--     @pps_pic_parameter_set_id@ all matching any of the elements of
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersAddInfoKHR'::@pStdPPSs@
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-07225#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR', then the
--     number of 'Vulkan.Video.H265.StdVideoH265PictureParameterSet'
--     entries already stored in it plus the value of the @stdPPSCount@
--     member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersAddInfoKHR'
--     structure included in the @pUpdateInfo->pNext@ chain /must/ be less
--     than or equal to the
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersCreateInfoKHR'::@maxStdPPSCount@
--     @videoSessionParameters@ was created with
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-09260#
--     @videoSessionParameters@ /must/ not have been created with the video
--     codec operation 'VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR'
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-07226#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR' and the
--     @pNext@ chain of @pUpdateInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersAddInfoKHR'
--     structure, then @videoSessionParameters@ /must/ not already contain
--     a 'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' entry with
--     @seq_parameter_set_id@ matching any of the elements of
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersAddInfoKHR'::@pStdSPSs@
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-06441#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR', then the
--     number of 'Vulkan.Video.H264.StdVideoH264SequenceParameterSet'
--     entries already stored in it plus the value of the @stdSPSCount@
--     member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersAddInfoKHR'
--     structure included in the @pUpdateInfo->pNext@ chain /must/ be less
--     than or equal to the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersCreateInfoKHR'::@maxStdSPSCount@
--     @videoSessionParameters@ was created with
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-07227#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR' and the
--     @pNext@ chain of @pUpdateInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersAddInfoKHR'
--     structure, then @videoSessionParameters@ /must/ not already contain
--     a 'Vulkan.Video.H264.StdVideoH264PictureParameterSet' entry with
--     both @seq_parameter_set_id@ and @pic_parameter_set_id@ matching any
--     of the elements of
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersAddInfoKHR'::@pStdPPSs@
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-06442#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR', then the
--     number of 'Vulkan.Video.H264.StdVideoH264PictureParameterSet'
--     entries already stored in it plus the value of the @stdPPSCount@
--     member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersAddInfoKHR'
--     structure included in the @pUpdateInfo->pNext@ chain /must/ be less
--     than or equal to the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersCreateInfoKHR'::@maxStdPPSCount@
--     @videoSessionParameters@ was created with
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-07228#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR' and the
--     @pNext@ chain of @pUpdateInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'
--     structure, then @videoSessionParameters@ /must/ not already contain
--     a 'Vulkan.Video.H265.StdVideoH265VideoParameterSet' entry with
--     @vps_video_parameter_set_id@ matching any of the elements of
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'::@pStdVPSs@
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-06443#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR', then the
--     number of 'Vulkan.Video.H265.StdVideoH265VideoParameterSet' entries
--     already stored in it plus the value of the @stdVPSCount@ member of
--     the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'
--     structure included in the @pUpdateInfo->pNext@ chain /must/ be less
--     than or equal to the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersCreateInfoKHR'::@maxStdVPSCount@
--     @videoSessionParameters@ was created with
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-07229#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR' and the
--     @pNext@ chain of @pUpdateInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'
--     structure, then @videoSessionParameters@ /must/ not already contain
--     a 'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' entry with
--     both @sps_video_parameter_set_id@ and @sps_seq_parameter_set_id@
--     matching any of the elements of
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'::@pStdSPSs@
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-06444#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR', then the
--     number of 'Vulkan.Video.H265.StdVideoH265SequenceParameterSet'
--     entries already stored in it plus the value of the @stdSPSCount@
--     member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'
--     structure included in the @pUpdateInfo->pNext@ chain /must/ be less
--     than or equal to the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersCreateInfoKHR'::@maxStdSPSCount@
--     @videoSessionParameters@ was created with
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-07230#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR' and the
--     @pNext@ chain of @pUpdateInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'
--     structure, then @videoSessionParameters@ /must/ not already contain
--     a 'Vulkan.Video.H265.StdVideoH265PictureParameterSet' entry with
--     @sps_video_parameter_set_id@, @pps_seq_parameter_set_id@, and
--     @pps_pic_parameter_set_id@ all matching any of the elements of
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'::@pStdPPSs@
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-06445#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR', then the
--     number of 'Vulkan.Video.H265.StdVideoH265PictureParameterSet'
--     entries already stored in it plus the value of the @stdPPSCount@
--     member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'
--     structure included in the @pUpdateInfo->pNext@ chain /must/ be less
--     than or equal to the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersCreateInfoKHR'::@maxStdPPSCount@
--     @videoSessionParameters@ was created with
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-08321#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR' and the
--     @pNext@ chain of @pUpdateInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'
--     structure, then @num_tile_columns_minus1@ /must/ be less than
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@maxTiles.width@,
--     as returned by 'getPhysicalDeviceVideoCapabilitiesKHR' for the video
--     profile @videoSessionParameters@ was created with, for each element
--     of
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'::@pStdPPSs@
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-08322#
--     If @videoSessionParameters@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR' and the
--     @pNext@ chain of @pUpdateInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'
--     structure, then @num_tile_rows_minus1@ /must/ be less than
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@maxTiles.height@,
--     as returned by 'getPhysicalDeviceVideoCapabilitiesKHR' for the video
--     profile @videoSessionParameters@ was created with, for each element
--     of
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'::@pStdPPSs@
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-10281#
--     @videoSessionParameters@ /must/ not have been created with the video
--     codec operation 'VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-device-parameter# @device@
--     /must/ be a valid 'Vulkan.Core10.Handles.Device' handle
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-parameter#
--     @videoSessionParameters@ /must/ be a valid
--     'Vulkan.Video.Handles.VideoSessionParametersKHR' handle
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-pUpdateInfo-parameter#
--     @pUpdateInfo@ /must/ be a valid pointer to a valid
--     'VideoSessionParametersUpdateInfoKHR' structure
--
-- -   #VUID-vkUpdateVideoSessionParametersKHR-videoSessionParameters-parent#
--     @videoSessionParameters@ /must/ have been created, allocated, or
--     retrieved from @device@
--
-- == Return Codes
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-successcodes Success>]
--
--     -   'Vulkan.Core10.Enums.Result.SUCCESS'
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-errorcodes Failure>]
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_INVALID_VIDEO_STD_PARAMETERS_KHR'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_DEVICE_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_HOST_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_UNKNOWN'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VALIDATION_FAILED'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.Handles.Device',
-- 'Vulkan.Video.Handles.VideoSessionParametersKHR',
-- 'VideoSessionParametersUpdateInfoKHR'
updateVideoSessionParametersKHR :: forall a io
                                 . ( Extendss VideoSessionParametersUpdateInfoKHR a
                                   , PokeChain a
                                   , MonadIO io )
                                => -- | @device@ is the logical device that updates the video session
                                   -- parameters.
                                   Device
                                -> -- | @videoSessionParameters@ is the video session parameters object to
                                   -- update.
                                   VideoSessionParametersKHR
                                -> -- | @pUpdateInfo@ is a pointer to a 'VideoSessionParametersUpdateInfoKHR'
                                   -- structure specifying the parameter update information.
                                   (VideoSessionParametersUpdateInfoKHR a)
                                -> io ()
updateVideoSessionParametersKHR device
                                  videoSessionParameters
                                  updateInfo = liftIO . evalContT $ do
  vkUpdateVideoSessionParametersKHRPtr <- lift $ pVkUpdateVideoSessionParametersKHR <$> getVideoDeviceCmds (case device of Device{deviceCmds} -> deviceCmds)
  lift $ unless (vkUpdateVideoSessionParametersKHRPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkUpdateVideoSessionParametersKHR is null" Nothing Nothing
  let vkUpdateVideoSessionParametersKHR' = mkVkUpdateVideoSessionParametersKHR vkUpdateVideoSessionParametersKHRPtr
  pUpdateInfo <- ContT $ withCStruct (updateInfo)
  r <- lift $ traceAroundEvent "vkUpdateVideoSessionParametersKHR" (vkUpdateVideoSessionParametersKHR'
                                                                      (deviceHandle (device))
                                                                      (videoSessionParameters)
                                                                      (forgetExtensions pUpdateInfo))
  lift $ when (r < SUCCESS) (throwIO (VulkanException r))


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkDestroyVideoSessionParametersKHR
  :: FunPtr (Ptr Device_T -> VideoSessionParametersKHR -> Ptr AllocationCallbacks -> IO ()) -> Ptr Device_T -> VideoSessionParametersKHR -> Ptr AllocationCallbacks -> IO ()

-- | vkDestroyVideoSessionParametersKHR - Destroy video session parameters
-- object
--
-- == Valid Usage
--
-- -   #VUID-vkDestroyVideoSessionParametersKHR-videoSessionParameters-07212#
--     All submitted commands that refer to @videoSessionParameters@ /must/
--     have completed execution
--
-- -   #VUID-vkDestroyVideoSessionParametersKHR-videoSessionParameters-07213#
--     If 'Vulkan.Core10.AllocationCallbacks.AllocationCallbacks' were
--     provided when @videoSessionParameters@ was created, a compatible set
--     of callbacks /must/ be provided here
--
-- -   #VUID-vkDestroyVideoSessionParametersKHR-videoSessionParameters-07214#
--     If no 'Vulkan.Core10.AllocationCallbacks.AllocationCallbacks' were
--     provided when @videoSessionParameters@ was created, @pAllocator@
--     /must/ be @NULL@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-vkDestroyVideoSessionParametersKHR-device-parameter# @device@
--     /must/ be a valid 'Vulkan.Core10.Handles.Device' handle
--
-- -   #VUID-vkDestroyVideoSessionParametersKHR-videoSessionParameters-parameter#
--     If @videoSessionParameters@ is not
--     'Vulkan.Core10.APIConstants.NULL_HANDLE', @videoSessionParameters@
--     /must/ be a valid 'Vulkan.Video.Handles.VideoSessionParametersKHR'
--     handle
--
-- -   #VUID-vkDestroyVideoSessionParametersKHR-pAllocator-parameter# If
--     @pAllocator@ is not @NULL@, @pAllocator@ /must/ be a valid pointer
--     to a valid 'Vulkan.Core10.AllocationCallbacks.AllocationCallbacks'
--     structure
--
-- -   #VUID-vkDestroyVideoSessionParametersKHR-videoSessionParameters-parent#
--     If @videoSessionParameters@ is a valid handle, it /must/ have been
--     created, allocated, or retrieved from @device@
--
-- == Host Synchronization
--
-- -   Host access to @videoSessionParameters@ /must/ be externally
--     synchronized
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.AllocationCallbacks.AllocationCallbacks',
-- 'Vulkan.Core10.Handles.Device',
-- 'Vulkan.Video.Handles.VideoSessionParametersKHR'
destroyVideoSessionParametersKHR :: forall io
                                  . (MonadIO io)
                                 => -- | @device@ is the logical device that destroys the video session
                                    -- parameters object.
                                    Device
                                 -> -- | @videoSessionParameters@ is the video session parameters object to
                                    -- destroy.
                                    VideoSessionParametersKHR
                                 -> -- | @pAllocator@ controls host memory allocation as described in the
                                    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#memory-allocation Memory Allocation>
                                    -- chapter.
                                    ("allocator" ::: Maybe AllocationCallbacks)
                                 -> io ()
destroyVideoSessionParametersKHR device
                                   videoSessionParameters
                                   allocator = liftIO . evalContT $ do
  vkDestroyVideoSessionParametersKHRPtr <- lift $ pVkDestroyVideoSessionParametersKHR <$> getVideoDeviceCmds (case device of Device{deviceCmds} -> deviceCmds)
  lift $ unless (vkDestroyVideoSessionParametersKHRPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkDestroyVideoSessionParametersKHR is null" Nothing Nothing
  let vkDestroyVideoSessionParametersKHR' = mkVkDestroyVideoSessionParametersKHR vkDestroyVideoSessionParametersKHRPtr
  pAllocator <- case (allocator) of
    Nothing -> pure nullPtr
    Just j -> ContT $ withCStruct (j)
  lift $ traceAroundEvent "vkDestroyVideoSessionParametersKHR" (vkDestroyVideoSessionParametersKHR'
                                                                  (deviceHandle (device))
                                                                  (videoSessionParameters)
                                                                  pAllocator)
  pure $ ()


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkGetVideoSessionMemoryRequirementsKHR
  :: FunPtr (Ptr Device_T -> VideoSessionKHR -> Ptr Word32 -> Ptr VideoSessionMemoryRequirementsKHR -> IO Result) -> Ptr Device_T -> VideoSessionKHR -> Ptr Word32 -> Ptr VideoSessionMemoryRequirementsKHR -> IO Result

-- | vkGetVideoSessionMemoryRequirementsKHR - Get the memory requirements for
-- a video session
--
-- = Description
--
-- If @pMemoryRequirements@ is @NULL@, then the number of memory bindings
-- required for the video session is returned in
-- @pMemoryRequirementsCount@. Otherwise, @pMemoryRequirementsCount@ /must/
-- point to a variable set by the application to the number of elements in
-- the @pMemoryRequirements@ array, and on return the variable is
-- overwritten with the number of memory binding requirements actually
-- written to @pMemoryRequirements@. If @pMemoryRequirementsCount@ is less
-- than the number of memory bindings required for the video session, then
-- at most @pMemoryRequirementsCount@ elements will be written to
-- @pMemoryRequirements@, and 'Vulkan.Core10.Enums.Result.INCOMPLETE' will
-- be returned, instead of 'Vulkan.Core10.Enums.Result.SUCCESS', to
-- indicate that not all required memory binding requirements were
-- returned.
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-vkGetVideoSessionMemoryRequirementsKHR-device-parameter#
--     @device@ /must/ be a valid 'Vulkan.Core10.Handles.Device' handle
--
-- -   #VUID-vkGetVideoSessionMemoryRequirementsKHR-videoSession-parameter#
--     @videoSession@ /must/ be a valid
--     'Vulkan.Video.Handles.VideoSessionKHR' handle
--
-- -   #VUID-vkGetVideoSessionMemoryRequirementsKHR-pMemoryRequirementsCount-parameter#
--     @pMemoryRequirementsCount@ /must/ be a valid pointer to a @uint32_t@
--     value
--
-- -   #VUID-vkGetVideoSessionMemoryRequirementsKHR-pMemoryRequirements-parameter#
--     If the value referenced by @pMemoryRequirementsCount@ is not @0@,
--     and @pMemoryRequirements@ is not @NULL@, @pMemoryRequirements@
--     /must/ be a valid pointer to an array of @pMemoryRequirementsCount@
--     'VideoSessionMemoryRequirementsKHR' structures
--
-- -   #VUID-vkGetVideoSessionMemoryRequirementsKHR-videoSession-parent#
--     @videoSession@ /must/ have been created, allocated, or retrieved
--     from @device@
--
-- == Return Codes
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-successcodes Success>]
--
--     -   'Vulkan.Core10.Enums.Result.INCOMPLETE'
--
--     -   'Vulkan.Core10.Enums.Result.SUCCESS'
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-errorcodes Failure>]
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_UNKNOWN'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VALIDATION_FAILED'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.Handles.Device', 'Vulkan.Video.Handles.VideoSessionKHR',
-- 'VideoSessionMemoryRequirementsKHR'
getVideoSessionMemoryRequirementsKHR :: forall io
                                      . (MonadIO io)
                                     => -- | @device@ is the logical device that owns the video session.
                                        Device
                                     -> -- | @videoSession@ is the video session to query.
                                        VideoSessionKHR
                                     -> io (Result, ("memoryRequirements" ::: Vector VideoSessionMemoryRequirementsKHR))
getVideoSessionMemoryRequirementsKHR device
                                       videoSession = liftIO . evalContT $ do
  vkGetVideoSessionMemoryRequirementsKHRPtr <- lift $ pVkGetVideoSessionMemoryRequirementsKHR <$> getVideoDeviceCmds (case device of Device{deviceCmds} -> deviceCmds)
  lift $ unless (vkGetVideoSessionMemoryRequirementsKHRPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkGetVideoSessionMemoryRequirementsKHR is null" Nothing Nothing
  let vkGetVideoSessionMemoryRequirementsKHR' = mkVkGetVideoSessionMemoryRequirementsKHR vkGetVideoSessionMemoryRequirementsKHRPtr
  let device' = deviceHandle (device)
  pPMemoryRequirementsCount <- ContT $ bracket (callocBytes @Word32 4) free
  r <- lift $ traceAroundEvent "vkGetVideoSessionMemoryRequirementsKHR" (vkGetVideoSessionMemoryRequirementsKHR'
                                                                           device'
                                                                           (videoSession)
                                                                           (pPMemoryRequirementsCount)
                                                                           (nullPtr))
  lift $ when (r < SUCCESS) (throwIO (VulkanException r))
  pMemoryRequirementsCount <- lift $ peek @Word32 pPMemoryRequirementsCount
  pPMemoryRequirements <- ContT $ bracket (callocBytes @VideoSessionMemoryRequirementsKHR ((fromIntegral (pMemoryRequirementsCount)) * 48)) free
  _ <- traverse (\i -> ContT $ pokeZeroCStruct (pPMemoryRequirements `advancePtrBytes` (i * 48) :: Ptr VideoSessionMemoryRequirementsKHR) . ($ ())) [0..(fromIntegral (pMemoryRequirementsCount)) - 1]
  r' <- lift $ traceAroundEvent "vkGetVideoSessionMemoryRequirementsKHR" (vkGetVideoSessionMemoryRequirementsKHR'
                                                                            device'
                                                                            (videoSession)
                                                                            (pPMemoryRequirementsCount)
                                                                            ((pPMemoryRequirements)))
  lift $ when (r' < SUCCESS) (throwIO (VulkanException r'))
  pMemoryRequirementsCount' <- lift $ peek @Word32 pPMemoryRequirementsCount
  pMemoryRequirements' <- lift $ generateM (fromIntegral (pMemoryRequirementsCount')) (\i -> peekCStruct @VideoSessionMemoryRequirementsKHR (((pPMemoryRequirements) `advancePtrBytes` (48 * (i)) :: Ptr VideoSessionMemoryRequirementsKHR)))
  pure $ ((r'), pMemoryRequirements')


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkBindVideoSessionMemoryKHR
  :: FunPtr (Ptr Device_T -> VideoSessionKHR -> Word32 -> Ptr BindVideoSessionMemoryInfoKHR -> IO Result) -> Ptr Device_T -> VideoSessionKHR -> Word32 -> Ptr BindVideoSessionMemoryInfoKHR -> IO Result

-- | vkBindVideoSessionMemoryKHR - Bind Video Memory
--
-- = Description
--
-- The valid usage statements below refer to the
-- 'Vulkan.Core10.MemoryManagement.MemoryRequirements' structure
-- corresponding to a specific element of @pBindSessionMemoryInfos@, which
-- is defined as follows:
--
-- -   If the @memoryBindIndex@ member of the element of
--     @pBindSessionMemoryInfos@ in question matches the @memoryBindIndex@
--     member of one of the elements returned in @pMemoryRequirements@ when
--     'getVideoSessionMemoryRequirementsKHR' is called with the same
--     @videoSession@ and with @pMemoryRequirementsCount@ equal to
--     @bindSessionMemoryInfoCount@, then the @memoryRequirements@ member
--     of that element of @pMemoryRequirements@ is the
--     'Vulkan.Core10.MemoryManagement.MemoryRequirements' structure
--     corresponding to the element of @pBindSessionMemoryInfos@ in
--     question.
--
-- -   Otherwise the element of @pBindSessionMemoryInfos@ in question is
--     said to not have a corresponding
--     'Vulkan.Core10.MemoryManagement.MemoryRequirements' structure.
--
-- == Valid Usage
--
-- -   #VUID-vkBindVideoSessionMemoryKHR-videoSession-07195# The memory
--     binding of @videoSession@ identified by the @memoryBindIndex@ member
--     of any element of @pBindSessionMemoryInfos@ /must/ not already be
--     backed by a memory object
--
-- -   #VUID-vkBindVideoSessionMemoryKHR-memoryBindIndex-07196# The
--     @memoryBindIndex@ member of each element of
--     @pBindSessionMemoryInfos@ /must/ be unique within
--     @pBindSessionMemoryInfos@
--
-- -   #VUID-vkBindVideoSessionMemoryKHR-pBindSessionMemoryInfos-07197#
--     Each element of @pBindSessionMemoryInfos@ /must/ have a
--     corresponding 'Vulkan.Core10.MemoryManagement.MemoryRequirements'
--     structure
--
-- -   #VUID-vkBindVideoSessionMemoryKHR-pBindSessionMemoryInfos-07198# If
--     an element of @pBindSessionMemoryInfos@ has a corresponding
--     'Vulkan.Core10.MemoryManagement.MemoryRequirements' structure, then
--     the @memory@ member of that element of @pBindSessionMemoryInfos@
--     /must/ have been allocated using one of the memory types allowed in
--     the @memoryTypeBits@ member of the corresponding
--     'Vulkan.Core10.MemoryManagement.MemoryRequirements' structure
--
-- -   #VUID-vkBindVideoSessionMemoryKHR-pBindSessionMemoryInfos-07199# If
--     an element of @pBindSessionMemoryInfos@ has a corresponding
--     'Vulkan.Core10.MemoryManagement.MemoryRequirements' structure, then
--     the @memoryOffset@ member of that element of
--     @pBindSessionMemoryInfos@ /must/ be an integer multiple of the
--     @alignment@ member of the corresponding
--     'Vulkan.Core10.MemoryManagement.MemoryRequirements' structure
--
-- -   #VUID-vkBindVideoSessionMemoryKHR-pBindSessionMemoryInfos-07200# If
--     an element of @pBindSessionMemoryInfos@ has a corresponding
--     'Vulkan.Core10.MemoryManagement.MemoryRequirements' structure, then
--     the @memorySize@ member of that element of @pBindSessionMemoryInfos@
--     /must/ equal the @size@ member of the corresponding
--     'Vulkan.Core10.MemoryManagement.MemoryRequirements' structure
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-vkBindVideoSessionMemoryKHR-device-parameter# @device@ /must/
--     be a valid 'Vulkan.Core10.Handles.Device' handle
--
-- -   #VUID-vkBindVideoSessionMemoryKHR-videoSession-parameter#
--     @videoSession@ /must/ be a valid
--     'Vulkan.Video.Handles.VideoSessionKHR' handle
--
-- -   #VUID-vkBindVideoSessionMemoryKHR-pBindSessionMemoryInfos-parameter#
--     @pBindSessionMemoryInfos@ /must/ be a valid pointer to an array of
--     @bindSessionMemoryInfoCount@ valid 'BindVideoSessionMemoryInfoKHR'
--     structures
--
-- -   #VUID-vkBindVideoSessionMemoryKHR-bindSessionMemoryInfoCount-arraylength#
--     @bindSessionMemoryInfoCount@ /must/ be greater than @0@
--
-- -   #VUID-vkBindVideoSessionMemoryKHR-videoSession-parent#
--     @videoSession@ /must/ have been created, allocated, or retrieved
--     from @device@
--
-- == Host Synchronization
--
-- -   Host access to @videoSession@ /must/ be externally synchronized
--
-- == Return Codes
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-successcodes Success>]
--
--     -   'Vulkan.Core10.Enums.Result.SUCCESS'
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-errorcodes Failure>]
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_DEVICE_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_HOST_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_UNKNOWN'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VALIDATION_FAILED'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'BindVideoSessionMemoryInfoKHR', 'Vulkan.Core10.Handles.Device',
-- 'Vulkan.Video.Handles.VideoSessionKHR'
bindVideoSessionMemoryKHR :: forall io
                           . (MonadIO io)
                          => -- | @device@ is the logical device that owns the video session.
                             Device
                          -> -- | @videoSession@ is the video session to be bound with device memory.
                             VideoSessionKHR
                          -> -- | @pBindSessionMemoryInfos@ is a pointer to an array of
                             -- @bindSessionMemoryInfoCount@ 'BindVideoSessionMemoryInfoKHR' structures
                             -- specifying memory regions to be bound to specific memory bindings of the
                             -- video session.
                             ("bindSessionMemoryInfos" ::: Vector BindVideoSessionMemoryInfoKHR)
                          -> io ()
bindVideoSessionMemoryKHR device
                            videoSession
                            bindSessionMemoryInfos = liftIO . evalContT $ do
  vkBindVideoSessionMemoryKHRPtr <- lift $ pVkBindVideoSessionMemoryKHR <$> getVideoDeviceCmds (case device of Device{deviceCmds} -> deviceCmds)
  lift $ unless (vkBindVideoSessionMemoryKHRPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkBindVideoSessionMemoryKHR is null" Nothing Nothing
  let vkBindVideoSessionMemoryKHR' = mkVkBindVideoSessionMemoryKHR vkBindVideoSessionMemoryKHRPtr
  pPBindSessionMemoryInfos <- ContT $ allocaBytes @BindVideoSessionMemoryInfoKHR ((Data.Vector.length (bindSessionMemoryInfos)) * 48)
  lift $ Data.Vector.imapM_ (\i e -> poke (pPBindSessionMemoryInfos `plusPtr` (48 * (i)) :: Ptr BindVideoSessionMemoryInfoKHR) (e)) (bindSessionMemoryInfos)
  r <- lift $ traceAroundEvent "vkBindVideoSessionMemoryKHR" (vkBindVideoSessionMemoryKHR'
                                                                (deviceHandle (device))
                                                                (videoSession)
                                                                ((fromIntegral (Data.Vector.length $ (bindSessionMemoryInfos)) :: Word32))
                                                                (pPBindSessionMemoryInfos))
  lift $ when (r < SUCCESS) (throwIO (VulkanException r))


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkCmdBeginVideoCodingKHR
  :: FunPtr (Ptr CommandBuffer_T -> Ptr (SomeStruct VideoBeginCodingInfoKHR) -> IO ()) -> Ptr CommandBuffer_T -> Ptr (SomeStruct VideoBeginCodingInfoKHR) -> IO ()

-- | vkCmdBeginVideoCodingKHR - Begin video coding scope
--
-- = Description
--
-- After beginning a video coding scope, the video session object specified
-- in @pBeginInfo->videoSession@ is /bound/ to the command buffer, and the
-- command buffer is ready to record video coding operations. Similarly, if
-- @pBeginInfo->videoSessionParameters@ is not
-- 'Vulkan.Core10.APIConstants.NULL_HANDLE', it is also /bound/ to the
-- command buffer, and video coding operations /can/ refer to the
-- codec-specific parameters stored in it.
--
-- This command also establishes the set of /bound reference picture
-- resources/ that /can/ be used as
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reconstructed-picture reconstructed pictures>
-- or
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reference-picture reference pictures>
-- within the video coding scope. Each element of this set consists of a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resources video picture resource>
-- and the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
-- index associated with it, if there is one.
--
-- The set of bound reference picture resources is immutable within a video
-- coding scope, however, the DPB slot index associated with any of the
-- bound reference picture resources /can/ change during the video coding
-- scope in response to video coding operations.
--
-- The 'VideoReferenceSlotInfoKHR' structures provided as the elements of
-- @pBeginInfo->pReferenceSlots@ are interpreted by this command as
-- follows:
--
-- -   If @slotIndex@ is non-negative and @pPictureResource@ is not @NULL@,
--     then the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resources video picture resource>
--     defined by the 'VideoPictureResourceInfoKHR' structure pointed to by
--     @pPictureResource@ is added to the set of bound reference picture
--     resources and is associated with the DPB slot index specified in
--     @slotIndex@.
--
-- -   If @slotIndex@ is non-negative and @pPictureResource@ is @NULL@,
--     then the DPB slot with index @slotIndex@ is
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states deactivated>
--     by this command.
--
-- -   If @slotIndex@ is negative and @pPictureResource@ is not @NULL@,
--     then the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resources video picture resource>
--     defined by the 'VideoPictureResourceInfoKHR' structure pointed to by
--     @pPictureResource@ is added to the set of bound reference picture
--     resources without an associated DPB slot. Such a picture resource
--     /can/ be subsequently used as a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reconstructed-picture reconstructed picture>
--     to associate it with a DPB slot.
--
-- -   If @slotIndex@ is negative and @pPictureResource@ is @NULL@, then
--     the element is ignored.
--
-- It is possible for multiple bound reference picture resources to be
-- associated with the same DPB slot index, or for a single bound reference
-- picture to refer to multiple separate reference pictures. For example,
-- in case of an
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-profile H.264 decode profile>
-- with
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-interlaced-support interlaced frame support>
-- a single DPB slot can refer to two separate pictures for the top and
-- bottom fields. Depending on the picture layout used by the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-profile H.264 decode profile>,
-- the following special cases /may/ arise:
--
-- -   If the picture layout is
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VIDEO_DECODE_H264_PICTURE_LAYOUT_INTERLACED_INTERLEAVED_LINES_BIT_KHR',
--     then the top and bottom field pictures are physically co-located in
--     the same video picture resource with even scanlines corresponding to
--     the top field and odd scanlines corresponding to the bottom field,
--     respectively.
--
-- -   If the picture layout is
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VIDEO_DECODE_H264_PICTURE_LAYOUT_INTERLACED_SEPARATE_PLANES_BIT_KHR',
--     then the top and bottom field pictures are stored in separate video
--     picture resources (in separate subregions of the same image layer,
--     in separate layers of the same image, or in entirely separate
--     images), hence two elements of
--     'VideoBeginCodingInfoKHR'::@pReferenceSlots@ /can/ contain the same
--     @slotIndex@ but specify different video picture resources in their
--     @pPictureResource@ members.
--
-- All non-negative @slotIndex@ values specified in the elements of
-- @pBeginInfo->pReferenceSlots@ /must/ identify DPB slots of the video
-- session that are in the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states active state>
-- at the time this command is executed on the device.
--
-- The application does not have to specify an entry in
-- @pBeginInfo->pReferenceSlots@ corresponding to all active DPB slots of
-- the video session, but only for those which are intended to be used in
-- the video coding scope. This way the application can avoid any potential
-- runtime cost associated with binding the corresponding picture resources
-- to the command buffer.
--
-- In case of a video encode session, the application is also responsible
-- for providing information about the current
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-state rate control state>
-- configured for the video session by including an instance of the
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlInfoKHR'
-- structure in the @pNext@ chain of @pBeginInfo@. If no
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlInfoKHR'
-- is included, then the presence of an empty
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlInfoKHR'
-- structure is implied which indicates that the current
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
-- is
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DEFAULT_KHR'.
-- The specified state /must/
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-state-matching match>
-- the effective rate control state configured for the video session at the
-- time the recorded command is executed on the device.
--
-- Including an instance of the
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlInfoKHR'
-- structure in the @pNext@ chain of @pBeginInfo@ does not change the rate
-- control state configured for the video session, but only specifies the
-- expected rate control state configured at the time the recorded command
-- is executed on the device which allows the implementation to have
-- information about the configured rate control state at command buffer
-- recording time. In order to change the current rate control state of a
-- video session, the application has to issue an appropriate
-- 'cmdControlVideoCodingKHR' command as described in the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-coding-control Video Coding Control>
-- and
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-state Rate Control State>
-- sections.
--
-- == Valid Usage
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-commandBuffer-11760# The
--     'Vulkan.Core10.Handles.CommandPool' that @commandBuffer@ was
--     allocated from /must/ have been created with the same queue family
--     index that @pBeginInfo->videoSession@ was created with
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-None-07232# There /must/ be no
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-operation-active active>
--     queries
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-commandBuffer-07233# If
--     @commandBuffer@ is an unprotected command buffer and
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-protectedNoFault protectedNoFault>
--     is not supported, then @pBeginInfo->videoSession@ /must/ not have
--     been created with 'VIDEO_SESSION_CREATE_PROTECTED_CONTENT_BIT_KHR'
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-commandBuffer-07234# If
--     @commandBuffer@ is a protected command buffer and
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-protectedNoFault protectedNoFault>
--     is not supported, then @pBeginInfo->videoSession@ /must/ have been
--     created with 'VIDEO_SESSION_CREATE_PROTECTED_CONTENT_BIT_KHR'
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-commandBuffer-07235# If
--     @commandBuffer@ is an unprotected command buffer,
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-protectedNoFault protectedNoFault>
--     is not supported, and the @pPictureResource@ member of any element
--     of @pBeginInfo->pReferenceSlots@ is not @NULL@, then
--     @pPictureResource->imageViewBinding@ for that element /must/ not
--     specify an image view created from a protected image
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-commandBuffer-07236# If
--     @commandBuffer@ is a protected command buffer
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-protectedNoFault protectedNoFault>
--     is not supported, and the @pPictureResource@ member of any element
--     of @pBeginInfo->pReferenceSlots@ is not @NULL@, then
--     @pPictureResource->imageViewBinding@ for that element /must/ specify
--     an image view created from a protected image
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-slotIndex-07239# If the @slotIndex@
--     member of any element of @pBeginInfo->pReferenceSlots@ is not
--     negative, then it /must/ specify the index of a DPB slot that is in
--     the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states active state>
--     in @pBeginInfo->videoSession@ at the time the command is executed on
--     the device
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-pPictureResource-07265# Each video
--     picture resource specified by any non-@NULL@ @pPictureResource@
--     member specified in the elements of @pBeginInfo->pReferenceSlots@
--     for which @slotIndex@ is not negative /must/
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resource-matching match>
--     one of the video picture resources currently associated with the DPB
--     slot index of @pBeginInfo->videoSession@ specified by @slotIndex@ at
--     the time the command is executed on the device
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-pBeginInfo-08253# If
--     @pBeginInfo->videoSession@ was created with a video encode operation
--     and the @pNext@ chain of @pBeginInfo@ does not include an instance
--     of the
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlInfoKHR'
--     structure, then the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
--     configured for @pBeginInfo->videoSession@ at the time the command is
--     executed on the device /must/ be
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DEFAULT_KHR'
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-pBeginInfo-08254# If
--     @pBeginInfo->videoSession@ was created with a video encode operation
--     and the @pNext@ chain of @pBeginInfo@ includes an instance of the
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlInfoKHR'
--     structure, then it /must/
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-state-matching match>
--     the rate control state configured for @pBeginInfo->videoSession@ at
--     the time the command is executed on the device
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-pBeginInfo-08255# If
--     @pBeginInfo->videoSession@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR', the current
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
--     is not
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DEFAULT_KHR'
--     or
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR',
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilitiesKHR'::@requiresGopRemainingFrames@
--     is 'Vulkan.Core10.FundamentalTypes.TRUE', as returned by
--     'getPhysicalDeviceVideoCapabilitiesKHR' for the video profile the
--     @pBeginInfo->videoSession@ was created with, then the @pNext@ chain
--     of @pBeginInfo@ /must/ include an instance of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264GopRemainingFrameInfoKHR'
--     with its @useGopRemainingFrames@ member set to
--     'Vulkan.Core10.FundamentalTypes.TRUE'
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-pBeginInfo-08256# If
--     @pBeginInfo->videoSession@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR', the current
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
--     is not
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DEFAULT_KHR'
--     or
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR',
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@requiresGopRemainingFrames@
--     is 'Vulkan.Core10.FundamentalTypes.TRUE', as returned by
--     'getPhysicalDeviceVideoCapabilitiesKHR' for the video profile the
--     @pBeginInfo->videoSession@ was created with, then the @pNext@ chain
--     of @pBeginInfo@ /must/ include an instance of the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265GopRemainingFrameInfoKHR'
--     with its @useGopRemainingFrames@ member set to
--     'Vulkan.Core10.FundamentalTypes.TRUE'
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-pBeginInfo-10282# If
--     @pBeginInfo->videoSession@ was created with the video codec
--     operation 'VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR', the current
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
--     is not
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DEFAULT_KHR'
--     or
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR',
--     and
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@requiresGopRemainingFrames@
--     is 'Vulkan.Core10.FundamentalTypes.TRUE', as returned by
--     'getPhysicalDeviceVideoCapabilitiesKHR' for the video profile the
--     @pBeginInfo->videoSession@ was created with, then the @pNext@ chain
--     of @pBeginInfo@ /must/ include an instance of the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1GopRemainingFrameInfoKHR'
--     with its @useGopRemainingFrames@ member set to
--     'Vulkan.Core10.FundamentalTypes.TRUE'
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-commandBuffer-parameter#
--     @commandBuffer@ /must/ be a valid
--     'Vulkan.Core10.Handles.CommandBuffer' handle
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-pBeginInfo-parameter# @pBeginInfo@
--     /must/ be a valid pointer to a valid 'VideoBeginCodingInfoKHR'
--     structure
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-commandBuffer-recording#
--     @commandBuffer@ /must/ be in the
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#commandbuffers-lifecycle recording state>
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-commandBuffer-cmdpool# The
--     'Vulkan.Core10.Handles.CommandPool' that @commandBuffer@ was
--     allocated from /must/ support
--     'Vulkan.Core10.Enums.QueueFlagBits.QUEUE_VIDEO_DECODE_BIT_KHR', or
--     'Vulkan.Core10.Enums.QueueFlagBits.QUEUE_VIDEO_ENCODE_BIT_KHR'
--     operations
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-renderpass# This command /must/ only
--     be called outside of a render pass instance
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-suspended# This command /must/ not be
--     called between suspended render pass instances
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-videocoding# This command /must/ only
--     be called outside of a video coding scope
--
-- -   #VUID-vkCmdBeginVideoCodingKHR-bufferlevel# @commandBuffer@ /must/
--     be a primary 'Vulkan.Core10.Handles.CommandBuffer'
--
-- == Host Synchronization
--
-- -   Host access to @commandBuffer@ /must/ be externally synchronized
--
-- -   Host access to the 'Vulkan.Core10.Handles.CommandPool' that
--     @commandBuffer@ was allocated from /must/ be externally synchronized
--
-- == Command Properties
--
-- \'
--
-- +----------------------------------------------------------------------------------------------------------------------------+------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------------------------------------------------------------------------------------------------------------------------------+
-- | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkCommandBufferLevel Command Buffer Levels> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#vkCmdBeginRenderPass Render Pass Scope> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#vkCmdBeginVideoCodingKHR Video Coding Scope> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkQueueFlagBits Supported Queue Types> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-queueoperation-command-types Command Type> |
-- +============================================================================================================================+========================================================================================================================+=============================================================================================================================+=======================================================================================================================+========================================================================================================================================+
-- | Primary                                                                                                                    | Outside                                                                                                                | Outside                                                                                                                     | VK_QUEUE_VIDEO_DECODE_BIT_KHR                                                                                         | Action                                                                                                                                 |
-- |                                                                                                                            |                                                                                                                        |                                                                                                                             | VK_QUEUE_VIDEO_ENCODE_BIT_KHR                                                                                         | State                                                                                                                                  |
-- +----------------------------------------------------------------------------------------------------------------------------+------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------------------------------------------------------------------------------------------------------------------------------+
--
-- == Conditional Rendering
--
-- vkCmdBeginVideoCodingKHR is not affected by
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#drawing-conditional-rendering conditional rendering>
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.Handles.CommandBuffer', 'VideoBeginCodingInfoKHR'
cmdBeginVideoCodingKHR :: forall a io
                        . ( Extendss VideoBeginCodingInfoKHR a
                          , PokeChain a
                          , MonadIO io )
                       => -- | @commandBuffer@ is the command buffer in which to record the command.
                          CommandBuffer
                       -> -- | @pBeginInfo@ is a pointer to a 'VideoBeginCodingInfoKHR' structure
                          -- specifying the parameters of the video coding scope, including the video
                          -- session and video session parameters object to use.
                          ("beginInfo" ::: VideoBeginCodingInfoKHR a)
                       -> io ()
cmdBeginVideoCodingKHR commandBuffer beginInfo = liftIO . evalContT $ do
  vkCmdBeginVideoCodingKHRPtr <- lift $ pVkCmdBeginVideoCodingKHR <$> getVideoDeviceCmds (case commandBuffer of CommandBuffer{deviceCmds} -> deviceCmds)
  lift $ unless (vkCmdBeginVideoCodingKHRPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkCmdBeginVideoCodingKHR is null" Nothing Nothing
  let vkCmdBeginVideoCodingKHR' = mkVkCmdBeginVideoCodingKHR vkCmdBeginVideoCodingKHRPtr
  pBeginInfo <- ContT $ withCStruct (beginInfo)
  lift $ traceAroundEvent "vkCmdBeginVideoCodingKHR" (vkCmdBeginVideoCodingKHR'
                                                        (commandBufferHandle (commandBuffer))
                                                        (forgetExtensions pBeginInfo))
  pure $ ()

-- | This function will call the supplied action between calls to
-- 'cmdBeginVideoCodingKHR' and 'cmdEndVideoCodingKHR'
--
-- Note that 'cmdEndVideoCodingKHR' is *not* called if an exception is
-- thrown by the inner action.
cmdUseVideoCodingKHR :: forall a io r . (Extendss VideoBeginCodingInfoKHR a, PokeChain a, MonadIO io) => CommandBuffer -> VideoBeginCodingInfoKHR a -> VideoEndCodingInfoKHR -> io r -> io r
cmdUseVideoCodingKHR commandBuffer pBeginInfo pEndCodingInfo a =
  (cmdBeginVideoCodingKHR commandBuffer
                            pBeginInfo) *> a <* (cmdEndVideoCodingKHR commandBuffer
                                                                        pEndCodingInfo)


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkCmdControlVideoCodingKHR
  :: FunPtr (Ptr CommandBuffer_T -> Ptr (SomeStruct VideoCodingControlInfoKHR) -> IO ()) -> Ptr CommandBuffer_T -> Ptr (SomeStruct VideoCodingControlInfoKHR) -> IO ()

-- | vkCmdControlVideoCodingKHR - Control video coding parameters
--
-- = Description
--
-- The control parameters provided in this call are applied to the video
-- session at the time the command executes on the device and are in effect
-- until a subsequent call to this command with the same video session
-- bound changes the corresponding control parameters.
--
-- A newly created video session /must/ be reset before performing video
-- coding operations using it by including
-- 'VIDEO_CODING_CONTROL_RESET_BIT_KHR' in @pCodingControlInfo->flags@. The
-- reset operation also returns all DPB slots of the video session to the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states inactive state>.
-- Correspondingly, any DPB slot index associated with the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#bound-reference-picture-resources bound reference picture resources>
-- is removed.
--
-- For encode sessions, the reset operation returns
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control rate control>
-- configuration to implementation default settings and sets the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quality-level video encode quality level>
-- to zero.
--
-- After video coding operations are performed using a video session, the
-- reset operation /can/ be used to return the video session to the same
-- /initial/ state as after the reset of a newly created video session.
-- This /can/ be used, for example, when different video sequences are
-- needed to be processed with the same video session object.
--
-- If @pCodingControlInfo->flags@ includes
-- 'VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_BIT_KHR', then the command
-- replaces the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control rate control>
-- configuration maintained by the video session with the configuration
-- specified in the
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlInfoKHR'
-- structure included in the @pCodingControlInfo->pNext@ chain.
--
-- If @pCodingControlInfo->flags@ includes
-- 'VIDEO_CODING_CONTROL_ENCODE_QUALITY_LEVEL_BIT_KHR', then the command
-- changes the current
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quality-level video encode quality level>
-- to the value specified in the @qualityLevel@ member of the
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeQualityLevelInfoKHR'
-- structure included in the @pCodingControlInfo->pNext@ chain.
--
-- == Valid Usage
--
-- -   #VUID-vkCmdControlVideoCodingKHR-flags-07017# If
--     @pCodingControlInfo->flags@ does not include
--     'VIDEO_CODING_CONTROL_RESET_BIT_KHR', then the bound video session
--     /must/ not be in
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-uninitialized uninitialized>
--     state at the time the command is executed on the device
--
-- -   #VUID-vkCmdControlVideoCodingKHR-pCodingControlInfo-08243# If the
--     bound video session was not created with an encode operation, then
--     @pCodingControlInfo->flags@ /must/ not include
--     'VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_BIT_KHR' or
--     'VIDEO_CODING_CONTROL_ENCODE_QUALITY_LEVEL_BIT_KHR'
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-vkCmdControlVideoCodingKHR-commandBuffer-parameter#
--     @commandBuffer@ /must/ be a valid
--     'Vulkan.Core10.Handles.CommandBuffer' handle
--
-- -   #VUID-vkCmdControlVideoCodingKHR-pCodingControlInfo-parameter#
--     @pCodingControlInfo@ /must/ be a valid pointer to a valid
--     'VideoCodingControlInfoKHR' structure
--
-- -   #VUID-vkCmdControlVideoCodingKHR-commandBuffer-recording#
--     @commandBuffer@ /must/ be in the
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#commandbuffers-lifecycle recording state>
--
-- -   #VUID-vkCmdControlVideoCodingKHR-commandBuffer-cmdpool# The
--     'Vulkan.Core10.Handles.CommandPool' that @commandBuffer@ was
--     allocated from /must/ support
--     'Vulkan.Core10.Enums.QueueFlagBits.QUEUE_VIDEO_DECODE_BIT_KHR', or
--     'Vulkan.Core10.Enums.QueueFlagBits.QUEUE_VIDEO_ENCODE_BIT_KHR'
--     operations
--
-- -   #VUID-vkCmdControlVideoCodingKHR-renderpass# This command /must/
--     only be called outside of a render pass instance
--
-- -   #VUID-vkCmdControlVideoCodingKHR-suspended# This command /must/ not
--     be called between suspended render pass instances
--
-- -   #VUID-vkCmdControlVideoCodingKHR-videocoding# This command /must/
--     only be called inside of a video coding scope
--
-- -   #VUID-vkCmdControlVideoCodingKHR-bufferlevel# @commandBuffer@ /must/
--     be a primary 'Vulkan.Core10.Handles.CommandBuffer'
--
-- == Host Synchronization
--
-- -   Host access to @commandBuffer@ /must/ be externally synchronized
--
-- -   Host access to the 'Vulkan.Core10.Handles.CommandPool' that
--     @commandBuffer@ was allocated from /must/ be externally synchronized
--
-- == Command Properties
--
-- \'
--
-- +----------------------------------------------------------------------------------------------------------------------------+------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------------------------------------------------------------------------------------------------------------------------------+
-- | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkCommandBufferLevel Command Buffer Levels> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#vkCmdBeginRenderPass Render Pass Scope> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#vkCmdBeginVideoCodingKHR Video Coding Scope> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkQueueFlagBits Supported Queue Types> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-queueoperation-command-types Command Type> |
-- +============================================================================================================================+========================================================================================================================+=============================================================================================================================+=======================================================================================================================+========================================================================================================================================+
-- | Primary                                                                                                                    | Outside                                                                                                                | Inside                                                                                                                      | VK_QUEUE_VIDEO_DECODE_BIT_KHR                                                                                         | Action                                                                                                                                 |
-- |                                                                                                                            |                                                                                                                        |                                                                                                                             | VK_QUEUE_VIDEO_ENCODE_BIT_KHR                                                                                         |                                                                                                                                        |
-- +----------------------------------------------------------------------------------------------------------------------------+------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------------------------------------------------------------------------------------------------------------------------------+
--
-- == Conditional Rendering
--
-- vkCmdControlVideoCodingKHR is not affected by
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#drawing-conditional-rendering conditional rendering>
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.Handles.CommandBuffer', 'VideoCodingControlInfoKHR'
cmdControlVideoCodingKHR :: forall a io
                          . ( Extendss VideoCodingControlInfoKHR a
                            , PokeChain a
                            , MonadIO io )
                         => -- | @commandBuffer@ is the command buffer in which to record the command.
                            CommandBuffer
                         -> -- | @pCodingControlInfo@ is a pointer to a 'VideoCodingControlInfoKHR'
                            -- structure specifying the control parameters.
                            (VideoCodingControlInfoKHR a)
                         -> io ()
cmdControlVideoCodingKHR commandBuffer
                           codingControlInfo = liftIO . evalContT $ do
  vkCmdControlVideoCodingKHRPtr <- lift $ pVkCmdControlVideoCodingKHR <$> getVideoDeviceCmds (case commandBuffer of CommandBuffer{deviceCmds} -> deviceCmds)
  lift $ unless (vkCmdControlVideoCodingKHRPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkCmdControlVideoCodingKHR is null" Nothing Nothing
  let vkCmdControlVideoCodingKHR' = mkVkCmdControlVideoCodingKHR vkCmdControlVideoCodingKHRPtr
  pCodingControlInfo <- ContT $ withCStruct (codingControlInfo)
  lift $ traceAroundEvent "vkCmdControlVideoCodingKHR" (vkCmdControlVideoCodingKHR'
                                                          (commandBufferHandle (commandBuffer))
                                                          (forgetExtensions pCodingControlInfo))
  pure $ ()


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkCmdEndVideoCodingKHR
  :: FunPtr (Ptr CommandBuffer_T -> Ptr VideoEndCodingInfoKHR -> IO ()) -> Ptr CommandBuffer_T -> Ptr VideoEndCodingInfoKHR -> IO ()

-- | vkCmdEndVideoCodingKHR - End video coding scope
--
-- = Description
--
-- After ending a video coding scope, the video session object, the
-- optional video session parameters object, and all
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#bound-reference-picture-resources reference picture resources>
-- previously bound by the corresponding 'cmdBeginVideoCodingKHR' command
-- are /unbound/.
--
-- == Valid Usage
--
-- -   #VUID-vkCmdEndVideoCodingKHR-None-07251# There /must/ be no
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-operation-active active>
--     queries
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-vkCmdEndVideoCodingKHR-commandBuffer-parameter#
--     @commandBuffer@ /must/ be a valid
--     'Vulkan.Core10.Handles.CommandBuffer' handle
--
-- -   #VUID-vkCmdEndVideoCodingKHR-pEndCodingInfo-parameter#
--     @pEndCodingInfo@ /must/ be a valid pointer to a valid
--     'VideoEndCodingInfoKHR' structure
--
-- -   #VUID-vkCmdEndVideoCodingKHR-commandBuffer-recording#
--     @commandBuffer@ /must/ be in the
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#commandbuffers-lifecycle recording state>
--
-- -   #VUID-vkCmdEndVideoCodingKHR-commandBuffer-cmdpool# The
--     'Vulkan.Core10.Handles.CommandPool' that @commandBuffer@ was
--     allocated from /must/ support
--     'Vulkan.Core10.Enums.QueueFlagBits.QUEUE_VIDEO_DECODE_BIT_KHR', or
--     'Vulkan.Core10.Enums.QueueFlagBits.QUEUE_VIDEO_ENCODE_BIT_KHR'
--     operations
--
-- -   #VUID-vkCmdEndVideoCodingKHR-renderpass# This command /must/ only be
--     called outside of a render pass instance
--
-- -   #VUID-vkCmdEndVideoCodingKHR-suspended# This command /must/ not be
--     called between suspended render pass instances
--
-- -   #VUID-vkCmdEndVideoCodingKHR-videocoding# This command /must/ only
--     be called inside of a video coding scope
--
-- -   #VUID-vkCmdEndVideoCodingKHR-bufferlevel# @commandBuffer@ /must/ be
--     a primary 'Vulkan.Core10.Handles.CommandBuffer'
--
-- == Host Synchronization
--
-- -   Host access to @commandBuffer@ /must/ be externally synchronized
--
-- -   Host access to the 'Vulkan.Core10.Handles.CommandPool' that
--     @commandBuffer@ was allocated from /must/ be externally synchronized
--
-- == Command Properties
--
-- \'
--
-- +----------------------------------------------------------------------------------------------------------------------------+------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------------------------------------------------------------------------------------------------------------------------------+
-- | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkCommandBufferLevel Command Buffer Levels> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#vkCmdBeginRenderPass Render Pass Scope> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#vkCmdBeginVideoCodingKHR Video Coding Scope> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkQueueFlagBits Supported Queue Types> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-queueoperation-command-types Command Type> |
-- +============================================================================================================================+========================================================================================================================+=============================================================================================================================+=======================================================================================================================+========================================================================================================================================+
-- | Primary                                                                                                                    | Outside                                                                                                                | Inside                                                                                                                      | VK_QUEUE_VIDEO_DECODE_BIT_KHR                                                                                         | Action                                                                                                                                 |
-- |                                                                                                                            |                                                                                                                        |                                                                                                                             | VK_QUEUE_VIDEO_ENCODE_BIT_KHR                                                                                         | State                                                                                                                                  |
-- +----------------------------------------------------------------------------------------------------------------------------+------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------------------------------------------------------------------------------------------------------------------------------+
--
-- == Conditional Rendering
--
-- vkCmdEndVideoCodingKHR is not affected by
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#drawing-conditional-rendering conditional rendering>
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.Handles.CommandBuffer', 'VideoEndCodingInfoKHR'
cmdEndVideoCodingKHR :: forall io
                      . (MonadIO io)
                     => -- | @commandBuffer@ is the command buffer in which to record the command.
                        CommandBuffer
                     -> -- | @pEndCodingInfo@ is a pointer to a 'VideoEndCodingInfoKHR' structure
                        -- specifying the parameters for ending the video coding scope.
                        VideoEndCodingInfoKHR
                     -> io ()
cmdEndVideoCodingKHR commandBuffer endCodingInfo = liftIO . evalContT $ do
  vkCmdEndVideoCodingKHRPtr <- lift $ pVkCmdEndVideoCodingKHR <$> getVideoDeviceCmds (case commandBuffer of CommandBuffer{deviceCmds} -> deviceCmds)
  lift $ unless (vkCmdEndVideoCodingKHRPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkCmdEndVideoCodingKHR is null" Nothing Nothing
  let vkCmdEndVideoCodingKHR' = mkVkCmdEndVideoCodingKHR vkCmdEndVideoCodingKHRPtr
  pEndCodingInfo <- ContT $ withCStruct (endCodingInfo)
  lift $ traceAroundEvent "vkCmdEndVideoCodingKHR" (vkCmdEndVideoCodingKHR'
                                                      (commandBufferHandle (commandBuffer))
                                                      pEndCodingInfo)
  pure $ ()


-- | VkQueueFamilyVideoPropertiesKHR - Structure describing video codec
-- operations supported by a queue family
--
-- = Description
--
-- If this structure is included in the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.QueueFamilyProperties2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceQueueFamilyProperties2',
-- then it is filled with the set of video codec operations supported by
-- the specified queue family.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.QueueFamilyProperties2'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoCodecOperationFlagsKHR'
data QueueFamilyVideoPropertiesKHR = QueueFamilyVideoPropertiesKHR
  { -- | @videoCodecOperations@ is a bitmask of 'VideoCodecOperationFlagBitsKHR'
    -- that indicates the set of video codec operations supported by the queue
    -- family.
    videoCodecOperations :: VideoCodecOperationFlagsKHR }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (QueueFamilyVideoPropertiesKHR)
#endif
deriving instance Show QueueFamilyVideoPropertiesKHR

instance Extends QueueFamilyProperties2 QueueFamilyVideoPropertiesKHR

instance ToCStruct QueueFamilyVideoPropertiesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p QueueFamilyVideoPropertiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_QUEUE_FAMILY_VIDEO_PROPERTIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoCodecOperationFlagsKHR)) (videoCodecOperations)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_QUEUE_FAMILY_VIDEO_PROPERTIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoCodecOperationFlagsKHR)) (zero)
    f

instance FromCStruct QueueFamilyVideoPropertiesKHR where
  peekCStruct p = do
    videoCodecOperations <- peek @VideoCodecOperationFlagsKHR ((p `plusPtr` 16 :: Ptr VideoCodecOperationFlagsKHR))
    pure $ QueueFamilyVideoPropertiesKHR
             videoCodecOperations

instance Storable QueueFamilyVideoPropertiesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero QueueFamilyVideoPropertiesKHR where
  zero = QueueFamilyVideoPropertiesKHR
           zero


-- | VkQueueFamilyQueryResultStatusPropertiesKHR - Structure specifying
-- support for result status query
--
-- = Description
--
-- If this structure is included in the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.QueueFamilyProperties2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceQueueFamilyProperties2',
-- then it is filled with information about whether
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-result-status-only result status queries>
-- are supported by the specified queue family.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.QueueFamilyProperties2'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data QueueFamilyQueryResultStatusPropertiesKHR = QueueFamilyQueryResultStatusPropertiesKHR
  { -- | @queryResultStatusSupport@ reports 'Vulkan.Core10.FundamentalTypes.TRUE'
    -- if query type
    -- 'Vulkan.Core10.Enums.QueryType.QUERY_TYPE_RESULT_STATUS_ONLY_KHR' and
    -- use of
    -- 'Vulkan.Core10.Enums.QueryResultFlagBits.QUERY_RESULT_WITH_STATUS_BIT_KHR'
    -- are supported.
    queryResultStatusSupport :: Bool }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (QueueFamilyQueryResultStatusPropertiesKHR)
#endif
deriving instance Show QueueFamilyQueryResultStatusPropertiesKHR

instance Extends QueueFamilyProperties2 QueueFamilyQueryResultStatusPropertiesKHR

instance ToCStruct QueueFamilyQueryResultStatusPropertiesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p QueueFamilyQueryResultStatusPropertiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_QUEUE_FAMILY_QUERY_RESULT_STATUS_PROPERTIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (queryResultStatusSupport))
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_QUEUE_FAMILY_QUERY_RESULT_STATUS_PROPERTIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct QueueFamilyQueryResultStatusPropertiesKHR where
  peekCStruct p = do
    queryResultStatusSupport <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    pure $ QueueFamilyQueryResultStatusPropertiesKHR
             (bool32ToBool queryResultStatusSupport)

instance Storable QueueFamilyQueryResultStatusPropertiesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero QueueFamilyQueryResultStatusPropertiesKHR where
  zero = QueueFamilyQueryResultStatusPropertiesKHR
           zero


-- | VkVideoProfileListInfoKHR - Structure specifying one or more video
-- profiles used in conjunction
--
-- = Description
--
-- Video transcoding is an example of a use case that necessitates the
-- specification of multiple profiles in various contexts.
--
-- When the application provides a video decode profile and one or more
-- video encode profiles in the profile list, the implementation ensures
-- that any capabilitities returned or resources created are suitable for
-- the video transcoding use cases without the need for manual data
-- transformations.
--
-- == Valid Usage
--
-- -   #VUID-VkVideoProfileListInfoKHR-pProfiles-06813# @pProfiles@ /must/
--     not contain more than one element whose @videoCodecOperation@ member
--     specifies a decode operation
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoProfileListInfoKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_PROFILE_LIST_INFO_KHR'
--
-- -   #VUID-VkVideoProfileListInfoKHR-pProfiles-parameter# If
--     @profileCount@ is not @0@, @pProfiles@ /must/ be a valid pointer to
--     an array of @profileCount@ valid 'VideoProfileInfoKHR' structures
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structures>]
--
--     -   'Vulkan.Core10.Buffer.BufferCreateInfo'
--
--     -   'Vulkan.Core10.Image.ImageCreateInfo'
--
--     -   'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceImageFormatInfo2'
--
--     -   'PhysicalDeviceVideoFormatInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType', 'VideoProfileInfoKHR'
data VideoProfileListInfoKHR = VideoProfileListInfoKHR
  { -- | @pProfiles@ is a pointer to an array of 'VideoProfileInfoKHR'
    -- structures.
    profiles :: Vector (SomeStruct VideoProfileInfoKHR) }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoProfileListInfoKHR)
#endif
deriving instance Show VideoProfileListInfoKHR

instance Extends PhysicalDeviceImageFormatInfo2 VideoProfileListInfoKHR
instance Extends ImageCreateInfo VideoProfileListInfoKHR
instance Extends BufferCreateInfo VideoProfileListInfoKHR

instance ToCStruct VideoProfileListInfoKHR where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoProfileListInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_PROFILE_LIST_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word32)) ((fromIntegral (Data.Vector.length $ (profiles)) :: Word32))
    pPProfiles' <- ContT $ allocaBytes @(VideoProfileInfoKHR _) ((Data.Vector.length (profiles)) * 32)
    Data.Vector.imapM_ (\i e -> ContT $ pokeSomeCStruct (forgetExtensions (pPProfiles' `plusPtr` (32 * (i)) :: Ptr (VideoProfileInfoKHR _))) (e) . ($ ())) (profiles)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr (VideoProfileInfoKHR _)))) (pPProfiles')
    lift $ f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_PROFILE_LIST_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    f

instance FromCStruct VideoProfileListInfoKHR where
  peekCStruct p = do
    profileCount <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    pProfiles <- peek @(Ptr (VideoProfileInfoKHR _)) ((p `plusPtr` 24 :: Ptr (Ptr (VideoProfileInfoKHR _))))
    pProfiles' <- generateM (fromIntegral profileCount) (\i -> peekSomeCStruct (forgetExtensions ((pProfiles `advancePtrBytes` (32 * (i)) :: Ptr (VideoProfileInfoKHR _)))))
    pure $ VideoProfileListInfoKHR
             pProfiles'

instance Zero VideoProfileListInfoKHR where
  zero = VideoProfileListInfoKHR
           mempty


-- | VkPhysicalDeviceVideoFormatInfoKHR - Structure specifying the codec
-- video format
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkPhysicalDeviceVideoFormatInfoKHR-sType-sType# @sType@ /must/
--     be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_FORMAT_INFO_KHR'
--
-- -   #VUID-VkPhysicalDeviceVideoFormatInfoKHR-pNext-pNext# Each @pNext@
--     member of any structure (including this one) in the @pNext@ chain
--     /must/ be either @NULL@ or a pointer to a valid instance of
--     'Vulkan.Extensions.VK_KHR_extended_flags.ImageUsageFlags2CreateInfoKHR'
--     or 'VideoProfileListInfoKHR'
--
-- -   #VUID-VkPhysicalDeviceVideoFormatInfoKHR-sType-unique# The @sType@
--     value of each structure in the @pNext@ chain /must/ be unique
--
-- -   #VUID-VkPhysicalDeviceVideoFormatInfoKHR-imageUsage-parameter#
--     @imageUsage@ /must/ be a valid combination of
--     'Vulkan.Core10.Enums.ImageUsageFlagBits.ImageUsageFlagBits' values
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.ImageUsageFlags',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'getPhysicalDeviceVideoFormatPropertiesKHR'
data PhysicalDeviceVideoFormatInfoKHR (es :: [Type]) = PhysicalDeviceVideoFormatInfoKHR
  { -- | @pNext@ is @NULL@ or a pointer to a structure extending this structure.
    next :: Chain es
  , -- | @imageUsage@ is a bitmask of
    -- 'Vulkan.Core10.Enums.ImageUsageFlagBits.ImageUsageFlagBits' specifying
    -- the intended usage of the video images.
    imageUsage :: ImageUsageFlags
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceVideoFormatInfoKHR (es :: [Type]))
#endif
deriving instance Show (Chain es) => Show (PhysicalDeviceVideoFormatInfoKHR es)

instance Extends PhysicalDeviceVideoFormatInfoKHR VideoProfileListInfoKHR
instance Extends PhysicalDeviceVideoFormatInfoKHR ImageUsageFlags2CreateInfoKHR

instance Extensible PhysicalDeviceVideoFormatInfoKHR where
  extensibleTypeName = "PhysicalDeviceVideoFormatInfoKHR"
  setNext PhysicalDeviceVideoFormatInfoKHR{..} next' = PhysicalDeviceVideoFormatInfoKHR{next = next', ..}
  getNext PhysicalDeviceVideoFormatInfoKHR{..} = next
  extends :: forall e b proxy. Typeable e => proxy e -> (Extends PhysicalDeviceVideoFormatInfoKHR e => b) -> Maybe b
  extends _ f
    | Just Refl <- eqT @e @VideoProfileListInfoKHR = Just f
    | Just Refl <- eqT @e @ImageUsageFlags2CreateInfoKHR = Just f
    | otherwise = Nothing
  extensionType = \case
    STRUCTURE_TYPE_VIDEO_PROFILE_LIST_INFO_KHR -> Just (SomeExtension (Proxy @VideoProfileListInfoKHR))
    STRUCTURE_TYPE_IMAGE_USAGE_FLAGS_2_CREATE_INFO_KHR -> Just (SomeExtension (Proxy @ImageUsageFlags2CreateInfoKHR))
    _ -> Nothing

instance ( Extendss PhysicalDeviceVideoFormatInfoKHR es
         , PokeChain es ) => ToCStruct (PhysicalDeviceVideoFormatInfoKHR es) where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceVideoFormatInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_FORMAT_INFO_KHR)
    pNext'' <- fmap castPtr . ContT $ withChain (next)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext''
    lift $ poke ((p `plusPtr` 16 :: Ptr ImageUsageFlags)) (imageUsage)
    lift $ f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_FORMAT_INFO_KHR)
    pNext' <- fmap castPtr . ContT $ withZeroChain @es
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext'
    lift $ poke ((p `plusPtr` 16 :: Ptr ImageUsageFlags)) (zero)
    lift $ f

instance ( Extendss PhysicalDeviceVideoFormatInfoKHR es
         , PeekChain es ) => FromCStruct (PhysicalDeviceVideoFormatInfoKHR es) where
  peekCStruct p = do
    pNext <- peek @(Ptr ()) ((p `plusPtr` 8 :: Ptr (Ptr ())))
    next <- peekChain (castPtr pNext)
    imageUsage <- peek @ImageUsageFlags ((p `plusPtr` 16 :: Ptr ImageUsageFlags))
    pure $ PhysicalDeviceVideoFormatInfoKHR
             next imageUsage

instance es ~ '[] => Zero (PhysicalDeviceVideoFormatInfoKHR es) where
  zero = PhysicalDeviceVideoFormatInfoKHR
           ()
           zero


-- | VkVideoFormatPropertiesKHR - Structure enumerating the video image
-- formats
--
-- = Description
--
-- Only create flags representable in
-- 'Vulkan.Core10.Enums.ImageCreateFlagBits.ImageCreateFlagBits' are
-- returned in @imageCreateFlags@. If the @pNext@ chain includes a
-- 'Vulkan.Extensions.VK_KHR_extended_flags.ImageCreateFlags2CreateInfoKHR'
-- structure, all create flags are returned in
-- 'Vulkan.Extensions.VK_KHR_extended_flags.ImageCreateFlags2CreateInfoKHR'::@flags@.
--
-- Only usage flags representable in
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.ImageUsageFlagBits' are returned
-- in @imageUsageFlags@. If the @pNext@ chain includes a
-- 'Vulkan.Extensions.VK_KHR_extended_flags.ImageUsageFlags2CreateInfoKHR'
-- structure, all usage flags are returned in
-- 'Vulkan.Extensions.VK_KHR_extended_flags.ImageUsageFlags2CreateInfoKHR'::@usage@.
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoFormatPropertiesKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_FORMAT_PROPERTIES_KHR'
--
-- -   #VUID-VkVideoFormatPropertiesKHR-pNext-pNext# Each @pNext@ member of
--     any structure (including this one) in the @pNext@ chain /must/ be
--     either @NULL@ or a pointer to a valid instance of
--     'Vulkan.Extensions.VK_KHR_extended_flags.ImageCreateFlags2CreateInfoKHR',
--     'Vulkan.Extensions.VK_KHR_extended_flags.ImageUsageFlags2CreateInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoFormatAV1QuantizationMapPropertiesKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoFormatH265QuantizationMapPropertiesKHR',
--     or
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoFormatQuantizationMapPropertiesKHR'
--
-- -   #VUID-VkVideoFormatPropertiesKHR-sType-unique# The @sType@ value of
--     each structure in the @pNext@ chain /must/ be unique
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.ImageView.ComponentMapping',
-- 'Vulkan.Core10.Enums.Format.Format',
-- 'Vulkan.Core10.Enums.ImageCreateFlagBits.ImageCreateFlags',
-- 'Vulkan.Core10.Enums.ImageTiling.ImageTiling',
-- 'Vulkan.Core10.Enums.ImageType.ImageType',
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.ImageUsageFlags',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'getPhysicalDeviceVideoFormatPropertiesKHR'
data VideoFormatPropertiesKHR (es :: [Type]) = VideoFormatPropertiesKHR
  { -- | @pNext@ is @NULL@ or a pointer to a structure extending this structure.
    next :: Chain es
  , -- | @format@ is a 'Vulkan.Core10.Enums.Format.Format' that specifies the
    -- format that /can/ be used with the specified video profiles and image
    -- usages.
    format :: Format
  , -- | @componentMapping@ defines the color channel order used for the format.
    -- @format@ along with @componentMapping@ describe how the color channels
    -- are ordered when producing video decoder output or are expected to be
    -- ordered in video encoder input, when applicable. If the @format@
    -- reported does not require component swizzling then all members of
    -- @componentMapping@ will be set to
    -- 'Vulkan.Core10.Enums.ComponentSwizzle.COMPONENT_SWIZZLE_IDENTITY'.
    componentMapping :: ComponentMapping
  , -- | @imageCreateFlags@ is a bitmask of
    -- 'Vulkan.Core10.Enums.ImageCreateFlagBits.ImageCreateFlagBits' specifying
    -- the supported image creation flags for the format.
    imageCreateFlags :: ImageCreateFlags
  , -- | @imageType@ is a 'Vulkan.Core10.Enums.ImageType.ImageType' that
    -- specifies the image type the format /can/ be used with.
    imageType :: ImageType
  , -- | @imageTiling@ is a 'Vulkan.Core10.Enums.ImageTiling.ImageTiling' that
    -- specifies the image tiling the format /can/ be used with.
    imageTiling :: ImageTiling
  , -- | @imageUsageFlags@ is a bitmask of
    -- 'Vulkan.Core10.Enums.ImageUsageFlagBits.ImageUsageFlagBits' specifying
    -- the supported image usage flags for the format.
    imageUsageFlags :: ImageUsageFlags
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoFormatPropertiesKHR (es :: [Type]))
#endif
deriving instance Show (Chain es) => Show (VideoFormatPropertiesKHR es)

instance Extends VideoFormatPropertiesKHR VideoFormatAV1QuantizationMapPropertiesKHR
instance Extends VideoFormatPropertiesKHR VideoFormatH265QuantizationMapPropertiesKHR
instance Extends VideoFormatPropertiesKHR VideoFormatQuantizationMapPropertiesKHR
instance Extends VideoFormatPropertiesKHR ImageUsageFlags2CreateInfoKHR
instance Extends VideoFormatPropertiesKHR ImageCreateFlags2CreateInfoKHR

instance Extensible VideoFormatPropertiesKHR where
  extensibleTypeName = "VideoFormatPropertiesKHR"
  setNext VideoFormatPropertiesKHR{..} next' = VideoFormatPropertiesKHR{next = next', ..}
  getNext VideoFormatPropertiesKHR{..} = next
  extends :: forall e b proxy. Typeable e => proxy e -> (Extends VideoFormatPropertiesKHR e => b) -> Maybe b
  extends _ f
    | Just Refl <- eqT @e @VideoFormatAV1QuantizationMapPropertiesKHR = Just f
    | Just Refl <- eqT @e @VideoFormatH265QuantizationMapPropertiesKHR = Just f
    | Just Refl <- eqT @e @VideoFormatQuantizationMapPropertiesKHR = Just f
    | Just Refl <- eqT @e @ImageUsageFlags2CreateInfoKHR = Just f
    | Just Refl <- eqT @e @ImageCreateFlags2CreateInfoKHR = Just f
    | otherwise = Nothing
  extensionType = \case
    STRUCTURE_TYPE_VIDEO_FORMAT_AV1_QUANTIZATION_MAP_PROPERTIES_KHR -> Just (SomeExtension (Proxy @VideoFormatAV1QuantizationMapPropertiesKHR))
    STRUCTURE_TYPE_VIDEO_FORMAT_H265_QUANTIZATION_MAP_PROPERTIES_KHR -> Just (SomeExtension (Proxy @VideoFormatH265QuantizationMapPropertiesKHR))
    STRUCTURE_TYPE_VIDEO_FORMAT_QUANTIZATION_MAP_PROPERTIES_KHR -> Just (SomeExtension (Proxy @VideoFormatQuantizationMapPropertiesKHR))
    STRUCTURE_TYPE_IMAGE_USAGE_FLAGS_2_CREATE_INFO_KHR -> Just (SomeExtension (Proxy @ImageUsageFlags2CreateInfoKHR))
    STRUCTURE_TYPE_IMAGE_CREATE_FLAGS_2_CREATE_INFO_KHR -> Just (SomeExtension (Proxy @ImageCreateFlags2CreateInfoKHR))
    _ -> Nothing

instance ( Extendss VideoFormatPropertiesKHR es
         , PokeChain es ) => ToCStruct (VideoFormatPropertiesKHR es) where
  withCStruct x f = allocaBytes 56 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoFormatPropertiesKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_FORMAT_PROPERTIES_KHR)
    pNext'' <- fmap castPtr . ContT $ withChain (next)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext''
    lift $ poke ((p `plusPtr` 16 :: Ptr Format)) (format)
    lift $ poke ((p `plusPtr` 20 :: Ptr ComponentMapping)) (componentMapping)
    lift $ poke ((p `plusPtr` 36 :: Ptr ImageCreateFlags)) (imageCreateFlags)
    lift $ poke ((p `plusPtr` 40 :: Ptr ImageType)) (imageType)
    lift $ poke ((p `plusPtr` 44 :: Ptr ImageTiling)) (imageTiling)
    lift $ poke ((p `plusPtr` 48 :: Ptr ImageUsageFlags)) (imageUsageFlags)
    lift $ f
  cStructSize = 56
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_FORMAT_PROPERTIES_KHR)
    pNext' <- fmap castPtr . ContT $ withZeroChain @es
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext'
    lift $ poke ((p `plusPtr` 16 :: Ptr Format)) (zero)
    lift $ poke ((p `plusPtr` 20 :: Ptr ComponentMapping)) (zero)
    lift $ poke ((p `plusPtr` 36 :: Ptr ImageCreateFlags)) (zero)
    lift $ poke ((p `plusPtr` 40 :: Ptr ImageType)) (zero)
    lift $ poke ((p `plusPtr` 44 :: Ptr ImageTiling)) (zero)
    lift $ poke ((p `plusPtr` 48 :: Ptr ImageUsageFlags)) (zero)
    lift $ f

instance ( Extendss VideoFormatPropertiesKHR es
         , PeekChain es ) => FromCStruct (VideoFormatPropertiesKHR es) where
  peekCStruct p = do
    pNext <- peek @(Ptr ()) ((p `plusPtr` 8 :: Ptr (Ptr ())))
    next <- peekChain (castPtr pNext)
    format <- peek @Format ((p `plusPtr` 16 :: Ptr Format))
    componentMapping <- peekCStruct @ComponentMapping ((p `plusPtr` 20 :: Ptr ComponentMapping))
    imageCreateFlags <- peek @ImageCreateFlags ((p `plusPtr` 36 :: Ptr ImageCreateFlags))
    imageType <- peek @ImageType ((p `plusPtr` 40 :: Ptr ImageType))
    imageTiling <- peek @ImageTiling ((p `plusPtr` 44 :: Ptr ImageTiling))
    imageUsageFlags <- peek @ImageUsageFlags ((p `plusPtr` 48 :: Ptr ImageUsageFlags))
    pure $ VideoFormatPropertiesKHR
             next
             format
             componentMapping
             imageCreateFlags
             imageType
             imageTiling
             imageUsageFlags

instance es ~ '[] => Zero (VideoFormatPropertiesKHR es) where
  zero = VideoFormatPropertiesKHR
           ()
           zero
           zero
           zero
           zero
           zero
           zero


-- | VkVideoProfileInfoKHR - Structure specifying a video profile
--
-- = Description
--
-- Video profiles are provided as input to video capability queries such as
-- 'getPhysicalDeviceVideoCapabilitiesKHR' or
-- 'getPhysicalDeviceVideoFormatPropertiesKHR', as well as when creating
-- resources to be used by video coding operations such as images, buffers,
-- query pools, and video sessions.
--
-- The full description of a video profile is specified by an instance of
-- this structure, and the codec-specific and auxiliary structures provided
-- in its @pNext@ chain.
--
-- When this structure is specified as an input parameter to
-- 'getPhysicalDeviceVideoCapabilitiesKHR', or through the @pProfiles@
-- member of a 'VideoProfileListInfoKHR' structure in the @pNext@ chain of
-- the input parameter of a query command such as
-- 'getPhysicalDeviceVideoFormatPropertiesKHR' or
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceImageFormatProperties2',
-- the following error codes indicate specific causes of the failure of the
-- query operation:
--
-- -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PICTURE_LAYOUT_NOT_SUPPORTED_KHR'
--     specifies that the requested video picture layout (e.g. through the
--     @pictureLayout@ member of a
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264ProfileInfoKHR'
--     structure included in the @pNext@ chain of 'VideoProfileInfoKHR') is
--     not supported.
--
-- -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PROFILE_OPERATION_NOT_SUPPORTED_KHR'
--     specifies that a video profile operation specified by
--     @videoCodecOperation@ is not supported.
--
-- -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PROFILE_FORMAT_NOT_SUPPORTED_KHR'
--     specifies that video format parameters specified by
--     @chromaSubsampling@, @lumaBitDepth@, or @chromaBitDepth@ are not
--     supported.
--
-- -   'Vulkan.Core10.Enums.Result.ERROR_VIDEO_PROFILE_CODEC_NOT_SUPPORTED_KHR'
--     specifies that the codec-specific parameters corresponding to the
--     video codec operation are not supported.
--
-- == Valid Usage
--
-- -   #VUID-VkVideoProfileInfoKHR-chromaSubsampling-07013#
--     @chromaSubsampling@ /must/ have a single bit set
--
-- -   #VUID-VkVideoProfileInfoKHR-lumaBitDepth-07014# @lumaBitDepth@
--     /must/ have a single bit set
--
-- -   #VUID-VkVideoProfileInfoKHR-chromaSubsampling-07015# If
--     @chromaSubsampling@ is not
--     'VIDEO_CHROMA_SUBSAMPLING_MONOCHROME_BIT_KHR', then @chromaBitDepth@
--     /must/ have a single bit set
--
-- -   #VUID-VkVideoProfileInfoKHR-videoCodecOperation-07179# If
--     @videoCodecOperation@ is
--     'VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR', then the @pNext@ chain
--     /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264ProfileInfoKHR'
--     structure
--
-- -   #VUID-VkVideoProfileInfoKHR-videoCodecOperation-07180# If
--     @videoCodecOperation@ is
--     'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR', then the @pNext@ chain
--     /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265ProfileInfoKHR'
--     structure
--
-- -   #VUID-VkVideoProfileInfoKHR-videoCodecOperation-10791# If
--     @videoCodecOperation@ is 'VIDEO_CODEC_OPERATION_DECODE_VP9_BIT_KHR',
--     then the @pNext@ chain /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_vp9.VideoDecodeVP9ProfileInfoKHR'
--     structure
--
-- -   #VUID-VkVideoProfileInfoKHR-videoCodecOperation-09256# If
--     @videoCodecOperation@ is 'VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR',
--     then the @pNext@ chain /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1ProfileInfoKHR'
--     structure
--
-- -   #VUID-VkVideoProfileInfoKHR-videoCodecOperation-07181# If
--     @videoCodecOperation@ is
--     'VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR', then the @pNext@ chain
--     /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264ProfileInfoKHR'
--     structure
--
-- -   #VUID-VkVideoProfileInfoKHR-videoCodecOperation-07182# If
--     @videoCodecOperation@ is
--     'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR', then the @pNext@ chain
--     /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265ProfileInfoKHR'
--     structure
--
-- -   #VUID-VkVideoProfileInfoKHR-videoCodecOperation-10262# If
--     @videoCodecOperation@ is 'VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR',
--     then the @pNext@ chain /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1ProfileInfoKHR'
--     structure
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoProfileInfoKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_PROFILE_INFO_KHR'
--
-- -   #VUID-VkVideoProfileInfoKHR-videoCodecOperation-parameter#
--     @videoCodecOperation@ /must/ be a valid
--     'VideoCodecOperationFlagBitsKHR' value
--
-- -   #VUID-VkVideoProfileInfoKHR-chromaSubsampling-parameter#
--     @chromaSubsampling@ /must/ be a valid combination of
--     'VideoChromaSubsamplingFlagBitsKHR' values
--
-- -   #VUID-VkVideoProfileInfoKHR-lumaBitDepth-parameter# @lumaBitDepth@
--     /must/ be a valid combination of 'VideoComponentBitDepthFlagBitsKHR'
--     values
--
-- -   #VUID-VkVideoProfileInfoKHR-chromaBitDepth-parameter# If
--     @chromaBitDepth@ is not @0@, @chromaBitDepth@ /must/ be a valid
--     combination of 'VideoComponentBitDepthFlagBitsKHR' values
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Core10.Query.QueryPoolCreateInfo'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.PhysicalDeviceVideoEncodeQualityLevelInfoKHR',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoChromaSubsamplingFlagsKHR', 'VideoCodecOperationFlagBitsKHR',
-- 'VideoComponentBitDepthFlagsKHR', 'VideoProfileListInfoKHR',
-- 'VideoSessionCreateInfoKHR', 'getPhysicalDeviceVideoCapabilitiesKHR'
data VideoProfileInfoKHR (es :: [Type]) = VideoProfileInfoKHR
  { -- | @pNext@ is @NULL@ or a pointer to a structure extending this structure.
    next :: Chain es
  , -- | @videoCodecOperation@ is a 'VideoCodecOperationFlagBitsKHR' value
    -- specifying a video codec operation.
    videoCodecOperation :: VideoCodecOperationFlagBitsKHR
  , -- | @chromaSubsampling@ is a bitmask of 'VideoChromaSubsamplingFlagBitsKHR'
    -- specifying video chroma subsampling information.
    chromaSubsampling :: VideoChromaSubsamplingFlagsKHR
  , -- | @lumaBitDepth@ is a bitmask of 'VideoComponentBitDepthFlagBitsKHR'
    -- specifying video luma bit depth information.
    lumaBitDepth :: VideoComponentBitDepthFlagsKHR
  , -- | @chromaBitDepth@ is a bitmask of 'VideoComponentBitDepthFlagBitsKHR'
    -- specifying video chroma bit depth information.
    chromaBitDepth :: VideoComponentBitDepthFlagsKHR
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoProfileInfoKHR (es :: [Type]))
#endif
deriving instance Show (Chain es) => Show (VideoProfileInfoKHR es)

instance Extends QueryPoolCreateInfo (VideoProfileInfoKHR '[])
instance Extends VideoProfileInfoKHR VideoEncodeAV1ProfileInfoKHR
instance Extends VideoProfileInfoKHR VideoEncodeH265ProfileInfoKHR
instance Extends VideoProfileInfoKHR VideoEncodeH264ProfileInfoKHR
instance Extends VideoProfileInfoKHR VideoEncodeUsageInfoKHR
instance Extends VideoProfileInfoKHR VideoDecodeAV1ProfileInfoKHR
instance Extends VideoProfileInfoKHR VideoDecodeVP9ProfileInfoKHR
instance Extends VideoProfileInfoKHR VideoDecodeH265ProfileInfoKHR
instance Extends VideoProfileInfoKHR VideoDecodeH264ProfileInfoKHR
instance Extends VideoProfileInfoKHR VideoDecodeUsageInfoKHR

instance Extensible VideoProfileInfoKHR where
  extensibleTypeName = "VideoProfileInfoKHR"
  setNext VideoProfileInfoKHR{..} next' = VideoProfileInfoKHR{next = next', ..}
  getNext VideoProfileInfoKHR{..} = next
  extends :: forall e b proxy. Typeable e => proxy e -> (Extends VideoProfileInfoKHR e => b) -> Maybe b
  extends _ f
    | Just Refl <- eqT @e @VideoEncodeAV1ProfileInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH265ProfileInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH264ProfileInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeUsageInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeAV1ProfileInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeVP9ProfileInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeH265ProfileInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeH264ProfileInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeUsageInfoKHR = Just f
    | otherwise = Nothing
  extensionType = \case
    STRUCTURE_TYPE_VIDEO_ENCODE_AV1_PROFILE_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeAV1ProfileInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H265_PROFILE_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH265ProfileInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H264_PROFILE_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH264ProfileInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_USAGE_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeUsageInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_AV1_PROFILE_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeAV1ProfileInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_VP9_PROFILE_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeVP9ProfileInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_H265_PROFILE_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeH265ProfileInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_H264_PROFILE_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeH264ProfileInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_USAGE_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeUsageInfoKHR))
    _ -> Nothing

instance ( Extendss VideoProfileInfoKHR es
         , PokeChain es ) => ToCStruct (VideoProfileInfoKHR es) where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoProfileInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_PROFILE_INFO_KHR)
    pNext'' <- fmap castPtr . ContT $ withChain (next)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext''
    lift $ poke ((p `plusPtr` 16 :: Ptr VideoCodecOperationFlagBitsKHR)) (videoCodecOperation)
    lift $ poke ((p `plusPtr` 20 :: Ptr VideoChromaSubsamplingFlagsKHR)) (chromaSubsampling)
    lift $ poke ((p `plusPtr` 24 :: Ptr VideoComponentBitDepthFlagsKHR)) (lumaBitDepth)
    lift $ poke ((p `plusPtr` 28 :: Ptr VideoComponentBitDepthFlagsKHR)) (chromaBitDepth)
    lift $ f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_PROFILE_INFO_KHR)
    pNext' <- fmap castPtr . ContT $ withZeroChain @es
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext'
    lift $ poke ((p `plusPtr` 16 :: Ptr VideoCodecOperationFlagBitsKHR)) (zero)
    lift $ poke ((p `plusPtr` 20 :: Ptr VideoChromaSubsamplingFlagsKHR)) (zero)
    lift $ poke ((p `plusPtr` 24 :: Ptr VideoComponentBitDepthFlagsKHR)) (zero)
    lift $ f

instance ( Extendss VideoProfileInfoKHR es
         , PeekChain es ) => FromCStruct (VideoProfileInfoKHR es) where
  peekCStruct p = do
    pNext <- peek @(Ptr ()) ((p `plusPtr` 8 :: Ptr (Ptr ())))
    next <- peekChain (castPtr pNext)
    videoCodecOperation <- peek @VideoCodecOperationFlagBitsKHR ((p `plusPtr` 16 :: Ptr VideoCodecOperationFlagBitsKHR))
    chromaSubsampling <- peek @VideoChromaSubsamplingFlagsKHR ((p `plusPtr` 20 :: Ptr VideoChromaSubsamplingFlagsKHR))
    lumaBitDepth <- peek @VideoComponentBitDepthFlagsKHR ((p `plusPtr` 24 :: Ptr VideoComponentBitDepthFlagsKHR))
    chromaBitDepth <- peek @VideoComponentBitDepthFlagsKHR ((p `plusPtr` 28 :: Ptr VideoComponentBitDepthFlagsKHR))
    pure $ VideoProfileInfoKHR
             next
             videoCodecOperation
             chromaSubsampling
             lumaBitDepth
             chromaBitDepth

instance es ~ '[] => Zero (VideoProfileInfoKHR es) where
  zero = VideoProfileInfoKHR
           ()
           zero
           zero
           zero
           zero


-- | VkVideoCapabilitiesKHR - Structure describing general video capabilities
-- for a video profile
--
-- = Description
--
-- It is common for video compression standards to allow using all
-- reference pictures associated with active DPB slots as active reference
-- pictures, hence for video decode profiles the values returned in
-- @maxDpbSlots@ and @maxActiveReferencePictures@ are often equal.
-- Similarly, in case of video decode profiles supporting field pictures
-- the value of @maxActiveReferencePictures@ often equals @maxDpbSlots@ ×
-- 2.
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoCapabilitiesKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_CAPABILITIES_KHR'
--
-- -   #VUID-VkVideoCapabilitiesKHR-pNext-pNext# Each @pNext@ member of any
--     structure (including this one) in the @pNext@ chain /must/ be either
--     @NULL@ or a pointer to a valid instance of
--     'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1CapabilitiesKHR',
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeCapabilitiesKHR',
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264CapabilitiesKHR',
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265CapabilitiesKHR',
--     'Vulkan.Extensions.VK_KHR_video_decode_vp9.VideoDecodeVP9CapabilitiesKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeAV1QuantizationMapCapabilitiesKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeCapabilitiesKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_feedback2.VideoEncodeFeedback2CapabilitiesKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilitiesKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeH264QuantizationMapCapabilitiesKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeH265QuantizationMapCapabilitiesKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshCapabilitiesKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapCapabilitiesKHR',
--     or
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkVideoEncodeRgbConversionCapabilitiesVALVE VkVideoEncodeRgbConversionCapabilitiesVALVE>
--
-- -   #VUID-VkVideoCapabilitiesKHR-sType-unique# The @sType@ value of each
--     structure in the @pNext@ chain /must/ be unique
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.FundamentalTypes.DeviceSize',
-- 'Vulkan.Core10.ExtensionDiscovery.ExtensionProperties',
-- 'Vulkan.Core10.FundamentalTypes.Extent2D',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoCapabilityFlagsKHR', 'getPhysicalDeviceVideoCapabilitiesKHR'
data VideoCapabilitiesKHR (es :: [Type]) = VideoCapabilitiesKHR
  { -- | @pNext@ is @NULL@ or a pointer to a structure extending this structure.
    next :: Chain es
  , -- | @flags@ is a bitmask of 'VideoCapabilityFlagBitsKHR' specifying
    -- capability flags.
    flags :: VideoCapabilityFlagsKHR
  , -- | @minBitstreamBufferOffsetAlignment@ is the minimum alignment for
    -- bitstream buffer offsets.
    minBitstreamBufferOffsetAlignment :: DeviceSize
  , -- | @minBitstreamBufferSizeAlignment@ is the minimum alignment for bitstream
    -- buffer range sizes.
    minBitstreamBufferSizeAlignment :: DeviceSize
  , -- | @pictureAccessGranularity@ is the granularity at which image access to
    -- video picture resources happen.
    pictureAccessGranularity :: Extent2D
  , -- | @minCodedExtent@ is the minimum width and height of the coded frames.
    minCodedExtent :: Extent2D
  , -- | @maxCodedExtent@ is the maximum width and height of the coded frames.
    maxCodedExtent :: Extent2D
  , -- | @maxDpbSlots@ is the maximum number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slots>
    -- supported by a single video session.
    maxDpbSlots :: Word32
  , -- | @maxActiveReferencePictures@ is the maximum number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#active-reference-pictures active reference pictures>
    -- a single video coding operation /can/ use.
    maxActiveReferencePictures :: Word32
  , -- | #video-std-header-version# @stdHeaderVersion@ is a
    -- 'Vulkan.Core10.ExtensionDiscovery.ExtensionProperties' structure
    -- reporting the Video Std header name and version supported for the video
    -- profile.
    stdHeaderVersion :: ExtensionProperties
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoCapabilitiesKHR (es :: [Type]))
#endif
deriving instance Show (Chain es) => Show (VideoCapabilitiesKHR es)

instance Extends VideoCapabilitiesKHR VideoEncodeIntraRefreshCapabilitiesKHR
instance Extends VideoCapabilitiesKHR VideoEncodeAV1CapabilitiesKHR
instance Extends VideoCapabilitiesKHR VideoEncodeH265CapabilitiesKHR
instance Extends VideoCapabilitiesKHR VideoEncodeH264CapabilitiesKHR
instance Extends VideoCapabilitiesKHR VideoEncodeFeedback2CapabilitiesKHR
instance Extends VideoCapabilitiesKHR VideoEncodeCapabilitiesKHR
instance Extends VideoCapabilitiesKHR VideoDecodeAV1CapabilitiesKHR
instance Extends VideoCapabilitiesKHR VideoDecodeVP9CapabilitiesKHR
instance Extends VideoCapabilitiesKHR VideoDecodeH265CapabilitiesKHR
instance Extends VideoCapabilitiesKHR VideoDecodeH264CapabilitiesKHR
instance Extends VideoCapabilitiesKHR VideoDecodeCapabilitiesKHR
instance Extends VideoCapabilitiesKHR VideoEncodeAV1QuantizationMapCapabilitiesKHR
instance Extends VideoCapabilitiesKHR VideoEncodeH265QuantizationMapCapabilitiesKHR
instance Extends VideoCapabilitiesKHR VideoEncodeH264QuantizationMapCapabilitiesKHR
instance Extends VideoCapabilitiesKHR VideoEncodeQuantizationMapCapabilitiesKHR

instance Extensible VideoCapabilitiesKHR where
  extensibleTypeName = "VideoCapabilitiesKHR"
  setNext VideoCapabilitiesKHR{..} next' = VideoCapabilitiesKHR{next = next', ..}
  getNext VideoCapabilitiesKHR{..} = next
  extends :: forall e b proxy. Typeable e => proxy e -> (Extends VideoCapabilitiesKHR e => b) -> Maybe b
  extends _ f
    | Just Refl <- eqT @e @VideoEncodeIntraRefreshCapabilitiesKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeAV1CapabilitiesKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH265CapabilitiesKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH264CapabilitiesKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeFeedback2CapabilitiesKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeCapabilitiesKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeAV1CapabilitiesKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeVP9CapabilitiesKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeH265CapabilitiesKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeH264CapabilitiesKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeCapabilitiesKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeAV1QuantizationMapCapabilitiesKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH265QuantizationMapCapabilitiesKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH264QuantizationMapCapabilitiesKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeQuantizationMapCapabilitiesKHR = Just f
    | otherwise = Nothing
  extensionType = \case
    STRUCTURE_TYPE_VIDEO_ENCODE_INTRA_REFRESH_CAPABILITIES_KHR -> Just (SomeExtension (Proxy @VideoEncodeIntraRefreshCapabilitiesKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_AV1_CAPABILITIES_KHR -> Just (SomeExtension (Proxy @VideoEncodeAV1CapabilitiesKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H265_CAPABILITIES_KHR -> Just (SomeExtension (Proxy @VideoEncodeH265CapabilitiesKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H264_CAPABILITIES_KHR -> Just (SomeExtension (Proxy @VideoEncodeH264CapabilitiesKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_FEEDBACK_2_CAPABILITIES_KHR -> Just (SomeExtension (Proxy @VideoEncodeFeedback2CapabilitiesKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_CAPABILITIES_KHR -> Just (SomeExtension (Proxy @VideoEncodeCapabilitiesKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_AV1_CAPABILITIES_KHR -> Just (SomeExtension (Proxy @VideoDecodeAV1CapabilitiesKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_VP9_CAPABILITIES_KHR -> Just (SomeExtension (Proxy @VideoDecodeVP9CapabilitiesKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_H265_CAPABILITIES_KHR -> Just (SomeExtension (Proxy @VideoDecodeH265CapabilitiesKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_H264_CAPABILITIES_KHR -> Just (SomeExtension (Proxy @VideoDecodeH264CapabilitiesKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_CAPABILITIES_KHR -> Just (SomeExtension (Proxy @VideoDecodeCapabilitiesKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_AV1_QUANTIZATION_MAP_CAPABILITIES_KHR -> Just (SomeExtension (Proxy @VideoEncodeAV1QuantizationMapCapabilitiesKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H265_QUANTIZATION_MAP_CAPABILITIES_KHR -> Just (SomeExtension (Proxy @VideoEncodeH265QuantizationMapCapabilitiesKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H264_QUANTIZATION_MAP_CAPABILITIES_KHR -> Just (SomeExtension (Proxy @VideoEncodeH264QuantizationMapCapabilitiesKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_CAPABILITIES_KHR -> Just (SomeExtension (Proxy @VideoEncodeQuantizationMapCapabilitiesKHR))
    _ -> Nothing

instance ( Extendss VideoCapabilitiesKHR es
         , PokeChain es ) => ToCStruct (VideoCapabilitiesKHR es) where
  withCStruct x f = allocaBytes 336 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoCapabilitiesKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_CAPABILITIES_KHR)
    pNext'' <- fmap castPtr . ContT $ withChain (next)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext''
    lift $ poke ((p `plusPtr` 16 :: Ptr VideoCapabilityFlagsKHR)) (flags)
    lift $ poke ((p `plusPtr` 24 :: Ptr DeviceSize)) (minBitstreamBufferOffsetAlignment)
    lift $ poke ((p `plusPtr` 32 :: Ptr DeviceSize)) (minBitstreamBufferSizeAlignment)
    lift $ poke ((p `plusPtr` 40 :: Ptr Extent2D)) (pictureAccessGranularity)
    lift $ poke ((p `plusPtr` 48 :: Ptr Extent2D)) (minCodedExtent)
    lift $ poke ((p `plusPtr` 56 :: Ptr Extent2D)) (maxCodedExtent)
    lift $ poke ((p `plusPtr` 64 :: Ptr Word32)) (maxDpbSlots)
    lift $ poke ((p `plusPtr` 68 :: Ptr Word32)) (maxActiveReferencePictures)
    lift $ poke ((p `plusPtr` 72 :: Ptr ExtensionProperties)) (stdHeaderVersion)
    lift $ f
  cStructSize = 336
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_CAPABILITIES_KHR)
    pNext' <- fmap castPtr . ContT $ withZeroChain @es
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext'
    lift $ poke ((p `plusPtr` 16 :: Ptr VideoCapabilityFlagsKHR)) (zero)
    lift $ poke ((p `plusPtr` 24 :: Ptr DeviceSize)) (zero)
    lift $ poke ((p `plusPtr` 32 :: Ptr DeviceSize)) (zero)
    lift $ poke ((p `plusPtr` 40 :: Ptr Extent2D)) (zero)
    lift $ poke ((p `plusPtr` 48 :: Ptr Extent2D)) (zero)
    lift $ poke ((p `plusPtr` 56 :: Ptr Extent2D)) (zero)
    lift $ poke ((p `plusPtr` 64 :: Ptr Word32)) (zero)
    lift $ poke ((p `plusPtr` 68 :: Ptr Word32)) (zero)
    lift $ poke ((p `plusPtr` 72 :: Ptr ExtensionProperties)) (zero)
    lift $ f

instance ( Extendss VideoCapabilitiesKHR es
         , PeekChain es ) => FromCStruct (VideoCapabilitiesKHR es) where
  peekCStruct p = do
    pNext <- peek @(Ptr ()) ((p `plusPtr` 8 :: Ptr (Ptr ())))
    next <- peekChain (castPtr pNext)
    flags <- peek @VideoCapabilityFlagsKHR ((p `plusPtr` 16 :: Ptr VideoCapabilityFlagsKHR))
    minBitstreamBufferOffsetAlignment <- peek @DeviceSize ((p `plusPtr` 24 :: Ptr DeviceSize))
    minBitstreamBufferSizeAlignment <- peek @DeviceSize ((p `plusPtr` 32 :: Ptr DeviceSize))
    pictureAccessGranularity <- peekCStruct @Extent2D ((p `plusPtr` 40 :: Ptr Extent2D))
    minCodedExtent <- peekCStruct @Extent2D ((p `plusPtr` 48 :: Ptr Extent2D))
    maxCodedExtent <- peekCStruct @Extent2D ((p `plusPtr` 56 :: Ptr Extent2D))
    maxDpbSlots <- peek @Word32 ((p `plusPtr` 64 :: Ptr Word32))
    maxActiveReferencePictures <- peek @Word32 ((p `plusPtr` 68 :: Ptr Word32))
    stdHeaderVersion <- peekCStruct @ExtensionProperties ((p `plusPtr` 72 :: Ptr ExtensionProperties))
    pure $ VideoCapabilitiesKHR
             next
             flags
             minBitstreamBufferOffsetAlignment
             minBitstreamBufferSizeAlignment
             pictureAccessGranularity
             minCodedExtent
             maxCodedExtent
             maxDpbSlots
             maxActiveReferencePictures
             stdHeaderVersion

instance es ~ '[] => Zero (VideoCapabilitiesKHR es) where
  zero = VideoCapabilitiesKHR
           ()
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero


-- | VkVideoSessionMemoryRequirementsKHR - Structure describing video session
-- memory requirements
--
-- == Valid Usage (Implicit)
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.MemoryManagement.MemoryRequirements',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'getVideoSessionMemoryRequirementsKHR'
data VideoSessionMemoryRequirementsKHR = VideoSessionMemoryRequirementsKHR
  { -- | @memoryBindIndex@ is the index of the memory binding.
    memoryBindIndex :: Word32
  , -- | @memoryRequirements@ is a
    -- 'Vulkan.Core10.MemoryManagement.MemoryRequirements' structure in which
    -- the requested memory binding requirements for the binding index
    -- specified by @memoryBindIndex@ are returned.
    memoryRequirements :: MemoryRequirements
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoSessionMemoryRequirementsKHR)
#endif
deriving instance Show VideoSessionMemoryRequirementsKHR

instance ToCStruct VideoSessionMemoryRequirementsKHR where
  withCStruct x f = allocaBytes 48 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoSessionMemoryRequirementsKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_SESSION_MEMORY_REQUIREMENTS_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (memoryBindIndex)
    poke ((p `plusPtr` 24 :: Ptr MemoryRequirements)) (memoryRequirements)
    f
  cStructSize = 48
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_SESSION_MEMORY_REQUIREMENTS_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 24 :: Ptr MemoryRequirements)) (zero)
    f

instance FromCStruct VideoSessionMemoryRequirementsKHR where
  peekCStruct p = do
    memoryBindIndex <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    memoryRequirements <- peekCStruct @MemoryRequirements ((p `plusPtr` 24 :: Ptr MemoryRequirements))
    pure $ VideoSessionMemoryRequirementsKHR
             memoryBindIndex memoryRequirements

instance Storable VideoSessionMemoryRequirementsKHR where
  sizeOf ~_ = 48
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoSessionMemoryRequirementsKHR where
  zero = VideoSessionMemoryRequirementsKHR
           zero
           zero


-- | VkBindVideoSessionMemoryInfoKHR - Structure specifying memory bindings
-- for a video session object
--
-- == Valid Usage (Implicit)
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.Handles.DeviceMemory',
-- 'Vulkan.Core10.FundamentalTypes.DeviceSize',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'bindVideoSessionMemoryKHR'
data BindVideoSessionMemoryInfoKHR = BindVideoSessionMemoryInfoKHR
  { -- | @memoryBindIndex@ is the memory binding index to bind memory to.
    memoryBindIndex :: Word32
  , -- | @memory@ is the allocated device memory to be bound to the video
    -- session’s memory binding with index @memoryBindIndex@.
    --
    -- #VUID-VkBindVideoSessionMemoryInfoKHR-memory-parameter# @memory@ /must/
    -- be a valid 'Vulkan.Core10.Handles.DeviceMemory' handle
    memory :: DeviceMemory
  , -- | @memoryOffset@ is the start offset of the region of @memory@ which is to
    -- be bound.
    --
    -- #VUID-VkBindVideoSessionMemoryInfoKHR-memoryOffset-07201# @memoryOffset@
    -- /must/ be less than the size of @memory@
    memoryOffset :: DeviceSize
  , -- | @memorySize@ is the size in bytes of the region of @memory@, starting
    -- from @memoryOffset@ bytes, to be bound.
    --
    -- #VUID-VkBindVideoSessionMemoryInfoKHR-memorySize-07202# @memorySize@
    -- /must/ be less than or equal to the size of @memory@ minus
    -- @memoryOffset@
    memorySize :: DeviceSize
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (BindVideoSessionMemoryInfoKHR)
#endif
deriving instance Show BindVideoSessionMemoryInfoKHR

instance ToCStruct BindVideoSessionMemoryInfoKHR where
  withCStruct x f = allocaBytes 48 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p BindVideoSessionMemoryInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_BIND_VIDEO_SESSION_MEMORY_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (memoryBindIndex)
    poke ((p `plusPtr` 24 :: Ptr DeviceMemory)) (memory)
    poke ((p `plusPtr` 32 :: Ptr DeviceSize)) (memoryOffset)
    poke ((p `plusPtr` 40 :: Ptr DeviceSize)) (memorySize)
    f
  cStructSize = 48
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_BIND_VIDEO_SESSION_MEMORY_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 24 :: Ptr DeviceMemory)) (zero)
    poke ((p `plusPtr` 32 :: Ptr DeviceSize)) (zero)
    poke ((p `plusPtr` 40 :: Ptr DeviceSize)) (zero)
    f

instance FromCStruct BindVideoSessionMemoryInfoKHR where
  peekCStruct p = do
    memoryBindIndex <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    memory <- peek @DeviceMemory ((p `plusPtr` 24 :: Ptr DeviceMemory))
    memoryOffset <- peek @DeviceSize ((p `plusPtr` 32 :: Ptr DeviceSize))
    memorySize <- peek @DeviceSize ((p `plusPtr` 40 :: Ptr DeviceSize))
    pure $ BindVideoSessionMemoryInfoKHR
             memoryBindIndex memory memoryOffset memorySize

instance Storable BindVideoSessionMemoryInfoKHR where
  sizeOf ~_ = 48
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero BindVideoSessionMemoryInfoKHR where
  zero = BindVideoSessionMemoryInfoKHR
           zero
           zero
           zero
           zero


-- | VkVideoPictureResourceInfoKHR - Structure specifying the parameters of a
-- video picture resource
--
-- = Description
--
-- The image subresource referred to by such a structure is defined as the
-- image array layer index specified in @baseArrayLayer@ relative to the
-- image subresource range the image view specified in @imageViewBinding@
-- was created with.
--
-- The meaning of the @codedOffset@ and @codedExtent@ depends on the
-- command and context the video picture resource is used in, as well as on
-- the used
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profiles video profile>
-- and corresponding codec-specific semantics, as described later.
--
-- A video picture resource is uniquely defined by the image subresource
-- referred to by an instance of this structure, together with the
-- @codedOffset@ and @codedExtent@ members that identify the image
-- subregion within the image subresource referenced corresponding to the
-- video picture resource according to the particular codec-specific
-- semantics.
--
-- Accesses to image data within a video picture resource happen at the
-- granularity indicated by
-- 'VideoCapabilitiesKHR'::@pictureAccessGranularity@, as returned by
-- 'getPhysicalDeviceVideoCapabilitiesKHR' for the used
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profiles video profile>.
-- As a result, given an effective image subregion corresponding to a video
-- picture resource, the actual image subregion accessed /may/ be larger
-- than that as it /may/ include additional padding texels due to the
-- picture access granularity. Any writes performed by video coding
-- operations to such padding texels will result in undefined texel values.
--
-- Two video picture resources match if they refer to the same image
-- subresource and they specify identical @codedOffset@ and @codedExtent@
-- values.
--
-- == Valid Usage (Implicit)
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.FundamentalTypes.Extent2D',
-- 'Vulkan.Core10.Handles.ImageView',
-- 'Vulkan.Core10.FundamentalTypes.Offset2D',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR',
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR',
-- 'VideoReferenceSlotInfoKHR'
data VideoPictureResourceInfoKHR = VideoPictureResourceInfoKHR
  { -- | @codedOffset@ is the offset in texels of the image subregion to use.
    codedOffset :: Offset2D
  , -- | @codedExtent@ is the size in pixels of the coded image data.
    codedExtent :: Extent2D
  , -- | @baseArrayLayer@ is the array layer of the image view specified in
    -- @imageViewBinding@ to use as the video picture resource.
    --
    -- #VUID-VkVideoPictureResourceInfoKHR-baseArrayLayer-07175#
    -- @baseArrayLayer@ /must/ be less than the
    -- 'Vulkan.Core10.ImageView.ImageViewCreateInfo'::@subresourceRange.layerCount@
    -- specified when the image view @imageViewBinding@ was created
    baseArrayLayer :: Word32
  , -- | @imageViewBinding@ is an image view representing the video picture
    -- resource.
    --
    -- #VUID-VkVideoPictureResourceInfoKHR-imageViewBinding-parameter#
    -- @imageViewBinding@ /must/ be a valid 'Vulkan.Core10.Handles.ImageView'
    -- handle
    imageViewBinding :: ImageView
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoPictureResourceInfoKHR)
#endif
deriving instance Show VideoPictureResourceInfoKHR

instance ToCStruct VideoPictureResourceInfoKHR where
  withCStruct x f = allocaBytes 48 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoPictureResourceInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_PICTURE_RESOURCE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Offset2D)) (codedOffset)
    poke ((p `plusPtr` 24 :: Ptr Extent2D)) (codedExtent)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (baseArrayLayer)
    poke ((p `plusPtr` 40 :: Ptr ImageView)) (imageViewBinding)
    f
  cStructSize = 48
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_PICTURE_RESOURCE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Offset2D)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Extent2D)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 40 :: Ptr ImageView)) (zero)
    f

instance FromCStruct VideoPictureResourceInfoKHR where
  peekCStruct p = do
    codedOffset <- peekCStruct @Offset2D ((p `plusPtr` 16 :: Ptr Offset2D))
    codedExtent <- peekCStruct @Extent2D ((p `plusPtr` 24 :: Ptr Extent2D))
    baseArrayLayer <- peek @Word32 ((p `plusPtr` 32 :: Ptr Word32))
    imageViewBinding <- peek @ImageView ((p `plusPtr` 40 :: Ptr ImageView))
    pure $ VideoPictureResourceInfoKHR
             codedOffset codedExtent baseArrayLayer imageViewBinding

instance Storable VideoPictureResourceInfoKHR where
  sizeOf ~_ = 48
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoPictureResourceInfoKHR where
  zero = VideoPictureResourceInfoKHR
           zero
           zero
           zero
           zero


-- | VkVideoReferenceSlotInfoKHR - Structure specifying information about a
-- reference picture slot
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoReferenceSlotInfoKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_REFERENCE_SLOT_INFO_KHR'
--
-- -   #VUID-VkVideoReferenceSlotInfoKHR-pNext-pNext# Each @pNext@ member
--     of any structure (including this one) in the @pNext@ chain /must/ be
--     either @NULL@ or a pointer to a valid instance of
--     'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1DpbSlotInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264DpbSlotInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265DpbSlotInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1DpbSlotInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264DpbSlotInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265DpbSlotInfoKHR',
--     or
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoReferenceIntraRefreshInfoKHR'
--
-- -   #VUID-VkVideoReferenceSlotInfoKHR-sType-unique# The @sType@ value of
--     each structure in the @pNext@ chain /must/ be unique
--
-- -   #VUID-VkVideoReferenceSlotInfoKHR-pPictureResource-parameter# If
--     @pPictureResource@ is not @NULL@, @pPictureResource@ /must/ be a
--     valid pointer to a valid 'VideoPictureResourceInfoKHR' structure
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoBeginCodingInfoKHR',
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR',
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR',
-- 'VideoPictureResourceInfoKHR'
data VideoReferenceSlotInfoKHR (es :: [Type]) = VideoReferenceSlotInfoKHR
  { -- | @pNext@ is @NULL@ or a pointer to a structure extending this structure.
    next :: Chain es
  , -- | @slotIndex@ is the index of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
    -- or a negative integer value.
    slotIndex :: Int32
  , -- | @pPictureResource@ is @NULL@ or a pointer to a
    -- 'VideoPictureResourceInfoKHR' structure describing the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resources video picture resource>
    -- associated with the DPB slot index specified by @slotIndex@.
    pictureResource :: Maybe VideoPictureResourceInfoKHR
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoReferenceSlotInfoKHR (es :: [Type]))
#endif
deriving instance Show (Chain es) => Show (VideoReferenceSlotInfoKHR es)

instance Extends VideoReferenceSlotInfoKHR VideoReferenceIntraRefreshInfoKHR
instance Extends VideoReferenceSlotInfoKHR VideoEncodeAV1DpbSlotInfoKHR
instance Extends VideoReferenceSlotInfoKHR VideoEncodeH265DpbSlotInfoKHR
instance Extends VideoReferenceSlotInfoKHR VideoEncodeH264DpbSlotInfoKHR
instance Extends VideoReferenceSlotInfoKHR VideoDecodeAV1DpbSlotInfoKHR
instance Extends VideoReferenceSlotInfoKHR VideoDecodeH265DpbSlotInfoKHR
instance Extends VideoReferenceSlotInfoKHR VideoDecodeH264DpbSlotInfoKHR

instance Extensible VideoReferenceSlotInfoKHR where
  extensibleTypeName = "VideoReferenceSlotInfoKHR"
  setNext VideoReferenceSlotInfoKHR{..} next' = VideoReferenceSlotInfoKHR{next = next', ..}
  getNext VideoReferenceSlotInfoKHR{..} = next
  extends :: forall e b proxy. Typeable e => proxy e -> (Extends VideoReferenceSlotInfoKHR e => b) -> Maybe b
  extends _ f
    | Just Refl <- eqT @e @VideoReferenceIntraRefreshInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeAV1DpbSlotInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH265DpbSlotInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH264DpbSlotInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeAV1DpbSlotInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeH265DpbSlotInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeH264DpbSlotInfoKHR = Just f
    | otherwise = Nothing
  extensionType = \case
    STRUCTURE_TYPE_VIDEO_REFERENCE_INTRA_REFRESH_INFO_KHR -> Just (SomeExtension (Proxy @VideoReferenceIntraRefreshInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_AV1_DPB_SLOT_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeAV1DpbSlotInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H265_DPB_SLOT_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH265DpbSlotInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H264_DPB_SLOT_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH264DpbSlotInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_AV1_DPB_SLOT_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeAV1DpbSlotInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_H265_DPB_SLOT_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeH265DpbSlotInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_H264_DPB_SLOT_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeH264DpbSlotInfoKHR))
    _ -> Nothing

instance ( Extendss VideoReferenceSlotInfoKHR es
         , PokeChain es ) => ToCStruct (VideoReferenceSlotInfoKHR es) where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoReferenceSlotInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_REFERENCE_SLOT_INFO_KHR)
    pNext'' <- fmap castPtr . ContT $ withChain (next)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext''
    lift $ poke ((p `plusPtr` 16 :: Ptr Int32)) (slotIndex)
    pPictureResource'' <- case (pictureResource) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr VideoPictureResourceInfoKHR))) pPictureResource''
    lift $ f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_REFERENCE_SLOT_INFO_KHR)
    pNext' <- fmap castPtr . ContT $ withZeroChain @es
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext'
    lift $ poke ((p `plusPtr` 16 :: Ptr Int32)) (zero)
    lift $ f

instance ( Extendss VideoReferenceSlotInfoKHR es
         , PeekChain es ) => FromCStruct (VideoReferenceSlotInfoKHR es) where
  peekCStruct p = do
    pNext <- peek @(Ptr ()) ((p `plusPtr` 8 :: Ptr (Ptr ())))
    next <- peekChain (castPtr pNext)
    slotIndex <- peek @Int32 ((p `plusPtr` 16 :: Ptr Int32))
    pPictureResource <- peek @(Ptr VideoPictureResourceInfoKHR) ((p `plusPtr` 24 :: Ptr (Ptr VideoPictureResourceInfoKHR)))
    pPictureResource' <- maybePeek (\j -> peekCStruct @VideoPictureResourceInfoKHR (j)) pPictureResource
    pure $ VideoReferenceSlotInfoKHR
             next slotIndex pPictureResource'

instance es ~ '[] => Zero (VideoReferenceSlotInfoKHR es) where
  zero = VideoReferenceSlotInfoKHR
           ()
           zero
           Nothing


-- | VkVideoSessionCreateInfoKHR - Structure specifying parameters of a newly
-- created video session
--
-- == Valid Usage
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-protectedMemory-07189# If the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-protectedMemory protectedMemory>
--     feature is not enabled or if 'VideoCapabilitiesKHR'::@flags@ does
--     not include 'VIDEO_CAPABILITY_PROTECTED_CONTENT_BIT_KHR', as
--     returned by 'getPhysicalDeviceVideoCapabilitiesKHR' for the video
--     profile specified by @pVideoProfile@, then @flags@ /must/ not
--     include 'VIDEO_SESSION_CREATE_PROTECTED_CONTENT_BIT_KHR'
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-flags-08371# If @flags@ includes
--     'VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR', then
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-videoMaintenance1 videoMaintenance1>
--     /must/ be enabled
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-flags-10398# If @flags@ includes
--     'VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR', then
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-videoMaintenance2 videoMaintenance2>
--     /must/ be enabled
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-flags-10399# If @flags@ includes
--     'VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR', then
--     @pVideoProfile->videoCodecOperation@ /must/ specify a decode
--     operation
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-flags-10264# If @flags@ includes
--     'VIDEO_SESSION_CREATE_ALLOW_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
--     or 'VIDEO_SESSION_CREATE_ALLOW_ENCODE_EMPHASIS_MAP_BIT_KHR', then
--     the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-videoEncodeQuantizationMap videoEncodeQuantizationMap>
--     feature /must/ be enabled
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-flags-10265# If @flags@ includes
--     'VIDEO_SESSION_CREATE_ALLOW_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
--     or 'VIDEO_SESSION_CREATE_ALLOW_ENCODE_EMPHASIS_MAP_BIT_KHR', then
--     @pVideoProfile->videoCodecOperation@ /must/ specify an encode
--     operation
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-flags-10266# If @flags@ includes
--     'VIDEO_SESSION_CREATE_ALLOW_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR',
--     then it /must/ not also include
--     'VIDEO_SESSION_CREATE_ALLOW_ENCODE_EMPHASIS_MAP_BIT_KHR'
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-flags-10267# If
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeCapabilitiesKHR'::@flags@
--     does not include
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_CAPABILITY_QUANTIZATION_DELTA_MAP_BIT_KHR',
--     as returned by 'getPhysicalDeviceVideoCapabilitiesKHR' for the video
--     profile specified by @pVideoProfile@, then @flags@ /must/ not
--     include
--     'VIDEO_SESSION_CREATE_ALLOW_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-flags-10268# If
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeCapabilitiesKHR'::@flags@
--     does not include
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_CAPABILITY_EMPHASIS_MAP_BIT_KHR',
--     as returned by 'getPhysicalDeviceVideoCapabilitiesKHR' for the video
--     profile specified by @pVideoProfile@, then @flags@ /must/ not
--     include 'VIDEO_SESSION_CREATE_ALLOW_ENCODE_EMPHASIS_MAP_BIT_KHR'
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pVideoProfile-11759#
--     @pVideoProfile->videoCodecOperation@ /must/ be supported by the
--     queue family index specified in @queueFamilyIndex@, as reported in
--     'QueueFamilyVideoPropertiesKHR'::@videoCodecOperations@
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pVideoProfile-04845#
--     @pVideoProfile@ /must/ be a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profile-support supported video profile>
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-maxDpbSlots-04847# @maxDpbSlots@
--     /must/ be less than or equal to
--     'VideoCapabilitiesKHR'::@maxDpbSlots@, as returned by
--     'getPhysicalDeviceVideoCapabilitiesKHR' for the video profile
--     specified by @pVideoProfile@
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-maxActiveReferencePictures-04849#
--     @maxActiveReferencePictures@ /must/ be less than or equal to
--     'VideoCapabilitiesKHR'::@maxActiveReferencePictures@, as returned by
--     'getPhysicalDeviceVideoCapabilitiesKHR' for the video profile
--     specified by @pVideoProfile@
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-maxDpbSlots-04850# If either
--     @maxDpbSlots@ or @maxActiveReferencePictures@ is @0@, then both
--     /must/ be @0@
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-maxCodedExtent-04851#
--     @maxCodedExtent@ /must/ be between
--     'VideoCapabilitiesKHR'::@minCodedExtent@ and
--     'VideoCapabilitiesKHR'::@maxCodedExtent@, inclusive, as returned by
--     'getPhysicalDeviceVideoCapabilitiesKHR' for the video profile
--     specified by @pVideoProfile@
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-referencePictureFormat-04852# If
--     @pVideoProfile->videoCodecOperation@ specifies a decode operation
--     and @maxActiveReferencePictures@ is greater than @0@, then
--     @referencePictureFormat@ /must/ be one of the supported decode DPB
--     formats, as returned by 'getPhysicalDeviceVideoFormatPropertiesKHR'
--     in 'VideoFormatPropertiesKHR'::@format@ when called with the
--     @imageUsage@ member of its @pVideoFormatInfo@ parameter containing
--     'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_DECODE_DPB_BIT_KHR',
--     and with a 'VideoProfileListInfoKHR' structure specified in the
--     @pNext@ chain of its @pVideoFormatInfo@ parameter whose @pProfiles@
--     member contains an element matching @pVideoProfile@
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-referencePictureFormat-06814# If
--     @pVideoProfile->videoCodecOperation@ specifies an encode operation
--     and @maxActiveReferencePictures@ is greater than @0@, then
--     @referencePictureFormat@ /must/ be one of the supported decode DPB
--     formats, as returned by then @referencePictureFormat@ /must/ be one
--     of the supported encode DPB formats, as returned by
--     'getPhysicalDeviceVideoFormatPropertiesKHR' in
--     'VideoFormatPropertiesKHR'::@format@ when called with the
--     @imageUsage@ member of its @pVideoFormatInfo@ parameter containing
--     'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_DPB_BIT_KHR',
--     and with a 'VideoProfileListInfoKHR' structure specified in the
--     @pNext@ chain of its @pVideoFormatInfo@ parameter whose @pProfiles@
--     member contains an element matching @pVideoProfile@
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pictureFormat-04853# If
--     @pVideoProfile->videoCodecOperation@ specifies a decode operation,
--     then @pictureFormat@ /must/ be one of the supported decode output
--     formats, as returned by 'getPhysicalDeviceVideoFormatPropertiesKHR'
--     in 'VideoFormatPropertiesKHR'::@format@ when called with the
--     @imageUsage@ member of its @pVideoFormatInfo@ parameter containing
--     'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_DECODE_DST_BIT_KHR',
--     and with a 'VideoProfileListInfoKHR' structure specified in the
--     @pNext@ chain of its @pVideoFormatInfo@ parameter whose @pProfiles@
--     member contains an element matching @pVideoProfile@
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pictureFormat-04854# If
--     @pVideoProfile->videoCodecOperation@ specifies an encode operation,
--     then @pictureFormat@ /must/ be one of the supported encode input
--     formats, as returned by 'getPhysicalDeviceVideoFormatPropertiesKHR'
--     in 'VideoFormatPropertiesKHR'::@format@ when called with the
--     @imageUsage@ member of its @pVideoFormatInfo@ parameter containing
--     'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_SRC_BIT_KHR',
--     and with a 'VideoProfileListInfoKHR' structure specified in the
--     @pNext@ chain of its @pVideoFormatInfo@ parameter whose @pProfiles@
--     member contains an element matching @pVideoProfile@
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pVideoProfile-10835# If
--     @pVideoProfile->videoCodecOperation@ specifies an encode operation,
--     the @pNext@ chain of this structure includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeSessionIntraRefreshCreateInfoKHR'
--     structure, and its @intraRefreshMode@ member is not
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VIDEO_ENCODE_INTRA_REFRESH_MODE_NONE_KHR',
--     then the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-videoEncodeIntraRefresh videoEncodeIntraRefresh>
--     feature /must/ be enabled
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pVideoProfile-10836# If
--     @pVideoProfile->videoCodecOperation@ specifies an encode operation,
--     the @pNext@ chain of this structure includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeSessionIntraRefreshCreateInfoKHR'
--     structure, and its @intraRefreshMode@ member is not
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VIDEO_ENCODE_INTRA_REFRESH_MODE_NONE_KHR',
--     then @intraRefreshMode@ /must/ specify one of the bits included in
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeIntraRefreshCapabilitiesKHR'::@intraRefreshModes@,
--     as returned by 'getPhysicalDeviceVideoCapabilitiesKHR' for the video
--     profile specified by @pVideoProfile@
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pStdHeaderVersion-07190#
--     @pStdHeaderVersion->extensionName@ /must/ match
--     'VideoCapabilitiesKHR'::@stdHeaderVersion.extensionName@, as
--     returned by 'getPhysicalDeviceVideoCapabilitiesKHR' for the video
--     profile specified by @pVideoProfile@
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pStdHeaderVersion-07191#
--     @pStdHeaderVersion->specVersion@ /must/ be less than or equal to
--     'VideoCapabilitiesKHR'::@stdHeaderVersion.specVersion@, as returned
--     by 'getPhysicalDeviceVideoCapabilitiesKHR' for the video profile
--     specified by @pVideoProfile@
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pVideoProfile-10793# If
--     @pVideoProfile->videoCodecOperation@ is
--     'VIDEO_CODEC_OPERATION_DECODE_VP9_BIT_KHR', then the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-videoDecodeVP9 videoDecodeVP9>
--     feature /must/ be enabled
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pVideoProfile-08251# If
--     @pVideoProfile->videoCodecOperation@ is
--     'VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR' and the @pNext@ chain of
--     this structure includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionCreateInfoKHR'
--     structure, then its @maxLevelIdc@ member /must/ be less than or
--     equal to
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilitiesKHR'::@maxLevelIdc@,
--     as returned by 'getPhysicalDeviceVideoCapabilitiesKHR' for the video
--     profile specified in @pVideoProfile@
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pVideoProfile-08252# If
--     @pVideoProfile->videoCodecOperation@ is
--     'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR' and the @pNext@ chain of
--     this structure includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionCreateInfoKHR'
--     structure, then its @maxLevelIdc@ member /must/ be less than or
--     equal to
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@maxLevelIdc@,
--     as returned by 'getPhysicalDeviceVideoCapabilitiesKHR' for the video
--     profile specified in @pVideoProfile@
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pVideoProfile-10269# If
--     @pVideoProfile->videoCodecOperation@ is
--     'VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR', then the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-videoEncodeAV1 videoEncodeAV1>
--     feature /must/ be enabled
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pVideoProfile-10270# If
--     @pVideoProfile->videoCodecOperation@ is
--     'VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR' and the @pNext@ chain of
--     this structure includes a
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1SessionCreateInfoKHR'
--     structure, then its @maxLevel@ member /must/ be less than or equal
--     to
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@maxLevel@,
--     as returned by 'getPhysicalDeviceVideoCapabilitiesKHR' for the video
--     profile specified in @pVideoProfile@
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pVideoProfile-10923# If the
--     @pVideoProfile->pNext@ chain includes a
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkVideoEncodeProfileRgbConversionInfoVALVE VkVideoEncodeProfileRgbConversionInfoVALVE>
--     structure, then the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-videoEncodeRgbConversion videoEncodeRgbConversion>
--     feature /must/ be enabled
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pNext-10924# If a
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkVideoEncodeProfileRgbConversionInfoVALVE VkVideoEncodeProfileRgbConversionInfoVALVE>
--     structure is included in the @pNext@ chain of @pVideoProfile@ and
--     @VkVideoEncodeProfileRgbConversionInfoVALVE@::@performEncodeRgbConversion@
--     is enabled, a
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkVideoEncodeSessionRgbConversionCreateInfoVALVE VkVideoEncodeSessionRgbConversionCreateInfoVALVE>
--     structure /must/ be included in the @pNext@ chain of
--     'VideoSessionCreateInfoKHR'
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_SESSION_CREATE_INFO_KHR'
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pNext-pNext# Each @pNext@ member
--     of any structure (including this one) in the @pNext@ chain /must/ be
--     either @NULL@ or a pointer to a valid instance of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1SessionCreateInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionCreateInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionCreateInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_intra_refresh.VideoEncodeSessionIntraRefreshCreateInfoKHR',
--     or
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkVideoEncodeSessionRgbConversionCreateInfoVALVE VkVideoEncodeSessionRgbConversionCreateInfoVALVE>
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-sType-unique# The @sType@ value of
--     each structure in the @pNext@ chain /must/ be unique
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-flags-parameter# If @flags@ is not
--     @0@, @flags@ /must/ be a valid combination of
--     'VideoSessionCreateFlagBitsKHR' values
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pVideoProfile-parameter#
--     @pVideoProfile@ /must/ be a valid pointer to a valid
--     'VideoProfileInfoKHR' structure
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pictureFormat-parameter#
--     @pictureFormat@ /must/ be a valid
--     'Vulkan.Core10.Enums.Format.Format' value
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-referencePictureFormat-parameter#
--     @referencePictureFormat@ /must/ be a valid
--     'Vulkan.Core10.Enums.Format.Format' value
--
-- -   #VUID-VkVideoSessionCreateInfoKHR-pStdHeaderVersion-parameter#
--     @pStdHeaderVersion@ /must/ be a valid pointer to a valid
--     'Vulkan.Core10.ExtensionDiscovery.ExtensionProperties' structure
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.ExtensionDiscovery.ExtensionProperties',
-- 'Vulkan.Core10.FundamentalTypes.Extent2D',
-- 'Vulkan.Core10.Enums.Format.Format',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoProfileInfoKHR', 'VideoSessionCreateFlagsKHR',
-- 'createVideoSessionKHR'
data VideoSessionCreateInfoKHR (es :: [Type]) = VideoSessionCreateInfoKHR
  { -- | @pNext@ is @NULL@ or a pointer to a structure extending this structure.
    next :: Chain es
  , -- | @queueFamilyIndex@ is the index of the queue family the created video
    -- session will be used with.
    queueFamilyIndex :: Word32
  , -- | @flags@ is a bitmask of 'VideoSessionCreateFlagBitsKHR' specifying
    -- creation flags.
    flags :: VideoSessionCreateFlagsKHR
  , -- | @pVideoProfile@ is a pointer to a 'VideoProfileInfoKHR' structure
    -- specifying the video profile the created video session will be used
    -- with.
    videoProfile :: SomeStruct VideoProfileInfoKHR
  , -- | @pictureFormat@ is the image format the created video session will be
    -- used with. If @pVideoProfile->videoCodecOperation@ specifies a decode
    -- operation, then @pictureFormat@ is the image format of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-output-picture decode output pictures>
    -- usable with the created video session. If
    -- @pVideoProfile->videoCodecOperation@ specifies an encode operation, then
    -- @pictureFormat@ is the image format of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-input-picture encode input pictures>
    -- usable with the created video session.
    pictureFormat :: Format
  , -- | @maxCodedExtent@ is the maximum width and height of the coded frames the
    -- created video session will be used with.
    maxCodedExtent :: Extent2D
  , -- | @referencePictureFormat@ is the image format of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reference-picture reference pictures>
    -- stored in the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb DPB>
    -- the created video session will be used with.
    referencePictureFormat :: Format
  , -- | @maxDpbSlots@ is the maximum number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB Slots>
    -- that /can/ be used with the created video session.
    maxDpbSlots :: Word32
  , -- | @maxActiveReferencePictures@ is the maximum number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#active-reference-pictures active reference pictures>
    -- that /can/ be used in a single video coding operation using the created
    -- video session.
    maxActiveReferencePictures :: Word32
  , -- | @pStdHeaderVersion@ is a pointer to a
    -- 'Vulkan.Core10.ExtensionDiscovery.ExtensionProperties' structure
    -- requesting the Video Std header version to use for the
    -- @videoCodecOperation@ specified in @pVideoProfile@.
    stdHeaderVersion :: ExtensionProperties
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoSessionCreateInfoKHR (es :: [Type]))
#endif
deriving instance Show (Chain es) => Show (VideoSessionCreateInfoKHR es)

instance Extends VideoSessionCreateInfoKHR VideoEncodeSessionIntraRefreshCreateInfoKHR
instance Extends VideoSessionCreateInfoKHR VideoEncodeAV1SessionCreateInfoKHR
instance Extends VideoSessionCreateInfoKHR VideoEncodeH265SessionCreateInfoKHR
instance Extends VideoSessionCreateInfoKHR VideoEncodeH264SessionCreateInfoKHR

instance Extensible VideoSessionCreateInfoKHR where
  extensibleTypeName = "VideoSessionCreateInfoKHR"
  setNext VideoSessionCreateInfoKHR{..} next' = VideoSessionCreateInfoKHR{next = next', ..}
  getNext VideoSessionCreateInfoKHR{..} = next
  extends :: forall e b proxy. Typeable e => proxy e -> (Extends VideoSessionCreateInfoKHR e => b) -> Maybe b
  extends _ f
    | Just Refl <- eqT @e @VideoEncodeSessionIntraRefreshCreateInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeAV1SessionCreateInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH265SessionCreateInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH264SessionCreateInfoKHR = Just f
    | otherwise = Nothing
  extensionType = \case
    STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_INTRA_REFRESH_CREATE_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeSessionIntraRefreshCreateInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_AV1_SESSION_CREATE_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeAV1SessionCreateInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_CREATE_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH265SessionCreateInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_CREATE_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH264SessionCreateInfoKHR))
    _ -> Nothing

instance ( Extendss VideoSessionCreateInfoKHR es
         , PokeChain es ) => ToCStruct (VideoSessionCreateInfoKHR es) where
  withCStruct x f = allocaBytes 64 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoSessionCreateInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_SESSION_CREATE_INFO_KHR)
    pNext'' <- fmap castPtr . ContT $ withChain (next)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext''
    lift $ poke ((p `plusPtr` 16 :: Ptr Word32)) (queueFamilyIndex)
    lift $ poke ((p `plusPtr` 20 :: Ptr VideoSessionCreateFlagsKHR)) (flags)
    pVideoProfile'' <- ContT @_ @_ @(Ptr (VideoProfileInfoKHR '[])) $ \cont -> withSomeCStruct @VideoProfileInfoKHR (videoProfile) (cont . castPtr)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr (VideoProfileInfoKHR _)))) pVideoProfile''
    lift $ poke ((p `plusPtr` 32 :: Ptr Format)) (pictureFormat)
    lift $ poke ((p `plusPtr` 36 :: Ptr Extent2D)) (maxCodedExtent)
    lift $ poke ((p `plusPtr` 44 :: Ptr Format)) (referencePictureFormat)
    lift $ poke ((p `plusPtr` 48 :: Ptr Word32)) (maxDpbSlots)
    lift $ poke ((p `plusPtr` 52 :: Ptr Word32)) (maxActiveReferencePictures)
    pStdHeaderVersion'' <- ContT $ withCStruct (stdHeaderVersion)
    lift $ poke ((p `plusPtr` 56 :: Ptr (Ptr ExtensionProperties))) pStdHeaderVersion''
    lift $ f
  cStructSize = 64
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_SESSION_CREATE_INFO_KHR)
    pNext' <- fmap castPtr . ContT $ withZeroChain @es
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext'
    lift $ poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    pVideoProfile'' <- ContT @_ @_ @(Ptr (VideoProfileInfoKHR '[])) $ \cont -> withSomeCStruct @VideoProfileInfoKHR ((SomeStruct zero)) (cont . castPtr)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr (VideoProfileInfoKHR _)))) pVideoProfile''
    lift $ poke ((p `plusPtr` 32 :: Ptr Format)) (zero)
    lift $ poke ((p `plusPtr` 36 :: Ptr Extent2D)) (zero)
    lift $ poke ((p `plusPtr` 44 :: Ptr Format)) (zero)
    lift $ poke ((p `plusPtr` 48 :: Ptr Word32)) (zero)
    lift $ poke ((p `plusPtr` 52 :: Ptr Word32)) (zero)
    pStdHeaderVersion'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 56 :: Ptr (Ptr ExtensionProperties))) pStdHeaderVersion''
    lift $ f

instance ( Extendss VideoSessionCreateInfoKHR es
         , PeekChain es ) => FromCStruct (VideoSessionCreateInfoKHR es) where
  peekCStruct p = do
    pNext <- peek @(Ptr ()) ((p `plusPtr` 8 :: Ptr (Ptr ())))
    next <- peekChain (castPtr pNext)
    queueFamilyIndex <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    flags <- peek @VideoSessionCreateFlagsKHR ((p `plusPtr` 20 :: Ptr VideoSessionCreateFlagsKHR))
    pVideoProfile <- peekSomeCStruct . forgetExtensions =<< peek ((p `plusPtr` 24 :: Ptr (Ptr (VideoProfileInfoKHR _))))
    pictureFormat <- peek @Format ((p `plusPtr` 32 :: Ptr Format))
    maxCodedExtent <- peekCStruct @Extent2D ((p `plusPtr` 36 :: Ptr Extent2D))
    referencePictureFormat <- peek @Format ((p `plusPtr` 44 :: Ptr Format))
    maxDpbSlots <- peek @Word32 ((p `plusPtr` 48 :: Ptr Word32))
    maxActiveReferencePictures <- peek @Word32 ((p `plusPtr` 52 :: Ptr Word32))
    pStdHeaderVersion <- peekCStruct @ExtensionProperties =<< peek ((p `plusPtr` 56 :: Ptr (Ptr ExtensionProperties)))
    pure $ VideoSessionCreateInfoKHR
             next
             queueFamilyIndex
             flags
             pVideoProfile
             pictureFormat
             maxCodedExtent
             referencePictureFormat
             maxDpbSlots
             maxActiveReferencePictures
             pStdHeaderVersion

instance es ~ '[] => Zero (VideoSessionCreateInfoKHR es) where
  zero = VideoSessionCreateInfoKHR
           ()
           zero
           zero
           (SomeStruct zero)
           zero
           zero
           zero
           zero
           zero
           zero


-- | VkVideoSessionParametersCreateInfoKHR - Structure specifying parameters
-- of a newly created video session parameters object
--
-- = Description
--
-- Limiting values are defined below that are referenced by the relevant
-- valid usage statements of this structure.
--
-- -   If @videoSession@ was created with the codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR', then let
--     @StdVideoH264SequenceParameterSet spsAddList[]@ be the list of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-sps H.264 SPS>
--     entries to add to the created video session parameters object,
--     defined as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersCreateInfoKHR'
--         structure provided in the @pNext@ chain is not @NULL@, then the
--         set of 'Vulkan.Video.H264.StdVideoH264SequenceParameterSet'
--         entries specified in @pParametersAddInfo->pStdSPSs@ are added to
--         @spsAddList@;
--
--     -   If @videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' entry
--         stored in it with @seq_parameter_set_id@ not matching any of the
--         entries already in @spsAddList@ is added to @spsAddList@.
--
-- -   If @videoSession@ was created with the codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR', then let
--     @StdVideoH264PictureParameterSet ppsAddList[]@ be the list of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-pps H.264 PPS>
--     entries to add to the created video session parameters object,
--     defined as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersCreateInfoKHR'
--         structure provided in the @pNext@ chain is not @NULL@, then the
--         set of 'Vulkan.Video.H264.StdVideoH264PictureParameterSet'
--         entries specified in @pParametersAddInfo->pStdPPSs@ are added to
--         @ppsAddList@;
--
--     -   If @videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H264.StdVideoH264PictureParameterSet' entry stored
--         in it with @seq_parameter_set_id@ or @pic_parameter_set_id@ not
--         matching any of the entries already in @ppsAddList@ is added to
--         @ppsAddList@.
--
-- -   If @videoSession@ was created with the codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR', then let
--     @StdVideoH265VideoParameterSet vpsAddList[]@ be the list of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-vps H.265 VPS>
--     entries to add to the created video session parameters object,
--     defined as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersCreateInfoKHR'
--         structure provided in the @pNext@ chain is not @NULL@, then the
--         set of 'Vulkan.Video.H265.StdVideoH265VideoParameterSet' entries
--         specified in @pParametersAddInfo->pStdVPSs@ are added to
--         @vpsAddList@;
--
--     -   If @videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H265.StdVideoH265VideoParameterSet' entry stored
--         in it with @vps_video_parameter_set_id@ not matching any of the
--         entries already in @vpsAddList@ is added to @vpsAddList@.
--
-- -   If @videoSession@ was created with the codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR', then let
--     @StdVideoH265SequenceParameterSet spsAddList[]@ be the list of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-sps H.265 SPS>
--     entries to add to the created video session parameters object,
--     defined as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersCreateInfoKHR'
--         structure provided in the @pNext@ chain is not @NULL@, then the
--         set of 'Vulkan.Video.H265.StdVideoH265SequenceParameterSet'
--         entries specified in @pParametersAddInfo->pStdSPSs@ are added to
--         @spsAddList@;
--
--     -   If @videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' entry
--         stored in it with @sps_video_parameter_set_id@ or
--         @sps_seq_parameter_set_id@ not matching any of the entries
--         already in @spsAddList@ is added to @spsAddList@.
--
-- -   If @videoSession@ was created with the codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR', then let
--     @StdVideoH265PictureParameterSet ppsAddList[]@ be the list of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265-pps H.265 PPS>
--     entries to add to the created video session parameters object,
--     defined as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersCreateInfoKHR'
--         structure provided in the @pNext@ chain is not @NULL@, then the
--         set of 'Vulkan.Video.H265.StdVideoH265PictureParameterSet'
--         entries specified in @pParametersAddInfo->pStdPPSs@ are added to
--         @ppsAddList@;
--
--     -   If @videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H265.StdVideoH265PictureParameterSet' entry stored
--         in it with @sps_video_parameter_set_id@,
--         @pps_seq_parameter_set_id@, or @pps_pic_parameter_set_id@ not
--         matching any of the entries already in @ppsAddList@ is added to
--         @ppsAddList@.
--
-- -   If @videoSession@ was created with an encode operation, then let
--     @uint32_t qualityLevel@ be the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quality-level video encode quality level>
--     of the created video session parameters object, defined as follows:
--
--     -   If the @pNext@ chain of this structure includes a
--         'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeQualityLevelInfoKHR'
--         structure, then @qualityLevel@ is equal to
--         'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeQualityLevelInfoKHR'::@qualityLevel@.
--
--     -   Otherwise @qualityLevel@ is @0@
--
-- -   If @videoSession@ was created with the codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR', then let
--     @StdVideoH264SequenceParameterSet spsAddList[]@ be the list of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-sps H.264 SPS>
--     entries to add to the created video session parameters object,
--     defined as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersCreateInfoKHR'
--         structure provided in the @pNext@ chain is not @NULL@, then the
--         set of 'Vulkan.Video.H264.StdVideoH264SequenceParameterSet'
--         entries specified in @pParametersAddInfo->pStdSPSs@ are added to
--         @spsAddList@;
--
--     -   If @videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' entry
--         stored in it with @seq_parameter_set_id@ not matching any of the
--         entries already in @spsAddList@ is added to @spsAddList@.
--
-- -   If @videoSession@ was created with the codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR', then let
--     @StdVideoH264PictureParameterSet ppsAddList[]@ be the list of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-pps H.264 PPS>
--     entries to add to the created video session parameters object,
--     defined as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersCreateInfoKHR'
--         structure provided in the @pNext@ chain is not @NULL@, then the
--         set of 'Vulkan.Video.H264.StdVideoH264PictureParameterSet'
--         entries specified in @pParametersAddInfo->pStdPPSs@ are added to
--         @ppsAddList@;
--
--     -   If @videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H264.StdVideoH264PictureParameterSet' entry stored
--         in it with @seq_parameter_set_id@ or @pic_parameter_set_id@ not
--         matching any of the entries already in @ppsAddList@ is added to
--         @ppsAddList@.
--
-- -   If @videoSession@ was created with the codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR', then let
--     @StdVideoH265VideoParameterSet vpsAddList[]@ be the list of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-vps H.265 VPS>
--     entries to add to the created video session parameters object,
--     defined as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersCreateInfoKHR'
--         structure provided in the @pNext@ chain is not @NULL@, then the
--         set of 'Vulkan.Video.H265.StdVideoH265VideoParameterSet' entries
--         specified in @pParametersAddInfo->pStdVPSs@ are added to
--         @vpsAddList@;
--
--     -   If @videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H265.StdVideoH265VideoParameterSet' entry stored
--         in it with @vps_video_parameter_set_id@ not matching any of the
--         entries already in @vpsAddList@ is added to @vpsAddList@.
--
-- -   If @videoSession@ was created with the codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR', then let
--     @StdVideoH265SequenceParameterSet spsAddList[]@ be the list of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-sps H.265 SPS>
--     entries to add to the created video session parameters object,
--     defined as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersCreateInfoKHR'
--         structure provided in the @pNext@ chain is not @NULL@, then the
--         set of 'Vulkan.Video.H265.StdVideoH265SequenceParameterSet'
--         entries specified in @pParametersAddInfo->pStdSPSs@ are added to
--         @spsAddList@;
--
--     -   If @videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' entry
--         stored in it with @sps_video_parameter_set_id@ or
--         @sps_seq_parameter_set_id@ not matching any of the entries
--         already in @spsAddList@ is added to @spsAddList@.
--
-- -   If @videoSession@ was created with the codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR', then let
--     @StdVideoH265PictureParameterSet ppsAddList[]@ be the list of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-pps H.265 PPS>
--     entries to add to the created video session parameters object,
--     defined as follows:
--
--     -   If the @pParametersAddInfo@ member of the
--         'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersCreateInfoKHR'
--         structure provided in the @pNext@ chain is not @NULL@, then the
--         set of 'Vulkan.Video.H265.StdVideoH265PictureParameterSet'
--         entries specified in @pParametersAddInfo->pStdPPSs@ are added to
--         @ppsAddList@;
--
--     -   If @videoSessionParametersTemplate@ is not
--         'Vulkan.Core10.APIConstants.NULL_HANDLE', then each
--         'Vulkan.Video.H265.StdVideoH265PictureParameterSet' entry stored
--         in it with @sps_video_parameter_set_id@,
--         @pps_seq_parameter_set_id@, or @pps_pic_parameter_set_id@ not
--         matching any of the entries already in @ppsAddList@ is added to
--         @ppsAddList@.
--
-- == Valid Usage
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSessionParametersTemplate-04855#
--     If @videoSessionParametersTemplate@ is not
--     'Vulkan.Core10.APIConstants.NULL_HANDLE', it /must/ have been
--     created against @videoSession@
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSessionParametersTemplate-08310#
--     If @videoSessionParametersTemplate@ is not
--     'Vulkan.Core10.APIConstants.NULL_HANDLE' and @videoSession@ was
--     created with an encode operation, then @qualityLevel@ /must/ equal
--     the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quality-level video encode quality>
--     level @videoSessionParametersTemplate@ was created with
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-flags-10271# If @flags@
--     includes
--     'VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR',
--     then @videoSession@ /must/ have been created with
--     'VIDEO_SESSION_CREATE_ALLOW_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
--     or 'VIDEO_SESSION_CREATE_ALLOW_ENCODE_EMPHASIS_MAP_BIT_KHR'
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-flags-10272# If @flags@
--     includes
--     'VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR',
--     then the @pNext@ chain /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapSessionParametersCreateInfoKHR'
--     structure
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-flags-10273# If @flags@
--     includes
--     'VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR'
--     and @videoSession@ was created with
--     'VIDEO_SESSION_CREATE_ALLOW_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR',
--     then the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#supported-video-format-properties list of video format properties>
--     supported for the image usage flag
--     'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
--     /must/ have an element for which
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoFormatQuantizationMapPropertiesKHR'::@quantizationMapTexelSize@
--     equals the @quantizationMapTexelSize@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapSessionParametersCreateInfoKHR'
--     structure included in the @pNext@ chain
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-flags-10274# If @flags@
--     includes
--     'VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR'
--     and @videoSession@ was created with
--     'VIDEO_SESSION_CREATE_ALLOW_ENCODE_EMPHASIS_MAP_BIT_KHR', then the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#supported-video-format-properties list of video format properties>
--     supported for the image usage flag
--     'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_EMPHASIS_MAP_BIT_KHR'
--     /must/ have an element for which
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoFormatQuantizationMapPropertiesKHR'::@quantizationMapTexelSize@
--     equals the @quantizationMapTexelSize@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapSessionParametersCreateInfoKHR'
--     structure included in the @pNext@ chain
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSessionParametersTemplate-10275#
--     If @videoSessionParametersTemplate@ is not
--     'Vulkan.Core10.APIConstants.NULL_HANDLE' and @flags@ includes
--     'VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR',
--     then @videoSessionParametersTemplate@ /must/ have been created with
--     'VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR'
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSessionParametersTemplate-10276#
--     If @videoSessionParametersTemplate@ is not
--     'Vulkan.Core10.APIConstants.NULL_HANDLE' and @flags@ includes
--     'VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR',
--     then @videoSessionParametersTemplate@ /must/ have been created with
--     the same
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quantization-map-texel-size quantization map texel size>
--     as the one specified in the @quantizationMapTexelSize@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapSessionParametersCreateInfoKHR'
--     structure included in the @pNext@ chain
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSessionParametersTemplate-10277#
--     If @videoSessionParametersTemplate@ is not
--     'Vulkan.Core10.APIConstants.NULL_HANDLE' and @flags@ does not
--     include
--     'VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR',
--     then @videoSessionParametersTemplate@ /must/ have been created
--     without
--     'VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR'
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-07203# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR', then the @pNext@ chain
--     /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersCreateInfoKHR'
--     structure
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-07204# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR', then the number of
--     elements of @spsAddList@ /must/ be less than or equal to the
--     @maxStdSPSCount@ specified in the
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersCreateInfoKHR'
--     structure included in the @pNext@ chain
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-07205# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR', then the number of
--     elements of @ppsAddList@ /must/ be less than or equal to the
--     @maxStdPPSCount@ specified in the
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersCreateInfoKHR'
--     structure included in the @pNext@ chain
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-07206# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR', then the @pNext@ chain
--     /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersCreateInfoKHR'
--     structure
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-07207# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR', then the number of
--     elements of @vpsAddList@ /must/ be less than or equal to the
--     @maxStdVPSCount@ specified in the
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersCreateInfoKHR'
--     structure included in the @pNext@ chain
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-07208# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR', then the number of
--     elements of @spsAddList@ /must/ be less than or equal to the
--     @maxStdSPSCount@ specified in the
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersCreateInfoKHR'
--     structure included in the @pNext@ chain
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-07209# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR', then the number of
--     elements of @ppsAddList@ /must/ be less than or equal to the
--     @maxStdPPSCount@ specified in the
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersCreateInfoKHR'
--     structure included in the @pNext@ chain
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-10794#
--     @videoSession@ /must/ not have been created with the codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_VP9_BIT_KHR'
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-09258# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR', then
--     @videoSessionParametersTemplate@ /must/ be
--     'Vulkan.Core10.APIConstants.NULL_HANDLE'
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-09259# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR', then the @pNext@ chain
--     /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1SessionParametersCreateInfoKHR'
--     structure
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-07210# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR', then the @pNext@ chain
--     /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersCreateInfoKHR'
--     structure
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-04839# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR', then the number of
--     elements of @spsAddList@ /must/ be less than or equal to the
--     @maxStdSPSCount@ specified in the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersCreateInfoKHR'
--     structure included in the @pNext@ chain
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-04840# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR', then the number of
--     elements of @ppsAddList@ /must/ be less than or equal to the
--     @maxStdPPSCount@ specified in the
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersCreateInfoKHR'
--     structure included in the @pNext@ chain
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-07211# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR', then the @pNext@ chain
--     /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersCreateInfoKHR'
--     structure
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-04841# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR', then the number of
--     elements of @vpsAddList@ /must/ be less than or equal to the
--     @maxStdVPSCount@ specified in the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersCreateInfoKHR'
--     structure included in the @pNext@ chain
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-04842# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR', then the number of
--     elements of @spsAddList@ /must/ be less than or equal to the
--     @maxStdSPSCount@ specified in the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersCreateInfoKHR'
--     structure included in the @pNext@ chain
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-04843# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR', then the number of
--     elements of @ppsAddList@ /must/ be less than or equal to the
--     @maxStdPPSCount@ specified in the
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersCreateInfoKHR'
--     structure included in the @pNext@ chain
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-08319# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR', then
--     @num_tile_columns_minus1@ /must/ be less than
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@maxTiles.width@,
--     as returned by 'getPhysicalDeviceVideoCapabilitiesKHR' for the video
--     profile @videoSession@ was created with, for each element of
--     @ppsAddList@
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-08320# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR', then
--     @num_tile_rows_minus1@ /must/ be less than
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@maxTiles.height@,
--     as returned by 'getPhysicalDeviceVideoCapabilitiesKHR' for the video
--     profile @videoSession@ was created with, for each element of
--     @ppsAddList@
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-10278# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR', then
--     @videoSessionParametersTemplate@ /must/ be
--     'Vulkan.Core10.APIConstants.NULL_HANDLE'
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-10279# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR', then the @pNext@ chain
--     /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1SessionParametersCreateInfoKHR'
--     structure
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-10280# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR', then the
--     @stdOperatingPointCount@ member of the
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1SessionParametersCreateInfoKHR'
--     structure included in the @pNext@ chain /must/ be less than or equal
--     to
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@maxOperatingPoints@,
--     as returned by 'getPhysicalDeviceVideoCapabilitiesKHR' for the video
--     profile @videoSession@ was created with
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-sType-sType# @sType@
--     /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-pNext-pNext# Each
--     @pNext@ member of any structure (including this one) in the @pNext@
--     chain /must/ be either @NULL@ or a pointer to a valid instance of
--     'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1SessionParametersCreateInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersCreateInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersCreateInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1SessionParametersCreateInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersCreateInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersCreateInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeQualityLevelInfoKHR',
--     or
--     'Vulkan.Extensions.VK_KHR_video_encode_quantization_map.VideoEncodeQuantizationMapSessionParametersCreateInfoKHR'
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-sType-unique# The
--     @sType@ value of each structure in the @pNext@ chain /must/ be
--     unique
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-flags-parameter# If
--     @flags@ is not @0@, @flags@ /must/ be a valid combination of
--     'VideoSessionParametersCreateFlagBitsKHR' values
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSessionParametersTemplate-parameter#
--     If @videoSessionParametersTemplate@ is not
--     'Vulkan.Core10.APIConstants.NULL_HANDLE',
--     @videoSessionParametersTemplate@ /must/ be a valid
--     'Vulkan.Video.Handles.VideoSessionParametersKHR' handle
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-videoSession-parameter#
--     @videoSession@ /must/ be a valid
--     'Vulkan.Video.Handles.VideoSessionKHR' handle
--
-- -   #VUID-VkVideoSessionParametersCreateInfoKHR-commonparent# Both of
--     @videoSession@, and @videoSessionParametersTemplate@ that are valid
--     handles of non-ignored parameters /must/ have been created,
--     allocated, or retrieved from the same 'Vulkan.Core10.Handles.Device'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'Vulkan.Video.Handles.VideoSessionKHR',
-- 'VideoSessionParametersCreateFlagsKHR',
-- 'Vulkan.Video.Handles.VideoSessionParametersKHR',
-- 'createVideoSessionParametersKHR'
data VideoSessionParametersCreateInfoKHR (es :: [Type]) = VideoSessionParametersCreateInfoKHR
  { -- | @pNext@ is @NULL@ or a pointer to a structure extending this structure.
    next :: Chain es
  , -- | @flags@ is a bitmask of 'VideoSessionParametersCreateFlagBitsKHR'
    -- specifying create flags.
    flags :: VideoSessionParametersCreateFlagsKHR
  , -- | @videoSessionParametersTemplate@ is
    -- 'Vulkan.Core10.APIConstants.NULL_HANDLE' or a valid handle to a
    -- 'Vulkan.Video.Handles.VideoSessionParametersKHR' object used as a
    -- template for constructing the new video session parameters object.
    videoSessionParametersTemplate :: VideoSessionParametersKHR
  , -- | @videoSession@ is the video session object against which the video
    -- session parameters object is going to be created.
    videoSession :: VideoSessionKHR
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoSessionParametersCreateInfoKHR (es :: [Type]))
#endif
deriving instance Show (Chain es) => Show (VideoSessionParametersCreateInfoKHR es)

instance Extends VideoSessionParametersCreateInfoKHR VideoEncodeAV1SessionParametersCreateInfoKHR
instance Extends VideoSessionParametersCreateInfoKHR VideoEncodeH265SessionParametersCreateInfoKHR
instance Extends VideoSessionParametersCreateInfoKHR VideoEncodeH264SessionParametersCreateInfoKHR
instance Extends VideoSessionParametersCreateInfoKHR VideoEncodeQualityLevelInfoKHR
instance Extends VideoSessionParametersCreateInfoKHR VideoEncodeQuantizationMapSessionParametersCreateInfoKHR
instance Extends VideoSessionParametersCreateInfoKHR VideoDecodeAV1SessionParametersCreateInfoKHR
instance Extends VideoSessionParametersCreateInfoKHR VideoDecodeH265SessionParametersCreateInfoKHR
instance Extends VideoSessionParametersCreateInfoKHR VideoDecodeH264SessionParametersCreateInfoKHR

instance Extensible VideoSessionParametersCreateInfoKHR where
  extensibleTypeName = "VideoSessionParametersCreateInfoKHR"
  setNext VideoSessionParametersCreateInfoKHR{..} next' = VideoSessionParametersCreateInfoKHR{next = next', ..}
  getNext VideoSessionParametersCreateInfoKHR{..} = next
  extends :: forall e b proxy. Typeable e => proxy e -> (Extends VideoSessionParametersCreateInfoKHR e => b) -> Maybe b
  extends _ f
    | Just Refl <- eqT @e @VideoEncodeAV1SessionParametersCreateInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH265SessionParametersCreateInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH264SessionParametersCreateInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeQualityLevelInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeQuantizationMapSessionParametersCreateInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeAV1SessionParametersCreateInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeH265SessionParametersCreateInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeH264SessionParametersCreateInfoKHR = Just f
    | otherwise = Nothing
  extensionType = \case
    STRUCTURE_TYPE_VIDEO_ENCODE_AV1_SESSION_PARAMETERS_CREATE_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeAV1SessionParametersCreateInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_CREATE_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH265SessionParametersCreateInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_CREATE_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH264SessionParametersCreateInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_QUALITY_LEVEL_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeQualityLevelInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_SESSION_PARAMETERS_CREATE_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeQuantizationMapSessionParametersCreateInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_AV1_SESSION_PARAMETERS_CREATE_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeAV1SessionParametersCreateInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_H265_SESSION_PARAMETERS_CREATE_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeH265SessionParametersCreateInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_H264_SESSION_PARAMETERS_CREATE_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeH264SessionParametersCreateInfoKHR))
    _ -> Nothing

instance ( Extendss VideoSessionParametersCreateInfoKHR es
         , PokeChain es ) => ToCStruct (VideoSessionParametersCreateInfoKHR es) where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoSessionParametersCreateInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_SESSION_PARAMETERS_CREATE_INFO_KHR)
    pNext'' <- fmap castPtr . ContT $ withChain (next)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext''
    lift $ poke ((p `plusPtr` 16 :: Ptr VideoSessionParametersCreateFlagsKHR)) (flags)
    lift $ poke ((p `plusPtr` 24 :: Ptr VideoSessionParametersKHR)) (videoSessionParametersTemplate)
    lift $ poke ((p `plusPtr` 32 :: Ptr VideoSessionKHR)) (videoSession)
    lift $ f
  cStructSize = 40
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_SESSION_PARAMETERS_CREATE_INFO_KHR)
    pNext' <- fmap castPtr . ContT $ withZeroChain @es
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext'
    lift $ poke ((p `plusPtr` 32 :: Ptr VideoSessionKHR)) (zero)
    lift $ f

instance ( Extendss VideoSessionParametersCreateInfoKHR es
         , PeekChain es ) => FromCStruct (VideoSessionParametersCreateInfoKHR es) where
  peekCStruct p = do
    pNext <- peek @(Ptr ()) ((p `plusPtr` 8 :: Ptr (Ptr ())))
    next <- peekChain (castPtr pNext)
    flags <- peek @VideoSessionParametersCreateFlagsKHR ((p `plusPtr` 16 :: Ptr VideoSessionParametersCreateFlagsKHR))
    videoSessionParametersTemplate <- peek @VideoSessionParametersKHR ((p `plusPtr` 24 :: Ptr VideoSessionParametersKHR))
    videoSession <- peek @VideoSessionKHR ((p `plusPtr` 32 :: Ptr VideoSessionKHR))
    pure $ VideoSessionParametersCreateInfoKHR
             next flags videoSessionParametersTemplate videoSession

instance es ~ '[] => Zero (VideoSessionParametersCreateInfoKHR es) where
  zero = VideoSessionParametersCreateInfoKHR
           ()
           zero
           zero
           zero


-- | VkVideoSessionParametersUpdateInfoKHR - Structure specifying video
-- session parameters update information
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoSessionParametersUpdateInfoKHR-sType-sType# @sType@
--     /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_SESSION_PARAMETERS_UPDATE_INFO_KHR'
--
-- -   #VUID-VkVideoSessionParametersUpdateInfoKHR-pNext-pNext# Each
--     @pNext@ member of any structure (including this one) in the @pNext@
--     chain /must/ be either @NULL@ or a pointer to a valid instance of
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264SessionParametersAddInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265SessionParametersAddInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264SessionParametersAddInfoKHR',
--     or
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265SessionParametersAddInfoKHR'
--
-- -   #VUID-VkVideoSessionParametersUpdateInfoKHR-sType-unique# The
--     @sType@ value of each structure in the @pNext@ chain /must/ be
--     unique
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'updateVideoSessionParametersKHR'
data VideoSessionParametersUpdateInfoKHR (es :: [Type]) = VideoSessionParametersUpdateInfoKHR
  { -- | @pNext@ is @NULL@ or a pointer to a structure extending this structure.
    next :: Chain es
  , -- | @updateSequenceCount@ is the new
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-parameters update sequence count>
    -- to set for the video session parameters object.
    updateSequenceCount :: Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoSessionParametersUpdateInfoKHR (es :: [Type]))
#endif
deriving instance Show (Chain es) => Show (VideoSessionParametersUpdateInfoKHR es)

instance Extends VideoSessionParametersUpdateInfoKHR VideoEncodeH265SessionParametersAddInfoKHR
instance Extends VideoSessionParametersUpdateInfoKHR VideoEncodeH264SessionParametersAddInfoKHR
instance Extends VideoSessionParametersUpdateInfoKHR VideoDecodeH265SessionParametersAddInfoKHR
instance Extends VideoSessionParametersUpdateInfoKHR VideoDecodeH264SessionParametersAddInfoKHR

instance Extensible VideoSessionParametersUpdateInfoKHR where
  extensibleTypeName = "VideoSessionParametersUpdateInfoKHR"
  setNext VideoSessionParametersUpdateInfoKHR{..} next' = VideoSessionParametersUpdateInfoKHR{next = next', ..}
  getNext VideoSessionParametersUpdateInfoKHR{..} = next
  extends :: forall e b proxy. Typeable e => proxy e -> (Extends VideoSessionParametersUpdateInfoKHR e => b) -> Maybe b
  extends _ f
    | Just Refl <- eqT @e @VideoEncodeH265SessionParametersAddInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH264SessionParametersAddInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeH265SessionParametersAddInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeH264SessionParametersAddInfoKHR = Just f
    | otherwise = Nothing
  extensionType = \case
    STRUCTURE_TYPE_VIDEO_ENCODE_H265_SESSION_PARAMETERS_ADD_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH265SessionParametersAddInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H264_SESSION_PARAMETERS_ADD_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH264SessionParametersAddInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_H265_SESSION_PARAMETERS_ADD_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeH265SessionParametersAddInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_H264_SESSION_PARAMETERS_ADD_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeH264SessionParametersAddInfoKHR))
    _ -> Nothing

instance ( Extendss VideoSessionParametersUpdateInfoKHR es
         , PokeChain es ) => ToCStruct (VideoSessionParametersUpdateInfoKHR es) where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoSessionParametersUpdateInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_SESSION_PARAMETERS_UPDATE_INFO_KHR)
    pNext'' <- fmap castPtr . ContT $ withChain (next)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext''
    lift $ poke ((p `plusPtr` 16 :: Ptr Word32)) (updateSequenceCount)
    lift $ f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_SESSION_PARAMETERS_UPDATE_INFO_KHR)
    pNext' <- fmap castPtr . ContT $ withZeroChain @es
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext'
    lift $ poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    lift $ f

instance ( Extendss VideoSessionParametersUpdateInfoKHR es
         , PeekChain es ) => FromCStruct (VideoSessionParametersUpdateInfoKHR es) where
  peekCStruct p = do
    pNext <- peek @(Ptr ()) ((p `plusPtr` 8 :: Ptr (Ptr ())))
    next <- peekChain (castPtr pNext)
    updateSequenceCount <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    pure $ VideoSessionParametersUpdateInfoKHR
             next updateSequenceCount

instance es ~ '[] => Zero (VideoSessionParametersUpdateInfoKHR es) where
  zero = VideoSessionParametersUpdateInfoKHR
           ()
           zero


-- | VkVideoBeginCodingInfoKHR - Structure specifying video coding scope
-- begin information
--
-- = Description
--
-- Limiting values are defined below that are referenced by the relevant
-- valid usage statements of this structure.
--
-- -   Let @VkOffset2D codedOffsetGranularity@ be the minimum alignment
--     requirement for the coded offset of video picture resources. Unless
--     otherwise defined, the value of the @x@ and @y@ members of
--     @codedOffsetGranularity@ are @0@.
--
--     -   If @videoSession@ was created with an
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-profile H.264 decode profile>
--         with a
--         'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264ProfileInfoKHR'::@pictureLayout@
--         of
--         'Vulkan.Extensions.VK_KHR_video_decode_h264.VIDEO_DECODE_H264_PICTURE_LAYOUT_INTERLACED_SEPARATE_PLANES_BIT_KHR',
--         then @codedOffsetGranularity@ is equal to
--         'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264CapabilitiesKHR'::@fieldOffsetGranularity@,
--         as returned by 'getPhysicalDeviceVideoCapabilitiesKHR' for that
--         video profile.
--
-- == Valid Usage
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-videoSession-07237# @videoSession@
--     /must/ have memory bound to all of its memory bindings returned by
--     'getVideoSessionMemoryRequirementsKHR' for @videoSession@
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-slotIndex-04856# Each non-negative
--     'VideoReferenceSlotInfoKHR'::@slotIndex@ specified in the elements
--     of @pReferenceSlots@ /must/ be less than the
--     'VideoSessionCreateInfoKHR'::@maxDpbSlots@ specified when
--     @videoSession@ was created
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-pPictureResource-07238# Each video
--     picture resource corresponding to any non-@NULL@ @pPictureResource@
--     member specified in the elements of @pReferenceSlots@ /must/ be
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resource-uniqueness unique>
--     within @pReferenceSlots@
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-pPictureResource-07240# If the
--     @pPictureResource@ member of any element of @pReferenceSlots@ is not
--     @NULL@, then the image view specified in
--     @pPictureResource->imageViewBinding@ for that element /must/ be
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profile-compatibility compatible>
--     with the video profile @videoSession@ was created with
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-pPictureResource-07241# If the
--     @pPictureResource@ member of any element of @pReferenceSlots@ is not
--     @NULL@, then the format of the image view specified in
--     @pPictureResource->imageViewBinding@ for that element /must/ match
--     the 'VideoSessionCreateInfoKHR'::@referencePictureFormat@
--     @videoSession@ was created with
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-pPictureResource-07242# If the
--     @pPictureResource@ member of any element of @pReferenceSlots@ is not
--     @NULL@, then its @codedOffset@ member /must/ be an integer multiple
--     of @codedOffsetGranularity@
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-pPictureResource-07243# If the
--     @pPictureResource@ member of any element of @pReferenceSlots@ is not
--     @NULL@, then its @codedExtent@ member /must/ be between
--     @minCodedExtent@ and @maxCodedExtent@, inclusive, @videoSession@ was
--     created with
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-flags-07244# If
--     'VideoCapabilitiesKHR'::@flags@ does not include
--     'VIDEO_CAPABILITY_SEPARATE_REFERENCE_IMAGES_BIT_KHR', as returned by
--     'getPhysicalDeviceVideoCapabilitiesKHR' for the video profile
--     @videoSession@ was created with, then
--     @pPictureResource->imageViewBinding@ of all elements of
--     @pReferenceSlots@ with a non-@NULL@ @pPictureResource@ member /must/
--     specify image views created from the same image
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-slotIndex-07245# If @videoSession@
--     was created with a decode operation and the @slotIndex@ member of
--     any element of @pReferenceSlots@ is not negative, then the image
--     view specified in @pPictureResource->imageViewBinding@ for that
--     element /must/ have been created with the
--     'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_DECODE_DPB_BIT_KHR'
--     usage flag set
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-slotIndex-07246# If @videoSession@
--     was created with an encode operation and the @slotIndex@ member of
--     any element of @pReferenceSlots@ is not negative, then the image
--     view specified in @pPictureResource->imageViewBinding@ for that
--     element /must/ have been created with the
--     'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_DPB_BIT_KHR'
--     usage flag set
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-videoSession-07247# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR', then
--     @videoSessionParameters@ /must/ not be
--     'Vulkan.Core10.APIConstants.NULL_HANDLE' , unless the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-videoMaintenance2 videoMaintenance2>
--     feature is enabled
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-videoSession-07248# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR', then
--     @videoSessionParameters@ /must/ not be
--     'Vulkan.Core10.APIConstants.NULL_HANDLE' , unless the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-videoMaintenance2 videoMaintenance2>
--     feature is enabled
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-videoSession-09261# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR', then
--     @videoSessionParameters@ /must/ not be
--     'Vulkan.Core10.APIConstants.NULL_HANDLE' , unless the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-videoMaintenance2 videoMaintenance2>
--     feature is enabled
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-videoSession-07249# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR', then
--     @videoSessionParameters@ /must/ not be
--     'Vulkan.Core10.APIConstants.NULL_HANDLE'
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-videoSession-07250# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR', then
--     @videoSessionParameters@ /must/ not be
--     'Vulkan.Core10.APIConstants.NULL_HANDLE'
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-videoSession-10283# If
--     @videoSession@ was created with the video codec operation
--     'VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR', then
--     @videoSessionParameters@ /must/ not be
--     'Vulkan.Core10.APIConstants.NULL_HANDLE'
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-videoSessionParameters-04857# If
--     @videoSessionParameters@ is not
--     'Vulkan.Core10.APIConstants.NULL_HANDLE', it /must/ have been
--     created with @videoSession@ specified in
--     'VideoSessionParametersCreateInfoKHR'::@videoSession@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_BEGIN_CODING_INFO_KHR'
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-pNext-pNext# Each @pNext@ member of
--     any structure (including this one) in the @pNext@ chain /must/ be
--     either @NULL@ or a pointer to a valid instance of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1GopRemainingFrameInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1RateControlInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264GopRemainingFrameInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264RateControlInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265GopRemainingFrameInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265RateControlInfoKHR',
--     or
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlInfoKHR'
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-sType-unique# The @sType@ value of
--     each structure in the @pNext@ chain /must/ be unique
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-flags-zerobitmask# @flags@ /must/ be
--     @0@
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-videoSession-parameter#
--     @videoSession@ /must/ be a valid
--     'Vulkan.Video.Handles.VideoSessionKHR' handle
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-videoSessionParameters-parameter# If
--     @videoSessionParameters@ is not
--     'Vulkan.Core10.APIConstants.NULL_HANDLE', @videoSessionParameters@
--     /must/ be a valid 'Vulkan.Video.Handles.VideoSessionParametersKHR'
--     handle
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-pReferenceSlots-parameter# If
--     @referenceSlotCount@ is not @0@, @pReferenceSlots@ /must/ be a valid
--     pointer to an array of @referenceSlotCount@ valid
--     'VideoReferenceSlotInfoKHR' structures
--
-- -   #VUID-VkVideoBeginCodingInfoKHR-commonparent# Both of
--     @videoSession@, and @videoSessionParameters@ that are valid handles
--     of non-ignored parameters /must/ have been created, allocated, or
--     retrieved from the same 'Vulkan.Core10.Handles.Device'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoBeginCodingFlagsKHR', 'VideoReferenceSlotInfoKHR',
-- 'Vulkan.Video.Handles.VideoSessionKHR',
-- 'Vulkan.Video.Handles.VideoSessionParametersKHR',
-- 'cmdBeginVideoCodingKHR'
data VideoBeginCodingInfoKHR (es :: [Type]) = VideoBeginCodingInfoKHR
  { -- | @pNext@ is @NULL@ or a pointer to a structure extending this structure.
    next :: Chain es
  , -- | @flags@ is reserved for future use.
    flags :: VideoBeginCodingFlagsKHR
  , -- | @videoSession@ is the video session object to be bound for the
    -- processing of the video commands.
    videoSession :: VideoSessionKHR
  , -- | @videoSessionParameters@ is 'Vulkan.Core10.APIConstants.NULL_HANDLE' or
    -- a handle of a 'Vulkan.Video.Handles.VideoSessionParametersKHR' object to
    -- be used for the processing of the video commands. If
    -- 'Vulkan.Core10.APIConstants.NULL_HANDLE', then no video session
    -- parameters object is bound for the duration of the video coding scope.
    videoSessionParameters :: VideoSessionParametersKHR
  , -- | @pReferenceSlots@ is a pointer to an array of
    -- 'VideoReferenceSlotInfoKHR' structures specifying the information used
    -- to determine the set of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#bound-reference-picture-resources bound reference picture resources>
    -- for the video coding scope and their initial association with
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
    -- indices.
    referenceSlots :: Vector (SomeStruct VideoReferenceSlotInfoKHR)
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoBeginCodingInfoKHR (es :: [Type]))
#endif
deriving instance Show (Chain es) => Show (VideoBeginCodingInfoKHR es)

instance Extends VideoBeginCodingInfoKHR VideoEncodeAV1GopRemainingFrameInfoKHR
instance Extends VideoBeginCodingInfoKHR VideoEncodeAV1RateControlInfoKHR
instance Extends VideoBeginCodingInfoKHR VideoEncodeH265GopRemainingFrameInfoKHR
instance Extends VideoBeginCodingInfoKHR VideoEncodeH265RateControlInfoKHR
instance Extends VideoBeginCodingInfoKHR VideoEncodeH264GopRemainingFrameInfoKHR
instance Extends VideoBeginCodingInfoKHR VideoEncodeH264RateControlInfoKHR
instance Extends VideoBeginCodingInfoKHR VideoEncodeRateControlInfoKHR

instance Extensible VideoBeginCodingInfoKHR where
  extensibleTypeName = "VideoBeginCodingInfoKHR"
  setNext VideoBeginCodingInfoKHR{..} next' = VideoBeginCodingInfoKHR{next = next', ..}
  getNext VideoBeginCodingInfoKHR{..} = next
  extends :: forall e b proxy. Typeable e => proxy e -> (Extends VideoBeginCodingInfoKHR e => b) -> Maybe b
  extends _ f
    | Just Refl <- eqT @e @VideoEncodeAV1GopRemainingFrameInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeAV1RateControlInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH265GopRemainingFrameInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH265RateControlInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH264GopRemainingFrameInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH264RateControlInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeRateControlInfoKHR = Just f
    | otherwise = Nothing
  extensionType = \case
    STRUCTURE_TYPE_VIDEO_ENCODE_AV1_GOP_REMAINING_FRAME_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeAV1GopRemainingFrameInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_AV1_RATE_CONTROL_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeAV1RateControlInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H265_GOP_REMAINING_FRAME_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH265GopRemainingFrameInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H265_RATE_CONTROL_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH265RateControlInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H264_GOP_REMAINING_FRAME_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH264GopRemainingFrameInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H264_RATE_CONTROL_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH264RateControlInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_RATE_CONTROL_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeRateControlInfoKHR))
    _ -> Nothing

instance ( Extendss VideoBeginCodingInfoKHR es
         , PokeChain es ) => ToCStruct (VideoBeginCodingInfoKHR es) where
  withCStruct x f = allocaBytes 56 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoBeginCodingInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_BEGIN_CODING_INFO_KHR)
    pNext'' <- fmap castPtr . ContT $ withChain (next)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext''
    lift $ poke ((p `plusPtr` 16 :: Ptr VideoBeginCodingFlagsKHR)) (flags)
    lift $ poke ((p `plusPtr` 24 :: Ptr VideoSessionKHR)) (videoSession)
    lift $ poke ((p `plusPtr` 32 :: Ptr VideoSessionParametersKHR)) (videoSessionParameters)
    lift $ poke ((p `plusPtr` 40 :: Ptr Word32)) ((fromIntegral (Data.Vector.length $ (referenceSlots)) :: Word32))
    pPReferenceSlots' <- ContT $ allocaBytes @(VideoReferenceSlotInfoKHR _) ((Data.Vector.length (referenceSlots)) * 32)
    Data.Vector.imapM_ (\i e -> ContT $ pokeSomeCStruct (forgetExtensions (pPReferenceSlots' `plusPtr` (32 * (i)) :: Ptr (VideoReferenceSlotInfoKHR _))) (e) . ($ ())) (referenceSlots)
    lift $ poke ((p `plusPtr` 48 :: Ptr (Ptr (VideoReferenceSlotInfoKHR _)))) (pPReferenceSlots')
    lift $ f
  cStructSize = 56
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_BEGIN_CODING_INFO_KHR)
    pNext' <- fmap castPtr . ContT $ withZeroChain @es
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext'
    lift $ poke ((p `plusPtr` 24 :: Ptr VideoSessionKHR)) (zero)
    lift $ f

instance ( Extendss VideoBeginCodingInfoKHR es
         , PeekChain es ) => FromCStruct (VideoBeginCodingInfoKHR es) where
  peekCStruct p = do
    pNext <- peek @(Ptr ()) ((p `plusPtr` 8 :: Ptr (Ptr ())))
    next <- peekChain (castPtr pNext)
    flags <- peek @VideoBeginCodingFlagsKHR ((p `plusPtr` 16 :: Ptr VideoBeginCodingFlagsKHR))
    videoSession <- peek @VideoSessionKHR ((p `plusPtr` 24 :: Ptr VideoSessionKHR))
    videoSessionParameters <- peek @VideoSessionParametersKHR ((p `plusPtr` 32 :: Ptr VideoSessionParametersKHR))
    referenceSlotCount <- peek @Word32 ((p `plusPtr` 40 :: Ptr Word32))
    pReferenceSlots <- peek @(Ptr (VideoReferenceSlotInfoKHR _)) ((p `plusPtr` 48 :: Ptr (Ptr (VideoReferenceSlotInfoKHR _))))
    pReferenceSlots' <- generateM (fromIntegral referenceSlotCount) (\i -> peekSomeCStruct (forgetExtensions ((pReferenceSlots `advancePtrBytes` (32 * (i)) :: Ptr (VideoReferenceSlotInfoKHR _)))))
    pure $ VideoBeginCodingInfoKHR
             next flags videoSession videoSessionParameters pReferenceSlots'

instance es ~ '[] => Zero (VideoBeginCodingInfoKHR es) where
  zero = VideoBeginCodingInfoKHR
           ()
           zero
           zero
           zero
           mempty


-- | VkVideoEndCodingInfoKHR - Structure specifying video coding scope end
-- information
--
-- == Valid Usage (Implicit)
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEndCodingFlagsKHR', 'cmdEndVideoCodingKHR'
data VideoEndCodingInfoKHR = VideoEndCodingInfoKHR
  { -- | @flags@ is reserved for future use.
    --
    -- #VUID-VkVideoEndCodingInfoKHR-flags-zerobitmask# @flags@ /must/ be @0@
    flags :: VideoEndCodingFlagsKHR }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEndCodingInfoKHR)
#endif
deriving instance Show VideoEndCodingInfoKHR

instance ToCStruct VideoEndCodingInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEndCodingInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_END_CODING_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEndCodingFlagsKHR)) (flags)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_END_CODING_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    f

instance FromCStruct VideoEndCodingInfoKHR where
  peekCStruct p = do
    flags <- peek @VideoEndCodingFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEndCodingFlagsKHR))
    pure $ VideoEndCodingInfoKHR
             flags

instance Storable VideoEndCodingInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEndCodingInfoKHR where
  zero = VideoEndCodingInfoKHR
           zero


-- | VkVideoCodingControlInfoKHR - Structure specifying video coding control
-- parameters
--
-- == Valid Usage
--
-- -   #VUID-VkVideoCodingControlInfoKHR-flags-07018# If @flags@ includes
--     'VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_BIT_KHR', then the @pNext@
--     chain /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlInfoKHR'
--     structure
--
-- -   #VUID-VkVideoCodingControlInfoKHR-flags-08349# If @flags@ includes
--     'VIDEO_CODING_CONTROL_ENCODE_QUALITY_LEVEL_BIT_KHR', then the
--     @pNext@ chain /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeQualityLevelInfoKHR'
--     structure
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoCodingControlInfoKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_CODING_CONTROL_INFO_KHR'
--
-- -   #VUID-VkVideoCodingControlInfoKHR-pNext-pNext# Each @pNext@ member
--     of any structure (including this one) in the @pNext@ chain /must/ be
--     either @NULL@ or a pointer to a valid instance of
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1RateControlInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264RateControlInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265RateControlInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeQualityLevelInfoKHR',
--     or
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlInfoKHR'
--
-- -   #VUID-VkVideoCodingControlInfoKHR-sType-unique# The @sType@ value of
--     each structure in the @pNext@ chain /must/ be unique
--
-- -   #VUID-VkVideoCodingControlInfoKHR-flags-parameter# @flags@ /must/ be
--     a valid combination of 'VideoCodingControlFlagBitsKHR' values
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoCodingControlFlagsKHR', 'cmdControlVideoCodingKHR'
data VideoCodingControlInfoKHR (es :: [Type]) = VideoCodingControlInfoKHR
  { -- | @pNext@ is @NULL@ or a pointer to a structure extending this structure.
    next :: Chain es
  , -- | @flags@ is a bitmask of 'VideoCodingControlFlagsKHR' specifying control
    -- flags.
    flags :: VideoCodingControlFlagsKHR
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoCodingControlInfoKHR (es :: [Type]))
#endif
deriving instance Show (Chain es) => Show (VideoCodingControlInfoKHR es)

instance Extends VideoCodingControlInfoKHR VideoEncodeAV1RateControlInfoKHR
instance Extends VideoCodingControlInfoKHR VideoEncodeH265RateControlInfoKHR
instance Extends VideoCodingControlInfoKHR VideoEncodeH264RateControlInfoKHR
instance Extends VideoCodingControlInfoKHR VideoEncodeRateControlInfoKHR
instance Extends VideoCodingControlInfoKHR VideoEncodeQualityLevelInfoKHR

instance Extensible VideoCodingControlInfoKHR where
  extensibleTypeName = "VideoCodingControlInfoKHR"
  setNext VideoCodingControlInfoKHR{..} next' = VideoCodingControlInfoKHR{next = next', ..}
  getNext VideoCodingControlInfoKHR{..} = next
  extends :: forall e b proxy. Typeable e => proxy e -> (Extends VideoCodingControlInfoKHR e => b) -> Maybe b
  extends _ f
    | Just Refl <- eqT @e @VideoEncodeAV1RateControlInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH265RateControlInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeH264RateControlInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeRateControlInfoKHR = Just f
    | Just Refl <- eqT @e @VideoEncodeQualityLevelInfoKHR = Just f
    | otherwise = Nothing
  extensionType = \case
    STRUCTURE_TYPE_VIDEO_ENCODE_AV1_RATE_CONTROL_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeAV1RateControlInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H265_RATE_CONTROL_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH265RateControlInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_H264_RATE_CONTROL_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeH264RateControlInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_RATE_CONTROL_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeRateControlInfoKHR))
    STRUCTURE_TYPE_VIDEO_ENCODE_QUALITY_LEVEL_INFO_KHR -> Just (SomeExtension (Proxy @VideoEncodeQualityLevelInfoKHR))
    _ -> Nothing

instance ( Extendss VideoCodingControlInfoKHR es
         , PokeChain es ) => ToCStruct (VideoCodingControlInfoKHR es) where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoCodingControlInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_CODING_CONTROL_INFO_KHR)
    pNext'' <- fmap castPtr . ContT $ withChain (next)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext''
    lift $ poke ((p `plusPtr` 16 :: Ptr VideoCodingControlFlagsKHR)) (flags)
    lift $ f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_CODING_CONTROL_INFO_KHR)
    pNext' <- fmap castPtr . ContT $ withZeroChain @es
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext'
    lift $ poke ((p `plusPtr` 16 :: Ptr VideoCodingControlFlagsKHR)) (zero)
    lift $ f

instance ( Extendss VideoCodingControlInfoKHR es
         , PeekChain es ) => FromCStruct (VideoCodingControlInfoKHR es) where
  peekCStruct p = do
    pNext <- peek @(Ptr ()) ((p `plusPtr` 8 :: Ptr (Ptr ())))
    next <- peekChain (castPtr pNext)
    flags <- peek @VideoCodingControlFlagsKHR ((p `plusPtr` 16 :: Ptr VideoCodingControlFlagsKHR))
    pure $ VideoCodingControlInfoKHR
             next flags

instance es ~ '[] => Zero (VideoCodingControlInfoKHR es) where
  zero = VideoCodingControlInfoKHR
           ()
           zero


-- | VkVideoBeginCodingFlagsKHR - Reserved for future use
--
-- = Description
--
-- 'VideoBeginCodingFlagsKHR' is a bitmask type for setting a mask, but is
-- currently reserved for future use.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.FundamentalTypes.Flags', 'VideoBeginCodingInfoKHR'
newtype VideoBeginCodingFlagsKHR = VideoBeginCodingFlagsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

conNameVideoBeginCodingFlagsKHR :: String
conNameVideoBeginCodingFlagsKHR = "VideoBeginCodingFlagsKHR"

enumPrefixVideoBeginCodingFlagsKHR :: String
enumPrefixVideoBeginCodingFlagsKHR = ""

showTableVideoBeginCodingFlagsKHR :: [(VideoBeginCodingFlagsKHR, String)]
showTableVideoBeginCodingFlagsKHR = []

instance Show VideoBeginCodingFlagsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoBeginCodingFlagsKHR
      showTableVideoBeginCodingFlagsKHR
      conNameVideoBeginCodingFlagsKHR
      (\(VideoBeginCodingFlagsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoBeginCodingFlagsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoBeginCodingFlagsKHR
      showTableVideoBeginCodingFlagsKHR
      conNameVideoBeginCodingFlagsKHR
      VideoBeginCodingFlagsKHR

-- | VkVideoEndCodingFlagsKHR - Reserved for future use
--
-- = Description
--
-- 'VideoEndCodingFlagsKHR' is a bitmask type for setting a mask, but is
-- currently reserved for future use.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Core10.FundamentalTypes.Flags', 'VideoEndCodingInfoKHR'
newtype VideoEndCodingFlagsKHR = VideoEndCodingFlagsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

conNameVideoEndCodingFlagsKHR :: String
conNameVideoEndCodingFlagsKHR = "VideoEndCodingFlagsKHR"

enumPrefixVideoEndCodingFlagsKHR :: String
enumPrefixVideoEndCodingFlagsKHR = ""

showTableVideoEndCodingFlagsKHR :: [(VideoEndCodingFlagsKHR, String)]
showTableVideoEndCodingFlagsKHR = []

instance Show VideoEndCodingFlagsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEndCodingFlagsKHR
      showTableVideoEndCodingFlagsKHR
      conNameVideoEndCodingFlagsKHR
      (\(VideoEndCodingFlagsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEndCodingFlagsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEndCodingFlagsKHR
      showTableVideoEndCodingFlagsKHR
      conNameVideoEndCodingFlagsKHR
      VideoEndCodingFlagsKHR

type VideoCodecOperationFlagsKHR = VideoCodecOperationFlagBitsKHR

-- | VkVideoCodecOperationFlagBitsKHR - Video codec operation bits
--
-- = Description
--
-- -   'VIDEO_CODEC_OPERATION_NONE_KHR' specifies that no video codec
--     operations are supported.
--
-- -   'VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR' specifies support for
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264 H.264 decode operations>.
--
-- -   'VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR' specifies support for
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h265 H.265 decode operations>.
--
-- -   'VIDEO_CODEC_OPERATION_DECODE_VP9_BIT_KHR' specifies support for
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-vp9 VP9 decode operations>.
--
-- -   'VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR' specifies support for
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1 AV1 decode operations>.
--
-- -   'VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR' specifies support for
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264 H.264 encode operations>.
--
-- -   'VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR' specifies support for
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265 H.265 encode operations>.
--
-- -   'VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR' specifies support for
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1 AV1 encode operations>.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'VideoCodecOperationFlagsKHR', 'VideoProfileInfoKHR'
newtype VideoCodecOperationFlagBitsKHR = VideoCodecOperationFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoCodecOperationFlagBitsKHR" "VK_VIDEO_CODEC_OPERATION_NONE_KHR"
pattern VIDEO_CODEC_OPERATION_NONE_KHR = VideoCodecOperationFlagBitsKHR 0x00000000

-- No documentation found for Nested "VkVideoCodecOperationFlagBitsKHR" "VK_VIDEO_CODEC_OPERATION_DECODE_VP9_BIT_KHR"
pattern VIDEO_CODEC_OPERATION_DECODE_VP9_BIT_KHR = VideoCodecOperationFlagBitsKHR 0x00000008

-- No documentation found for Nested "VkVideoCodecOperationFlagBitsKHR" "VK_VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR"
pattern VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR = VideoCodecOperationFlagBitsKHR 0x00040000

-- No documentation found for Nested "VkVideoCodecOperationFlagBitsKHR" "VK_VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR"
pattern VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR = VideoCodecOperationFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoCodecOperationFlagBitsKHR" "VK_VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR"
pattern VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR = VideoCodecOperationFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoCodecOperationFlagBitsKHR" "VK_VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR"
pattern VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR = VideoCodecOperationFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoCodecOperationFlagBitsKHR" "VK_VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR"
pattern VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR = VideoCodecOperationFlagBitsKHR 0x00020000

-- No documentation found for Nested "VkVideoCodecOperationFlagBitsKHR" "VK_VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR"
pattern VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR = VideoCodecOperationFlagBitsKHR 0x00010000

conNameVideoCodecOperationFlagBitsKHR :: String
conNameVideoCodecOperationFlagBitsKHR = "VideoCodecOperationFlagBitsKHR"

enumPrefixVideoCodecOperationFlagBitsKHR :: String
enumPrefixVideoCodecOperationFlagBitsKHR = "VIDEO_CODEC_OPERATION_"

showTableVideoCodecOperationFlagBitsKHR :: [(VideoCodecOperationFlagBitsKHR, String)]
showTableVideoCodecOperationFlagBitsKHR =
  [
    ( VIDEO_CODEC_OPERATION_NONE_KHR
    , "NONE_KHR"
    )
  ,
    ( VIDEO_CODEC_OPERATION_DECODE_VP9_BIT_KHR
    , "DECODE_VP9_BIT_KHR"
    )
  ,
    ( VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR
    , "ENCODE_AV1_BIT_KHR"
    )
  ,
    ( VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR
    , "DECODE_AV1_BIT_KHR"
    )
  ,
    ( VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR
    , "DECODE_H265_BIT_KHR"
    )
  ,
    ( VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR
    , "DECODE_H264_BIT_KHR"
    )
  ,
    ( VIDEO_CODEC_OPERATION_ENCODE_H265_BIT_KHR
    , "ENCODE_H265_BIT_KHR"
    )
  ,
    ( VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR
    , "ENCODE_H264_BIT_KHR"
    )
  ]

instance Show VideoCodecOperationFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoCodecOperationFlagBitsKHR
      showTableVideoCodecOperationFlagBitsKHR
      conNameVideoCodecOperationFlagBitsKHR
      (\(VideoCodecOperationFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoCodecOperationFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoCodecOperationFlagBitsKHR
      showTableVideoCodecOperationFlagBitsKHR
      conNameVideoCodecOperationFlagBitsKHR
      VideoCodecOperationFlagBitsKHR

type VideoChromaSubsamplingFlagsKHR = VideoChromaSubsamplingFlagBitsKHR

-- | VkVideoChromaSubsamplingFlagBitsKHR - Video format chroma subsampling
-- bits
--
-- = Description
--
-- -   'VIDEO_CHROMA_SUBSAMPLING_MONOCHROME_BIT_KHR' specifies that the
--     format is monochrome.
--
-- -   'VIDEO_CHROMA_SUBSAMPLING_420_BIT_KHR' specified that the format is
--     4:2:0 chroma subsampled, i.e. the two chroma components are sampled
--     horizontally and vertically at half the sample rate of the luma
--     component.
--
-- -   'VIDEO_CHROMA_SUBSAMPLING_422_BIT_KHR' - the format is 4:2:2 chroma
--     subsampled, i.e. the two chroma components are sampled horizontally
--     at half the sample rate of luma component.
--
-- -   'VIDEO_CHROMA_SUBSAMPLING_444_BIT_KHR' - the format is 4:4:4 chroma
--     sampled, i.e. all three components of the Y′CBCR format are sampled
--     at the same rate, thus there is no chroma subsampling.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'VideoChromaSubsamplingFlagsKHR'
newtype VideoChromaSubsamplingFlagBitsKHR = VideoChromaSubsamplingFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoChromaSubsamplingFlagBitsKHR" "VK_VIDEO_CHROMA_SUBSAMPLING_INVALID_KHR"
pattern VIDEO_CHROMA_SUBSAMPLING_INVALID_KHR = VideoChromaSubsamplingFlagBitsKHR 0x00000000

-- No documentation found for Nested "VkVideoChromaSubsamplingFlagBitsKHR" "VK_VIDEO_CHROMA_SUBSAMPLING_MONOCHROME_BIT_KHR"
pattern VIDEO_CHROMA_SUBSAMPLING_MONOCHROME_BIT_KHR = VideoChromaSubsamplingFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoChromaSubsamplingFlagBitsKHR" "VK_VIDEO_CHROMA_SUBSAMPLING_420_BIT_KHR"
pattern VIDEO_CHROMA_SUBSAMPLING_420_BIT_KHR = VideoChromaSubsamplingFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoChromaSubsamplingFlagBitsKHR" "VK_VIDEO_CHROMA_SUBSAMPLING_422_BIT_KHR"
pattern VIDEO_CHROMA_SUBSAMPLING_422_BIT_KHR = VideoChromaSubsamplingFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoChromaSubsamplingFlagBitsKHR" "VK_VIDEO_CHROMA_SUBSAMPLING_444_BIT_KHR"
pattern VIDEO_CHROMA_SUBSAMPLING_444_BIT_KHR = VideoChromaSubsamplingFlagBitsKHR 0x00000008

conNameVideoChromaSubsamplingFlagBitsKHR :: String
conNameVideoChromaSubsamplingFlagBitsKHR = "VideoChromaSubsamplingFlagBitsKHR"

enumPrefixVideoChromaSubsamplingFlagBitsKHR :: String
enumPrefixVideoChromaSubsamplingFlagBitsKHR = "VIDEO_CHROMA_SUBSAMPLING_"

showTableVideoChromaSubsamplingFlagBitsKHR :: [(VideoChromaSubsamplingFlagBitsKHR, String)]
showTableVideoChromaSubsamplingFlagBitsKHR =
  [
    ( VIDEO_CHROMA_SUBSAMPLING_INVALID_KHR
    , "INVALID_KHR"
    )
  ,
    ( VIDEO_CHROMA_SUBSAMPLING_MONOCHROME_BIT_KHR
    , "MONOCHROME_BIT_KHR"
    )
  ,
    ( VIDEO_CHROMA_SUBSAMPLING_420_BIT_KHR
    , "420_BIT_KHR"
    )
  ,
    ( VIDEO_CHROMA_SUBSAMPLING_422_BIT_KHR
    , "422_BIT_KHR"
    )
  ,
    ( VIDEO_CHROMA_SUBSAMPLING_444_BIT_KHR
    , "444_BIT_KHR"
    )
  ]

instance Show VideoChromaSubsamplingFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoChromaSubsamplingFlagBitsKHR
      showTableVideoChromaSubsamplingFlagBitsKHR
      conNameVideoChromaSubsamplingFlagBitsKHR
      (\(VideoChromaSubsamplingFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoChromaSubsamplingFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoChromaSubsamplingFlagBitsKHR
      showTableVideoChromaSubsamplingFlagBitsKHR
      conNameVideoChromaSubsamplingFlagBitsKHR
      VideoChromaSubsamplingFlagBitsKHR

type VideoComponentBitDepthFlagsKHR = VideoComponentBitDepthFlagBitsKHR

-- | VkVideoComponentBitDepthFlagBitsKHR - Video format component bit depth
--
-- = Description
--
-- -   'VIDEO_COMPONENT_BIT_DEPTH_8_BIT_KHR' specifies a component bit
--     depth of 8 bits.
--
-- -   'VIDEO_COMPONENT_BIT_DEPTH_10_BIT_KHR' specifies a component bit
--     depth of 10 bits.
--
-- -   'VIDEO_COMPONENT_BIT_DEPTH_12_BIT_KHR' specifies a component bit
--     depth of 12 bits.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'VideoComponentBitDepthFlagsKHR'
newtype VideoComponentBitDepthFlagBitsKHR = VideoComponentBitDepthFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoComponentBitDepthFlagBitsKHR" "VK_VIDEO_COMPONENT_BIT_DEPTH_INVALID_KHR"
pattern VIDEO_COMPONENT_BIT_DEPTH_INVALID_KHR = VideoComponentBitDepthFlagBitsKHR 0x00000000

-- No documentation found for Nested "VkVideoComponentBitDepthFlagBitsKHR" "VK_VIDEO_COMPONENT_BIT_DEPTH_8_BIT_KHR"
pattern VIDEO_COMPONENT_BIT_DEPTH_8_BIT_KHR = VideoComponentBitDepthFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoComponentBitDepthFlagBitsKHR" "VK_VIDEO_COMPONENT_BIT_DEPTH_10_BIT_KHR"
pattern VIDEO_COMPONENT_BIT_DEPTH_10_BIT_KHR = VideoComponentBitDepthFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoComponentBitDepthFlagBitsKHR" "VK_VIDEO_COMPONENT_BIT_DEPTH_12_BIT_KHR"
pattern VIDEO_COMPONENT_BIT_DEPTH_12_BIT_KHR = VideoComponentBitDepthFlagBitsKHR 0x00000010

conNameVideoComponentBitDepthFlagBitsKHR :: String
conNameVideoComponentBitDepthFlagBitsKHR = "VideoComponentBitDepthFlagBitsKHR"

enumPrefixVideoComponentBitDepthFlagBitsKHR :: String
enumPrefixVideoComponentBitDepthFlagBitsKHR = "VIDEO_COMPONENT_BIT_DEPTH_"

showTableVideoComponentBitDepthFlagBitsKHR :: [(VideoComponentBitDepthFlagBitsKHR, String)]
showTableVideoComponentBitDepthFlagBitsKHR =
  [
    ( VIDEO_COMPONENT_BIT_DEPTH_INVALID_KHR
    , "INVALID_KHR"
    )
  ,
    ( VIDEO_COMPONENT_BIT_DEPTH_8_BIT_KHR
    , "8_BIT_KHR"
    )
  ,
    ( VIDEO_COMPONENT_BIT_DEPTH_10_BIT_KHR
    , "10_BIT_KHR"
    )
  ,
    ( VIDEO_COMPONENT_BIT_DEPTH_12_BIT_KHR
    , "12_BIT_KHR"
    )
  ]

instance Show VideoComponentBitDepthFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoComponentBitDepthFlagBitsKHR
      showTableVideoComponentBitDepthFlagBitsKHR
      conNameVideoComponentBitDepthFlagBitsKHR
      (\(VideoComponentBitDepthFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoComponentBitDepthFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoComponentBitDepthFlagBitsKHR
      showTableVideoComponentBitDepthFlagBitsKHR
      conNameVideoComponentBitDepthFlagBitsKHR
      VideoComponentBitDepthFlagBitsKHR

type VideoCapabilityFlagsKHR = VideoCapabilityFlagBitsKHR

-- | VkVideoCapabilityFlagBitsKHR - Video decode and encode capability bits
--
-- = Description
--
-- -   'VIDEO_CAPABILITY_PROTECTED_CONTENT_BIT_KHR' specifies that video
--     sessions support producing and consuming protected content.
--
-- -   #separate-reference-images#
--     'VIDEO_CAPABILITY_SEPARATE_REFERENCE_IMAGES_BIT_KHR' indicates that
--     the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resources video picture resources>
--     associated with the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slots>
--     of a video session /can/ be backed by separate
--     'Vulkan.Core10.Handles.Image' objects. If this capability flag is
--     not present, then all DPB slots of a video session /must/ be
--     associated with video picture resources backed by the same
--     'Vulkan.Core10.Handles.Image' object (e.g. using different layers of
--     the same image).
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'VideoCapabilityFlagsKHR'
newtype VideoCapabilityFlagBitsKHR = VideoCapabilityFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoCapabilityFlagBitsKHR" "VK_VIDEO_CAPABILITY_PROTECTED_CONTENT_BIT_KHR"
pattern VIDEO_CAPABILITY_PROTECTED_CONTENT_BIT_KHR = VideoCapabilityFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoCapabilityFlagBitsKHR" "VK_VIDEO_CAPABILITY_SEPARATE_REFERENCE_IMAGES_BIT_KHR"
pattern VIDEO_CAPABILITY_SEPARATE_REFERENCE_IMAGES_BIT_KHR = VideoCapabilityFlagBitsKHR 0x00000002

conNameVideoCapabilityFlagBitsKHR :: String
conNameVideoCapabilityFlagBitsKHR = "VideoCapabilityFlagBitsKHR"

enumPrefixVideoCapabilityFlagBitsKHR :: String
enumPrefixVideoCapabilityFlagBitsKHR = "VIDEO_CAPABILITY_"

showTableVideoCapabilityFlagBitsKHR :: [(VideoCapabilityFlagBitsKHR, String)]
showTableVideoCapabilityFlagBitsKHR =
  [
    ( VIDEO_CAPABILITY_PROTECTED_CONTENT_BIT_KHR
    , "PROTECTED_CONTENT_BIT_KHR"
    )
  ,
    ( VIDEO_CAPABILITY_SEPARATE_REFERENCE_IMAGES_BIT_KHR
    , "SEPARATE_REFERENCE_IMAGES_BIT_KHR"
    )
  ]

instance Show VideoCapabilityFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoCapabilityFlagBitsKHR
      showTableVideoCapabilityFlagBitsKHR
      conNameVideoCapabilityFlagBitsKHR
      (\(VideoCapabilityFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoCapabilityFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoCapabilityFlagBitsKHR
      showTableVideoCapabilityFlagBitsKHR
      conNameVideoCapabilityFlagBitsKHR
      VideoCapabilityFlagBitsKHR

type VideoSessionCreateFlagsKHR = VideoSessionCreateFlagBitsKHR

-- | VkVideoSessionCreateFlagBitsKHR - Video session creation flags
--
-- = Description
--
-- -   'VIDEO_SESSION_CREATE_PROTECTED_CONTENT_BIT_KHR' specifies that the
--     video session uses protected video content.
--
-- -   #encode-optimizing-overrides#
--     'VIDEO_SESSION_CREATE_ALLOW_ENCODE_PARAMETER_OPTIMIZATIONS_BIT_KHR'
--     specifies that the implementation is allowed to
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-overrides override>
--     video session parameters and other codec-specific encoding
--     parameters to optimize video encode operations based on the use case
--     information specified in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profiles video profile>
--     and the used
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quality-level video encode quality level>.
--
--     Not specifying
--     'VIDEO_SESSION_CREATE_ALLOW_ENCODE_PARAMETER_OPTIMIZATIONS_BIT_KHR'
--     does not guarantee that the implementation will not do any
--     codec-specific parameter overrides, as certain overrides are
--     necessary for the correct operation of the video encoder
--     implementation due to limitations to the available encoding tools on
--     that implementation. This flag, however, enables the implementation
--     to apply further optimizing overrides.
--
-- -   'VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR' specifies that queries
--     within video coding scopes using the created video session are
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-inline-queries executed inline>
--     with video coding operations.
--
-- -   'VIDEO_SESSION_CREATE_ALLOW_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
--     specifies that the video session /can/ be used to encode pictures
--     with
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quantization-delta-map quantization delta maps>.
--
-- -   'VIDEO_SESSION_CREATE_ALLOW_ENCODE_EMPHASIS_MAP_BIT_KHR' specifies
--     that the video session /can/ be used to encode pictures with
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-emphasis-map emphasis maps>.
--
-- -   'VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR' specifies
--     that the application /can/ specify video session parameters inline
--     with video decode operations instead of sourcing them from the bound
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-parameters video session parameters>
--     object.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'VideoSessionCreateFlagsKHR'
newtype VideoSessionCreateFlagBitsKHR = VideoSessionCreateFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoSessionCreateFlagBitsKHR" "VK_VIDEO_SESSION_CREATE_PROTECTED_CONTENT_BIT_KHR"
pattern VIDEO_SESSION_CREATE_PROTECTED_CONTENT_BIT_KHR = VideoSessionCreateFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoSessionCreateFlagBitsKHR" "VK_VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR"
pattern VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR = VideoSessionCreateFlagBitsKHR 0x00000020

-- No documentation found for Nested "VkVideoSessionCreateFlagBitsKHR" "VK_VIDEO_SESSION_CREATE_ALLOW_ENCODE_EMPHASIS_MAP_BIT_KHR"
pattern VIDEO_SESSION_CREATE_ALLOW_ENCODE_EMPHASIS_MAP_BIT_KHR = VideoSessionCreateFlagBitsKHR 0x00000010

-- No documentation found for Nested "VkVideoSessionCreateFlagBitsKHR" "VK_VIDEO_SESSION_CREATE_ALLOW_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR"
pattern VIDEO_SESSION_CREATE_ALLOW_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR = VideoSessionCreateFlagBitsKHR 0x00000008

-- No documentation found for Nested "VkVideoSessionCreateFlagBitsKHR" "VK_VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR"
pattern VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR = VideoSessionCreateFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoSessionCreateFlagBitsKHR" "VK_VIDEO_SESSION_CREATE_ALLOW_ENCODE_PARAMETER_OPTIMIZATIONS_BIT_KHR"
pattern VIDEO_SESSION_CREATE_ALLOW_ENCODE_PARAMETER_OPTIMIZATIONS_BIT_KHR = VideoSessionCreateFlagBitsKHR 0x00000002

conNameVideoSessionCreateFlagBitsKHR :: String
conNameVideoSessionCreateFlagBitsKHR = "VideoSessionCreateFlagBitsKHR"

enumPrefixVideoSessionCreateFlagBitsKHR :: String
enumPrefixVideoSessionCreateFlagBitsKHR = "VIDEO_SESSION_CREATE_"

showTableVideoSessionCreateFlagBitsKHR :: [(VideoSessionCreateFlagBitsKHR, String)]
showTableVideoSessionCreateFlagBitsKHR =
  [
    ( VIDEO_SESSION_CREATE_PROTECTED_CONTENT_BIT_KHR
    , "PROTECTED_CONTENT_BIT_KHR"
    )
  ,
    ( VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR
    , "INLINE_SESSION_PARAMETERS_BIT_KHR"
    )
  ,
    ( VIDEO_SESSION_CREATE_ALLOW_ENCODE_EMPHASIS_MAP_BIT_KHR
    , "ALLOW_ENCODE_EMPHASIS_MAP_BIT_KHR"
    )
  ,
    ( VIDEO_SESSION_CREATE_ALLOW_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR
    , "ALLOW_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR"
    )
  ,
    ( VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR
    , "INLINE_QUERIES_BIT_KHR"
    )
  ,
    ( VIDEO_SESSION_CREATE_ALLOW_ENCODE_PARAMETER_OPTIMIZATIONS_BIT_KHR
    , "ALLOW_ENCODE_PARAMETER_OPTIMIZATIONS_BIT_KHR"
    )
  ]

instance Show VideoSessionCreateFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoSessionCreateFlagBitsKHR
      showTableVideoSessionCreateFlagBitsKHR
      conNameVideoSessionCreateFlagBitsKHR
      (\(VideoSessionCreateFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoSessionCreateFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoSessionCreateFlagBitsKHR
      showTableVideoSessionCreateFlagBitsKHR
      conNameVideoSessionCreateFlagBitsKHR
      VideoSessionCreateFlagBitsKHR

type VideoSessionParametersCreateFlagsKHR = VideoSessionParametersCreateFlagBitsKHR

-- | VkVideoSessionParametersCreateFlagBitsKHR - Video session parameters
-- creation flags
--
-- = Description
--
-- -   'VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR'
--     specifies that the created video session parameters object /can/ be
--     used with
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quantization-map quantization maps>.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_quantization_map VK_KHR_video_encode_quantization_map>,
-- 'VideoSessionParametersCreateFlagsKHR'
newtype VideoSessionParametersCreateFlagBitsKHR = VideoSessionParametersCreateFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoSessionParametersCreateFlagBitsKHR" "VK_VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR"
pattern VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR = VideoSessionParametersCreateFlagBitsKHR 0x00000001

conNameVideoSessionParametersCreateFlagBitsKHR :: String
conNameVideoSessionParametersCreateFlagBitsKHR = "VideoSessionParametersCreateFlagBitsKHR"

enumPrefixVideoSessionParametersCreateFlagBitsKHR :: String
enumPrefixVideoSessionParametersCreateFlagBitsKHR = "VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR"

showTableVideoSessionParametersCreateFlagBitsKHR :: [(VideoSessionParametersCreateFlagBitsKHR, String)]
showTableVideoSessionParametersCreateFlagBitsKHR =
  [
    ( VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR
    , ""
    )
  ]

instance Show VideoSessionParametersCreateFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoSessionParametersCreateFlagBitsKHR
      showTableVideoSessionParametersCreateFlagBitsKHR
      conNameVideoSessionParametersCreateFlagBitsKHR
      (\(VideoSessionParametersCreateFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoSessionParametersCreateFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoSessionParametersCreateFlagBitsKHR
      showTableVideoSessionParametersCreateFlagBitsKHR
      conNameVideoSessionParametersCreateFlagBitsKHR
      VideoSessionParametersCreateFlagBitsKHR

type VideoCodingControlFlagsKHR = VideoCodingControlFlagBitsKHR

-- | VkVideoCodingControlFlagBitsKHR - Video coding control flags
--
-- = Description
--
-- -   'VIDEO_CODING_CONTROL_RESET_BIT_KHR' specifies a request for the
--     bound video session to be reset before other coding control
--     parameters are applied.
--
-- -   'VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_BIT_KHR' specifies that
--     the coding control parameters include video encode rate control
--     parameters (see
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlInfoKHR').
--
-- -   'VIDEO_CODING_CONTROL_ENCODE_QUALITY_LEVEL_BIT_KHR' specifies that
--     the coding control parameters include video encode quality level
--     parameters (see
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeQualityLevelInfoKHR').
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'VideoCodingControlFlagsKHR'
newtype VideoCodingControlFlagBitsKHR = VideoCodingControlFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoCodingControlFlagBitsKHR" "VK_VIDEO_CODING_CONTROL_RESET_BIT_KHR"
pattern VIDEO_CODING_CONTROL_RESET_BIT_KHR = VideoCodingControlFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoCodingControlFlagBitsKHR" "VK_VIDEO_CODING_CONTROL_ENCODE_QUALITY_LEVEL_BIT_KHR"
pattern VIDEO_CODING_CONTROL_ENCODE_QUALITY_LEVEL_BIT_KHR = VideoCodingControlFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoCodingControlFlagBitsKHR" "VK_VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_BIT_KHR"
pattern VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_BIT_KHR = VideoCodingControlFlagBitsKHR 0x00000002

conNameVideoCodingControlFlagBitsKHR :: String
conNameVideoCodingControlFlagBitsKHR = "VideoCodingControlFlagBitsKHR"

enumPrefixVideoCodingControlFlagBitsKHR :: String
enumPrefixVideoCodingControlFlagBitsKHR = "VIDEO_CODING_CONTROL_"

showTableVideoCodingControlFlagBitsKHR :: [(VideoCodingControlFlagBitsKHR, String)]
showTableVideoCodingControlFlagBitsKHR =
  [
    ( VIDEO_CODING_CONTROL_RESET_BIT_KHR
    , "RESET_BIT_KHR"
    )
  ,
    ( VIDEO_CODING_CONTROL_ENCODE_QUALITY_LEVEL_BIT_KHR
    , "ENCODE_QUALITY_LEVEL_BIT_KHR"
    )
  ,
    ( VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_BIT_KHR
    , "ENCODE_RATE_CONTROL_BIT_KHR"
    )
  ]

instance Show VideoCodingControlFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoCodingControlFlagBitsKHR
      showTableVideoCodingControlFlagBitsKHR
      conNameVideoCodingControlFlagBitsKHR
      (\(VideoCodingControlFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoCodingControlFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoCodingControlFlagBitsKHR
      showTableVideoCodingControlFlagBitsKHR
      conNameVideoCodingControlFlagBitsKHR
      VideoCodingControlFlagBitsKHR

-- | VkQueryResultStatusKHR - Specific status codes for operations
--
-- = Description
--
-- -   'QUERY_RESULT_STATUS_NOT_READY_KHR' specifies that the query result
--     is not yet available.
--
-- -   'QUERY_RESULT_STATUS_ERROR_KHR' specifies that operations did not
--     complete successfully.
--
-- -   'QUERY_RESULT_STATUS_COMPLETE_KHR' specifies that operations
--     completed successfully and the query result is available.
--
-- -   'QUERY_RESULT_STATUS_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_KHR'
--     specifies that a video encode operation did not complete
--     successfully due to the destination video bitstream buffer range not
--     being sufficiently large to fit the encoded bitstream data.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>
newtype QueryResultStatusKHR = QueryResultStatusKHR Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "VkQueryResultStatusKHR" "VK_QUERY_RESULT_STATUS_ERROR_KHR"
pattern QUERY_RESULT_STATUS_ERROR_KHR = QueryResultStatusKHR (-1)

-- No documentation found for Nested "VkQueryResultStatusKHR" "VK_QUERY_RESULT_STATUS_NOT_READY_KHR"
pattern QUERY_RESULT_STATUS_NOT_READY_KHR = QueryResultStatusKHR 0

-- No documentation found for Nested "VkQueryResultStatusKHR" "VK_QUERY_RESULT_STATUS_COMPLETE_KHR"
pattern QUERY_RESULT_STATUS_COMPLETE_KHR = QueryResultStatusKHR 1

-- No documentation found for Nested "VkQueryResultStatusKHR" "VK_QUERY_RESULT_STATUS_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_KHR"
pattern QUERY_RESULT_STATUS_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_KHR = QueryResultStatusKHR (-1000299000)

{-# COMPLETE
  QUERY_RESULT_STATUS_ERROR_KHR
  , QUERY_RESULT_STATUS_NOT_READY_KHR
  , QUERY_RESULT_STATUS_COMPLETE_KHR
  , QUERY_RESULT_STATUS_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_KHR ::
    QueryResultStatusKHR
  #-}

conNameQueryResultStatusKHR :: String
conNameQueryResultStatusKHR = "QueryResultStatusKHR"

enumPrefixQueryResultStatusKHR :: String
enumPrefixQueryResultStatusKHR = "QUERY_RESULT_STATUS_"

showTableQueryResultStatusKHR :: [(QueryResultStatusKHR, String)]
showTableQueryResultStatusKHR =
  [ (QUERY_RESULT_STATUS_ERROR_KHR, "ERROR_KHR")
  ,
    ( QUERY_RESULT_STATUS_NOT_READY_KHR
    , "NOT_READY_KHR"
    )
  ,
    ( QUERY_RESULT_STATUS_COMPLETE_KHR
    , "COMPLETE_KHR"
    )
  ,
    ( QUERY_RESULT_STATUS_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_KHR
    , "INSUFFICIENT_BITSTREAM_BUFFER_RANGE_KHR"
    )
  ]

instance Show QueryResultStatusKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixQueryResultStatusKHR
      showTableQueryResultStatusKHR
      conNameQueryResultStatusKHR
      (\(QueryResultStatusKHR x) -> x)
      (showsPrec 11)

instance Read QueryResultStatusKHR where
  readPrec =
    enumReadPrec
      enumPrefixQueryResultStatusKHR
      showTableQueryResultStatusKHR
      conNameQueryResultStatusKHR
      QueryResultStatusKHR

type KHR_VIDEO_QUEUE_SPEC_VERSION = 8

-- No documentation found for TopLevel "VK_KHR_VIDEO_QUEUE_SPEC_VERSION"
pattern KHR_VIDEO_QUEUE_SPEC_VERSION :: forall a . Integral a => a
pattern KHR_VIDEO_QUEUE_SPEC_VERSION = 8


type KHR_VIDEO_QUEUE_EXTENSION_NAME = "VK_KHR_video_queue"

-- No documentation found for TopLevel "VK_KHR_VIDEO_QUEUE_EXTENSION_NAME"
pattern KHR_VIDEO_QUEUE_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern KHR_VIDEO_QUEUE_EXTENSION_NAME = "VK_KHR_video_queue"

