{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_encode_feedback2 - device extension
--
-- = VK_KHR_video_encode_feedback2
--
-- [__Name String__]
--     @VK_KHR_video_encode_feedback2@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     599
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
--     -   Ahmed Abdelkhalek
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_encode_feedback2] @aabdelkh%0A*Here describe the issue or question you have about the VK_KHR_video_encode_feedback2 extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_encode_feedback2.adoc VK_KHR_video_encode_feedback2>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2026-02-04
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Sreerenj Balachandran, Amazon
--
--     -   Ahmed Abdelkhalek, AMD
--
--     -   Benjamin Cheng, AMD
--
--     -   Aidan Fabius, Core Avionics & Industrial Inc.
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
-- This extension builds upon the
-- 'Vulkan.Core10.Enums.QueryType.QUERY_TYPE_VIDEO_ENCODE_FEEDBACK_KHR'
-- queries introduced by the @VK_KHR_video_encode_queue@ extension and
-- extends the set of supported video encode feedback values with
-- additional statistics about the encoded picture, including per picture
-- partition feedback values.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceVideoEncodeFeedback2FeaturesKHR'
--
-- -   Extending 'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoEncodeFeedback2CapabilitiesKHR'
--
-- == New Enums
--
-- -   'VideoEncodePerPartitionFeedbackFlagBitsKHR'
--
-- == New Bitmasks
--
-- -   'VideoEncodePerPartitionFeedbackFlagsKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_ENCODE_FEEDBACK_2_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_ENCODE_FEEDBACK_2_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_FEEDBACK_2_FEATURES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_QUERY_POOL_VIDEO_ENCODE_PER_PARTITION_FEEDBACK_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_FEEDBACK_2_CAPABILITIES_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeFeedbackFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_AVERAGE_QUANTIZATION_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_INTER_PIXELS_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_INTRA_PIXELS_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_MAX_QUANTIZATION_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_MIN_QUANTIZATION_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_PICTURE_PARTITION_COUNT_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_SKIPPED_PIXELS_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2026-02-04 (Daniel Rakos)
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
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_encode_feedback2 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_encode_feedback2  ( PhysicalDeviceVideoEncodeFeedback2FeaturesKHR(..)
                                                        , VideoEncodeFeedback2CapabilitiesKHR(..)
                                                        , QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR(..)
                                                        , VideoEncodePerPartitionFeedbackFlagsKHR
                                                        , VideoEncodePerPartitionFeedbackFlagBitsKHR( VIDEO_ENCODE_PER_PARTITION_FEEDBACK_STATUS_BIT_KHR
                                                                                                    , VIDEO_ENCODE_PER_PARTITION_FEEDBACK_BITSTREAM_BUFFER_OFFSET_BIT_KHR
                                                                                                    , VIDEO_ENCODE_PER_PARTITION_FEEDBACK_BITSTREAM_BYTES_WRITTEN_BIT_KHR
                                                                                                    , ..
                                                                                                    )
                                                        , KHR_VIDEO_ENCODE_FEEDBACK_2_SPEC_VERSION
                                                        , pattern KHR_VIDEO_ENCODE_FEEDBACK_2_SPEC_VERSION
                                                        , KHR_VIDEO_ENCODE_FEEDBACK_2_EXTENSION_NAME
                                                        , pattern KHR_VIDEO_ENCODE_FEEDBACK_2_EXTENSION_NAME
                                                        , VideoEncodeFeedbackFlagBitsKHR(..)
                                                        , VideoEncodeFeedbackFlagsKHR
                                                        ) where

import Data.Bits (Bits)
import Data.Bits (FiniteBits)
import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import GHC.Show (showString)
import Numeric (showHex)
import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (FromCStruct(..))
import Vulkan.CStruct (ToCStruct)
import Vulkan.CStruct (ToCStruct(..))
import Vulkan.Zero (Zero)
import Vulkan.Zero (Zero(..))
import Data.String (IsString)
import Data.Typeable (Typeable)
import Foreign.Storable (Storable)
import Foreign.Storable (Storable(peek))
import Foreign.Storable (Storable(poke))
import qualified Foreign.Storable (Storable(..))
import GHC.Generics (Generic)
import Foreign.Ptr (Ptr)
import GHC.Read (Read(readPrec))
import GHC.Show (Show(showsPrec))
import Data.Word (Word32)
import Data.Kind (Type)
import Vulkan.Core10.FundamentalTypes (bool32ToBool)
import Vulkan.Core10.FundamentalTypes (boolToBool32)
import Vulkan.Core10.FundamentalTypes (Bool32)
import Vulkan.Core10.Device (DeviceCreateInfo)
import Vulkan.CStruct.Extends (Extends)
import Vulkan.Core10.FundamentalTypes (Flags)
import Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2 (PhysicalDeviceFeatures2)
import Vulkan.Core10.Query (QueryPoolCreateInfo)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_FEEDBACK_2_FEATURES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_QUERY_POOL_VIDEO_ENCODE_PER_PARTITION_FEEDBACK_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_FEEDBACK_2_CAPABILITIES_KHR))
import Vulkan.Extensions.VK_KHR_video_encode_queue (VideoEncodeFeedbackFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_encode_queue (VideoEncodeFeedbackFlagsKHR)
-- | VkPhysicalDeviceVideoEncodeFeedback2FeaturesKHR - Structure describing
-- additional video encode feedback features that can be supported by an
-- implementation
--
-- = Members
--
-- This structure describes the following features:
--
-- = Description
--
-- If the 'PhysicalDeviceVideoEncodeFeedback2FeaturesKHR' structure is
-- included in the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFeatures2',
-- it is filled in to indicate whether each corresponding feature is
-- supported. If the application wishes to use a
-- 'Vulkan.Core10.Handles.Device' with any features described by
-- 'PhysicalDeviceVideoEncodeFeedback2FeaturesKHR', it /must/ add an
-- instance of the structure, with the desired feature members set to
-- 'Vulkan.Core10.FundamentalTypes.TRUE', to the @pNext@ chain of
-- 'Vulkan.Core10.Device.DeviceCreateInfo' when creating the
-- 'Vulkan.Core10.Handles.Device'.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structures>]
--
--     -   'Vulkan.Core10.Device.DeviceCreateInfo'
--
--     -   'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_feedback2 VK_KHR_video_encode_feedback2>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data PhysicalDeviceVideoEncodeFeedback2FeaturesKHR = PhysicalDeviceVideoEncodeFeedback2FeaturesKHR
  { -- | #features-videoEncodeFeedback2# @videoEncodeFeedback2@ specifies that
    -- the implementation supports
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-video-encode-per-partition-feedback per picture partition feedback>
    -- and the following additional
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-video-encode-feedback video encode feedback flags>,
    -- as reported in 'VideoEncodeFeedback2CapabilitiesKHR' and\/or
    -- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeCapabilitiesKHR'::@supportedEncodeFeedbackFlags@,
    -- respectively:
    --
    -- -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_AVERAGE_QUANTIZATION_BIT_KHR'.
    --
    -- -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_MIN_QUANTIZATION_BIT_KHR'.
    --
    -- -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_MAX_QUANTIZATION_BIT_KHR'.
    --
    -- -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_INTRA_PIXELS_BIT_KHR'.
    --
    -- -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_INTER_PIXELS_BIT_KHR'.
    --
    -- -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_SKIPPED_PIXELS_BIT_KHR'.
    --
    -- -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_PICTURE_PARTITION_COUNT_BIT_KHR'.
    --
    --     Support for @videoEncodeFeedback2@ does not indicate that all video
    --     encode profiles support per picture partition feedback and the new
    --     video encode feedback flags. Support for individual video encode
    --     profiles is subject to video-profile-specific capabilities.
    videoEncodeFeedback2 :: Bool }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceVideoEncodeFeedback2FeaturesKHR)
#endif
deriving instance Show PhysicalDeviceVideoEncodeFeedback2FeaturesKHR

instance Extends PhysicalDeviceFeatures2 PhysicalDeviceVideoEncodeFeedback2FeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceVideoEncodeFeedback2FeaturesKHR

instance ToCStruct PhysicalDeviceVideoEncodeFeedback2FeaturesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceVideoEncodeFeedback2FeaturesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_FEEDBACK_2_FEATURES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (videoEncodeFeedback2))
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_FEEDBACK_2_FEATURES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct PhysicalDeviceVideoEncodeFeedback2FeaturesKHR where
  peekCStruct p = do
    videoEncodeFeedback2 <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    pure $ PhysicalDeviceVideoEncodeFeedback2FeaturesKHR
             (bool32ToBool videoEncodeFeedback2)

instance Storable PhysicalDeviceVideoEncodeFeedback2FeaturesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDeviceVideoEncodeFeedback2FeaturesKHR where
  zero = PhysicalDeviceVideoEncodeFeedback2FeaturesKHR
           zero


-- | VkVideoEncodeFeedback2CapabilitiesKHR - Structure describing additional
-- video encode feedback capabilities for a video profile
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_feedback2 VK_KHR_video_encode_feedback2>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodePerPartitionFeedbackFlagsKHR'
data VideoEncodeFeedback2CapabilitiesKHR = VideoEncodeFeedback2CapabilitiesKHR
  { -- | @maxPerPartitionFeedbackEntries@ specifies the maximum number of picture
    -- partitions for which the implementation supports capturing per picture
    -- partition video encode feedback values.
    maxPerPartitionFeedbackEntries :: Word32
  , -- | @supportedPerPartitionEncodeFeedbackFlags@ is a bitmask of
    -- 'VideoEncodePerPartitionFeedbackFlagBitsKHR' values specifying the set
    -- of per picture partition video encode feedback values supported by
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-video-encode-feedback video encode feedback queries>.
    supportedPerPartitionEncodeFeedbackFlags :: VideoEncodePerPartitionFeedbackFlagsKHR
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeFeedback2CapabilitiesKHR)
#endif
deriving instance Show VideoEncodeFeedback2CapabilitiesKHR

instance ToCStruct VideoEncodeFeedback2CapabilitiesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeFeedback2CapabilitiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_FEEDBACK_2_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (maxPerPartitionFeedbackEntries)
    poke ((p `plusPtr` 20 :: Ptr VideoEncodePerPartitionFeedbackFlagsKHR)) (supportedPerPartitionEncodeFeedbackFlags)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_FEEDBACK_2_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 20 :: Ptr VideoEncodePerPartitionFeedbackFlagsKHR)) (zero)
    f

instance FromCStruct VideoEncodeFeedback2CapabilitiesKHR where
  peekCStruct p = do
    maxPerPartitionFeedbackEntries <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    supportedPerPartitionEncodeFeedbackFlags <- peek @VideoEncodePerPartitionFeedbackFlagsKHR ((p `plusPtr` 20 :: Ptr VideoEncodePerPartitionFeedbackFlagsKHR))
    pure $ VideoEncodeFeedback2CapabilitiesKHR
             maxPerPartitionFeedbackEntries
             supportedPerPartitionEncodeFeedbackFlags

instance Storable VideoEncodeFeedback2CapabilitiesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeFeedback2CapabilitiesKHR where
  zero = VideoEncodeFeedback2CapabilitiesKHR
           zero
           zero


-- | VkQueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR - Structure
-- specifying enabled per picture partition video encode feedback values
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkQueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_QUERY_POOL_VIDEO_ENCODE_PER_PARTITION_FEEDBACK_CREATE_INFO_KHR'
--
-- -   #VUID-VkQueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR-perPartitionEncodeFeedbackFlags-parameter#
--     If @perPartitionEncodeFeedbackFlags@ is not @0@,
--     @perPartitionEncodeFeedbackFlags@ /must/ be a valid combination of
--     'VideoEncodePerPartitionFeedbackFlagBitsKHR' values
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Core10.Query.QueryPoolCreateInfo'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_feedback2 VK_KHR_video_encode_feedback2>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodePerPartitionFeedbackFlagsKHR'
data QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR = QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR
  { -- | @maxPerPartitionFeedbackEntries@ specifies the maximum number of picture
    -- partitions for which per picture partition video encode feedback values
    -- /can/ be captured by queries of the new pool.
    maxPerPartitionFeedbackEntries :: Word32
  , -- | @perPartitionEncodeFeedbackFlags@ is a bitmask of
    -- 'VideoEncodePerPartitionFeedbackFlagBitsKHR' values specifying the set
    -- of enabled per picture partition video encode feedback values captured
    -- by queries of the new pool.
    perPartitionEncodeFeedbackFlags :: VideoEncodePerPartitionFeedbackFlagsKHR
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR)
#endif
deriving instance Show QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR

instance Extends QueryPoolCreateInfo QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR

instance ToCStruct QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_QUERY_POOL_VIDEO_ENCODE_PER_PARTITION_FEEDBACK_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (maxPerPartitionFeedbackEntries)
    poke ((p `plusPtr` 20 :: Ptr VideoEncodePerPartitionFeedbackFlagsKHR)) (perPartitionEncodeFeedbackFlags)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_QUERY_POOL_VIDEO_ENCODE_PER_PARTITION_FEEDBACK_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    f

instance FromCStruct QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR where
  peekCStruct p = do
    maxPerPartitionFeedbackEntries <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    perPartitionEncodeFeedbackFlags <- peek @VideoEncodePerPartitionFeedbackFlagsKHR ((p `plusPtr` 20 :: Ptr VideoEncodePerPartitionFeedbackFlagsKHR))
    pure $ QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR
             maxPerPartitionFeedbackEntries perPartitionEncodeFeedbackFlags

instance Storable QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR where
  zero = QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR
           zero
           zero


type VideoEncodePerPartitionFeedbackFlagsKHR = VideoEncodePerPartitionFeedbackFlagBitsKHR

-- | VkVideoEncodePerPartitionFeedbackFlagBitsKHR - Bits specifying queried
-- per picture partition video encode feedback values
--
-- = Description
--
-- -   'VIDEO_ENCODE_PER_PARTITION_FEEDBACK_STATUS_BIT_KHR' specifies that
--     queries managed by the pool will capture the result status of each
--     encoded picture partition. These result status values are reported
--     as 'Vulkan.Extensions.VK_KHR_video_queue.QueryResultStatusKHR'
--     values, similar to
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#queries-result-status-only result status queries>
--     but indicate the result status of the encoding of individual picture
--     partitions instead of that of the whole video encode operation.
--
-- -   'VIDEO_ENCODE_PER_PARTITION_FEEDBACK_BITSTREAM_BUFFER_OFFSET_BIT_KHR'
--     specifies that queries managed by the pool will capture the byte
--     offset of the bitstream data of the corresponding picture partition
--     written to the bitstream buffer specified in
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@dstBuffer@
--     relative to the offset specified in
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@dstBufferOffset@.
--
-- -   'VIDEO_ENCODE_PER_PARTITION_FEEDBACK_BITSTREAM_BYTES_WRITTEN_BIT_KHR'
--     specifies that queries managed by the pool will capture the number
--     of bytes written by the video encode operation for the corresponding
--     picture partition to the bitstream buffer specified in
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@dstBuffer@.
--
-- The bitstream offsets reported for subsequent picture partitions are
-- always monotonically increasing and the bitstream buffer ranges
-- corresponding to individual picture partitions do not overlap.
--
-- The bitstream range corresponding to the entire frame, as reported
-- through the
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_BITSTREAM_BUFFER_OFFSET_BIT_KHR'
-- and
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_FEEDBACK_BITSTREAM_BYTES_WRITTEN_BIT_KHR'
-- feedback values may contain additional data such as frame headers. In
-- addition, certain implementations or video compression standards may
-- have additional payloads in between subsequent picture partitions. For
-- example, AV1 bitstreams contain the @tile_size_minus_1@ syntax element
-- in between subsequent tiles that are not part of the actual tile data.
-- Therefore the specification only guarantees monotonically increasing
-- offsets and non-overlapping ranges for picture partitions but does not
-- guarantee that the picture partition ranges are tightly packed or that
-- the union of the picture partition ranges covers the entire range of the
-- bitstream output.
--
-- When retrieving the results of video encode feedback queries with per
-- picture partition video encode feedback values, the values corresponding
-- to each enabled per picture partition video encode feedback are written
-- for each encoded picture partition in the order of the bits defined
-- above, in picture-partition-major order.
--
-- If the video encode operation results in more encoded picture partitions
-- than the @maxPerPartitionFeedbackEntries@ specified in the
-- 'QueryPoolVideoEncodePerPartitionFeedbackCreateInfoKHR' structure the
-- query pool was created with, then the per picture partition feedback
-- values corresponding to additional picture partitions are not available
-- for retrieval.
--
-- If the per picture partition feedback status is negative, then all other
-- per partition feedback values corresponding to that picture partition
-- will be undefined. Specifically, implementations /may/ report a per
-- picture partition feedback status of
-- 'Vulkan.Extensions.VK_KHR_video_queue.QUERY_RESULT_STATUS_INSUFFICIENT_BITSTREAM_BUFFER_RANGE_KHR'
-- for the picture partition(s) whose encoded bitstream data no longer fit
-- into the destination video bitstream buffer range.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_feedback2 VK_KHR_video_encode_feedback2>,
-- 'VideoEncodePerPartitionFeedbackFlagsKHR'
newtype VideoEncodePerPartitionFeedbackFlagBitsKHR = VideoEncodePerPartitionFeedbackFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodePerPartitionFeedbackFlagBitsKHR" "VK_VIDEO_ENCODE_PER_PARTITION_FEEDBACK_STATUS_BIT_KHR"
pattern VIDEO_ENCODE_PER_PARTITION_FEEDBACK_STATUS_BIT_KHR = VideoEncodePerPartitionFeedbackFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodePerPartitionFeedbackFlagBitsKHR" "VK_VIDEO_ENCODE_PER_PARTITION_FEEDBACK_BITSTREAM_BUFFER_OFFSET_BIT_KHR"
pattern VIDEO_ENCODE_PER_PARTITION_FEEDBACK_BITSTREAM_BUFFER_OFFSET_BIT_KHR = VideoEncodePerPartitionFeedbackFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodePerPartitionFeedbackFlagBitsKHR" "VK_VIDEO_ENCODE_PER_PARTITION_FEEDBACK_BITSTREAM_BYTES_WRITTEN_BIT_KHR"
pattern VIDEO_ENCODE_PER_PARTITION_FEEDBACK_BITSTREAM_BYTES_WRITTEN_BIT_KHR = VideoEncodePerPartitionFeedbackFlagBitsKHR 0x00000004

conNameVideoEncodePerPartitionFeedbackFlagBitsKHR :: String
conNameVideoEncodePerPartitionFeedbackFlagBitsKHR = "VideoEncodePerPartitionFeedbackFlagBitsKHR"

enumPrefixVideoEncodePerPartitionFeedbackFlagBitsKHR :: String
enumPrefixVideoEncodePerPartitionFeedbackFlagBitsKHR = "VIDEO_ENCODE_PER_PARTITION_FEEDBACK_"

showTableVideoEncodePerPartitionFeedbackFlagBitsKHR :: [(VideoEncodePerPartitionFeedbackFlagBitsKHR, String)]
showTableVideoEncodePerPartitionFeedbackFlagBitsKHR =
  [
    ( VIDEO_ENCODE_PER_PARTITION_FEEDBACK_STATUS_BIT_KHR
    , "STATUS_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_PER_PARTITION_FEEDBACK_BITSTREAM_BUFFER_OFFSET_BIT_KHR
    , "BITSTREAM_BUFFER_OFFSET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_PER_PARTITION_FEEDBACK_BITSTREAM_BYTES_WRITTEN_BIT_KHR
    , "BITSTREAM_BYTES_WRITTEN_BIT_KHR"
    )
  ]

instance Show VideoEncodePerPartitionFeedbackFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodePerPartitionFeedbackFlagBitsKHR
      showTableVideoEncodePerPartitionFeedbackFlagBitsKHR
      conNameVideoEncodePerPartitionFeedbackFlagBitsKHR
      (\(VideoEncodePerPartitionFeedbackFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodePerPartitionFeedbackFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodePerPartitionFeedbackFlagBitsKHR
      showTableVideoEncodePerPartitionFeedbackFlagBitsKHR
      conNameVideoEncodePerPartitionFeedbackFlagBitsKHR
      VideoEncodePerPartitionFeedbackFlagBitsKHR

type KHR_VIDEO_ENCODE_FEEDBACK_2_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_KHR_VIDEO_ENCODE_FEEDBACK_2_SPEC_VERSION"
pattern KHR_VIDEO_ENCODE_FEEDBACK_2_SPEC_VERSION :: forall a . Integral a => a
pattern KHR_VIDEO_ENCODE_FEEDBACK_2_SPEC_VERSION = 1


type KHR_VIDEO_ENCODE_FEEDBACK_2_EXTENSION_NAME = "VK_KHR_video_encode_feedback2"

-- No documentation found for TopLevel "VK_KHR_VIDEO_ENCODE_FEEDBACK_2_EXTENSION_NAME"
pattern KHR_VIDEO_ENCODE_FEEDBACK_2_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern KHR_VIDEO_ENCODE_FEEDBACK_2_EXTENSION_NAME = "VK_KHR_video_encode_feedback2"

