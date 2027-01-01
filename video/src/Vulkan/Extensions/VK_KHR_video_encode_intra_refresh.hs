{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_encode_intra_refresh - device extension
--
-- = VK_KHR_video_encode_intra_refresh
--
-- [__Name String__]
--     @VK_KHR_video_encode_intra_refresh@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     553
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
-- [__API Interactions__]
--
--     -   Interacts with VK_KHR_video_encode_av1
--
--     -   Interacts with VK_KHR_video_encode_h264
--
--     -   Interacts with VK_KHR_video_encode_h265
--
-- [__Contact__]
--
--     -   Ahmed Abdelkhalek
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_encode_intra_refresh] @aabdelkh%0A*Here describe the issue or question you have about the VK_KHR_video_encode_intra_refresh extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_encode_intra_refresh.adoc VK_KHR_video_encode_intra_refresh>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2025-03-28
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
--     -   Srinath Kumarapuram, NVIDIA
--
--     -   Tony Zlatinski, NVIDIA
--
--     -   Ping Liu, Intel
--
--     -   Daniel Rakos, RasterGrid
--
--     -   Lynne Iribarren, Independent
--
-- == Description
--
-- This extension builds upon the @VK_KHR_video_encode_queue@ extension by
-- enabling the application to perform intra refresh in video encode
-- operations.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoEncodeIntraRefreshCapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR':
--
--     -   'VideoEncodeIntraRefreshInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR':
--
--     -   'VideoReferenceIntraRefreshInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR':
--
--     -   'VideoEncodeSessionIntraRefreshCreateInfoKHR'
--
-- == New Enums
--
-- -   'VideoEncodeIntraRefreshModeFlagBitsKHR'
--
-- == New Bitmasks
--
-- -   'VideoEncodeIntraRefreshModeFlagsKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_ENCODE_INTRA_REFRESH_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_ENCODE_INTRA_REFRESH_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_INTRA_REFRESH_FEATURES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_INTRA_REFRESH_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_INTRA_REFRESH_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_INTRA_REFRESH_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_REFERENCE_INTRA_REFRESH_INFO_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_INTRA_REFRESH_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilityFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_av1.VIDEO_ENCODE_AV1_CAPABILITY_COMPOUND_PREDICTION_INTRA_REFRESH_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilityFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_h264.VIDEO_ENCODE_H264_CAPABILITY_B_PICTURE_INTRA_REFRESH_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilityFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_h265.VIDEO_ENCODE_H265_CAPABILITY_B_PICTURE_INTRA_REFRESH_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2025-03-28 (Daniel Rakos)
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
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_encode_intra_refresh Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_encode_intra_refresh  ( VideoEncodeIntraRefreshCapabilitiesKHR(..)
                                                            , VideoEncodeSessionIntraRefreshCreateInfoKHR(..)
                                                            , VideoEncodeIntraRefreshInfoKHR(..)
                                                            , VideoReferenceIntraRefreshInfoKHR(..)
                                                            , PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR(..)
                                                            , VideoEncodeIntraRefreshModeFlagsKHR
                                                            , VideoEncodeIntraRefreshModeFlagBitsKHR( VIDEO_ENCODE_INTRA_REFRESH_MODE_NONE_KHR
                                                                                                    , VIDEO_ENCODE_INTRA_REFRESH_MODE_PER_PICTURE_PARTITION_BIT_KHR
                                                                                                    , VIDEO_ENCODE_INTRA_REFRESH_MODE_BLOCK_BASED_BIT_KHR
                                                                                                    , VIDEO_ENCODE_INTRA_REFRESH_MODE_BLOCK_ROW_BASED_BIT_KHR
                                                                                                    , VIDEO_ENCODE_INTRA_REFRESH_MODE_BLOCK_COLUMN_BASED_BIT_KHR
                                                                                                    , ..
                                                                                                    )
                                                            , KHR_VIDEO_ENCODE_INTRA_REFRESH_SPEC_VERSION
                                                            , pattern KHR_VIDEO_ENCODE_INTRA_REFRESH_SPEC_VERSION
                                                            , KHR_VIDEO_ENCODE_INTRA_REFRESH_EXTENSION_NAME
                                                            , pattern KHR_VIDEO_ENCODE_INTRA_REFRESH_EXTENSION_NAME
                                                            , VideoEncodeFlagBitsKHR(..)
                                                            , VideoEncodeFlagsKHR
                                                            , VideoEncodeH264CapabilityFlagBitsKHR(..)
                                                            , VideoEncodeH264CapabilityFlagsKHR
                                                            , VideoEncodeH265CapabilityFlagBitsKHR(..)
                                                            , VideoEncodeH265CapabilityFlagsKHR
                                                            , VideoEncodeAV1CapabilityFlagBitsKHR(..)
                                                            , VideoEncodeAV1CapabilityFlagsKHR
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
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_INTRA_REFRESH_FEATURES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_INTRA_REFRESH_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_INTRA_REFRESH_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_INTRA_REFRESH_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_REFERENCE_INTRA_REFRESH_INFO_KHR))
import Vulkan.Extensions.VK_KHR_video_encode_av1 (VideoEncodeAV1CapabilityFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_encode_av1 (VideoEncodeAV1CapabilityFlagsKHR)
import Vulkan.Extensions.VK_KHR_video_encode_queue (VideoEncodeFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_encode_queue (VideoEncodeFlagsKHR)
import Vulkan.Extensions.VK_KHR_video_encode_h264 (VideoEncodeH264CapabilityFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_encode_h264 (VideoEncodeH264CapabilityFlagsKHR)
import Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265CapabilityFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265CapabilityFlagsKHR)
-- | VkVideoEncodeIntraRefreshCapabilitiesKHR - Structure describing video
-- encode intra refresh capabilities for a video profile
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_intra_refresh VK_KHR_video_encode_intra_refresh>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeIntraRefreshModeFlagsKHR'
data VideoEncodeIntraRefreshCapabilitiesKHR = VideoEncodeIntraRefreshCapabilitiesKHR
  { -- | @intraRefreshModes@ is a bitmask of
    -- 'VideoEncodeIntraRefreshModeFlagBitsKHR' values indicating the set of
    -- supported
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-modes intra refresh modes>.
    intraRefreshModes :: VideoEncodeIntraRefreshModeFlagsKHR
  , -- | @maxIntraRefreshCycleDuration@ specifies the maximum supported
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-cycle-duration intra refresh cycle duration>.
    maxIntraRefreshCycleDuration :: Word32
  , -- | @maxIntraRefreshActiveReferencePictures@ is the maximum number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#active-reference-pictures active reference pictures>
    -- when encoding pictures with
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh intra refresh>
    -- enabled. This capability indicates additional restrictions beyond the
    -- maximum number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#active-reference-pictures active reference pictures>
    -- supported by the video profile, as reported in
    -- 'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR'::@maxActiveReferencePictures@
    -- and the maximum requested at video session creation time in
    -- 'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'::@maxActiveReferencePictures@.
    maxIntraRefreshActiveReferencePictures :: Word32
  , -- | @partitionIndependentIntraRefreshRegions@ specifies whether the
    -- implementation supports intra refresh regions that are independent of
    -- the picture partitioning used during encoding. If it is
    -- 'Vulkan.Core10.FundamentalTypes.TRUE', then pictures /can/ be encoded
    -- with multiple picture partitions, independent of the used intra refresh
    -- mode. Otherwise, pictures /cannot/ be encoded with multiple picture
    -- partitions with any intra refresh mode other than
    -- 'VIDEO_ENCODE_INTRA_REFRESH_MODE_PER_PICTURE_PARTITION_BIT_KHR'.
    --
    -- This capability is only indicative for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-profile AV1 encode profiles>
    -- and does not impose any restrictions on the application as
    -- implementations may change the application requested picture
    -- partitioning according to implementation-specific restrictions.
    partitionIndependentIntraRefreshRegions :: Bool
  , -- | @nonRectangularIntraRefreshRegions@ specifies whether the implementation
    -- supports non-rectangular intra refresh regions.
    --
    -- If this capability is not supported, then using per picture partition
    -- intra refresh may impose additional restrictions on the number of
    -- picture partitions a picture can be encoded with.
    nonRectangularIntraRefreshRegions :: Bool
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeIntraRefreshCapabilitiesKHR)
#endif
deriving instance Show VideoEncodeIntraRefreshCapabilitiesKHR

instance ToCStruct VideoEncodeIntraRefreshCapabilitiesKHR where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeIntraRefreshCapabilitiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_INTRA_REFRESH_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeIntraRefreshModeFlagsKHR)) (intraRefreshModes)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (maxIntraRefreshCycleDuration)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (maxIntraRefreshActiveReferencePictures)
    poke ((p `plusPtr` 28 :: Ptr Bool32)) (boolToBool32 (partitionIndependentIntraRefreshRegions))
    poke ((p `plusPtr` 32 :: Ptr Bool32)) (boolToBool32 (nonRectangularIntraRefreshRegions))
    f
  cStructSize = 40
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_INTRA_REFRESH_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 28 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 32 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct VideoEncodeIntraRefreshCapabilitiesKHR where
  peekCStruct p = do
    intraRefreshModes <- peek @VideoEncodeIntraRefreshModeFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeIntraRefreshModeFlagsKHR))
    maxIntraRefreshCycleDuration <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    maxIntraRefreshActiveReferencePictures <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    partitionIndependentIntraRefreshRegions <- peek @Bool32 ((p `plusPtr` 28 :: Ptr Bool32))
    nonRectangularIntraRefreshRegions <- peek @Bool32 ((p `plusPtr` 32 :: Ptr Bool32))
    pure $ VideoEncodeIntraRefreshCapabilitiesKHR
             intraRefreshModes
             maxIntraRefreshCycleDuration
             maxIntraRefreshActiveReferencePictures
             (bool32ToBool partitionIndependentIntraRefreshRegions)
             (bool32ToBool nonRectangularIntraRefreshRegions)

instance Storable VideoEncodeIntraRefreshCapabilitiesKHR where
  sizeOf ~_ = 40
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeIntraRefreshCapabilitiesKHR where
  zero = VideoEncodeIntraRefreshCapabilitiesKHR
           zero
           zero
           zero
           zero
           zero


-- | VkVideoEncodeSessionIntraRefreshCreateInfoKHR - Video encode session
-- intra refresh parameters
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeSessionIntraRefreshCreateInfoKHR-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_INTRA_REFRESH_CREATE_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeSessionIntraRefreshCreateInfoKHR-intraRefreshMode-parameter#
--     If @intraRefreshMode@ is not @0@, @intraRefreshMode@ /must/ be a
--     valid 'VideoEncodeIntraRefreshModeFlagBitsKHR' value
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_intra_refresh VK_KHR_video_encode_intra_refresh>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeIntraRefreshModeFlagBitsKHR'
data VideoEncodeSessionIntraRefreshCreateInfoKHR = VideoEncodeSessionIntraRefreshCreateInfoKHR
  { -- | @intraRefreshMode@ is a 'VideoEncodeIntraRefreshModeFlagBitsKHR'
    -- specifying the used
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-modes intra refresh mode>.
    intraRefreshMode :: VideoEncodeIntraRefreshModeFlagBitsKHR }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeSessionIntraRefreshCreateInfoKHR)
#endif
deriving instance Show VideoEncodeSessionIntraRefreshCreateInfoKHR

instance ToCStruct VideoEncodeSessionIntraRefreshCreateInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeSessionIntraRefreshCreateInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_INTRA_REFRESH_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeIntraRefreshModeFlagBitsKHR)) (intraRefreshMode)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_SESSION_INTRA_REFRESH_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    f

instance FromCStruct VideoEncodeSessionIntraRefreshCreateInfoKHR where
  peekCStruct p = do
    intraRefreshMode <- peek @VideoEncodeIntraRefreshModeFlagBitsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeIntraRefreshModeFlagBitsKHR))
    pure $ VideoEncodeSessionIntraRefreshCreateInfoKHR
             intraRefreshMode

instance Storable VideoEncodeSessionIntraRefreshCreateInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeSessionIntraRefreshCreateInfoKHR where
  zero = VideoEncodeSessionIntraRefreshCreateInfoKHR
           zero


-- | VkVideoEncodeIntraRefreshInfoKHR - Structure specifying video encode
-- intra refresh parameters
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_intra_refresh VK_KHR_video_encode_intra_refresh>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeIntraRefreshInfoKHR = VideoEncodeIntraRefreshInfoKHR
  { -- | @intraRefreshCycleDuration@ is the used
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-cycle-duration intra refresh cycle duration>.
    intraRefreshCycleDuration :: Word32
  , -- | @intraRefreshIndex@ is the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh-index intra refresh index>
    -- of the encoded picture.
    intraRefreshIndex :: Word32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeIntraRefreshInfoKHR)
#endif
deriving instance Show VideoEncodeIntraRefreshInfoKHR

instance ToCStruct VideoEncodeIntraRefreshInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeIntraRefreshInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_INTRA_REFRESH_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (intraRefreshCycleDuration)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (intraRefreshIndex)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_INTRA_REFRESH_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeIntraRefreshInfoKHR where
  peekCStruct p = do
    intraRefreshCycleDuration <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    intraRefreshIndex <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    pure $ VideoEncodeIntraRefreshInfoKHR
             intraRefreshCycleDuration intraRefreshIndex

instance Storable VideoEncodeIntraRefreshInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeIntraRefreshInfoKHR where
  zero = VideoEncodeIntraRefreshInfoKHR
           zero
           zero


-- | VkVideoReferenceIntraRefreshInfoKHR - Structure specifying video
-- reference picture intra refresh parameters
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_intra_refresh VK_KHR_video_encode_intra_refresh>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoReferenceIntraRefreshInfoKHR = VideoReferenceIntraRefreshInfoKHR
  { -- | @dirtyIntraRefreshRegions@ is the number of
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-dirty-intra-refresh-regions dirty intra refresh regions>
    -- in the reference picture.
    dirtyIntraRefreshRegions :: Word32 }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoReferenceIntraRefreshInfoKHR)
#endif
deriving instance Show VideoReferenceIntraRefreshInfoKHR

instance ToCStruct VideoReferenceIntraRefreshInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoReferenceIntraRefreshInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_REFERENCE_INTRA_REFRESH_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (dirtyIntraRefreshRegions)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_REFERENCE_INTRA_REFRESH_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoReferenceIntraRefreshInfoKHR where
  peekCStruct p = do
    dirtyIntraRefreshRegions <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    pure $ VideoReferenceIntraRefreshInfoKHR
             dirtyIntraRefreshRegions

instance Storable VideoReferenceIntraRefreshInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoReferenceIntraRefreshInfoKHR where
  zero = VideoReferenceIntraRefreshInfoKHR
           zero


-- | VkPhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR - Structure
-- describing the video encode intra refresh features that can be supported
-- by an implementation
--
-- = Members
--
-- This structure describes the following features:
--
-- = Description
--
-- If the 'PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR' structure is
-- included in the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFeatures2',
-- it is filled in to indicate whether each corresponding feature is
-- supported. If the application wishes to use a
-- 'Vulkan.Core10.Handles.Device' with any features described by
-- 'PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR', it /must/ add an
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_intra_refresh VK_KHR_video_encode_intra_refresh>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR = PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR
  { -- | #features-videoEncodeIntraRefresh# @videoEncodeIntraRefresh@ specifies
    -- that the implementation supports
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh video encode intra refresh>.
    --
    -- Support for @videoEncodeIntraRefresh@ does not indicate that all video
    -- encode profiles support intra refresh. Support for intra refresh for any
    -- specific video encode profile is subject to video-profile-specific
    -- capabilities.
    videoEncodeIntraRefresh :: Bool }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR)
#endif
deriving instance Show PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR

instance Extends PhysicalDeviceFeatures2 PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR

instance ToCStruct PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_INTRA_REFRESH_FEATURES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (videoEncodeIntraRefresh))
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_INTRA_REFRESH_FEATURES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR where
  peekCStruct p = do
    videoEncodeIntraRefresh <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    pure $ PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR
             (bool32ToBool videoEncodeIntraRefresh)

instance Storable PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR where
  zero = PhysicalDeviceVideoEncodeIntraRefreshFeaturesKHR
           zero


type VideoEncodeIntraRefreshModeFlagsKHR = VideoEncodeIntraRefreshModeFlagBitsKHR

-- | VkVideoEncodeIntraRefreshModeFlagBitsKHR - Video encode intra refresh
-- modes
--
-- = Description
--
-- -   'VIDEO_ENCODE_INTRA_REFRESH_MODE_NONE_KHR' specifies that intra
--     refresh /must/ not be used.
--
-- -   'VIDEO_ENCODE_INTRA_REFRESH_MODE_PER_PICTURE_PARTITION_BIT_KHR'
--     specifies the use of /per picture partition intra refresh/. In this
--     mode each intra refresh region i corresponds to the encoded picture
--     partition i.
--
-- -   'VIDEO_ENCODE_INTRA_REFRESH_MODE_BLOCK_BASED_BIT_KHR' specifies the
--     use of any /block-based intra refresh/. In this mode each intra
--     refresh region encompasses a set of coding blocks, independent of
--     encoded picture partitions but without any additional guarantees on
--     the granularity at which the picture is split into intra refresh
--     regions. When using this mode, the set of coding blocks comprising
--     the intra refresh regions and the direction of intra refresh are
--     implementation-defined.
--
-- -   'VIDEO_ENCODE_INTRA_REFRESH_MODE_BLOCK_ROW_BASED_BIT_KHR' specifies
--     the use of /block-row-based intra refresh/. This mode is a
--     block-based intra refresh mode where each intra refresh region
--     encompasses a set of coding block rows.
--
-- -   'VIDEO_ENCODE_INTRA_REFRESH_MODE_BLOCK_COLUMN_BASED_BIT_KHR'
--     specifies the use of /block-column-based intra refresh/. This mode
--     is a block-based intra refresh mode where each intra refresh region
--     encompasses a set of coding block columns.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_intra_refresh VK_KHR_video_encode_intra_refresh>,
-- 'VideoEncodeIntraRefreshModeFlagsKHR',
-- 'VideoEncodeSessionIntraRefreshCreateInfoKHR'
newtype VideoEncodeIntraRefreshModeFlagBitsKHR = VideoEncodeIntraRefreshModeFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeIntraRefreshModeFlagBitsKHR" "VK_VIDEO_ENCODE_INTRA_REFRESH_MODE_NONE_KHR"
pattern VIDEO_ENCODE_INTRA_REFRESH_MODE_NONE_KHR = VideoEncodeIntraRefreshModeFlagBitsKHR 0x00000000

-- No documentation found for Nested "VkVideoEncodeIntraRefreshModeFlagBitsKHR" "VK_VIDEO_ENCODE_INTRA_REFRESH_MODE_PER_PICTURE_PARTITION_BIT_KHR"
pattern VIDEO_ENCODE_INTRA_REFRESH_MODE_PER_PICTURE_PARTITION_BIT_KHR = VideoEncodeIntraRefreshModeFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeIntraRefreshModeFlagBitsKHR" "VK_VIDEO_ENCODE_INTRA_REFRESH_MODE_BLOCK_BASED_BIT_KHR"
pattern VIDEO_ENCODE_INTRA_REFRESH_MODE_BLOCK_BASED_BIT_KHR = VideoEncodeIntraRefreshModeFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeIntraRefreshModeFlagBitsKHR" "VK_VIDEO_ENCODE_INTRA_REFRESH_MODE_BLOCK_ROW_BASED_BIT_KHR"
pattern VIDEO_ENCODE_INTRA_REFRESH_MODE_BLOCK_ROW_BASED_BIT_KHR = VideoEncodeIntraRefreshModeFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoEncodeIntraRefreshModeFlagBitsKHR" "VK_VIDEO_ENCODE_INTRA_REFRESH_MODE_BLOCK_COLUMN_BASED_BIT_KHR"
pattern VIDEO_ENCODE_INTRA_REFRESH_MODE_BLOCK_COLUMN_BASED_BIT_KHR = VideoEncodeIntraRefreshModeFlagBitsKHR 0x00000008

conNameVideoEncodeIntraRefreshModeFlagBitsKHR :: String
conNameVideoEncodeIntraRefreshModeFlagBitsKHR = "VideoEncodeIntraRefreshModeFlagBitsKHR"

enumPrefixVideoEncodeIntraRefreshModeFlagBitsKHR :: String
enumPrefixVideoEncodeIntraRefreshModeFlagBitsKHR = "VIDEO_ENCODE_INTRA_REFRESH_MODE_"

showTableVideoEncodeIntraRefreshModeFlagBitsKHR :: [(VideoEncodeIntraRefreshModeFlagBitsKHR, String)]
showTableVideoEncodeIntraRefreshModeFlagBitsKHR =
  [
    ( VIDEO_ENCODE_INTRA_REFRESH_MODE_NONE_KHR
    , "NONE_KHR"
    )
  ,
    ( VIDEO_ENCODE_INTRA_REFRESH_MODE_PER_PICTURE_PARTITION_BIT_KHR
    , "PER_PICTURE_PARTITION_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_INTRA_REFRESH_MODE_BLOCK_BASED_BIT_KHR
    , "BLOCK_BASED_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_INTRA_REFRESH_MODE_BLOCK_ROW_BASED_BIT_KHR
    , "BLOCK_ROW_BASED_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_INTRA_REFRESH_MODE_BLOCK_COLUMN_BASED_BIT_KHR
    , "BLOCK_COLUMN_BASED_BIT_KHR"
    )
  ]

instance Show VideoEncodeIntraRefreshModeFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeIntraRefreshModeFlagBitsKHR
      showTableVideoEncodeIntraRefreshModeFlagBitsKHR
      conNameVideoEncodeIntraRefreshModeFlagBitsKHR
      (\(VideoEncodeIntraRefreshModeFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeIntraRefreshModeFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeIntraRefreshModeFlagBitsKHR
      showTableVideoEncodeIntraRefreshModeFlagBitsKHR
      conNameVideoEncodeIntraRefreshModeFlagBitsKHR
      VideoEncodeIntraRefreshModeFlagBitsKHR

type KHR_VIDEO_ENCODE_INTRA_REFRESH_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_KHR_VIDEO_ENCODE_INTRA_REFRESH_SPEC_VERSION"
pattern KHR_VIDEO_ENCODE_INTRA_REFRESH_SPEC_VERSION :: forall a . Integral a => a
pattern KHR_VIDEO_ENCODE_INTRA_REFRESH_SPEC_VERSION = 1


type KHR_VIDEO_ENCODE_INTRA_REFRESH_EXTENSION_NAME = "VK_KHR_video_encode_intra_refresh"

-- No documentation found for TopLevel "VK_KHR_VIDEO_ENCODE_INTRA_REFRESH_EXTENSION_NAME"
pattern KHR_VIDEO_ENCODE_INTRA_REFRESH_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern KHR_VIDEO_ENCODE_INTRA_REFRESH_EXTENSION_NAME = "VK_KHR_video_encode_intra_refresh"

