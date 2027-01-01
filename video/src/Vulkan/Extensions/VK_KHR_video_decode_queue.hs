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
module Vulkan.Extensions.VK_KHR_video_decode_queue  ( cmdDecodeVideoKHR
                                                    , VideoDecodeCapabilitiesKHR(..)
                                                    , VideoDecodeUsageInfoKHR(..)
                                                    , VideoDecodeInfoKHR(..)
                                                    , VideoDecodeFlagsKHR(..)
                                                    , VideoDecodeUsageFlagsKHR
                                                    , VideoDecodeUsageFlagBitsKHR( VIDEO_DECODE_USAGE_DEFAULT_KHR
                                                                                 , VIDEO_DECODE_USAGE_TRANSCODING_BIT_KHR
                                                                                 , VIDEO_DECODE_USAGE_OFFLINE_BIT_KHR
                                                                                 , VIDEO_DECODE_USAGE_STREAMING_BIT_KHR
                                                                                 , ..
                                                                                 )
                                                    , VideoDecodeCapabilityFlagsKHR
                                                    , VideoDecodeCapabilityFlagBitsKHR( VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_COINCIDE_BIT_KHR
                                                                                      , VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_DISTINCT_BIT_KHR
                                                                                      , ..
                                                                                      )
                                                    , KHR_VIDEO_DECODE_QUEUE_SPEC_VERSION
                                                    , pattern KHR_VIDEO_DECODE_QUEUE_SPEC_VERSION
                                                    , KHR_VIDEO_DECODE_QUEUE_EXTENSION_NAME
                                                    , pattern KHR_VIDEO_DECODE_QUEUE_EXTENSION_NAME
                                                    , VideoPictureResourceInfoKHR(..)
                                                    , VideoReferenceSlotInfoKHR(..)
                                                    ) where

import Data.Bits (Bits)
import Data.Bits (FiniteBits)
import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import Vulkan.Internal.Utils (traceAroundEvent)
import Control.Monad (unless)
import Control.Monad.IO.Class (liftIO)
import Data.Typeable (eqT)
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Utils (maybePeek)
import GHC.IO (throwIO)
import GHC.Ptr (castPtr)
import GHC.Ptr (nullFunPtr)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import GHC.Show (showString)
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
import Foreign.Ptr (FunPtr)
import Foreign.Ptr (Ptr)
import GHC.Read (Read(readPrec))
import GHC.Show (Show(showsPrec))
import Data.Word (Word32)
import Data.Kind (Type)
import Control.Monad.Trans.Cont (ContT(..))
import Data.Vector (Vector)
import Vulkan.CStruct.Utils (advancePtrBytes)
import Vulkan.CStruct.Extends (forgetExtensions)
import Vulkan.Video.Dynamic (getVideoDeviceCmds)
import Vulkan.CStruct.Extends (peekSomeCStruct)
import Vulkan.CStruct.Extends (pokeSomeCStruct)
import Vulkan.CStruct.Extends (withSomeCStruct)
import Vulkan.Core10.Handles (Buffer)
import Vulkan.CStruct.Extends (Chain)
import Vulkan.Core10.Handles (CommandBuffer)
import Vulkan.Core10.Handles (CommandBuffer(..))
import Vulkan.Core10.Handles (CommandBuffer(CommandBuffer))
import Vulkan.Core10.Handles (CommandBuffer_T)
import Vulkan.Core10.FundamentalTypes (DeviceSize)
import Vulkan.CStruct.Extends (Extends)
import Vulkan.CStruct.Extends (Extendss)
import Vulkan.CStruct.Extends (Extensible(..))
import Vulkan.Core10.FundamentalTypes (Flags)
import Vulkan.CStruct.Extends (PeekChain)
import Vulkan.CStruct.Extends (PeekChain(..))
import Vulkan.CStruct.Extends (PokeChain)
import Vulkan.CStruct.Extends (PokeChain(..))
import Vulkan.Core10.Query (QueryPoolCreateInfo)
import Vulkan.CStruct.Extends (SomeExtension(..))
import Vulkan.CStruct.Extends (SomeStruct)
import Vulkan.Core10.Enums.StructureType (StructureType)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_maintenance2 (VideoDecodeAV1InlineSessionParametersInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_av1 (VideoDecodeAV1PictureInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_maintenance2 (VideoDecodeH264InlineSessionParametersInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_h264 (VideoDecodeH264PictureInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_maintenance2 (VideoDecodeH265InlineSessionParametersInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_h265 (VideoDecodeH265PictureInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_vp9 (VideoDecodeVP9PictureInfoKHR)
import Vulkan.Video.Dynamic (VideoDeviceCmds(pVkCmdDecodeVideoKHR))
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_maintenance1 (VideoInlineQueryInfoKHR)
import Vulkan.Extensions.VK_KHR_video_queue (VideoPictureResourceInfoKHR)
import Vulkan.Extensions.VK_KHR_video_queue (VideoReferenceSlotInfoKHR)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_AV1_INLINE_SESSION_PARAMETERS_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_AV1_PICTURE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H264_INLINE_SESSION_PARAMETERS_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H264_PICTURE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H265_INLINE_SESSION_PARAMETERS_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_H265_PICTURE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_USAGE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_VP9_PICTURE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_INLINE_QUERY_INFO_KHR))
import Vulkan.Extensions.VK_KHR_video_queue (VideoPictureResourceInfoKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoReferenceSlotInfoKHR(..))
foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkCmdDecodeVideoKHR
  :: FunPtr (Ptr CommandBuffer_T -> Ptr (SomeStruct VideoDecodeInfoKHR) -> IO ()) -> Ptr CommandBuffer_T -> Ptr (SomeStruct VideoDecodeInfoKHR) -> IO ()

-- | vkCmdDecodeVideoKHR - Launch a video decode operation
--
-- = Description
--
-- Each call issues one or more video decode operations. The implicit
-- parameter @opCount@ corresponds to the number of video decode operations
-- issued by the command. After calling this command, the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-operation-active-query-index active query index>
-- of each
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-operation-active active>
-- query is incremented by @opCount@.
--
-- Currently each call to this command results in the issue of a single
-- video decode operation.
--
-- If the bound video session was created with
-- 'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR'
-- and the @pNext@ chain of @pDecodeInfo@ includes a
-- 'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'
-- structure with its @queryPool@ member specifying a valid
-- 'Vulkan.Core10.Handles.QueryPool' handle, then this command will execute
-- a query for each video decode operation issued by it.
--
-- [Active Reference Picture Information]
--     The list of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#active-reference-pictures active reference pictures>
--     used by a video decode operation is a list of image subregions used
--     as the source of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reference-picture reference picture>
--     data and related parameters, and is derived from the
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
--     structures provided as the elements of the
--     @pDecodeInfo->pReferenceSlots@ array. For each element of
--     @pDecodeInfo->pReferenceSlots@, one or more elements are added to
--     the active reference picture list, as defined by the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-codec-specific-semantics codec-specific semantics>.
--     Each element of this list contains the following information:
--
--     -   The image subregion within the image subresource
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-image-subresource-reference referred>
--         to by the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resources video picture resource>
--         used as the reference picture.
--
--     -   The
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--         index the reference picture is associated with.
--
--     -   The codec-specific reference information related to the
--         reference picture.
--
-- [Reconstructed Picture Information]
--     Information related to the optional
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reconstructed-picture reconstructed picture>
--     used by a video decode operation is derived from the
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
--     structure pointed to by @pDecodeInfo->pSetupReferenceSlot@, if not
--     @NULL@, as defined by the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-codec-specific-semantics codec-specific semantics>,
--     and consists of the following:
--
--     -   The image subregion within the image subresource
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-image-subresource-reference referred>
--         to by the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resources video picture resource>
--         used as the reconstructed picture.
--
--     -   The
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--         index to use for picture reconstruction.
--
--     -   The codec-specific reference information related to the
--         reconstructed picture.
--
-- Specifying a valid
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
-- structure in @pDecodeInfo->pSetupReferenceSlot@ is always required,
-- unless the video session was created with
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@maxDpbSlots@
-- equal to zero. However, the DPB slot identified by
-- @pDecodeInfo->pSetupReferenceSlot->slotIndex@ is only
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states activated>
-- with the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reconstructed-picture reconstructed picture>
-- specified in @pDecodeInfo->pSetupReferenceSlot->pPictureResource@ if
-- reference picture setup is requested according to the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-codec-specific-semantics codec-specific semantics>.
--
-- If reconstructed picture information is specified, and
-- @pDecodeInfo->pSetupReferenceSlot->pPictureResource@ refers to a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resources video picture resource>
-- different than that of the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-output-picture decode output picture>,
-- but reference picture setup is not requested, the contents of the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resources video picture resource>
-- corresponding to the reconstructed picture will be undefined after the
-- video decode operation.
--
-- Some implementations may always output the reconstructed picture or use
-- it as temporary storage during the video decode operation even when the
-- reconstructed picture is not marked for future reference.
--
-- [Decode Output Picture Information]
--     Information related to the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-output-picture decode output picture>
--     used by a video decode operation is derived from
--     @pDecodeInfo->dstPictureResource@ and any codec-specific parameters
--     provided in the @pDecodeInfo->pNext@ chain, as defined by the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-codec-specific-semantics codec-specific semantics>,
--     and consists of the following:
--
--     -   The image subregion within the image subresource
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-image-subresource-reference referred>
--         to by the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resources video picture resource>
--         used as the decode output picture.
--
--     -   The codec-specific picture information related to the decode
--         output picture.
--
-- Several limiting values are defined below that are referenced by the
-- relevant valid usage statements of this command.
--
-- -   Let @uint32_t activeReferencePictureCount@ be the size of the list
--     of active reference pictures used by the video decode operation.
--     Unless otherwise defined, @activeReferencePictureCount@ is set to
--     the value of @pDecodeInfo->referenceSlotCount@.
--
--     -   If the bound video session was created with an
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-profile H.264 decode profile>,
--         then let @activeReferencePictureCount@ be the value of
--         @pDecodeInfo->referenceSlotCount@ plus the number of elements of
--         the @pDecodeInfo->pReferenceSlots@ array that have a
--         'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264DpbSlotInfoKHR'
--         structure included in their @pNext@ chain with both
--         @pStdReferenceInfo->flags.top_field_flag@ and
--         @pStdReferenceInfo->flags.bottom_field_flag@ set.
--
--         This means that the elements of @pDecodeInfo->pReferenceSlots@
--         that include both a top and bottom field reference are counted
--         as two separate active reference pictures, as described in the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-active-reference-picture-info active reference picture list construction rules for H.264 decode operations>.
--
-- -   Let @VkOffset2D codedOffsetGranularity@ be the minimum alignment
--     requirement for the coded offset of video picture resources. Unless
--     otherwise defined, the value of the @x@ and @y@ members of
--     @codedOffsetGranularity@ are @0@.
--
--     -   If the bound video session was created with an
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-profile H.264 decode profile>
--         with a
--         'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264ProfileInfoKHR'::@pictureLayout@
--         of
--         'Vulkan.Extensions.VK_KHR_video_decode_h264.VIDEO_DECODE_H264_PICTURE_LAYOUT_INTERLACED_SEPARATE_PLANES_BIT_KHR',
--         then @codedOffsetGranularity@ is equal to
--         'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264CapabilitiesKHR'::@fieldOffsetGranularity@,
--         as returned by
--         'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--         for that video profile.
--
-- -   Let @uint32_t dpbFrameUseCount[]@ be an array of size @maxDpbSlots@,
--     where @maxDpbSlots@ is the
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@maxDpbSlots@
--     the bound video session was created with, with each element
--     indicating the number of times a frame associated with the
--     corresponding DPB slot index is referred to by the video coding
--     operation. Let the initial value of each element of the array be
--     @0@.
--
--     -   If @pDecodeInfo->pSetupReferenceSlot@ is not @NULL@, then
--         @dpbFrameUseCount[i]@ is incremented by one, where @i@ equals
--         @pDecodeInfo->pSetupReferenceSlot->slotIndex@. If the bound
--         video session object was created with an
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-profile H.264 decode profile>,
--         then @dpbFrameUseCount[i]@ is decremented by one if either
--         @pStdReferenceInfo->flags.top_field_flag@ or
--         @pStdReferenceInfo->flags.bottom_field_flag@ is set in the
--         'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264DpbSlotInfoKHR'
--         structure in the @pDecodeInfo->pSetupReferenceSlot->pNext@
--         chain.
--
--     -   For each element of @pDecodeInfo->pReferenceSlots@,
--         @dpbFrameUseCount[i]@ is incremented by one, where @i@ equals
--         the @slotIndex@ member of the corresponding element. If the
--         bound video session object was created with an
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-profile H.264 decode profile>,
--         then @dpbFrameUseCount[i]@ is decremented by one if either
--         @pStdReferenceInfo->flags.top_field_flag@ or
--         @pStdReferenceInfo->flags.bottom_field_flag@ is set in the
--         'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264DpbSlotInfoKHR'
--         structure in the @pNext@ chain of the corresponding element of
--         @pDecodeInfo->pReferenceSlots@.
--
-- -   Let @uint32_t dpbTopFieldUseCount[]@ and
--     @uint32_t dpbBottomFieldUseCount[]@ be arrays of size @maxDpbSlots@,
--     where @maxDpbSlots@ is the
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@maxDpbSlots@
--     the bound video session was created with, with each element
--     indicating the number of times the top field or the bottom field,
--     respectively, associated with the corresponding DPB slot index is
--     referred to by the video coding operation. Let the initial value of
--     each element of the arrays be @0@.
--
--     -   If the bound video session object was created with an
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-profile H.264 decode profile>
--         and @pDecodeInfo->pSetupReferenceSlot@ is not @NULL@, then
--         perform the following:
--
--         -   If @pStdReferenceInfo->flags.top_field_flag@ is set in the
--             'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264DpbSlotInfoKHR'
--             structure in the @pDecodeInfo->pSetupReferenceSlot->pNext@
--             chain, then @dpbTopFieldUseCount[i]@ is incremented by one,
--             where @i@ equals
--             @pDecodeInfo->pSetupReferenceSlot->slotIndex@.
--
--         -   If @pStdReferenceInfo->flags.bottom_field_flag@ is set in
--             the
--             'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264DpbSlotInfoKHR'
--             structure in the @pDecodeInfo->pSetupReferenceSlot->pNext@
--             chain, then @dpbBottomFieldUseCount[i]@ is incremented by
--             one, where @i@ equals
--             @pDecodeInfo->pSetupReferenceSlot->slotIndex@.
--
--     -   If the bound video session object was created with an
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-profile H.264 decode profile>,
--         then perform the following for each element of
--         @pDecodeInfo->pReferenceSlots@:
--
--         -   If @pStdReferenceInfo->flags.top_field_flag@ is set in the
--             'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264DpbSlotInfoKHR'
--             structure in the @pNext@ chain of the element, then
--             @dpbTopFieldUseCount[i]@ is incremented by one, where @i@
--             equals the @slotIndex@ member of the element.
--
--         -   If @pStdReferenceInfo->flags.bottom_field_flag@ is set in
--             the
--             'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264DpbSlotInfoKHR'
--             structure in the @pNext@ chain of the element, then
--             @dpbBottomFieldUseCount[i]@ is incremented by one, where @i@
--             equals the @slotIndex@ member of the element.
--
-- == Valid Usage
--
-- -   #VUID-vkCmdDecodeVideoKHR-None-08249# The bound video session /must/
--     have been created with a decode operation
--
-- -   #VUID-vkCmdDecodeVideoKHR-None-07011# The bound video session /must/
--     not be in
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-session-uninitialized uninitialized>
--     state at the time the command is executed on the device
--
-- -   #VUID-vkCmdDecodeVideoKHR-opCount-07134# For each
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-operation-active active>
--     query, the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-operation-active-query-index active query index>
--     corresponding to the query type of that query plus @opCount@ /must/
--     be less than or equal to the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-operation-last-activatable-query-index last activatable query index>
--     corresponding to the query type of that query plus one
--
-- -   #VUID-vkCmdDecodeVideoKHR-pNext-08365# If the bound video session
--     was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR',
--     and the @pNext@ chain of @pDecodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'
--     structure with its @queryPool@ member specifying a valid
--     'Vulkan.Core10.Handles.QueryPool' handle, then
--     'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'::@queryCount@
--     /must/ equal @opCount@
--
-- -   #VUID-vkCmdDecodeVideoKHR-pNext-08366# If the bound video session
--     was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR',
--     and the @pNext@ chain of @pDecodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'
--     structure with its @queryPool@ member specifying a valid
--     'Vulkan.Core10.Handles.QueryPool' handle, then all the queries used
--     by the command, as specified by the
--     'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'
--     structure, /must/ be /unavailable/
--
-- -   #VUID-vkCmdDecodeVideoKHR-queryType-08367# If the bound video
--     session was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR',
--     then the @queryType@ used to create the @queryPool@ specified in the
--     'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ /must/ be
--     'Vulkan.Core10.Enums.QueryType.QUERY_TYPE_RESULT_STATUS_ONLY_KHR'
--
-- -   #VUID-vkCmdDecodeVideoKHR-queryPool-08368# If the bound video
--     session was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR',
--     then the @queryPool@ specified in the
--     'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ /must/ have
--     been created with a
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR' structure
--     included in the @pNext@ chain of
--     'Vulkan.Core10.Query.QueryPoolCreateInfo' identical to the one
--     specified in
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@pVideoProfile@
--     the bound video session was created with
--
-- -   #VUID-vkCmdDecodeVideoKHR-queryType-08369# If the bound video
--     session was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR',
--     and the @queryType@ used to create the @queryPool@ specified in the
--     'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ is
--     'Vulkan.Core10.Enums.QueryType.QUERY_TYPE_RESULT_STATUS_ONLY_KHR',
--     then the 'Vulkan.Core10.Handles.CommandPool' that @commandBuffer@
--     was allocated from /must/ have been created with a queue family
--     index that supports
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-result-status-only result status queries>,
--     as indicated by
--     'Vulkan.Extensions.VK_KHR_video_queue.QueueFamilyQueryResultStatusPropertiesKHR'::@queryResultStatusSupport@
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07135#
--     @pDecodeInfo->srcBuffer@ /must/ be
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profile-compatibility compatible>
--     with the video profile the bound video session was created with
--
-- -   #VUID-vkCmdDecodeVideoKHR-commandBuffer-07136# If @commandBuffer@ is
--     an unprotected command buffer and
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-protectedNoFault protectedNoFault>
--     is not supported, then @pDecodeInfo->srcBuffer@ /must/ not be a
--     protected buffer
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07138#
--     @pDecodeInfo->srcBufferOffset@ /must/ be an integer multiple of
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR'::@minBitstreamBufferOffsetAlignment@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07139#
--     @pDecodeInfo->srcBufferRange@ /must/ be an integer multiple of
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR'::@minBitstreamBufferSizeAlignment@,
--     as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07140# If
--     @pDecodeInfo->pSetupReferenceSlot@ is not @NULL@ and
--     'VideoDecodeCapabilitiesKHR'::@flags@ does not include
--     'VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_COINCIDE_BIT_KHR', as
--     returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the video profile the bound video session was created with, then
--     the video picture resources specified by
--     @pDecodeInfo->dstPictureResource@ and
--     @pDecodeInfo->pSetupReferenceSlot->pPictureResource@ /must/ not
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resource-matching match>
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07141# If
--     @pDecodeInfo->pSetupReferenceSlot@ is not @NULL@ and none of the
--     following is true:
--
--     -   'VideoDecodeCapabilitiesKHR'::@flags@ includes
--         'VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_DISTINCT_BIT_KHR', as
--         returned by
--         'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--         for the video profile the bound video session was created with
--
--     -   the bound video session was created with the video codec
--         operation
--         'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR'
--         and
--         'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1ProfileInfoKHR'::@filmGrainSupport@
--         set to 'Vulkan.Core10.FundamentalTypes.TRUE', and
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-film-grain film grain>
--         is enabled for the decoded picture
--
--     then the video picture resources specified by
--     @pDecodeInfo->dstPictureResource@ and
--     @pDecodeInfo->pSetupReferenceSlot->pPictureResource@ /must/
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resource-matching match>
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07142#
--     @pDecodeInfo->dstPictureResource.imageViewBinding@ /must/ be
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profile-compatibility compatible>
--     with the video profile the bound video session was created with
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07143# The format of
--     @pDecodeInfo->dstPictureResource.imageViewBinding@ /must/ match the
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@pictureFormat@
--     the bound video session was created with
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07144#
--     @pDecodeInfo->dstPictureResource.codedOffset@ /must/ be an integer
--     multiple of @codedOffsetGranularity@
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07145#
--     @pDecodeInfo->dstPictureResource.codedExtent@ /must/ be between
--     @minCodedExtent@ and @maxCodedExtent@, inclusive, the bound video
--     session was created with
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07146#
--     @pDecodeInfo->dstPictureResource.imageViewBinding@ /must/ have been
--     created with the
--     'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_DECODE_DST_BIT_KHR'
--     usage flag set
--
-- -   #VUID-vkCmdDecodeVideoKHR-commandBuffer-07147# If @commandBuffer@ is
--     an unprotected command buffer and
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-protectedNoFault protectedNoFault>
--     is not supported, then
--     @pDecodeInfo->dstPictureResource.imageViewBinding@ /must/ not have
--     been created from a protected image
--
-- -   #VUID-vkCmdDecodeVideoKHR-commandBuffer-07148# If @commandBuffer@ is
--     a protected command buffer and
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-protectedNoFault protectedNoFault>
--     is not supported, then
--     @pDecodeInfo->dstPictureResource.imageViewBinding@ /must/ have been
--     created from a protected image
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-08376#
--     @pDecodeInfo->pSetupReferenceSlot@ /must/ not be @NULL@ unless the
--     bound video session was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@maxDpbSlots@
--     equal to zero
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07170# If
--     @pDecodeInfo->pSetupReferenceSlot@ is not @NULL@, then
--     @pDecodeInfo->pSetupReferenceSlot->slotIndex@ /must/ be less than
--     the
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@maxDpbSlots@
--     specified when the bound video session was created
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07173# If
--     @pDecodeInfo->pSetupReferenceSlot@ is not @NULL@, then
--     @pDecodeInfo->pSetupReferenceSlot->pPictureResource->codedOffset@
--     /must/ be an integer multiple of @codedOffsetGranularity@
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07149# If
--     @pDecodeInfo->pSetupReferenceSlot@ is not @NULL@, then
--     @pDecodeInfo->pSetupReferenceSlot->pPictureResource@ /must/
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resource-matching match>
--     one of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#bound-reference-picture-resources bound reference picture resource>
--
-- -   #VUID-vkCmdDecodeVideoKHR-activeReferencePictureCount-07150#
--     @activeReferencePictureCount@ /must/ be less than or equal to the
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@maxActiveReferencePictures@
--     specified when the bound video session was created
--
-- -   #VUID-vkCmdDecodeVideoKHR-slotIndex-07256# The @slotIndex@ member of
--     each element of @pDecodeInfo->pReferenceSlots@ /must/ be less than
--     the
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@maxDpbSlots@
--     specified when the bound video session was created
--
-- -   #VUID-vkCmdDecodeVideoKHR-codedOffset-07257# The @codedOffset@
--     member of the
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoPictureResourceInfoKHR'
--     structure pointed to by the @pPictureResource@ member of each
--     element of @pDecodeInfo->pReferenceSlots@ /must/ be an integer
--     multiple of @codedOffsetGranularity@
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07151# The @pPictureResource@
--     member of each element of @pDecodeInfo->pReferenceSlots@ /must/
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resource-matching match>
--     one of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#bound-reference-picture-resources bound reference picture resource>
--     associated with the DPB slot index specified in the @slotIndex@
--     member of that element
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07264# Each video picture
--     resource corresponding to the @pPictureResource@ member specified in
--     the elements of @pDecodeInfo->pReferenceSlots@ /must/ be
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resource-uniqueness unique>
--     within @pDecodeInfo->pReferenceSlots@
--
-- -   #VUID-vkCmdDecodeVideoKHR-dpbFrameUseCount-07176# All elements of
--     @dpbFrameUseCount@ /must/ be less than or equal to @1@
--
-- -   #VUID-vkCmdDecodeVideoKHR-dpbTopFieldUseCount-07177# All elements of
--     @dpbTopFieldUseCount@ /must/ be less than or equal to @1@
--
-- -   #VUID-vkCmdDecodeVideoKHR-dpbBottomFieldUseCount-07178# All elements
--     of @dpbBottomFieldUseCount@ /must/ be less than or equal to @1@
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-10801# If
--     @pDecodeInfo->pSetupReferenceSlot@ is @NULL@ or
--     @pDecodeInfo->pSetupReferenceSlot->pPictureResource@ does not
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-image-subresource-reference refer>
--     to the same image subresource as @pDecodeInfo->dstPictureResource@,
--     then the image subresource
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-image-subresource-reference referred>
--     to by @pDecodeInfo->dstPictureResource@ /must/ be in the
--     'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_VIDEO_DECODE_DST_KHR'
--     layout at the time the video decode operation is executed on the
--     device , unless the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-unifiedImageLayoutsVideo unifiedImageLayoutsVideo>
--     feature is enabled, in which case it /may/ be in the
--     'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_GENERAL' layout
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-10802# If
--     @pDecodeInfo->pSetupReferenceSlot@ is not @NULL@ and
--     @pDecodeInfo->pSetupReferenceSlot->pPictureResource@
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-image-subresource-reference refers>
--     to the same image subresource as @pDecodeInfo->dstPictureResource@,
--     then the image subresource
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-image-subresource-reference referred>
--     to by @pDecodeInfo->dstPictureResource@ /must/ be in the
--     'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_VIDEO_DECODE_DPB_KHR'
--     layout at the time the video decode operation is executed on the
--     device , unless the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-unifiedImageLayoutsVideo unifiedImageLayoutsVideo>
--     feature is enabled, in which case it /may/ be in the
--     'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_GENERAL' layout
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-10803# If
--     @pDecodeInfo->pSetupReferenceSlot@ is not @NULL@, then the image
--     subresource
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-image-subresource-reference referred>
--     to by @pDecodeInfo->pSetupReferenceSlot->pPictureResource@ /must/ be
--     in the
--     'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_VIDEO_DECODE_DPB_KHR'
--     layout at the time the video decode operation is executed on the
--     device , unless the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-unifiedImageLayoutsVideo unifiedImageLayoutsVideo>
--     feature is enabled, in which case it /may/ be in the
--     'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_GENERAL' layout
--
-- -   #VUID-vkCmdDecodeVideoKHR-pPictureResource-10804# The image
--     subresource
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-image-subresource-reference referred>
--     to by the @pPictureResource@ member of each element of
--     @pDecodeInfo->pReferenceSlots@ /must/ be in the
--     'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_VIDEO_DECODE_DPB_KHR'
--     layout at the time the video decode operation is executed on the
--     device , unless the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-unifiedImageLayoutsVideo unifiedImageLayoutsVideo>
--     feature is enabled, in which case it /may/ be in the
--     'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_GENERAL' layout
--
-- -   #VUID-vkCmdDecodeVideoKHR-pNext-07152# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR',
--     then the @pNext@ chain of @pDecodeInfo@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264PictureInfoKHR'
--     structure
--
-- -   #VUID-vkCmdDecodeVideoKHR-None-07258# If the bound video session was
--     created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR'
--     but was not created with
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-interlaced-support interlaced frame support>,
--     then the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-output-picture-info decode output picture>
--     /must/ represent a frame
--
-- -   #VUID-vkCmdDecodeVideoKHR-pSliceOffsets-07153# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR',
--     then all elements of the @pSliceOffsets@ member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ /must/ be
--     less than @pDecodeInfo->srcBufferRange@
--
-- -   #VUID-vkCmdDecodeVideoKHR-None-10400# If the bound video session was
--     created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR',
--     then there /must/ be a bound video session parameters object if any
--     of the following conditions are not met:
--
--     -   the bound video session was created with
--         'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR'
--
--     -   the @pNext@ chain of @pDecodeInfo@ includes a
--         'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH264InlineSessionParametersInfoKHR'
--         structure
--
--     -   the @pStdSPS@ member of the
--         'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH264InlineSessionParametersInfoKHR'
--         structure included in the @pNext@ chain of @pDecodeInfo@ is not
--         @NULL@
--
--     -   the @pStdPPS@ member of the
--         'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH264InlineSessionParametersInfoKHR'
--         structure included in the @pNext@ chain of @pDecodeInfo@ is not
--         @NULL@
--
-- -   #VUID-vkCmdDecodeVideoKHR-StdVideoH264SequenceParameterSet-07154# If
--     the bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR',
--     then the bound video session parameters object /must/ contain a
--     'Vulkan.Video.H264.StdVideoH264SequenceParameterSet' entry with
--     @seq_parameter_set_id@ matching
--     'Vulkan.Video.H264Decode.StdVideoDecodeH264PictureInfo'::@seq_parameter_set_id@
--     that is provided in the @pStdPictureInfo@ member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ , unless
--     the bound video session was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR'
--     and the @pNext@ chain of @pDecodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH264InlineSessionParametersInfoKHR'
--     structure, and its @pStdSPS@ member is not equal to @NULL@
--
-- -   #VUID-vkCmdDecodeVideoKHR-pNext-10401# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR'
--     and with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR',
--     and the @pNext@ chain of @pDecodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH264InlineSessionParametersInfoKHR'
--     structure with a non-@NULL@ @pStdSPS@ member, then
--     @pStdSPS->seq_parameter_set_id@ /must/ equal
--     'Vulkan.Video.H264Decode.StdVideoDecodeH264PictureInfo'::@seq_parameter_set_id@
--     provided in the @pStdPictureInfo@ member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@
--
-- -   #VUID-vkCmdDecodeVideoKHR-StdVideoH264PictureParameterSet-07155# If
--     the bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR',
--     then the bound video session parameters object /must/ contain a
--     'Vulkan.Video.H264.StdVideoH264PictureParameterSet' entry with
--     @seq_parameter_set_id@ and @pic_parameter_set_id@ matching
--     'Vulkan.Video.H264Decode.StdVideoDecodeH264PictureInfo'::@seq_parameter_set_id@
--     and
--     'Vulkan.Video.H264Decode.StdVideoDecodeH264PictureInfo'::@pic_parameter_set_id@,
--     respectively, that are provided in the @pStdPictureInfo@ member of
--     the
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ , unless
--     the bound video session was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR'
--     and the @pNext@ chain of @pDecodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH264InlineSessionParametersInfoKHR'
--     structure, and its @pStdPPS@ member is not equal to @NULL@
--
-- -   #VUID-vkCmdDecodeVideoKHR-pNext-10402# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR'
--     and with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR',
--     and the @pNext@ chain of @pDecodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH264InlineSessionParametersInfoKHR'
--     structure with a non-@NULL@ @pStdPPS@ member, then
--     @pStdPPS->seq_parameter_set_id@ and @pStdPPS->pic_parameter_set_id@
--     /must/ equal
--     'Vulkan.Video.H264Decode.StdVideoDecodeH264PictureInfo'::@seq_parameter_set_id@
--     and
--     'Vulkan.Video.H264Decode.StdVideoDecodeH264PictureInfo'::@pic_parameter_set_id@,
--     respectively, provided in the @pStdPictureInfo@ member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07156# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR'
--     and @pDecodeInfo->pSetupReferenceSlot@ is not @NULL@, then the
--     @pNext@ chain of @pDecodeInfo->pSetupReferenceSlot@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264DpbSlotInfoKHR'
--     structure
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07259# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR'
--     but was not created with
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-interlaced-support interlaced frame support>,
--     and @pDecodeInfo->pSetupReferenceSlot@ is not @NULL@, then the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-reconstructed-picture-info reconstructed picture>
--     /must/ represent a frame
--
-- -   #VUID-vkCmdDecodeVideoKHR-pNext-07157# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR',
--     then the @pNext@ chain of each element of
--     @pDecodeInfo->pReferenceSlots@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264DpbSlotInfoKHR'
--     structure
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07260# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR'
--     but was not created with
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-interlaced-support interlaced frame support>,
--     then each
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-active-reference-picture-info active reference picture>
--     corresponding to the elements of @pDecodeInfo->pReferenceSlots@
--     /must/ represent a frame
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07261# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR',
--     @pDecodeInfo->pSetupReferenceSlot@ is not @NULL@, and the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-output-picture-info decode output picture>
--     represents a frame, then the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-reconstructed-picture-info reconstructed picture>
--     /must/ also represent a frame
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07262# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR',
--     @pDecodeInfo->pSetupReferenceSlot@ is not @NULL@, and the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-output-picture-info decode output picture>
--     represents a top field, then the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-reconstructed-picture-info reconstructed picture>
--     /must/ also represent a top field
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07263# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR',
--     @pDecodeInfo->pSetupReferenceSlot@ is not @NULL@, and the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-output-picture-info decode output picture>
--     represents a bottom field, then the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-reconstructed-picture-info reconstructed picture>
--     /must/ also represent a bottom field
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07266# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR'
--     and an
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-active-reference-picture-info active reference picture>
--     corresponding to any element of @pDecodeInfo->pReferenceSlots@
--     represents a frame, then the DPB slot index of the bound video
--     session specified by the @slotIndex@ member of that element /must/
--     be currently associated with a frame picture
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resource-matching matching>
--     the video picture resource specified by the @pPictureResource@
--     member of the same element at the time the command is executed on
--     the device
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07267# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR'
--     and an
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-active-reference-picture-info active reference picture>
--     corresponding to any element of @pDecodeInfo->pReferenceSlots@
--     represents a top field, then the DPB slot index of the bound video
--     session specified by the @slotIndex@ member of that element /must/
--     be currently associated with a top field picture
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resource-matching matching>
--     the video picture resource specified by the @pPictureResource@
--     member of the same element at the time the command is executed on
--     the device
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07268# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR'
--     and an
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-h264-active-reference-picture-info active reference picture>
--     corresponding to any element of @pDecodeInfo->pReferenceSlots@
--     represents a bottom field, then the DPB slot index of the bound
--     video session specified by the @slotIndex@ member of that element
--     /must/ be currently associated with a bottom field picture
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resource-matching matching>
--     the video picture resource specified by the @pPictureResource@
--     member of the same element at the time the command is executed on
--     the device
--
-- -   #VUID-vkCmdDecodeVideoKHR-pNext-07158# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR',
--     then the @pNext@ chain of @pDecodeInfo@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265PictureInfoKHR'
--     structure
--
-- -   #VUID-vkCmdDecodeVideoKHR-pSliceSegmentOffsets-07159# If the bound
--     video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR',
--     then all elements of the @pSliceSegmentOffsets@ member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ /must/ be
--     less than @pDecodeInfo->srcBufferRange@
--
-- -   #VUID-vkCmdDecodeVideoKHR-None-10403# If the bound video session was
--     created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR',
--     then there /must/ be a bound video session parameters object if any
--     of the following conditions are not met:
--
--     -   the bound video session was created with
--         'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR'
--
--     -   the @pNext@ chain of @pDecodeInfo@ includes a
--         'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH265InlineSessionParametersInfoKHR'
--         structure
--
--     -   the @pStdVPS@ member of the
--         'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH265InlineSessionParametersInfoKHR'
--         structure included in the @pNext@ chain of @pDecodeInfo@ is not
--         @NULL@
--
--     -   the @pStdSPS@ member of the
--         'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH265InlineSessionParametersInfoKHR'
--         structure included in the @pNext@ chain of @pDecodeInfo@ is not
--         @NULL@
--
--     -   the @pStdPPS@ member of the
--         'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH265InlineSessionParametersInfoKHR'
--         structure included in the @pNext@ chain of @pDecodeInfo@ is not
--         @NULL@
--
-- -   #VUID-vkCmdDecodeVideoKHR-StdVideoH265VideoParameterSet-07160# If
--     the bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR',
--     then the bound video session parameters object /must/ contain a
--     'Vulkan.Video.H265.StdVideoH265VideoParameterSet' entry with
--     @vps_video_parameter_set_id@ matching
--     'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@sps_video_parameter_set_id@
--     that is provided in the @pStdPictureInfo@ member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ , unless
--     the bound video session was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR'
--     and the @pNext@ chain of @pDecodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH265InlineSessionParametersInfoKHR'
--     structure, and its @pStdVPS@ member is not equal to @NULL@
--
-- -   #VUID-vkCmdDecodeVideoKHR-pNext-10404# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR'
--     and with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR',
--     and the @pNext@ chain of @pDecodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH265InlineSessionParametersInfoKHR'
--     structure with a non-@NULL@ @pStdVPS@ member, then
--     @pStdVPS->vps_video_parameter_set_id@ /must/ equal
--     'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@sps_video_parameter_set_id@
--     provided in the @pStdPictureInfo@ member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@
--
-- -   #VUID-vkCmdDecodeVideoKHR-StdVideoH265SequenceParameterSet-07161# If
--     the bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR',
--     then the bound video session parameters object /must/ contain a
--     'Vulkan.Video.H265.StdVideoH265SequenceParameterSet' entry with
--     @sps_video_parameter_set_id@ and @sps_seq_parameter_set_id@ matching
--     'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@sps_video_parameter_set_id@
--     and
--     'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@pps_seq_parameter_set_id@,
--     respectively, that are provided in the @pStdPictureInfo@ member of
--     the
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ , unless
--     the bound video session was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR'
--     and the @pNext@ chain of @pDecodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH265InlineSessionParametersInfoKHR'
--     structure, and its @pStdSPS@ member is not equal to @NULL@
--
-- -   #VUID-vkCmdDecodeVideoKHR-pNext-10405# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR'
--     and with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR',
--     and the @pNext@ chain of @pDecodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH265InlineSessionParametersInfoKHR'
--     structure with a non-@NULL@ @pStdSPS@ member, then
--     @pStdSPS->sps_video_parameter_set_id@ and
--     @pStdSPS->sps_seq_parameter_set_id@ /must/ equal
--     'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@sps_video_parameter_set_id@
--     and
--     'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@pps_seq_parameter_set_id@,
--     respectively, provided in the @pStdPictureInfo@ member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@
--
-- -   #VUID-vkCmdDecodeVideoKHR-StdVideoH265PictureParameterSet-07162# If
--     the bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR',
--     then the bound video session parameters object /must/ contain a
--     'Vulkan.Video.H265.StdVideoH265PictureParameterSet' entry with
--     @sps_video_parameter_set_id@, @pps_seq_parameter_set_id@, and
--     @pps_pic_parameter_set_id@ matching
--     'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@sps_video_parameter_set_id@,
--     'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@pps_seq_parameter_set_id@,
--     and
--     'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@pps_pic_parameter_set_id@,
--     respectively, that are provided in the @pStdPictureInfo@ member of
--     the
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ , unless
--     the bound video session was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR'
--     and the @pNext@ chain of @pDecodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH265InlineSessionParametersInfoKHR'
--     structure, and its @pStdPPS@ member is not equal to @NULL@
--
-- -   #VUID-vkCmdDecodeVideoKHR-pNext-10406# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR'
--     and with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR',
--     and the @pNext@ chain of @pDecodeInfo@ includes a
--     'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH265InlineSessionParametersInfoKHR'
--     structure with a non-@NULL@ @pStdPPS@ member, then
--     @pStdPPS->sps_video_parameter_set_id@,
--     @pStdPPS->pps_seq_parameter_set_id@, and
--     @pStdPPS->pps_pic_parameter_set_id@ /must/ equal
--     'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@sps_video_parameter_set_id@,
--     'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@pps_seq_parameter_set_id@,
--     and
--     'Vulkan.Video.H265Decode.StdVideoDecodeH265PictureInfo'::@pps_pic_parameter_set_id@,
--     respectively, provided in the @pStdPictureInfo@ member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-07163# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR'
--     and @pDecodeInfo->pSetupReferenceSlot@ is not @NULL@, then the
--     @pNext@ chain of @pDecodeInfo->pSetupReferenceSlot@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265DpbSlotInfoKHR'
--     structure
--
-- -   #VUID-vkCmdDecodeVideoKHR-pNext-07164# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_H265_BIT_KHR',
--     then the @pNext@ chain of each element of
--     @pDecodeInfo->pReferenceSlots@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265DpbSlotInfoKHR'
--     structure
--
-- -   #VUID-vkCmdDecodeVideoKHR-pNext-10805# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_VP9_BIT_KHR',
--     then the @pNext@ chain of @pDecodeInfo@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_vp9.VideoDecodeVP9PictureInfoKHR'
--     structure
--
-- -   #VUID-vkCmdDecodeVideoKHR-uncompressedHeaderOffset-10806# If the
--     bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_VP9_BIT_KHR',
--     then the @uncompressedHeaderOffset@ member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_vp9.VideoDecodeVP9PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ /must/ be
--     less than @pDecodeInfo->srcBufferRange@
--
-- -   #VUID-vkCmdDecodeVideoKHR-compressedHeaderOffset-10807# If the bound
--     video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_VP9_BIT_KHR',
--     then the @compressedHeaderOffset@ member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_vp9.VideoDecodeVP9PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ /must/ be
--     less than @pDecodeInfo->srcBufferRange@
--
-- -   #VUID-vkCmdDecodeVideoKHR-tilesOffset-10808# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_VP9_BIT_KHR',
--     then the @tilesOffset@ member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_vp9.VideoDecodeVP9PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ /must/ be
--     less than @pDecodeInfo->srcBufferRange@
--
-- -   #VUID-vkCmdDecodeVideoKHR-referenceNameSlotIndices-10809# If the
--     bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_VP9_BIT_KHR',
--     then each element of the @referenceNameSlotIndices@ array member of
--     the
--     'Vulkan.Extensions.VK_KHR_video_decode_vp9.VideoDecodeVP9PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ /must/
--     either be negative or /must/ equal the @slotIndex@ member of one of
--     the elements of @pDecodeInfo->pReferenceSlots@
--
-- -   #VUID-vkCmdDecodeVideoKHR-slotIndex-10810# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_VP9_BIT_KHR',
--     then the @slotIndex@ member of each element of
--     @pDecodeInfo->pReferenceSlots@ /must/ equal one of the elements of
--     the @referenceNameSlotIndices@ array member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_vp9.VideoDecodeVP9PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@
--
-- -   #VUID-vkCmdDecodeVideoKHR-filmGrainSupport-09248# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR'
--     and
--     'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1ProfileInfoKHR'::@filmGrainSupport@
--     set to 'Vulkan.Core10.FundamentalTypes.FALSE', then
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-film-grain film grain>
--     /must/ not be enabled for the decoded picture
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-09249# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR',
--     @pDecodeInfo->pSetupReferenceSlot@ is not @NULL@, and
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-film-grain film grain>
--     is enabled for the decoded picture, then the video picture resources
--     specified by @pDecodeInfo->dstPictureResource@ and
--     @pDecodeInfo->pSetupReferenceSlot->pPictureResource@ /must/ not
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-picture-resource-matching match>
--
-- -   #VUID-vkCmdDecodeVideoKHR-pNext-09250# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR',
--     then the @pNext@ chain of @pDecodeInfo@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1PictureInfoKHR'
--     structure
--
-- -   #VUID-vkCmdDecodeVideoKHR-frameHeaderOffset-09251# If the bound
--     video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR',
--     then the @frameHeaderOffset@ member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ /must/ be
--     less than @pDecodeInfo->srcBufferRange@
--
-- -   #VUID-vkCmdDecodeVideoKHR-pTileOffsets-09253# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR',
--     then all elements of the @pTileOffsets@ member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ /must/ be
--     less than @pDecodeInfo->srcBufferRange@
--
-- -   #VUID-vkCmdDecodeVideoKHR-pTileOffsets-09252# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR',
--     then for each element i of the @pTileOffsets@ and @pTileSizes@
--     members of the
--     'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ the sum of
--     @pTileOffsets@[i] and @pTileSizes@[i] /must/ be less than or equal
--     to @pDecodeInfo->srcBufferRange@
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-09254# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR'
--     and @pDecodeInfo->pSetupReferenceSlot@ is not @NULL@, then the
--     @pNext@ chain of @pDecodeInfo->pSetupReferenceSlot@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1DpbSlotInfoKHR'
--     structure
--
-- -   #VUID-vkCmdDecodeVideoKHR-pNext-09255# If the bound video session
--     was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR',
--     then the @pNext@ chain of each element of
--     @pDecodeInfo->pReferenceSlots@ /must/ include a
--     'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1DpbSlotInfoKHR'
--     structure
--
-- -   #VUID-vkCmdDecodeVideoKHR-referenceNameSlotIndices-09262# If the
--     bound video session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR',
--     then each element of the @referenceNameSlotIndices@ array member of
--     the
--     'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@ /must/
--     either be negative or /must/ equal the @slotIndex@ member of one of
--     the elements of @pDecodeInfo->pReferenceSlots@
--
-- -   #VUID-vkCmdDecodeVideoKHR-slotIndex-09263# If the bound video
--     session was created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR',
--     then the @slotIndex@ member of each element of
--     @pDecodeInfo->pReferenceSlots@ /must/ equal one of the elements of
--     the @referenceNameSlotIndices@ array member of the
--     'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1PictureInfoKHR'
--     structure included in the @pNext@ chain of @pDecodeInfo@
--
-- -   #VUID-vkCmdDecodeVideoKHR-None-10407# If the bound video session was
--     created with the video codec operation
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR',
--     then there /must/ be a bound video session parameters object if any
--     of the following conditions are not met:
--
--     -   the bound video session was created with
--         'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR'
--
--     -   the @pNext@ chain of @pDecodeInfo@ includes a
--         'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeAV1InlineSessionParametersInfoKHR'
--         structure
--
--     -   the @pStdSequenceHeader@ member of the
--         'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeAV1InlineSessionParametersInfoKHR'
--         structure included in the @pNext@ chain of @pDecodeInfo@ is not
--         @NULL@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-vkCmdDecodeVideoKHR-commandBuffer-parameter# @commandBuffer@
--     /must/ be a valid 'Vulkan.Core10.Handles.CommandBuffer' handle
--
-- -   #VUID-vkCmdDecodeVideoKHR-pDecodeInfo-parameter# @pDecodeInfo@
--     /must/ be a valid pointer to a valid 'VideoDecodeInfoKHR' structure
--
-- -   #VUID-vkCmdDecodeVideoKHR-commandBuffer-recording# @commandBuffer@
--     /must/ be in the
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#commandbuffers-lifecycle recording state>
--
-- -   #VUID-vkCmdDecodeVideoKHR-commandBuffer-cmdpool# The
--     'Vulkan.Core10.Handles.CommandPool' that @commandBuffer@ was
--     allocated from /must/ support
--     'Vulkan.Core10.Enums.QueueFlagBits.QUEUE_VIDEO_DECODE_BIT_KHR'
--     operations
--
-- -   #VUID-vkCmdDecodeVideoKHR-renderpass# This command /must/ only be
--     called outside of a render pass instance
--
-- -   #VUID-vkCmdDecodeVideoKHR-suspended# This command /must/ not be
--     called between suspended render pass instances
--
-- -   #VUID-vkCmdDecodeVideoKHR-videocoding# This command /must/ only be
--     called inside of a video coding scope
--
-- -   #VUID-vkCmdDecodeVideoKHR-bufferlevel# @commandBuffer@ /must/ be a
--     primary 'Vulkan.Core10.Handles.CommandBuffer'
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
-- +----------------------------------------------------------------------------------------------------------------------------+------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------------------------------------------------------------------------------------------------------------------------------+
--
-- == Conditional Rendering
--
-- vkCmdDecodeVideoKHR is not affected by
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#drawing-conditional-rendering conditional rendering>
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_queue VK_KHR_video_decode_queue>,
-- 'Vulkan.Core10.Handles.CommandBuffer', 'VideoDecodeInfoKHR'
cmdDecodeVideoKHR :: forall a io
                   . (Extendss VideoDecodeInfoKHR a, PokeChain a, MonadIO io)
                  => -- | @commandBuffer@ is the command buffer in which to record the command.
                     CommandBuffer
                  -> -- | @pDecodeInfo@ is a pointer to a 'VideoDecodeInfoKHR' structure
                     -- specifying the parameters of the video decode operations.
                     (VideoDecodeInfoKHR a)
                  -> io ()
cmdDecodeVideoKHR commandBuffer decodeInfo = liftIO . evalContT $ do
  vkCmdDecodeVideoKHRPtr <- lift $ pVkCmdDecodeVideoKHR <$> getVideoDeviceCmds (case commandBuffer of CommandBuffer{deviceCmds} -> deviceCmds)
  lift $ unless (vkCmdDecodeVideoKHRPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkCmdDecodeVideoKHR is null" Nothing Nothing
  let vkCmdDecodeVideoKHR' = mkVkCmdDecodeVideoKHR vkCmdDecodeVideoKHRPtr
  pDecodeInfo <- ContT $ withCStruct (decodeInfo)
  lift $ traceAroundEvent "vkCmdDecodeVideoKHR" (vkCmdDecodeVideoKHR'
                                                   (commandBufferHandle (commandBuffer))
                                                   (forgetExtensions pDecodeInfo))
  pure $ ()


-- | VkVideoDecodeCapabilitiesKHR - Structure describing general video decode
-- capabilities for a video profile
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_queue VK_KHR_video_decode_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoDecodeCapabilityFlagsKHR'
data VideoDecodeCapabilitiesKHR = VideoDecodeCapabilitiesKHR
  { -- | @flags@ is a bitmask of 'VideoDecodeCapabilityFlagBitsKHR' describing
    -- the supported video decoding capabilities.
    flags :: VideoDecodeCapabilityFlagsKHR }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeCapabilitiesKHR)
#endif
deriving instance Show VideoDecodeCapabilitiesKHR

instance ToCStruct VideoDecodeCapabilitiesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeCapabilitiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoDecodeCapabilityFlagsKHR)) (flags)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoDecodeCapabilityFlagsKHR)) (zero)
    f

instance FromCStruct VideoDecodeCapabilitiesKHR where
  peekCStruct p = do
    flags <- peek @VideoDecodeCapabilityFlagsKHR ((p `plusPtr` 16 :: Ptr VideoDecodeCapabilityFlagsKHR))
    pure $ VideoDecodeCapabilitiesKHR
             flags

instance Storable VideoDecodeCapabilitiesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoDecodeCapabilitiesKHR where
  zero = VideoDecodeCapabilitiesKHR
           zero


-- | VkVideoDecodeUsageInfoKHR - Structure specifying video decode usage
-- information
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoDecodeUsageInfoKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_USAGE_INFO_KHR'
--
-- -   #VUID-VkVideoDecodeUsageInfoKHR-videoUsageHints-parameter# If
--     @videoUsageHints@ is not @0@, @videoUsageHints@ /must/ be a valid
--     combination of 'VideoDecodeUsageFlagBitsKHR' values
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structures>]
--
--     -   'Vulkan.Core10.Query.QueryPoolCreateInfo'
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_queue VK_KHR_video_decode_queue>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoDecodeUsageFlagsKHR'
data VideoDecodeUsageInfoKHR = VideoDecodeUsageInfoKHR
  { -- | @videoUsageHints@ is a bitmask of 'VideoDecodeUsageFlagBitsKHR'
    -- specifying hints about the intended use of the video decode profile.
    videoUsageHints :: VideoDecodeUsageFlagsKHR }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeUsageInfoKHR)
#endif
deriving instance Show VideoDecodeUsageInfoKHR

instance Extends QueryPoolCreateInfo VideoDecodeUsageInfoKHR

instance ToCStruct VideoDecodeUsageInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeUsageInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_USAGE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoDecodeUsageFlagsKHR)) (videoUsageHints)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_USAGE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    f

instance FromCStruct VideoDecodeUsageInfoKHR where
  peekCStruct p = do
    videoUsageHints <- peek @VideoDecodeUsageFlagsKHR ((p `plusPtr` 16 :: Ptr VideoDecodeUsageFlagsKHR))
    pure $ VideoDecodeUsageInfoKHR
             videoUsageHints

instance Storable VideoDecodeUsageInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoDecodeUsageInfoKHR where
  zero = VideoDecodeUsageInfoKHR
           zero


-- | VkVideoDecodeInfoKHR - Structure specifying video decode parameters
--
-- == Valid Usage
--
-- -   #VUID-VkVideoDecodeInfoKHR-srcBuffer-07165# @srcBuffer@ /must/ have
--     been created with the
--     'Vulkan.Core10.Enums.BufferUsageFlagBits.BUFFER_USAGE_VIDEO_DECODE_SRC_BIT_KHR'
--     usage flag set
--
-- -   #VUID-VkVideoDecodeInfoKHR-srcBufferOffset-07166# @srcBufferOffset@
--     /must/ be less than the size of @srcBuffer@
--
-- -   #VUID-VkVideoDecodeInfoKHR-srcBufferRange-07167# @srcBufferRange@
--     /must/ be less than or equal to the size of @srcBuffer@ minus
--     @srcBufferOffset@
--
-- -   #VUID-VkVideoDecodeInfoKHR-pSetupReferenceSlot-07168# If
--     @pSetupReferenceSlot@ is not @NULL@, then its @slotIndex@ member
--     /must/ not be negative
--
-- -   #VUID-VkVideoDecodeInfoKHR-pSetupReferenceSlot-07169# If
--     @pSetupReferenceSlot@ is not @NULL@, then its @pPictureResource@
--     /must/ not be @NULL@
--
-- -   #VUID-VkVideoDecodeInfoKHR-slotIndex-07171# The @slotIndex@ member
--     of each element of @pReferenceSlots@ /must/ not be negative
--
-- -   #VUID-VkVideoDecodeInfoKHR-pPictureResource-07172# The
--     @pPictureResource@ member of each element of @pReferenceSlots@
--     /must/ not be @NULL@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoDecodeInfoKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_INFO_KHR'
--
-- -   #VUID-VkVideoDecodeInfoKHR-pNext-pNext# Each @pNext@ member of any
--     structure (including this one) in the @pNext@ chain /must/ be either
--     @NULL@ or a pointer to a valid instance of
--     'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeAV1InlineSessionParametersInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_decode_av1.VideoDecodeAV1PictureInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH264InlineSessionParametersInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_decode_h264.VideoDecodeH264PictureInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_maintenance2.VideoDecodeH265InlineSessionParametersInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_decode_h265.VideoDecodeH265PictureInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_decode_vp9.VideoDecodeVP9PictureInfoKHR',
--     or
--     'Vulkan.Extensions.VK_KHR_video_maintenance1.VideoInlineQueryInfoKHR'
--
-- -   #VUID-VkVideoDecodeInfoKHR-sType-unique# The @sType@ value of each
--     structure in the @pNext@ chain /must/ be unique
--
-- -   #VUID-VkVideoDecodeInfoKHR-flags-zerobitmask# @flags@ /must/ be @0@
--
-- -   #VUID-VkVideoDecodeInfoKHR-srcBuffer-parameter# @srcBuffer@ /must/
--     be a valid 'Vulkan.Core10.Handles.Buffer' handle
--
-- -   #VUID-VkVideoDecodeInfoKHR-dstPictureResource-parameter#
--     @dstPictureResource@ /must/ be a valid
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoPictureResourceInfoKHR'
--     structure
--
-- -   #VUID-VkVideoDecodeInfoKHR-pSetupReferenceSlot-parameter# If
--     @pSetupReferenceSlot@ is not @NULL@, @pSetupReferenceSlot@ /must/ be
--     a valid pointer to a valid
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
--     structure
--
-- -   #VUID-VkVideoDecodeInfoKHR-pReferenceSlots-parameter# If
--     @referenceSlotCount@ is not @0@, @pReferenceSlots@ /must/ be a valid
--     pointer to an array of @referenceSlotCount@ valid
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
--     structures
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_queue VK_KHR_video_decode_queue>,
-- 'Vulkan.Core10.Handles.Buffer',
-- 'Vulkan.Core10.FundamentalTypes.DeviceSize',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoDecodeFlagsKHR',
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoPictureResourceInfoKHR',
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR',
-- 'cmdDecodeVideoKHR'
data VideoDecodeInfoKHR (es :: [Type]) = VideoDecodeInfoKHR
  { -- | @pNext@ is @NULL@ or a pointer to a structure extending this structure.
    next :: Chain es
  , -- | @flags@ is reserved for future use.
    flags :: VideoDecodeFlagsKHR
  , -- | @srcBuffer@ is the source video bitstream buffer to read the encoded
    -- bitstream from.
    srcBuffer :: Buffer
  , -- | @srcBufferOffset@ is the starting offset in bytes from the start of
    -- @srcBuffer@ to read the encoded bitstream from.
    srcBufferOffset :: DeviceSize
  , -- | @srcBufferRange@ is the size in bytes of the encoded bitstream to decode
    -- from @srcBuffer@, starting from @srcBufferOffset@.
    srcBufferRange :: DeviceSize
  , -- | @dstPictureResource@ is the video picture resource to use as the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-output-picture decode output picture>.
    dstPictureResource :: VideoPictureResourceInfoKHR
  , -- | @pSetupReferenceSlot@ is @NULL@ or a pointer to a
    -- 'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
    -- structure specifying the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-reconstructed-picture-info reconstructed picture information>.
    setupReferenceSlot :: Maybe (SomeStruct VideoReferenceSlotInfoKHR)
  , -- | @pReferenceSlots@ is @NULL@ or a pointer to an array of
    -- 'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
    -- structures describing the DPB slots and corresponding
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reference-picture reference picture>
    -- resources to use in this video decode operation (the set of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#active-reference-pictures active reference pictures>).
    referenceSlots :: Vector (SomeStruct VideoReferenceSlotInfoKHR)
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeInfoKHR (es :: [Type]))
#endif
deriving instance Show (Chain es) => Show (VideoDecodeInfoKHR es)

instance Extends VideoDecodeInfoKHR VideoDecodeAV1PictureInfoKHR
instance Extends VideoDecodeInfoKHR VideoDecodeAV1InlineSessionParametersInfoKHR
instance Extends VideoDecodeInfoKHR VideoDecodeVP9PictureInfoKHR
instance Extends VideoDecodeInfoKHR VideoDecodeH265PictureInfoKHR
instance Extends VideoDecodeInfoKHR VideoDecodeH265InlineSessionParametersInfoKHR
instance Extends VideoDecodeInfoKHR VideoDecodeH264PictureInfoKHR
instance Extends VideoDecodeInfoKHR VideoDecodeH264InlineSessionParametersInfoKHR
instance Extends VideoDecodeInfoKHR VideoInlineQueryInfoKHR

instance Extensible VideoDecodeInfoKHR where
  extensibleTypeName = "VideoDecodeInfoKHR"
  setNext VideoDecodeInfoKHR{..} next' = VideoDecodeInfoKHR{next = next', ..}
  getNext VideoDecodeInfoKHR{..} = next
  extends :: forall e b proxy. Typeable e => proxy e -> (Extends VideoDecodeInfoKHR e => b) -> Maybe b
  extends _ f
    | Just Refl <- eqT @e @VideoDecodeAV1PictureInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeAV1InlineSessionParametersInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeVP9PictureInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeH265PictureInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeH265InlineSessionParametersInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeH264PictureInfoKHR = Just f
    | Just Refl <- eqT @e @VideoDecodeH264InlineSessionParametersInfoKHR = Just f
    | Just Refl <- eqT @e @VideoInlineQueryInfoKHR = Just f
    | otherwise = Nothing
  extensionType = \case
    STRUCTURE_TYPE_VIDEO_DECODE_AV1_PICTURE_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeAV1PictureInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_AV1_INLINE_SESSION_PARAMETERS_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeAV1InlineSessionParametersInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_VP9_PICTURE_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeVP9PictureInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_H265_PICTURE_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeH265PictureInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_H265_INLINE_SESSION_PARAMETERS_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeH265InlineSessionParametersInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_H264_PICTURE_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeH264PictureInfoKHR))
    STRUCTURE_TYPE_VIDEO_DECODE_H264_INLINE_SESSION_PARAMETERS_INFO_KHR -> Just (SomeExtension (Proxy @VideoDecodeH264InlineSessionParametersInfoKHR))
    STRUCTURE_TYPE_VIDEO_INLINE_QUERY_INFO_KHR -> Just (SomeExtension (Proxy @VideoInlineQueryInfoKHR))
    _ -> Nothing

instance ( Extendss VideoDecodeInfoKHR es
         , PokeChain es ) => ToCStruct (VideoDecodeInfoKHR es) where
  withCStruct x f = allocaBytes 120 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_INFO_KHR)
    pNext'' <- fmap castPtr . ContT $ withChain (next)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext''
    lift $ poke ((p `plusPtr` 16 :: Ptr VideoDecodeFlagsKHR)) (flags)
    lift $ poke ((p `plusPtr` 24 :: Ptr Buffer)) (srcBuffer)
    lift $ poke ((p `plusPtr` 32 :: Ptr DeviceSize)) (srcBufferOffset)
    lift $ poke ((p `plusPtr` 40 :: Ptr DeviceSize)) (srcBufferRange)
    lift $ poke ((p `plusPtr` 48 :: Ptr VideoPictureResourceInfoKHR)) (dstPictureResource)
    pSetupReferenceSlot'' <- case (setupReferenceSlot) of
      Nothing -> pure nullPtr
      Just j -> ContT @_ @_ @(Ptr (VideoReferenceSlotInfoKHR '[])) $ \cont -> withSomeCStruct @VideoReferenceSlotInfoKHR (j) (cont . castPtr)
    lift $ poke ((p `plusPtr` 96 :: Ptr (Ptr (VideoReferenceSlotInfoKHR _)))) pSetupReferenceSlot''
    lift $ poke ((p `plusPtr` 104 :: Ptr Word32)) ((fromIntegral (Data.Vector.length $ (referenceSlots)) :: Word32))
    pPReferenceSlots' <- ContT $ allocaBytes @(VideoReferenceSlotInfoKHR _) ((Data.Vector.length (referenceSlots)) * 32)
    Data.Vector.imapM_ (\i e -> ContT $ pokeSomeCStruct (forgetExtensions (pPReferenceSlots' `plusPtr` (32 * (i)) :: Ptr (VideoReferenceSlotInfoKHR _))) (e) . ($ ())) (referenceSlots)
    lift $ poke ((p `plusPtr` 112 :: Ptr (Ptr (VideoReferenceSlotInfoKHR _)))) (pPReferenceSlots')
    lift $ f
  cStructSize = 120
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_INFO_KHR)
    pNext' <- fmap castPtr . ContT $ withZeroChain @es
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) pNext'
    lift $ poke ((p `plusPtr` 24 :: Ptr Buffer)) (zero)
    lift $ poke ((p `plusPtr` 32 :: Ptr DeviceSize)) (zero)
    lift $ poke ((p `plusPtr` 40 :: Ptr DeviceSize)) (zero)
    lift $ poke ((p `plusPtr` 48 :: Ptr VideoPictureResourceInfoKHR)) (zero)
    lift $ f

instance ( Extendss VideoDecodeInfoKHR es
         , PeekChain es ) => FromCStruct (VideoDecodeInfoKHR es) where
  peekCStruct p = do
    pNext <- peek @(Ptr ()) ((p `plusPtr` 8 :: Ptr (Ptr ())))
    next <- peekChain (castPtr pNext)
    flags <- peek @VideoDecodeFlagsKHR ((p `plusPtr` 16 :: Ptr VideoDecodeFlagsKHR))
    srcBuffer <- peek @Buffer ((p `plusPtr` 24 :: Ptr Buffer))
    srcBufferOffset <- peek @DeviceSize ((p `plusPtr` 32 :: Ptr DeviceSize))
    srcBufferRange <- peek @DeviceSize ((p `plusPtr` 40 :: Ptr DeviceSize))
    dstPictureResource <- peekCStruct @VideoPictureResourceInfoKHR ((p `plusPtr` 48 :: Ptr VideoPictureResourceInfoKHR))
    pSetupReferenceSlot <- peek @(Ptr (VideoReferenceSlotInfoKHR _)) ((p `plusPtr` 96 :: Ptr (Ptr (VideoReferenceSlotInfoKHR _))))
    pSetupReferenceSlot' <- maybePeek (\j -> peekSomeCStruct (forgetExtensions (j))) pSetupReferenceSlot
    referenceSlotCount <- peek @Word32 ((p `plusPtr` 104 :: Ptr Word32))
    pReferenceSlots <- peek @(Ptr (VideoReferenceSlotInfoKHR _)) ((p `plusPtr` 112 :: Ptr (Ptr (VideoReferenceSlotInfoKHR _))))
    pReferenceSlots' <- generateM (fromIntegral referenceSlotCount) (\i -> peekSomeCStruct (forgetExtensions ((pReferenceSlots `advancePtrBytes` (32 * (i)) :: Ptr (VideoReferenceSlotInfoKHR _)))))
    pure $ VideoDecodeInfoKHR
             next
             flags
             srcBuffer
             srcBufferOffset
             srcBufferRange
             dstPictureResource
             pSetupReferenceSlot'
             pReferenceSlots'

instance es ~ '[] => Zero (VideoDecodeInfoKHR es) where
  zero = VideoDecodeInfoKHR
           ()
           zero
           zero
           zero
           zero
           zero
           Nothing
           mempty


-- | VkVideoDecodeFlagsKHR - Reserved for future use
--
-- = Description
--
-- 'VideoDecodeFlagsKHR' is a bitmask type for setting a mask, but is
-- currently reserved for future use.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_queue VK_KHR_video_decode_queue>,
-- 'Vulkan.Core10.FundamentalTypes.Flags', 'VideoDecodeInfoKHR'
newtype VideoDecodeFlagsKHR = VideoDecodeFlagsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

conNameVideoDecodeFlagsKHR :: String
conNameVideoDecodeFlagsKHR = "VideoDecodeFlagsKHR"

enumPrefixVideoDecodeFlagsKHR :: String
enumPrefixVideoDecodeFlagsKHR = ""

showTableVideoDecodeFlagsKHR :: [(VideoDecodeFlagsKHR, String)]
showTableVideoDecodeFlagsKHR = []

instance Show VideoDecodeFlagsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoDecodeFlagsKHR
      showTableVideoDecodeFlagsKHR
      conNameVideoDecodeFlagsKHR
      (\(VideoDecodeFlagsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoDecodeFlagsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoDecodeFlagsKHR
      showTableVideoDecodeFlagsKHR
      conNameVideoDecodeFlagsKHR
      VideoDecodeFlagsKHR

type VideoDecodeUsageFlagsKHR = VideoDecodeUsageFlagBitsKHR

-- | VkVideoDecodeUsageFlagBitsKHR - Video decode usage flags
--
-- = Description
--
-- -   'VIDEO_DECODE_USAGE_TRANSCODING_BIT_KHR' specifies that video
--     decoding is intended to be used in conjunction with video encoding
--     to transcode a video bitstream with the same and\/or different
--     codecs.
--
-- -   'VIDEO_DECODE_USAGE_OFFLINE_BIT_KHR' specifies that video decoding
--     is intended to be used to consume a local video bitstream.
--
-- -   'VIDEO_DECODE_USAGE_STREAMING_BIT_KHR' specifies that video decoding
--     is intended to be used to consume a video bitstream received as a
--     continuous flow over network.
--
-- There are no restrictions on the combination of bits that /can/ be
-- specified by the application. However, applications /should/ use
-- reasonable combinations in order for the implementation to be able to
-- select the most appropriate mode of operation for the particular use
-- case.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_queue VK_KHR_video_decode_queue>,
-- 'VideoDecodeUsageFlagsKHR'
newtype VideoDecodeUsageFlagBitsKHR = VideoDecodeUsageFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoDecodeUsageFlagBitsKHR" "VK_VIDEO_DECODE_USAGE_DEFAULT_KHR"
pattern VIDEO_DECODE_USAGE_DEFAULT_KHR = VideoDecodeUsageFlagBitsKHR 0x00000000

-- No documentation found for Nested "VkVideoDecodeUsageFlagBitsKHR" "VK_VIDEO_DECODE_USAGE_TRANSCODING_BIT_KHR"
pattern VIDEO_DECODE_USAGE_TRANSCODING_BIT_KHR = VideoDecodeUsageFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoDecodeUsageFlagBitsKHR" "VK_VIDEO_DECODE_USAGE_OFFLINE_BIT_KHR"
pattern VIDEO_DECODE_USAGE_OFFLINE_BIT_KHR = VideoDecodeUsageFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoDecodeUsageFlagBitsKHR" "VK_VIDEO_DECODE_USAGE_STREAMING_BIT_KHR"
pattern VIDEO_DECODE_USAGE_STREAMING_BIT_KHR = VideoDecodeUsageFlagBitsKHR 0x00000004

conNameVideoDecodeUsageFlagBitsKHR :: String
conNameVideoDecodeUsageFlagBitsKHR = "VideoDecodeUsageFlagBitsKHR"

enumPrefixVideoDecodeUsageFlagBitsKHR :: String
enumPrefixVideoDecodeUsageFlagBitsKHR = "VIDEO_DECODE_USAGE_"

showTableVideoDecodeUsageFlagBitsKHR :: [(VideoDecodeUsageFlagBitsKHR, String)]
showTableVideoDecodeUsageFlagBitsKHR =
  [
    ( VIDEO_DECODE_USAGE_DEFAULT_KHR
    , "DEFAULT_KHR"
    )
  ,
    ( VIDEO_DECODE_USAGE_TRANSCODING_BIT_KHR
    , "TRANSCODING_BIT_KHR"
    )
  ,
    ( VIDEO_DECODE_USAGE_OFFLINE_BIT_KHR
    , "OFFLINE_BIT_KHR"
    )
  ,
    ( VIDEO_DECODE_USAGE_STREAMING_BIT_KHR
    , "STREAMING_BIT_KHR"
    )
  ]

instance Show VideoDecodeUsageFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoDecodeUsageFlagBitsKHR
      showTableVideoDecodeUsageFlagBitsKHR
      conNameVideoDecodeUsageFlagBitsKHR
      (\(VideoDecodeUsageFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoDecodeUsageFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoDecodeUsageFlagBitsKHR
      showTableVideoDecodeUsageFlagBitsKHR
      conNameVideoDecodeUsageFlagBitsKHR
      VideoDecodeUsageFlagBitsKHR

type VideoDecodeCapabilityFlagsKHR = VideoDecodeCapabilityFlagBitsKHR

-- | VkVideoDecodeCapabilityFlagBitsKHR - Video decode capability flags
--
-- = Description
--
-- -   'VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_COINCIDE_BIT_KHR' specifies
--     support for using the same video picture resource as the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reconstructed-picture reconstructed picture>
--     and
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-output-picture decode output picture>
--     in a video decode operation.
--
-- -   'VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_DISTINCT_BIT_KHR' specifies
--     support for using distinct video picture resources as the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reconstructed-picture reconstructed picture>
--     and
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-output-picture decode output picture>
--     in a video decode operation.
--
--     Some video profiles allow using distinct video picture resources as
--     the reconstructed picture and decode output picture in specific
--     video decode operations even when the video decode profile does not
--     support 'VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_DISTINCT_BIT_KHR'.
--     Even if the implementation only reports coincide, the decode output
--     picture for
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-film-grain film grain>
--     enabled frames must be a different video picture resource from the
--     reconstructed picture because film grain is applied outside of the
--     coding loop.
--
-- Implementations are only /required/ to support one of
-- 'VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_COINCIDE_BIT_KHR' and
-- 'VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_DISTINCT_BIT_KHR'. Accordingly,
-- applications /should/ handle both cases to maximize portability.
--
-- If both 'VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_COINCIDE_BIT_KHR' and
-- 'VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_DISTINCT_BIT_KHR' are supported,
-- an application can choose to create separate images for decode DPB and
-- decode output. E.g. in cases when linear tiling is preferred (and
-- supported) for the decode output picture and the DPB requires optimal
-- tiling, this avoids the need for a separate copy at the expense of
-- additional memory bandwidth requirements during decoding.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_queue VK_KHR_video_decode_queue>,
-- 'VideoDecodeCapabilityFlagsKHR'
newtype VideoDecodeCapabilityFlagBitsKHR = VideoDecodeCapabilityFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoDecodeCapabilityFlagBitsKHR" "VK_VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_COINCIDE_BIT_KHR"
pattern VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_COINCIDE_BIT_KHR = VideoDecodeCapabilityFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoDecodeCapabilityFlagBitsKHR" "VK_VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_DISTINCT_BIT_KHR"
pattern VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_DISTINCT_BIT_KHR = VideoDecodeCapabilityFlagBitsKHR 0x00000002

conNameVideoDecodeCapabilityFlagBitsKHR :: String
conNameVideoDecodeCapabilityFlagBitsKHR = "VideoDecodeCapabilityFlagBitsKHR"

enumPrefixVideoDecodeCapabilityFlagBitsKHR :: String
enumPrefixVideoDecodeCapabilityFlagBitsKHR = "VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_"

showTableVideoDecodeCapabilityFlagBitsKHR :: [(VideoDecodeCapabilityFlagBitsKHR, String)]
showTableVideoDecodeCapabilityFlagBitsKHR =
  [
    ( VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_COINCIDE_BIT_KHR
    , "COINCIDE_BIT_KHR"
    )
  ,
    ( VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_DISTINCT_BIT_KHR
    , "DISTINCT_BIT_KHR"
    )
  ]

instance Show VideoDecodeCapabilityFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoDecodeCapabilityFlagBitsKHR
      showTableVideoDecodeCapabilityFlagBitsKHR
      conNameVideoDecodeCapabilityFlagBitsKHR
      (\(VideoDecodeCapabilityFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoDecodeCapabilityFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoDecodeCapabilityFlagBitsKHR
      showTableVideoDecodeCapabilityFlagBitsKHR
      conNameVideoDecodeCapabilityFlagBitsKHR
      VideoDecodeCapabilityFlagBitsKHR

type KHR_VIDEO_DECODE_QUEUE_SPEC_VERSION = 8

-- No documentation found for TopLevel "VK_KHR_VIDEO_DECODE_QUEUE_SPEC_VERSION"
pattern KHR_VIDEO_DECODE_QUEUE_SPEC_VERSION :: forall a . Integral a => a
pattern KHR_VIDEO_DECODE_QUEUE_SPEC_VERSION = 8


type KHR_VIDEO_DECODE_QUEUE_EXTENSION_NAME = "VK_KHR_video_decode_queue"

-- No documentation found for TopLevel "VK_KHR_VIDEO_DECODE_QUEUE_EXTENSION_NAME"
pattern KHR_VIDEO_DECODE_QUEUE_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern KHR_VIDEO_DECODE_QUEUE_EXTENSION_NAME = "VK_KHR_video_decode_queue"

