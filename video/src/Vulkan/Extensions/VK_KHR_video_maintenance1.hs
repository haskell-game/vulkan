{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_maintenance1 - device extension
--
-- = VK_KHR_video_maintenance1
--
-- [__Name String__]
--     @VK_KHR_video_maintenance1@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     516
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>
--
-- [__Contact__]
--
--     -   Daniel Rakos
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_maintenance1] @aqnuep%0A*Here describe the issue or question you have about the VK_KHR_video_maintenance1 extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_maintenance1.adoc VK_KHR_video_maintenance1>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2023-07-27
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Ahmed Abdelkhalek, AMD
--
--     -   Aidan Fabius, Lynx
--
--     -   Ping Liu, Intel
--
--     -   Lynne Iribarren, Independent
--
--     -   Srinath Kumarapuram, NVIDIA
--
--     -   Tony Zlatinski, NVIDIA
--
--     -   Daniel Rakos, RasterGrid
--
-- == Description
--
-- @VK_KHR_video_maintenance1@ adds a collection of minor video coding
-- features, none of which would warrant an entire extension of their own.
--
-- The new features are as follows:
--
-- -   Allow creating buffers that can be used in video coding operations,
--     independent of the used video profile, using the new buffer creation
--     flag
--     'Vulkan.Core10.Enums.BufferCreateFlagBits.BUFFER_CREATE_VIDEO_PROFILE_INDEPENDENT_BIT_KHR'.
--
-- -   Allow creating images that can be used as decode output or encode
--     input pictures, independent of the used video profile, using the new
--     image creation flag
--     'Vulkan.Core10.Enums.ImageCreateFlagBits.IMAGE_CREATE_VIDEO_PROFILE_INDEPENDENT_BIT_KHR'.
--
-- -   Allow specifying queries used by video coding operations as part of
--     the video coding command parameters, instead of using begin\/end
--     query when the video session is created using the new video session
--     creation flag
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR'.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceVideoMaintenance1FeaturesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR':
--
--     -   'VideoInlineQueryInfoKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_MAINTENANCE_1_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_MAINTENANCE_1_SPEC_VERSION'
--
-- -   Extending
--     'Vulkan.Core10.Enums.BufferCreateFlagBits.BufferCreateFlagBits':
--
--     -   'Vulkan.Core10.Enums.BufferCreateFlagBits.BUFFER_CREATE_VIDEO_PROFILE_INDEPENDENT_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Core10.Enums.ImageCreateFlagBits.ImageCreateFlagBits':
--
--     -   'Vulkan.Core10.Enums.ImageCreateFlagBits.IMAGE_CREATE_VIDEO_PROFILE_INDEPENDENT_BIT_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_MAINTENANCE_1_FEATURES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_INLINE_QUERY_INFO_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2023-07-27 (Daniel Rakos)
--
--     -   internal revisions
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_maintenance1 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_maintenance1  ( PhysicalDeviceVideoMaintenance1FeaturesKHR(..)
                                                    , VideoInlineQueryInfoKHR(..)
                                                    , KHR_VIDEO_MAINTENANCE_1_SPEC_VERSION
                                                    , pattern KHR_VIDEO_MAINTENANCE_1_SPEC_VERSION
                                                    , KHR_VIDEO_MAINTENANCE_1_EXTENSION_NAME
                                                    , pattern KHR_VIDEO_MAINTENANCE_1_EXTENSION_NAME
                                                    , VideoSessionCreateFlagBitsKHR(..)
                                                    , VideoSessionCreateFlagsKHR
                                                    ) where

import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (FromCStruct(..))
import Vulkan.CStruct (ToCStruct)
import Vulkan.CStruct (ToCStruct(..))
import Vulkan.Zero (Zero(..))
import Data.String (IsString)
import Data.Typeable (Typeable)
import Foreign.Storable (Storable)
import Foreign.Storable (Storable(peek))
import Foreign.Storable (Storable(poke))
import qualified Foreign.Storable (Storable(..))
import GHC.Generics (Generic)
import Foreign.Ptr (Ptr)
import Data.Word (Word32)
import Data.Kind (Type)
import Vulkan.Core10.FundamentalTypes (bool32ToBool)
import Vulkan.Core10.FundamentalTypes (boolToBool32)
import Vulkan.Core10.FundamentalTypes (Bool32)
import Vulkan.Core10.Device (DeviceCreateInfo)
import Vulkan.CStruct.Extends (Extends)
import Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2 (PhysicalDeviceFeatures2)
import Vulkan.Core10.Handles (QueryPool)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_MAINTENANCE_1_FEATURES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_INLINE_QUERY_INFO_KHR))
import Vulkan.Extensions.VK_KHR_video_queue (VideoSessionCreateFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoSessionCreateFlagsKHR)
-- | VkPhysicalDeviceVideoMaintenance1FeaturesKHR - Structure describing the
-- video maintenance features that can be supported by an implementation
--
-- = Members
--
-- This structure describes the following features:
--
-- = Description
--
-- If the 'PhysicalDeviceVideoMaintenance1FeaturesKHR' structure is
-- included in the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFeatures2',
-- it is filled in to indicate whether each corresponding feature is
-- supported. If the application wishes to use a
-- 'Vulkan.Core10.Handles.Device' with any features described by
-- 'PhysicalDeviceVideoMaintenance1FeaturesKHR', it /must/ add an instance
-- of the structure, with the desired feature members set to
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_maintenance1 VK_KHR_video_maintenance1>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data PhysicalDeviceVideoMaintenance1FeaturesKHR = PhysicalDeviceVideoMaintenance1FeaturesKHR
  { -- | #features-videoMaintenance1# @videoMaintenance1@ indicates that the
    -- implementation supports the following:
    --
    -- -   The new buffer creation flag
    --     'Vulkan.Core10.Enums.BufferCreateFlagBits.BUFFER_CREATE_VIDEO_PROFILE_INDEPENDENT_BIT_KHR'.
    --
    -- -   The new image creation flag
    --     'Vulkan.Core10.Enums.ImageCreateFlagBits.IMAGE_CREATE_VIDEO_PROFILE_INDEPENDENT_BIT_KHR'.
    --
    -- -   The new video session creation flag
    --     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_QUERIES_BIT_KHR'.
    videoMaintenance1 :: Bool }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceVideoMaintenance1FeaturesKHR)
#endif
deriving instance Show PhysicalDeviceVideoMaintenance1FeaturesKHR

instance Extends PhysicalDeviceFeatures2 PhysicalDeviceVideoMaintenance1FeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceVideoMaintenance1FeaturesKHR

instance ToCStruct PhysicalDeviceVideoMaintenance1FeaturesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceVideoMaintenance1FeaturesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_MAINTENANCE_1_FEATURES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (videoMaintenance1))
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_MAINTENANCE_1_FEATURES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct PhysicalDeviceVideoMaintenance1FeaturesKHR where
  peekCStruct p = do
    videoMaintenance1 <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    pure $ PhysicalDeviceVideoMaintenance1FeaturesKHR
             (bool32ToBool videoMaintenance1)

instance Storable PhysicalDeviceVideoMaintenance1FeaturesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDeviceVideoMaintenance1FeaturesKHR where
  zero = PhysicalDeviceVideoMaintenance1FeaturesKHR
           zero


-- | VkVideoInlineQueryInfoKHR - Structure specifying inline query
-- information for video coding commands
--
-- = Description
--
-- This structure /can/ be included in the @pNext@ chain of the input
-- parameter structure of video coding commands.
--
-- -   In the @pNext@ chain of the @pDecodeInfo@ parameter of the
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.cmdDecodeVideoKHR'
--     command to execute a query for each video decode operation issued by
--     the command.
--
-- -   In the @pNext@ chain of the @pEncodeInfo@ parameter of the
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.cmdEncodeVideoKHR'
--     command to execute a query for each video encode operation issued by
--     the command.
--
-- == Valid Usage
--
-- -   #VUID-VkVideoInlineQueryInfoKHR-queryPool-08372# If @queryPool@ is
--     not 'Vulkan.Core10.APIConstants.NULL_HANDLE', then @firstQuery@
--     /must/ be less than the number of queries in @queryPool@
--
-- -   #VUID-VkVideoInlineQueryInfoKHR-queryPool-08373# If @queryPool@ is
--     not 'Vulkan.Core10.APIConstants.NULL_HANDLE', then the sum of
--     @firstQuery@ and @queryCount@ /must/ be less than or equal to the
--     number of queries in @queryPool@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoInlineQueryInfoKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_INLINE_QUERY_INFO_KHR'
--
-- -   #VUID-VkVideoInlineQueryInfoKHR-queryPool-parameter# If @queryPool@
--     is not 'Vulkan.Core10.APIConstants.NULL_HANDLE', @queryPool@ /must/
--     be a valid 'Vulkan.Core10.Handles.QueryPool' handle
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structures>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_maintenance1 VK_KHR_video_maintenance1>,
-- 'Vulkan.Core10.Handles.QueryPool',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoInlineQueryInfoKHR = VideoInlineQueryInfoKHR
  { -- | @queryPool@ is 'Vulkan.Core10.APIConstants.NULL_HANDLE' or a valid
    -- handle to a 'Vulkan.Core10.Handles.QueryPool' object that will manage
    -- the results of the queries.
    queryPool :: QueryPool
  , -- | @firstQuery@ is the query index within the query pool that will contain
    -- the query results for the first video coding operation. The query
    -- results of subsequent video coding operations will be contained by
    -- subsequent query indices.
    firstQuery :: Word32
  , -- | @queryCount@ is the number of queries to execute.
    --
    -- In practice, if @queryPool@ is not
    -- 'Vulkan.Core10.APIConstants.NULL_HANDLE', then @queryCount@ will always
    -- have to match the number of video coding operations issued by the video
    -- coding command this structure is specified to, meaning that using inline
    -- queries in a video coding command will always execute a query for each
    -- issued video coding operation.
    queryCount :: Word32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoInlineQueryInfoKHR)
#endif
deriving instance Show VideoInlineQueryInfoKHR

instance ToCStruct VideoInlineQueryInfoKHR where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoInlineQueryInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_INLINE_QUERY_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr QueryPool)) (queryPool)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (firstQuery)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (queryCount)
    f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_INLINE_QUERY_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoInlineQueryInfoKHR where
  peekCStruct p = do
    queryPool <- peek @QueryPool ((p `plusPtr` 16 :: Ptr QueryPool))
    firstQuery <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    queryCount <- peek @Word32 ((p `plusPtr` 28 :: Ptr Word32))
    pure $ VideoInlineQueryInfoKHR
             queryPool firstQuery queryCount

instance Storable VideoInlineQueryInfoKHR where
  sizeOf ~_ = 32
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoInlineQueryInfoKHR where
  zero = VideoInlineQueryInfoKHR
           zero
           zero
           zero


type KHR_VIDEO_MAINTENANCE_1_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_KHR_VIDEO_MAINTENANCE_1_SPEC_VERSION"
pattern KHR_VIDEO_MAINTENANCE_1_SPEC_VERSION :: forall a . Integral a => a
pattern KHR_VIDEO_MAINTENANCE_1_SPEC_VERSION = 1


type KHR_VIDEO_MAINTENANCE_1_EXTENSION_NAME = "VK_KHR_video_maintenance1"

-- No documentation found for TopLevel "VK_KHR_VIDEO_MAINTENANCE_1_EXTENSION_NAME"
pattern KHR_VIDEO_MAINTENANCE_1_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern KHR_VIDEO_MAINTENANCE_1_EXTENSION_NAME = "VK_KHR_video_maintenance1"

