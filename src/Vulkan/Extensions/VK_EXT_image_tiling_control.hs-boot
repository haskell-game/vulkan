{-# language CPP #-}
-- | = Name
--
-- VK_EXT_image_tiling_control - device extension
--
-- = VK_EXT_image_tiling_control
--
-- [__Name String__]
--     @VK_EXT_image_tiling_control@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     688
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Not ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_get_physical_device_properties2 VK_KHR_get_physical_device_properties2>
--     or
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.1 Vulkan Version 1.1>
--
-- [__Contact__]
--
--     -   Noah Fredriks
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_EXT_image_tiling_control] @noahf%0A*Here describe the issue or question you have about the VK_EXT_image_tiling_control extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_EXT_image_tiling_control.adoc VK_EXT_image_tiling_control>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2026-06-19
--
-- [__Interactions and External Dependencies__]
--
--     -   Interacts with
--         <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_maintenance4 VK_KHR_maintenance4>
--
--     -   Interacts with
--         <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_maintenance5 VK_KHR_maintenance5>
--
--     -   Interacts with
--         <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_image_drm_format_modifier VK_EXT_image_drm_format_modifier>
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Noah Fredriks, AMD
--
--     -   Stu Smith, AMD
--
--     -   Tobias Hector, AMD
--
--     -   Hans-Kristian Arntzen, Valve
--
--     -   Ralph Potter, Samsung
--
--     -   James Jones, NVIDIA
--
--     -   Lionel Landwerlin, Intel
--
--     -   Daniel Story, Nintendo
--
-- == Description
--
-- This extension provides per-image selection of optimal tiling
-- arrangements by extending 'Vulkan.Core10.Image.ImageCreateInfo' with
-- 'ImageTilingControlCreateInfoEXT' when multiple arrangements are
-- supported by the implementation.
--
-- 'IMAGE_TILING_CONTROL_DEFAULT_EXT' /can/ be set to use the tiling
-- arrangement that is the same selection as with the
-- 'ImageTilingControlCreateInfoEXT' structure omitted.
--
-- 'IMAGE_TILING_CONTROL_MIN_SIZE_EXT' /can/ be set to minimize memory size
-- requirements with reduced consideration for memory access performance.
--
-- 'IMAGE_TILING_CONTROL_MAX_PERFORMANCE_EXT' /can/ be set to maximize
-- memory access performance with reduced consideration for increases in
-- memory size requirements.
--
-- == New Structures
--
-- -   Extending 'Vulkan.Core10.Image.ImageCreateInfo':
--
--     -   'ImageTilingControlCreateInfoEXT'
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceImageTilingControlFeaturesEXT'
--
-- == New Enums
--
-- -   'ImageTilingControlEXT'
--
-- == New Enum Constants
--
-- -   'EXT_IMAGE_TILING_CONTROL_EXTENSION_NAME'
--
-- -   'EXT_IMAGE_TILING_CONTROL_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_IMAGE_TILING_CONTROL_CREATE_INFO_EXT'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_IMAGE_TILING_CONTROL_FEATURES_EXT'
--
-- == Version History
--
-- -   Revision 1, 2026-06-19 (Noah Fredriks)
--
--     -   Initial revision
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_EXT_image_tiling_control Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_EXT_image_tiling_control  ( ImageTilingControlCreateInfoEXT
                                                      , PhysicalDeviceImageTilingControlFeaturesEXT
                                                      ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data ImageTilingControlCreateInfoEXT

instance ToCStruct ImageTilingControlCreateInfoEXT
instance Show ImageTilingControlCreateInfoEXT

instance FromCStruct ImageTilingControlCreateInfoEXT


data PhysicalDeviceImageTilingControlFeaturesEXT

instance ToCStruct PhysicalDeviceImageTilingControlFeaturesEXT
instance Show PhysicalDeviceImageTilingControlFeaturesEXT

instance FromCStruct PhysicalDeviceImageTilingControlFeaturesEXT

