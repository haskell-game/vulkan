{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_encode_quantization_map - device extension
--
-- = VK_KHR_video_encode_quantization_map
--
-- [__Name String__]
--     @VK_KHR_video_encode_quantization_map@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     554
--
-- [__Revision__]
--     2
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>
--     and
--         
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_format_feature_flags2 VK_KHR_format_feature_flags2>
--          or
--         
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.3 Vulkan Version 1.3>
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
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_encode_quantization_map] @aabdelkh%0A*Here describe the issue or question you have about the VK_KHR_video_encode_quantization_map extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_encode_quantization_map.adoc VK_KHR_video_encode_quantization_map>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2024-09-23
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
-- enabling fine grained control of codec-specific quantization parameters
-- in video encode operations.
--
-- More specifically, it adds support for quantization maps:
--
-- -   Quantization delta maps to directly control the relative value of
--     quantization parameter values on a per-block basis for all rate
--     control modes (including when rate control is disabled).
--
-- -   Emphasis maps to indirectly control the relative quantization
--     parameter values on a per-block basis when rate control is not
--     disabled and the rate control mode is not configured to the
--     implementation-defined default mode.
--
-- This extension is to be used in conjunction with other codec specific
-- video encode extensions that specify the codec specific quantization
-- parameters these maps control.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoEncodeQuantizationMapCapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR':
--
--     -   'VideoEncodeQuantizationMapInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoFormatPropertiesKHR':
--
--     -   'VideoFormatQuantizationMapPropertiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR':
--
--     -   'VideoEncodeQuantizationMapSessionParametersCreateInfoKHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoEncodeAV1QuantizationMapCapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoFormatPropertiesKHR':
--
--     -   'VideoFormatAV1QuantizationMapPropertiesKHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoEncodeH264QuantizationMapCapabilitiesKHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoEncodeH265QuantizationMapCapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoFormatPropertiesKHR':
--
--     -   'VideoFormatH265QuantizationMapPropertiesKHR'
--
-- == New Enums
--
-- -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeFlagBitsKHR'
--
-- -   'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateFlagBitsKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_ENCODE_QUANTIZATION_MAP_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_ENCODE_QUANTIZATION_MAP_SPEC_VERSION'
--
-- -   Extending
--     'Vulkan.Core13.Enums.FormatFeatureFlags2.FormatFeatureFlagBits2':
--
--     -   'Vulkan.Core13.Enums.FormatFeatureFlags2.FORMAT_FEATURE_2_VIDEO_ENCODE_EMPHASIS_MAP_BIT_KHR'
--
--     -   'Vulkan.Core13.Enums.FormatFeatureFlags2.FORMAT_FEATURE_2_VIDEO_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.ImageLayout.ImageLayout':
--
--     -   'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_VIDEO_ENCODE_QUANTIZATION_MAP_KHR'
--
-- -   Extending
--     'Vulkan.Core10.Enums.ImageUsageFlagBits.ImageUsageFlagBits':
--
--     -   'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_EMPHASIS_MAP_BIT_KHR'
--
--     -   'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_QUANTIZATION_MAP_FEATURES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_FORMAT_QUANTIZATION_MAP_PROPERTIES_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeCapabilityFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_CAPABILITY_EMPHASIS_MAP_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_CAPABILITY_QUANTIZATION_DELTA_MAP_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_WITH_EMPHASIS_MAP_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_WITH_QUANTIZATION_DELTA_MAP_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_ALLOW_ENCODE_EMPHASIS_MAP_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_ALLOW_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>
-- is supported:
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_QUANTIZATION_MAP_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_FORMAT_AV1_QUANTIZATION_MAP_PROPERTIES_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>
-- is supported:
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H264_QUANTIZATION_MAP_CAPABILITIES_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_h264.VideoEncodeH264CapabilityFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_h264.VIDEO_ENCODE_H264_CAPABILITY_MB_QP_DIFF_WRAPAROUND_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>
-- is supported:
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_H265_QUANTIZATION_MAP_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_FORMAT_H265_QUANTIZATION_MAP_PROPERTIES_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilityFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_h265.VIDEO_ENCODE_H265_CAPABILITY_CU_QP_DIFF_WRAPAROUND_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2024-08-21 (Daniel Rakos)
--
--     -   Internal revisions
--
-- -   Revision 2, 2024-09-23 (Daniel Rakos)
--
--     -   Added interactions with VK_KHR_video_encode_av1
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_encode_quantization_map Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_encode_quantization_map  ( VideoEncodeQuantizationMapCapabilitiesKHR(..)
                                                               , VideoEncodeH264QuantizationMapCapabilitiesKHR(..)
                                                               , VideoEncodeH265QuantizationMapCapabilitiesKHR(..)
                                                               , VideoEncodeAV1QuantizationMapCapabilitiesKHR(..)
                                                               , VideoFormatQuantizationMapPropertiesKHR(..)
                                                               , VideoFormatH265QuantizationMapPropertiesKHR(..)
                                                               , VideoFormatAV1QuantizationMapPropertiesKHR(..)
                                                               , VideoEncodeQuantizationMapInfoKHR(..)
                                                               , VideoEncodeQuantizationMapSessionParametersCreateInfoKHR(..)
                                                               , PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR(..)
                                                               , KHR_VIDEO_ENCODE_QUANTIZATION_MAP_SPEC_VERSION
                                                               , pattern KHR_VIDEO_ENCODE_QUANTIZATION_MAP_SPEC_VERSION
                                                               , KHR_VIDEO_ENCODE_QUANTIZATION_MAP_EXTENSION_NAME
                                                               , pattern KHR_VIDEO_ENCODE_QUANTIZATION_MAP_EXTENSION_NAME
                                                               , VideoSessionCreateFlagBitsKHR(..)
                                                               , VideoSessionCreateFlagsKHR
                                                               , VideoSessionParametersCreateFlagBitsKHR(..)
                                                               , VideoSessionParametersCreateFlagsKHR
                                                               , VideoEncodeFlagBitsKHR(..)
                                                               , VideoEncodeFlagsKHR
                                                               , VideoEncodeCapabilityFlagBitsKHR(..)
                                                               , VideoEncodeCapabilityFlagsKHR
                                                               , VideoEncodeH264CapabilityFlagBitsKHR(..)
                                                               , VideoEncodeH264CapabilityFlagsKHR
                                                               , VideoEncodeH265CapabilityFlagBitsKHR(..)
                                                               , VideoEncodeH265CapabilityFlagsKHR
                                                               , VideoEncodeH265CtbSizeFlagBitsKHR(..)
                                                               , VideoEncodeH265CtbSizeFlagsKHR
                                                               , VideoEncodeAV1SuperblockSizeFlagBitsKHR(..)
                                                               , VideoEncodeAV1SuperblockSizeFlagsKHR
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
import Data.Int (Int32)
import Foreign.Ptr (Ptr)
import Data.Kind (Type)
import Vulkan.Core10.FundamentalTypes (bool32ToBool)
import Vulkan.Core10.FundamentalTypes (boolToBool32)
import Vulkan.Core10.FundamentalTypes (Bool32)
import Vulkan.Core10.Device (DeviceCreateInfo)
import Vulkan.CStruct.Extends (Extends)
import Vulkan.Core10.FundamentalTypes (Extent2D)
import Vulkan.Core10.Handles (ImageView)
import Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2 (PhysicalDeviceFeatures2)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Extensions.VK_KHR_video_encode_av1 (VideoEncodeAV1SuperblockSizeFlagsKHR)
import Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265CtbSizeFlagsKHR)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_QUANTIZATION_MAP_FEATURES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_QUANTIZATION_MAP_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H264_QUANTIZATION_MAP_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_H265_QUANTIZATION_MAP_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_SESSION_PARAMETERS_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_FORMAT_AV1_QUANTIZATION_MAP_PROPERTIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_FORMAT_H265_QUANTIZATION_MAP_PROPERTIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_FORMAT_QUANTIZATION_MAP_PROPERTIES_KHR))
import Vulkan.Extensions.VK_KHR_video_encode_av1 (VideoEncodeAV1SuperblockSizeFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_encode_queue (VideoEncodeCapabilityFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_encode_queue (VideoEncodeCapabilityFlagsKHR)
import Vulkan.Extensions.VK_KHR_video_encode_queue (VideoEncodeFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_encode_queue (VideoEncodeFlagsKHR)
import Vulkan.Extensions.VK_KHR_video_encode_h264 (VideoEncodeH264CapabilityFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_encode_h264 (VideoEncodeH264CapabilityFlagsKHR)
import Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265CapabilityFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265CapabilityFlagsKHR)
import Vulkan.Extensions.VK_KHR_video_encode_h265 (VideoEncodeH265CtbSizeFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoSessionCreateFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoSessionCreateFlagsKHR)
import Vulkan.Extensions.VK_KHR_video_queue (VideoSessionParametersCreateFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoSessionParametersCreateFlagsKHR)
-- | VkVideoEncodeQuantizationMapCapabilitiesKHR - Structure describing video
-- encode quantization map capabilities for a video profile
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_quantization_map VK_KHR_video_encode_quantization_map>,
-- 'Vulkan.Core10.FundamentalTypes.Extent2D',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeQuantizationMapCapabilitiesKHR = VideoEncodeQuantizationMapCapabilitiesKHR
  { -- | @maxQuantizationMapExtent@ indicates the maximum supported width and
    -- height of quantization maps.
    maxQuantizationMapExtent :: Extent2D }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeQuantizationMapCapabilitiesKHR)
#endif
deriving instance Show VideoEncodeQuantizationMapCapabilitiesKHR

instance ToCStruct VideoEncodeQuantizationMapCapabilitiesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeQuantizationMapCapabilitiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Extent2D)) (maxQuantizationMapExtent)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Extent2D)) (zero)
    f

instance FromCStruct VideoEncodeQuantizationMapCapabilitiesKHR where
  peekCStruct p = do
    maxQuantizationMapExtent <- peekCStruct @Extent2D ((p `plusPtr` 16 :: Ptr Extent2D))
    pure $ VideoEncodeQuantizationMapCapabilitiesKHR
             maxQuantizationMapExtent

instance Storable VideoEncodeQuantizationMapCapabilitiesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeQuantizationMapCapabilitiesKHR where
  zero = VideoEncodeQuantizationMapCapabilitiesKHR
           zero


-- | VkVideoEncodeH264QuantizationMapCapabilitiesKHR - Structure describing
-- H.264 encode quantization map capabilities
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h264 VK_KHR_video_encode_h264>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_quantization_map VK_KHR_video_encode_quantization_map>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeH264QuantizationMapCapabilitiesKHR = VideoEncodeH264QuantizationMapCapabilitiesKHR
  { -- | @minQpDelta@ indicates the minimum QP delta value supported for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-qp-delta-map H.264 QP delta maps>.
    minQpDelta :: Int32
  , -- | @maxQpDelta@ indicates the maximum QP delta value supported for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h264-qp-delta-map H.264 QP delta maps>.
    maxQpDelta :: Int32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH264QuantizationMapCapabilitiesKHR)
#endif
deriving instance Show VideoEncodeH264QuantizationMapCapabilitiesKHR

instance ToCStruct VideoEncodeH264QuantizationMapCapabilitiesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH264QuantizationMapCapabilitiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_QUANTIZATION_MAP_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Int32)) (minQpDelta)
    poke ((p `plusPtr` 20 :: Ptr Int32)) (maxQpDelta)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H264_QUANTIZATION_MAP_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Int32)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Int32)) (zero)
    f

instance FromCStruct VideoEncodeH264QuantizationMapCapabilitiesKHR where
  peekCStruct p = do
    minQpDelta <- peek @Int32 ((p `plusPtr` 16 :: Ptr Int32))
    maxQpDelta <- peek @Int32 ((p `plusPtr` 20 :: Ptr Int32))
    pure $ VideoEncodeH264QuantizationMapCapabilitiesKHR
             minQpDelta maxQpDelta

instance Storable VideoEncodeH264QuantizationMapCapabilitiesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH264QuantizationMapCapabilitiesKHR where
  zero = VideoEncodeH264QuantizationMapCapabilitiesKHR
           zero
           zero


-- | VkVideoEncodeH265QuantizationMapCapabilitiesKHR - Structure describing
-- H.265 encode quantization map capabilities
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_quantization_map VK_KHR_video_encode_quantization_map>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeH265QuantizationMapCapabilitiesKHR = VideoEncodeH265QuantizationMapCapabilitiesKHR
  { -- | @minQpDelta@ indicates the minimum QP delta value supported for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-qp-delta-map H.265 QP delta maps>.
    minQpDelta :: Int32
  , -- | @maxQpDelta@ indicates the maximum QP delta value supported for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-h265-qp-delta-map H.265 QP delta maps>.
    maxQpDelta :: Int32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeH265QuantizationMapCapabilitiesKHR)
#endif
deriving instance Show VideoEncodeH265QuantizationMapCapabilitiesKHR

instance ToCStruct VideoEncodeH265QuantizationMapCapabilitiesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeH265QuantizationMapCapabilitiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_QUANTIZATION_MAP_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Int32)) (minQpDelta)
    poke ((p `plusPtr` 20 :: Ptr Int32)) (maxQpDelta)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_H265_QUANTIZATION_MAP_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Int32)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Int32)) (zero)
    f

instance FromCStruct VideoEncodeH265QuantizationMapCapabilitiesKHR where
  peekCStruct p = do
    minQpDelta <- peek @Int32 ((p `plusPtr` 16 :: Ptr Int32))
    maxQpDelta <- peek @Int32 ((p `plusPtr` 20 :: Ptr Int32))
    pure $ VideoEncodeH265QuantizationMapCapabilitiesKHR
             minQpDelta maxQpDelta

instance Storable VideoEncodeH265QuantizationMapCapabilitiesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeH265QuantizationMapCapabilitiesKHR where
  zero = VideoEncodeH265QuantizationMapCapabilitiesKHR
           zero
           zero


-- | VkVideoEncodeAV1QuantizationMapCapabilitiesKHR - Structure describing
-- AV1 encode quantization map capabilities
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_quantization_map VK_KHR_video_encode_quantization_map>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeAV1QuantizationMapCapabilitiesKHR = VideoEncodeAV1QuantizationMapCapabilitiesKHR
  { -- | @minQIndexDelta@ indicates the minimum quantizer index delta value
    -- supported for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-qindex-delta-map AV1 quantizer index delta maps>.
    minQIndexDelta :: Int32
  , -- | @maxQIndexDelta@ indicates the maximum quantizer index delta value
    -- supported for
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-qindex-delta-map AV1 quantizer index delta maps>.
    maxQIndexDelta :: Int32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeAV1QuantizationMapCapabilitiesKHR)
#endif
deriving instance Show VideoEncodeAV1QuantizationMapCapabilitiesKHR

instance ToCStruct VideoEncodeAV1QuantizationMapCapabilitiesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeAV1QuantizationMapCapabilitiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_QUANTIZATION_MAP_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Int32)) (minQIndexDelta)
    poke ((p `plusPtr` 20 :: Ptr Int32)) (maxQIndexDelta)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_QUANTIZATION_MAP_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Int32)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Int32)) (zero)
    f

instance FromCStruct VideoEncodeAV1QuantizationMapCapabilitiesKHR where
  peekCStruct p = do
    minQIndexDelta <- peek @Int32 ((p `plusPtr` 16 :: Ptr Int32))
    maxQIndexDelta <- peek @Int32 ((p `plusPtr` 20 :: Ptr Int32))
    pure $ VideoEncodeAV1QuantizationMapCapabilitiesKHR
             minQIndexDelta maxQIndexDelta

instance Storable VideoEncodeAV1QuantizationMapCapabilitiesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeAV1QuantizationMapCapabilitiesKHR where
  zero = VideoEncodeAV1QuantizationMapCapabilitiesKHR
           zero
           zero


-- | VkVideoFormatQuantizationMapPropertiesKHR - Structure describing
-- quantization map properties
--
-- = Description
--
-- The values returned in this structure are only defined if the allowed
-- image usage flags returned in
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoFormatPropertiesKHR'::@imageUsageFlags@
-- for this video format include
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
-- or
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_EMPHASIS_MAP_BIT_KHR'.
--
-- Implementations /may/ support multiple quantization map texel sizes for
-- a particular video format which is indicated by
-- 'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoFormatPropertiesKHR'
-- returning multiple entries with different @quantizationMapTexelSize@
-- values.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoFormatPropertiesKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_quantization_map VK_KHR_video_encode_quantization_map>,
-- 'Vulkan.Core10.FundamentalTypes.Extent2D',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoFormatQuantizationMapPropertiesKHR = VideoFormatQuantizationMapPropertiesKHR
  { -- | @quantizationMapTexelSize@ indicates the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quantization-map-texel-size quantization map texel size>
    -- of the video format, i.e. the number of pixels corresponding to each
    -- quantization map texel.
    quantizationMapTexelSize :: Extent2D }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoFormatQuantizationMapPropertiesKHR)
#endif
deriving instance Show VideoFormatQuantizationMapPropertiesKHR

instance ToCStruct VideoFormatQuantizationMapPropertiesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoFormatQuantizationMapPropertiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_FORMAT_QUANTIZATION_MAP_PROPERTIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Extent2D)) (quantizationMapTexelSize)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_FORMAT_QUANTIZATION_MAP_PROPERTIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Extent2D)) (zero)
    f

instance FromCStruct VideoFormatQuantizationMapPropertiesKHR where
  peekCStruct p = do
    quantizationMapTexelSize <- peekCStruct @Extent2D ((p `plusPtr` 16 :: Ptr Extent2D))
    pure $ VideoFormatQuantizationMapPropertiesKHR
             quantizationMapTexelSize

instance Storable VideoFormatQuantizationMapPropertiesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoFormatQuantizationMapPropertiesKHR where
  zero = VideoFormatQuantizationMapPropertiesKHR
           zero


-- | VkVideoFormatH265QuantizationMapPropertiesKHR - Structure describing
-- H.265 quantization map properties
--
-- = Description
--
-- The values returned in this structure are only defined if the allowed
-- image usage flags returned in
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoFormatPropertiesKHR'::@imageUsageFlags@
-- for this video format include
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
-- or
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_EMPHASIS_MAP_BIT_KHR'.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoFormatPropertiesKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_h265 VK_KHR_video_encode_h265>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_quantization_map VK_KHR_video_encode_quantization_map>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CtbSizeFlagsKHR'
data VideoFormatH265QuantizationMapPropertiesKHR = VideoFormatH265QuantizationMapPropertiesKHR
  { -- | @compatibleCtbSizes@ is a bitmask of
    -- 'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CtbSizeFlagBitsKHR'
    -- indicating the CTB sizes that quantization maps using this video format
    -- are compatible with.
    --
    -- The value of @compatibleCtbSizes@ does not limit the use of the specific
    -- quantization map format, but does limit the implementation in being able
    -- to encode pictures with CTB sizes not included in @compatibleCtbSizes@
    -- but otherwise supported by the used video profile, as indicated by
    -- 'Vulkan.Extensions.VK_KHR_video_encode_h265.VideoEncodeH265CapabilitiesKHR'::@ctbSizes@.
    -- In particular, using smaller
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quantization-map-texel-size quantization map texel sizes>
    -- may prevent implementations from encoding with larger CTB sizes which
    -- may have a negative impact on the efficiency of the encoder.
    compatibleCtbSizes :: VideoEncodeH265CtbSizeFlagsKHR }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoFormatH265QuantizationMapPropertiesKHR)
#endif
deriving instance Show VideoFormatH265QuantizationMapPropertiesKHR

instance ToCStruct VideoFormatH265QuantizationMapPropertiesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoFormatH265QuantizationMapPropertiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_FORMAT_H265_QUANTIZATION_MAP_PROPERTIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeH265CtbSizeFlagsKHR)) (compatibleCtbSizes)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_FORMAT_H265_QUANTIZATION_MAP_PROPERTIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeH265CtbSizeFlagsKHR)) (zero)
    f

instance FromCStruct VideoFormatH265QuantizationMapPropertiesKHR where
  peekCStruct p = do
    compatibleCtbSizes <- peek @VideoEncodeH265CtbSizeFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeH265CtbSizeFlagsKHR))
    pure $ VideoFormatH265QuantizationMapPropertiesKHR
             compatibleCtbSizes

instance Storable VideoFormatH265QuantizationMapPropertiesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoFormatH265QuantizationMapPropertiesKHR where
  zero = VideoFormatH265QuantizationMapPropertiesKHR
           zero


-- | VkVideoFormatAV1QuantizationMapPropertiesKHR - Structure describing AV1
-- quantization map properties
--
-- = Description
--
-- The values returned in this structure are only defined if the allowed
-- image usage flags returned in
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoFormatPropertiesKHR'::@imageUsageFlags@
-- for this video format include
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
-- or
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.IMAGE_USAGE_VIDEO_ENCODE_EMPHASIS_MAP_BIT_KHR'.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoFormatPropertiesKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_quantization_map VK_KHR_video_encode_quantization_map>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1SuperblockSizeFlagsKHR'
data VideoFormatAV1QuantizationMapPropertiesKHR = VideoFormatAV1QuantizationMapPropertiesKHR
  { -- | @compatibleSuperblockSizes@ is a bitmask of
    -- 'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1SuperblockSizeFlagBitsKHR'
    -- indicating the AV1 superblock sizes that quantization maps using this
    -- video format are compatible with.
    --
    -- The value of @compatibleSuperblockSizes@ does not limit the use of the
    -- specific quantization map format, but does limit the implementation in
    -- being able to encode pictures with superblock sizes not included in
    -- @compatibleSuperblockSizes@ but otherwise supported by the used video
    -- profile, as indicated by
    -- 'Vulkan.Extensions.VK_KHR_video_encode_av1.VideoEncodeAV1CapabilitiesKHR'::@superblockSizes@.
    -- In particular, using smaller
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quantization-map-texel-size quantization map texel sizes>
    -- may prevent implementations from encoding with larger superblock sizes
    -- which may have a negative impact on the efficiency of the encoder.
    compatibleSuperblockSizes :: VideoEncodeAV1SuperblockSizeFlagsKHR }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoFormatAV1QuantizationMapPropertiesKHR)
#endif
deriving instance Show VideoFormatAV1QuantizationMapPropertiesKHR

instance ToCStruct VideoFormatAV1QuantizationMapPropertiesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoFormatAV1QuantizationMapPropertiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_FORMAT_AV1_QUANTIZATION_MAP_PROPERTIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeAV1SuperblockSizeFlagsKHR)) (compatibleSuperblockSizes)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_FORMAT_AV1_QUANTIZATION_MAP_PROPERTIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeAV1SuperblockSizeFlagsKHR)) (zero)
    f

instance FromCStruct VideoFormatAV1QuantizationMapPropertiesKHR where
  peekCStruct p = do
    compatibleSuperblockSizes <- peek @VideoEncodeAV1SuperblockSizeFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeAV1SuperblockSizeFlagsKHR))
    pure $ VideoFormatAV1QuantizationMapPropertiesKHR
             compatibleSuperblockSizes

instance Storable VideoFormatAV1QuantizationMapPropertiesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoFormatAV1QuantizationMapPropertiesKHR where
  zero = VideoFormatAV1QuantizationMapPropertiesKHR
           zero


-- | VkVideoEncodeQuantizationMapInfoKHR - Structure specifying quantization
-- map information to use for video encode operations
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeQuantizationMapInfoKHR-quantizationMapExtent-10352#
--     @quantizationMapExtent.width@ /must/ be less than or equal to the
--     width of @quantizationMap@
--
-- -   #VUID-VkVideoEncodeQuantizationMapInfoKHR-quantizationMapExtent-10353#
--     @quantizationMapExtent.height@ /must/ be less than or equal to the
--     height of @quantizationMap@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeQuantizationMapInfoKHR-sType-sType# @sType@
--     /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeQuantizationMapInfoKHR-quantizationMap-parameter#
--     If @quantizationMap@ is not
--     'Vulkan.Core10.APIConstants.NULL_HANDLE', @quantizationMap@ /must/
--     be a valid 'Vulkan.Core10.Handles.ImageView' handle
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_quantization_map VK_KHR_video_encode_quantization_map>,
-- 'Vulkan.Core10.FundamentalTypes.Extent2D',
-- 'Vulkan.Core10.Handles.ImageView',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeQuantizationMapInfoKHR = VideoEncodeQuantizationMapInfoKHR
  { -- | @quantizationMap@ specifies the image view to use as the quantization
    -- map.
    quantizationMap :: ImageView
  , -- | @quantizationMapExtent@ specifies the extent of the image subregion of
    -- @quantizationMap@ to use as the quantization map starting at offset
    -- (0,0).
    quantizationMapExtent :: Extent2D
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeQuantizationMapInfoKHR)
#endif
deriving instance Show VideoEncodeQuantizationMapInfoKHR

instance ToCStruct VideoEncodeQuantizationMapInfoKHR where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeQuantizationMapInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr ImageView)) (quantizationMap)
    poke ((p `plusPtr` 24 :: Ptr Extent2D)) (quantizationMapExtent)
    f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 24 :: Ptr Extent2D)) (zero)
    f

instance FromCStruct VideoEncodeQuantizationMapInfoKHR where
  peekCStruct p = do
    quantizationMap <- peek @ImageView ((p `plusPtr` 16 :: Ptr ImageView))
    quantizationMapExtent <- peekCStruct @Extent2D ((p `plusPtr` 24 :: Ptr Extent2D))
    pure $ VideoEncodeQuantizationMapInfoKHR
             quantizationMap quantizationMapExtent

instance Storable VideoEncodeQuantizationMapInfoKHR where
  sizeOf ~_ = 32
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeQuantizationMapInfoKHR where
  zero = VideoEncodeQuantizationMapInfoKHR
           zero
           zero


-- | VkVideoEncodeQuantizationMapSessionParametersCreateInfoKHR - Structure
-- specifying quantization map texel size for video session parameters
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_quantization_map VK_KHR_video_encode_quantization_map>,
-- 'Vulkan.Core10.FundamentalTypes.Extent2D',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeQuantizationMapSessionParametersCreateInfoKHR = VideoEncodeQuantizationMapSessionParametersCreateInfoKHR
  { -- | @quantizationMapTexelSize@ specifies the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quantization-map-texel-size quantization map texel size>
    -- a video session parameters object created with
    -- 'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_PARAMETERS_CREATE_QUANTIZATION_MAP_COMPATIBLE_BIT_KHR'
    -- is compatible with.
    quantizationMapTexelSize :: Extent2D }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeQuantizationMapSessionParametersCreateInfoKHR)
#endif
deriving instance Show VideoEncodeQuantizationMapSessionParametersCreateInfoKHR

instance ToCStruct VideoEncodeQuantizationMapSessionParametersCreateInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeQuantizationMapSessionParametersCreateInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_SESSION_PARAMETERS_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Extent2D)) (quantizationMapTexelSize)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_QUANTIZATION_MAP_SESSION_PARAMETERS_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Extent2D)) (zero)
    f

instance FromCStruct VideoEncodeQuantizationMapSessionParametersCreateInfoKHR where
  peekCStruct p = do
    quantizationMapTexelSize <- peekCStruct @Extent2D ((p `plusPtr` 16 :: Ptr Extent2D))
    pure $ VideoEncodeQuantizationMapSessionParametersCreateInfoKHR
             quantizationMapTexelSize

instance Storable VideoEncodeQuantizationMapSessionParametersCreateInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeQuantizationMapSessionParametersCreateInfoKHR where
  zero = VideoEncodeQuantizationMapSessionParametersCreateInfoKHR
           zero


-- | VkPhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR - Structure
-- describing the video encode quantization map features that can be
-- supported by an implementation
--
-- = Members
--
-- This structure describes the following features:
--
-- = Description
--
-- If the 'PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR' structure
-- is included in the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFeatures2',
-- it is filled in to indicate whether each corresponding feature is
-- supported. If the application wishes to use a
-- 'Vulkan.Core10.Handles.Device' with any features described by
-- 'PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR', it /must/ add an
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_quantization_map VK_KHR_video_encode_quantization_map>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR = PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR
  { -- | #features-videoEncodeQuantizationMap# @videoEncodeQuantizationMap@
    -- indicates that the implementation supports
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quantization-map video encode quantization maps>.
    --
    -- Support for @videoEncodeQuantizationMap@ does not indicate that all
    -- video encode profiles support quantization maps. Support for
    -- quantization maps for any specific video encode profile is subject to
    -- video-profile-specific capabilities.
    videoEncodeQuantizationMap :: Bool }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR)
#endif
deriving instance Show PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR

instance Extends PhysicalDeviceFeatures2 PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR

instance ToCStruct PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_QUANTIZATION_MAP_FEATURES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (videoEncodeQuantizationMap))
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_QUANTIZATION_MAP_FEATURES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR where
  peekCStruct p = do
    videoEncodeQuantizationMap <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    pure $ PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR
             (bool32ToBool videoEncodeQuantizationMap)

instance Storable PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR where
  zero = PhysicalDeviceVideoEncodeQuantizationMapFeaturesKHR
           zero


type KHR_VIDEO_ENCODE_QUANTIZATION_MAP_SPEC_VERSION = 2

-- No documentation found for TopLevel "VK_KHR_VIDEO_ENCODE_QUANTIZATION_MAP_SPEC_VERSION"
pattern KHR_VIDEO_ENCODE_QUANTIZATION_MAP_SPEC_VERSION :: forall a . Integral a => a
pattern KHR_VIDEO_ENCODE_QUANTIZATION_MAP_SPEC_VERSION = 2


type KHR_VIDEO_ENCODE_QUANTIZATION_MAP_EXTENSION_NAME = "VK_KHR_video_encode_quantization_map"

-- No documentation found for TopLevel "VK_KHR_VIDEO_ENCODE_QUANTIZATION_MAP_EXTENSION_NAME"
pattern KHR_VIDEO_ENCODE_QUANTIZATION_MAP_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern KHR_VIDEO_ENCODE_QUANTIZATION_MAP_EXTENSION_NAME = "VK_KHR_video_encode_quantization_map"

