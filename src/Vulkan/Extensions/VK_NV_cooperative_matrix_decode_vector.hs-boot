{-# language CPP #-}
-- | = Name
--
-- VK_NV_cooperative_matrix_decode_vector - device extension
--
-- = VK_NV_cooperative_matrix_decode_vector
--
-- [__Name String__]
--     @VK_NV_cooperative_matrix_decode_vector@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     690
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Not ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_cooperative_matrix2 VK_NV_cooperative_matrix2>
--
-- [__SPIR-V Dependencies__]
--
--     -   <https://htmlpreview.github.io/?https://github.com/KhronosGroup/SPIRV-Registry/blob/master/extensions/NV/SPV_NV_cooperative_matrix_decode_vector.html SPV_NV_cooperative_matrix_decode_vector>
--
-- [__Contact__]
--
--     -   Jeff Bolz
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_NV_cooperative_matrix_decode_vector] @jeffbolznv%0A*Here describe the issue or question you have about the VK_NV_cooperative_matrix_decode_vector extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_NV_cooperative_matrix_decode_vector.adoc VK_NV_cooperative_matrix_decode_vector>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2026-04-30
--
-- [__Interactions and External Dependencies__]
--
--     -   This extension provides API support for
--         <https://github.com/KhronosGroup/GLSL/blob/main/extensions/nv/GLSL_NV_cooperative_matrix_decode_vector.txt GLSL_NV_cooperative_matrix_decode_vector>
--
-- [__Contributors__]
--
--     -   Jeff Bolz, NVIDIA
--
-- == Description
--
-- This extension adds a device feature for the SPIR-V
-- @CooperativeMatrixDecodeVectorNV@ capability and the
-- <https://htmlpreview.github.io/?https://github.com/KhronosGroup/SPIRV-Registry/blob/master/extensions/NV/SPV_NV_cooperative_matrix_decode_vector.html SPV_NV_cooperative_matrix_decode_vector>
-- SPIR-V extension.
--
-- When enabled, shaders may use an optional __decode vector__ operand with
-- @OpCooperativeMatrixLoadTensorNV@ (see that SPIR-V extension) to load
-- multiple block-adjacent elements per decode callback invocation.
--
-- An implementation /must/ also support
-- 'Vulkan.Extensions.VK_NV_cooperative_matrix2.PhysicalDeviceCooperativeMatrix2FeaturesNV'::@cooperativeMatrixBlockLoads@
-- when exposing this extension.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV'
--
-- == New Enum Constants
--
-- -   'NV_COOPERATIVE_MATRIX_DECODE_VECTOR_EXTENSION_NAME'
--
-- -   'NV_COOPERATIVE_MATRIX_DECODE_VECTOR_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_DECODE_VECTOR_FEATURES_NV'
--
-- == New SPIR-V Capabilities
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#spirvenv-capabilities-table-CooperativeMatrixDecodeVectorNV CooperativeMatrixDecodeVectorNV>
--
-- == Version History
--
-- -   Revision 1, 2026-04-30 (Jeff Bolz)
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
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_NV_cooperative_matrix_decode_vector Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_NV_cooperative_matrix_decode_vector  (PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV

instance ToCStruct PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV
instance Show PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV

instance FromCStruct PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV

