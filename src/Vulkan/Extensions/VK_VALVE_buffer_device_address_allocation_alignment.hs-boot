{-# language CPP #-}
-- | = Name
--
-- VK_VALVE_buffer_device_address_allocation_alignment - device extension
--
-- = VK_VALVE_buffer_device_address_allocation_alignment
--
-- [__Name String__]
--     @VK_VALVE_buffer_device_address_allocation_alignment@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     710
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Not ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_buffer_device_address VK_KHR_buffer_device_address>
--     or
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.2 Vulkan Version 1.2>
--
-- [__Special Use__]
--
--     -   <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#extendingvulkan-compatibility-specialuse D3D support>
--
-- [__Contact__]
--
--     -   Hans-Kristian Arntzen
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_VALVE_buffer_device_address_allocation_alignment] @HansKristian-Work%0A*Here describe the issue or question you have about the VK_VALVE_buffer_device_address_allocation_alignment extension* >
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2026-08-26
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Hans-Kristian Arntzen, Valve
--
--     -   Connor Abbott, Valve
--
-- == Description
--
-- This extension allows applications to specify the alignment of any
-- buffer device address allocation, beyond the current specification
-- requirements which only requires that the memory has enough alignment to
-- satisfy any alignment request the implementation may require on its own.
--
-- When layering some other APIs, e.g. D3D12, applications are sometimes
-- able to rely on the allocated buffer device address being aligned to a
-- potentially larger alignment than what the implementation would normally
-- allocate for. Some applications rely on this implementation detail and
-- will behave in unexpected ways if tighter alignments are used.
-- 'Vulkan.Core10.Memory.allocateMemory' as well as sparse buffer creation
-- is affected by this and this extension adds extra requirements on the
-- implementation when requested by application.
--
-- == New Structures
--
-- -   Extending 'Vulkan.Core10.Buffer.BufferCreateInfo',
--     'Vulkan.Core10.Memory.MemoryAllocateInfo':
--
--     -   'BufferDeviceAddressAlignmentAllocateInfoVALVE'
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE'
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceProperties2':
--
--     -   'PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE'
--
-- == New Enum Constants
--
-- -   'VALVE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_EXTENSION_NAME'
--
-- -   'VALVE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_BUFFER_DEVICE_ADDRESS_ALIGNMENT_ALLOCATE_INFO_VALVE'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_FEATURES_VALVE'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_PROPERTIES_VALVE'
--
-- == Version History
--
-- -   Revision 1, 2026-08-26 (Hans-Kristian Arntzen)
--
--     -   Initial specification
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_VALVE_buffer_device_address_allocation_alignment Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_VALVE_buffer_device_address_allocation_alignment  ( BufferDeviceAddressAlignmentAllocateInfoVALVE
                                                                              , PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE
                                                                              , PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE
                                                                              ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data BufferDeviceAddressAlignmentAllocateInfoVALVE

instance ToCStruct BufferDeviceAddressAlignmentAllocateInfoVALVE
instance Show BufferDeviceAddressAlignmentAllocateInfoVALVE

instance FromCStruct BufferDeviceAddressAlignmentAllocateInfoVALVE


data PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE

instance ToCStruct PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE
instance Show PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE

instance FromCStruct PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE


data PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE

instance ToCStruct PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE
instance Show PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE

instance FromCStruct PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE

