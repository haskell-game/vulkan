{-# language CPP #-}
-- | = Name
--
-- VK_EXT_cooperative_matrix_maintenance1 - device extension
--
-- = VK_EXT_cooperative_matrix_maintenance1
--
-- [__Name String__]
--     @VK_EXT_cooperative_matrix_maintenance1@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     660
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_cooperative_matrix VK_KHR_cooperative_matrix>
--
-- [__SPIR-V Dependencies__]
--
--     -   <https://htmlpreview.github.io/?https://github.com/KhronosGroup/SPIRV-Registry/blob/master/extensions/EXT/SPV_EXT_cooperative_matrix_maintenance1.html SPV_EXT_cooperative_matrix_maintenance1>
--
-- [__Contact__]
--
--     -   Jeff Bolz
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_EXT_cooperative_matrix_maintenance1] @jeffbolznv%0A*Here describe the issue or question you have about the VK_EXT_cooperative_matrix_maintenance1 extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_EXT_cooperative_matrix_maintenance1.adoc VK_EXT_cooperative_matrix_maintenance1>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2026-06-05
--
-- [__Interactions and External Dependencies__]
--
--     -   This extension provides API support for
--         <https://github.com/KhronosGroup/GLSL/blob/main/extensions/ext/GLSL_EXT_cooperative_matrix_maintenance1.txt GLSL_EXT_cooperative_matrix_maintenance1>
--
-- [__Contributors__]
--
--     -   Jeff Bolz, NVIDIA
--
--     -   Karthik Vaidyanathan, NVIDIA
--
--     -   Matthew Netsch, Qualcomm Technologies, Inc
--
--     -   Mariusz Merecki, Intel
--
--     -   Kévin Petit, Arm Ltd.
--
-- == Description
--
-- This extension adds several new features building on the cooperative
-- matrix types added in VK_KHR_cooperative_matrix. The goal is to add and
-- accelerate features beyond just simple GEMM kernels, including adding
-- support for type\/use conversions, reductions, per-element operations,
-- and conversion of an element index to a matrix coordinate.
--
-- The new functionality is defined by the
-- <https://htmlpreview.github.io/?https://github.com/KhronosGroup/SPIRV-Registry/blob/master/extensions/EXT/SPV_EXT_cooperative_matrix_maintenance1.html SPV_EXT_cooperative_matrix_maintenance1>
-- SPIR-V extension and can be used with the
-- <https://github.com/KhronosGroup/GLSL/blob/main/extensions/ext/GLSL_EXT_cooperative_matrix_maintenance1.txt GLSL_EXT_cooperative_matrix_maintenance1>
-- GLSL extension.
--
-- This extension also provides a new command to query the properties of
-- cooperative matrices, which can be easily extended by other extensions
-- in the future. The new query also includes inputs for the desired
-- subgroup size and (when used together with extensions that support
-- workgroup scope cooperative matrices, such as VK_NV_cooperative_matrix2)
-- the number of invocations in the local workgroup, allowing
-- implementations to expose properties that are optimal or compatible only
-- with specific subgroup sizes or local workgroup sizes.
--
-- == New Commands
--
-- -   'getPhysicalDeviceCooperativeMatrixProperties2EXT'
--
-- == New Structures
--
-- -   'CooperativeMatrixProperties2EXT'
--
-- -   'PhysicalDeviceCooperativeMatrixInfo2EXT'
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT'
--
-- == New Enums
--
-- -   'CooperativeMatrixFlagBitsEXT'
--
-- == New Bitmasks
--
-- -   'CooperativeMatrixFlagsEXT'
--
-- == New Enum Constants
--
-- -   'EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_EXTENSION_NAME'
--
-- -   'EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_SPEC_VERSION'
--
-- -   Extending 'CooperativeMatrixFlagBitsEXT':
--
--     -   'COOPERATIVE_MATRIX_SATURATING_ACCUMULATION_BIT_EXT'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_COOPERATIVE_MATRIX_PROPERTIES_2_EXT'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_INFO_2_EXT'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_MAINTENANCE_1_FEATURES_EXT'
--
-- == New SPIR-V Capabilities
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#spirvenv-capabilities-table-CooperativeMatrixReductionsEXT CooperativeMatrixReductionsEXT>
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#spirvenv-capabilities-table-CooperativeMatrixConversionsEXT CooperativeMatrixConversionsEXT>
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#spirvenv-capabilities-table-CooperativeMatrixPerElementOperationsEXT CooperativeMatrixPerElementOperationsEXT>
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#spirvenv-capabilities-table-CooperativeMatrixGetCoordinateEXT CooperativeMatrixGetCoordinateEXT>
--
-- == Version History
--
-- -   Revision 1, 2025-10-14 (Jeff Bolz)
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
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_EXT_cooperative_matrix_maintenance1 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_EXT_cooperative_matrix_maintenance1  ( CooperativeMatrixProperties2EXT
                                                                 , PhysicalDeviceCooperativeMatrixInfo2EXT
                                                                 , PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT
                                                                 ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data CooperativeMatrixProperties2EXT

instance ToCStruct CooperativeMatrixProperties2EXT
instance Show CooperativeMatrixProperties2EXT

instance FromCStruct CooperativeMatrixProperties2EXT


data PhysicalDeviceCooperativeMatrixInfo2EXT

instance ToCStruct PhysicalDeviceCooperativeMatrixInfo2EXT
instance Show PhysicalDeviceCooperativeMatrixInfo2EXT

instance FromCStruct PhysicalDeviceCooperativeMatrixInfo2EXT


data PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT

instance ToCStruct PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT
instance Show PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT

instance FromCStruct PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT

