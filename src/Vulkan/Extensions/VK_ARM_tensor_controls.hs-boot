{-# language CPP #-}
-- | = Name
--
-- VK_ARM_tensor_controls - device extension
--
-- = VK_ARM_tensor_controls
--
-- [__Name String__]
--     @VK_ARM_tensor_controls@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     566
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Not ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_ARM_tensors VK_ARM_tensors>
--
-- [__Contact__]
--
--     -   Kevin Petit
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_ARM_tensor_controls] @kevinpetit%0A*Here describe the issue or question you have about the VK_ARM_tensor_controls extension* >
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2026-06-17
--
-- [__Interactions and External Dependencies__]
--     None
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Kévin Petit, Arm Ltd.
--
--     -   Emma Lynn Mulier (Ben Yossef), Arm Ltd.
--
--     -   Oualid Khelifi, Arm Ltd.
--
--     -   Matteo Martincigh, Arm Ltd.
--
--     -   Matt Wash, Arm Ltd.
--
--     -   Einar Hov, Arm Ltd.
--
-- == Description
--
-- This extension adds support for a few tensor features supported on Arm
-- hardware.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.FormatProperties2':
--
--     -   'TensorExplicitTilingFormatPropertiesARM'
--
-- -   Extending 'Vulkan.Extensions.VK_ARM_tensors.TensorCreateInfoARM':
--
--     -   'TensorRollingBackingCreateInfoARM'
--
-- == New Enum Constants
--
-- -   'ARM_TENSOR_CONTROLS_EXTENSION_NAME'
--
-- -   'ARM_TENSOR_CONTROLS_SPEC_VERSION'
--
-- -   'Vulkan.Core10.APIConstants.MAX_TENSOR_CREATE_INFO_ROLLING_BACKING_WRAP_COUNT_ARM'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_TENSOR_EXPLICIT_TILING_FORMAT_PROPERTIES_ARM'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_TENSOR_ROLLING_BACKING_CREATE_INFO_ARM'
--
-- -   Extending 'Vulkan.Extensions.VK_ARM_tensors.TensorTilingARM':
--
--     -   'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BLOCK_U_INTERLEAVED_64K_ARM'
--
--     -   'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BLOCK_U_INTERLEAVED_ARM'
--
--     -   'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BRICK_16_WIDE_ARM'
--
--     -   'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BRICK_4_WIDE_ARM'
--
--     -   'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BRICK_8_WIDE_ARM'
--
-- == New SPIR-V Capabilities
--
-- None.
--
-- == Issues
--
-- None.
--
-- == Version History
--
-- -   Revision 1, 2026-06-17 (Kévin Petit)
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
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_ARM_tensor_controls Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_ARM_tensor_controls  ( TensorExplicitTilingFormatPropertiesARM
                                                 , TensorRollingBackingCreateInfoARM
                                                 ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data TensorExplicitTilingFormatPropertiesARM

instance ToCStruct TensorExplicitTilingFormatPropertiesARM
instance Show TensorExplicitTilingFormatPropertiesARM

instance FromCStruct TensorExplicitTilingFormatPropertiesARM


data TensorRollingBackingCreateInfoARM

instance ToCStruct TensorRollingBackingCreateInfoARM
instance Show TensorRollingBackingCreateInfoARM

instance FromCStruct TensorRollingBackingCreateInfoARM

