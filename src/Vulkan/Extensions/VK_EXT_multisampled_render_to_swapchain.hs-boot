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
module Vulkan.Extensions.VK_EXT_multisampled_render_to_swapchain  ( PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT
                                                                  , SwapchainFlagsSurfaceCapabilitiesEXT
                                                                  ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT

instance ToCStruct PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT
instance Show PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT

instance FromCStruct PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT


data SwapchainFlagsSurfaceCapabilitiesEXT

instance ToCStruct SwapchainFlagsSurfaceCapabilitiesEXT
instance Show SwapchainFlagsSurfaceCapabilitiesEXT

instance FromCStruct SwapchainFlagsSurfaceCapabilitiesEXT

