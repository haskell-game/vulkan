{-# language CPP #-}
-- | = Name
--
-- VK_EXT_multisampled_render_to_swapchain - device extension
--
-- = VK_EXT_multisampled_render_to_swapchain
--
-- [__Name String__]
--     @VK_EXT_multisampled_render_to_swapchain@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     617
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_swapchain VK_KHR_swapchain>
--     and
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_multisampled_render_to_single_sampled VK_EXT_multisampled_render_to_single_sampled>
--
-- [__Contact__]
--
--     -   Shahbaz Youssefi
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_EXT_multisampled_render_to_swapchain] @syoussefi%0A*Here describe the issue or question you have about the VK_EXT_multisampled_render_to_swapchain extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_EXT_multisampled_render_to_swapchain.adoc VK_EXT_multisampled_render_to_swapchain>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2025-05-20
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Shahbaz Youssefi, Google
--
--     -   Mike Blumenkrantz, Valve
--
--     -   James Jones, NVIDIA
--
-- == Description
--
-- This extension adds the equivalent of
-- 'Vulkan.Core10.Enums.ImageCreateFlagBits.IMAGE_CREATE_MULTISAMPLED_RENDER_TO_SINGLE_SAMPLED_BIT_EXT'
-- to swapchain create flags such that the functionality of the
-- @VK_EXT_multisampled_render_to_single_sampled@ extension can be used
-- with its images.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_get_surface_capabilities2.SurfaceCapabilities2KHR':
--
--     -   'SwapchainFlagsSurfaceCapabilitiesEXT'
--
-- == New Enum Constants
--
-- -   'EXT_MULTISAMPLED_RENDER_TO_SWAPCHAIN_EXTENSION_NAME'
--
-- -   'EXT_MULTISAMPLED_RENDER_TO_SWAPCHAIN_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_MULTISAMPLED_RENDER_TO_SWAPCHAIN_FEATURES_EXT'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_SWAPCHAIN_FLAGS_SURFACE_CAPABILITIES_EXT'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_swapchain.SwapchainCreateFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_swapchain.SWAPCHAIN_CREATE_MULTISAMPLED_RENDER_TO_SINGLE_SAMPLED_BIT_EXT'
--
-- == Version History
--
-- -   Revision 1, 2025-05-20 (Shahbaz Youssefi)
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_EXT_multisampled_render_to_swapchain Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_EXT_multisampled_render_to_swapchain  ( SwapchainFlagsSurfaceCapabilitiesEXT(..)
                                                                  , PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT(..)
                                                                  , EXT_MULTISAMPLED_RENDER_TO_SWAPCHAIN_SPEC_VERSION
                                                                  , pattern EXT_MULTISAMPLED_RENDER_TO_SWAPCHAIN_SPEC_VERSION
                                                                  , EXT_MULTISAMPLED_RENDER_TO_SWAPCHAIN_EXTENSION_NAME
                                                                  , pattern EXT_MULTISAMPLED_RENDER_TO_SWAPCHAIN_EXTENSION_NAME
                                                                  , SwapchainCreateFlagBitsKHR(..)
                                                                  , SwapchainCreateFlagsKHR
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
import Data.Kind (Type)
import Vulkan.Core10.FundamentalTypes (bool32ToBool)
import Vulkan.Core10.FundamentalTypes (boolToBool32)
import Vulkan.Core10.FundamentalTypes (Bool32)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Extensions.VK_KHR_swapchain (SwapchainCreateFlagsKHR)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_MULTISAMPLED_RENDER_TO_SWAPCHAIN_FEATURES_EXT))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_SWAPCHAIN_FLAGS_SURFACE_CAPABILITIES_EXT))
import Vulkan.Extensions.VK_KHR_swapchain (SwapchainCreateFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_swapchain (SwapchainCreateFlagsKHR)
-- | VkSwapchainFlagsSurfaceCapabilitiesEXT - Structure describing supported
-- swapchain create flags for a surface
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_get_surface_capabilities2.SurfaceCapabilities2KHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_multisampled_render_to_swapchain VK_EXT_multisampled_render_to_swapchain>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'Vulkan.Extensions.VK_KHR_swapchain.SwapchainCreateFlagsKHR'
data SwapchainFlagsSurfaceCapabilitiesEXT = SwapchainFlagsSurfaceCapabilitiesEXT
  { -- | @swapchainSupportedFlags@ is a bitmask of
    -- 'Vulkan.Extensions.VK_KHR_swapchain.SwapchainCreateFlagsKHR'
    -- representing the supported flags in
    -- 'Vulkan.Extensions.VK_KHR_swapchain.SwapchainCreateInfoKHR' when
    -- creating a swapchain for the surface on the specified device. If a
    -- 'Vulkan.Extensions.VK_KHR_surface_maintenance1.SurfacePresentModeKHR'
    -- structure is included in the @pNext@ chain of @pSurfaceInfo@ in
    -- 'Vulkan.Extensions.VK_KHR_get_surface_capabilities2.getPhysicalDeviceSurfaceCapabilities2KHR',
    -- this value represents the supported flags for the specified present mode
    -- and those compatible with it as returned in
    -- 'Vulkan.Extensions.VK_KHR_surface_maintenance1.SurfacePresentModeCompatibilityKHR'.
    swapchainSupportedFlags :: SwapchainCreateFlagsKHR }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (SwapchainFlagsSurfaceCapabilitiesEXT)
#endif
deriving instance Show SwapchainFlagsSurfaceCapabilitiesEXT

instance ToCStruct SwapchainFlagsSurfaceCapabilitiesEXT where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p SwapchainFlagsSurfaceCapabilitiesEXT{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_SWAPCHAIN_FLAGS_SURFACE_CAPABILITIES_EXT)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr SwapchainCreateFlagsKHR)) (swapchainSupportedFlags)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_SWAPCHAIN_FLAGS_SURFACE_CAPABILITIES_EXT)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    f

instance FromCStruct SwapchainFlagsSurfaceCapabilitiesEXT where
  peekCStruct p = do
    swapchainSupportedFlags <- peek @SwapchainCreateFlagsKHR ((p `plusPtr` 16 :: Ptr SwapchainCreateFlagsKHR))
    pure $ SwapchainFlagsSurfaceCapabilitiesEXT
             swapchainSupportedFlags

instance Storable SwapchainFlagsSurfaceCapabilitiesEXT where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero SwapchainFlagsSurfaceCapabilitiesEXT where
  zero = SwapchainFlagsSurfaceCapabilitiesEXT
           zero


-- | VkPhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT - Structure
-- describing whether multisampled rendering to single-sampled attachments
-- is supported on swapchain images
--
-- = Members
--
-- This structure describes the following features:
--
-- = Description
--
-- If the 'PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT'
-- structure is included in the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFeatures2',
-- it is filled in to indicate whether each corresponding feature is
-- supported. If the application wishes to use a
-- 'Vulkan.Core10.Handles.Device' with any features described by
-- 'PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT', it /must/ add
-- an instance of the structure, with the desired feature members set to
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_multisampled_render_to_swapchain VK_EXT_multisampled_render_to_swapchain>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT = PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT
  { -- | #features-multisampledRenderToSwapchain# @multisampledRenderToSwapchain@
    -- indicates that the implementation supports multisampled rendering to
    -- single-sampled render pass attachments referencing swapchain images.
    multisampledRenderToSwapchain :: Bool }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT)
#endif
deriving instance Show PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT

instance ToCStruct PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_MULTISAMPLED_RENDER_TO_SWAPCHAIN_FEATURES_EXT)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (multisampledRenderToSwapchain))
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_MULTISAMPLED_RENDER_TO_SWAPCHAIN_FEATURES_EXT)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT where
  peekCStruct p = do
    multisampledRenderToSwapchain <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    pure $ PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT
             (bool32ToBool multisampledRenderToSwapchain)

instance Storable PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT where
  zero = PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT
           zero


type EXT_MULTISAMPLED_RENDER_TO_SWAPCHAIN_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_EXT_MULTISAMPLED_RENDER_TO_SWAPCHAIN_SPEC_VERSION"
pattern EXT_MULTISAMPLED_RENDER_TO_SWAPCHAIN_SPEC_VERSION :: forall a . Integral a => a
pattern EXT_MULTISAMPLED_RENDER_TO_SWAPCHAIN_SPEC_VERSION = 1


type EXT_MULTISAMPLED_RENDER_TO_SWAPCHAIN_EXTENSION_NAME = "VK_EXT_multisampled_render_to_swapchain"

-- No documentation found for TopLevel "VK_EXT_MULTISAMPLED_RENDER_TO_SWAPCHAIN_EXTENSION_NAME"
pattern EXT_MULTISAMPLED_RENDER_TO_SWAPCHAIN_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern EXT_MULTISAMPLED_RENDER_TO_SWAPCHAIN_EXTENSION_NAME = "VK_EXT_multisampled_render_to_swapchain"

