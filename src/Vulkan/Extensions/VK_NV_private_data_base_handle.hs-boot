{-# language CPP #-}
-- | = Name
--
-- VK_NV_private_data_base_handle - device extension
--
-- = VK_NV_private_data_base_handle
--
-- [__Name String__]
--     @VK_NV_private_data_base_handle@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     708
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Not ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.3 Vulkan Version 1.3>
--     or
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_private_data VK_EXT_private_data>
--
-- [__Contact__]
--
--     -   Piers Daniell
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_NV_private_data_base_handle] @pdaniell-nv%0A*Here describe the issue or question you have about the VK_NV_private_data_base_handle extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_NV_private_data_base_handle.adoc VK_NV_private_data_base_handle>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2026-08-14
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Kedarnath Thangudu, NVIDIA
--
-- == Description
--
-- Layers commonly wrap Vulkan device-level object handles. When a tool or
-- application needs the driver’s underlying handle (for example, to
-- communicate directly with the driver outside the layer chain), it has no
-- standard way to recover it from a wrapped handle.
--
-- This extension exposes a mechanism that NVIDIA already ships internally:
-- creating a 'Vulkan.Core13.Handles.PrivateDataSlot' with
-- 'Vulkan.Core13.Enums.PrivateDataSlotCreateFlagBits.PRIVATE_DATA_SLOT_CREATE_BASE_OBJECT_HANDLE_BIT_NV'
-- and then calling
-- 'Vulkan.Core13.Promoted_From_VK_EXT_private_data.getPrivateData' with
-- that slot causes the implementation to return its own base handle for
-- the object rather than any previously set private data.
--
-- Because 'Vulkan.Core13.Promoted_From_VK_EXT_private_data.getPrivateData'
-- is already forwarded through the layer dispatch chain with each layer
-- substituting the real handle for its wrapper, no new dispatch entry
-- points are required.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDevicePrivateDataBaseHandleFeaturesNV'
--
-- == New Enum Constants
--
-- -   'NV_PRIVATE_DATA_BASE_HANDLE_EXTENSION_NAME'
--
-- -   'NV_PRIVATE_DATA_BASE_HANDLE_SPEC_VERSION'
--
-- -   Extending
--     'Vulkan.Core13.Enums.PrivateDataSlotCreateFlagBits.PrivateDataSlotCreateFlagBits':
--
--     -   'Vulkan.Core13.Enums.PrivateDataSlotCreateFlagBits.PRIVATE_DATA_SLOT_CREATE_BASE_OBJECT_HANDLE_BIT_NV'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_PRIVATE_DATA_BASE_HANDLE_FEATURES_NV'
--
-- == Issues
--
-- None.
--
-- == Version History
--
-- -   Revision 1, 2026-08-14 (Piers Daniell)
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
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_NV_private_data_base_handle Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_NV_private_data_base_handle  (PhysicalDevicePrivateDataBaseHandleFeaturesNV) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data PhysicalDevicePrivateDataBaseHandleFeaturesNV

instance ToCStruct PhysicalDevicePrivateDataBaseHandleFeaturesNV
instance Show PhysicalDevicePrivateDataBaseHandleFeaturesNV

instance FromCStruct PhysicalDevicePrivateDataBaseHandleFeaturesNV

