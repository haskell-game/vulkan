{-# language CPP #-}
-- | = Name
--
-- VK_EXT_shader_ocp_microscaling_types - device extension
--
-- = VK_EXT_shader_ocp_microscaling_types
--
-- [__Name String__]
--     @VK_EXT_shader_ocp_microscaling_types@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     673
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_get_physical_device_properties2 VK_KHR_get_physical_device_properties2>
--     or
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.1 Vulkan Version 1.1>
--
-- [__API Interactions__]
--
--     -   Interacts with VK_KHR_cooperative_matrix
--
-- [__SPIR-V Dependencies__]
--
--     -   <https://htmlpreview.github.io/?https://github.com/KhronosGroup/SPIRV-Registry/blob/master/extensions/EXT/SPV_EXT_ocp_microscaling_types.html SPV_EXT_ocp_microscaling_types>
--
-- [__Contact__]
--
--     -   Kevin Petit
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_EXT_shader_ocp_microscaling_types] @kpet%0A*Here describe the issue or question you have about the VK_EXT_shader_ocp_microscaling_types extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_EXT_shader_ocp_microscaling_types.adoc VK_EXT_shader_ocp_microscaling_types>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2026-04-29
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Kévin Petit, Arm Ltd.
--
--     -   Vikram Tarikere, Imagination Technologies
--
--     -   Jeff Bolz, NVIDIA
--
--     -   Craig Graham, Samsung
--
-- == Description
--
-- This extension enables support for the floating-point data types defined
-- in the Open Compute Project (OCP) Microscaling Formats specification.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT'
--
-- == New Enum Constants
--
-- -   'EXT_SHADER_OCP_MICROSCALING_TYPES_EXTENSION_NAME'
--
-- -   'EXT_SHADER_OCP_MICROSCALING_TYPES_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_OCP_MICROSCALING_TYPES_FEATURES_EXT'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_cooperative_matrix VK_KHR_cooperative_matrix>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.ComponentTypeKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_cooperative_matrix.COMPONENT_TYPE_FLOAT4_E2M1_EXT'
--
--     -   'Vulkan.Extensions.VK_KHR_cooperative_matrix.COMPONENT_TYPE_FLOAT6_E2M3_EXT'
--
--     -   'Vulkan.Extensions.VK_KHR_cooperative_matrix.COMPONENT_TYPE_FLOAT6_E3M2_EXT'
--
--     -   'Vulkan.Extensions.VK_KHR_cooperative_matrix.COMPONENT_TYPE_FLOAT8_UNSIGNED_E8M0_EXT'
--
--     -   'Vulkan.Extensions.VK_KHR_cooperative_matrix.COMPONENT_TYPE_MXINT8_EXT'
--
-- == New SPIR-V Capabilities
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#spirvenv-capabilities-table-Float4EXT Float4EXT>
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#spirvenv-capabilities-table-Float6EXT Float6EXT>
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#spirvenv-capabilities-table-Float8UnsignedE8M0EXT Float8UnsignedE8M0EXT>
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#spirvenv-capabilities-table-MXInt8EXT MXInt8EXT>
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#spirvenv-capabilities-table-BitcastExtractEXT BitcastExtractEXT>
--
-- == Issues
--
-- 1) How does this extension add support for microscaling?
--
-- __RESOLVED__: It does not directly do so. This extension just introduces
-- basic support for the data types used for microscaling but it does not
-- add any support for microscaled tensors or operations on microscaled
-- data. Reading miscroscaled data and converting it to other formats such
-- as FP16 or FP32 can be implemented in shaders with the new types
-- provided by this extension but these new types cannot for example be
-- used directly in matrix multiplication operations.
--
-- 2) What conversions to\/from the newly-added types should be supported?
--
-- __RESOLVED__: This extension will only add conversions from the
-- newly-added types to a restricted list of existing larger floating-point
-- types. Conversions from existing types to the newly-added types would
-- require complex logic and are not expected to be as useful. Conversions
-- between integer types and the newly-added types are not expected to be
-- generally useful either.
--
-- == Version History
--
-- -   Revision 1, 2026-04-29 (Kévin Petit)
--
--     -   Initial draft
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_EXT_shader_ocp_microscaling_types Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_EXT_shader_ocp_microscaling_types  ( PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT(..)
                                                               , EXT_SHADER_OCP_MICROSCALING_TYPES_SPEC_VERSION
                                                               , pattern EXT_SHADER_OCP_MICROSCALING_TYPES_SPEC_VERSION
                                                               , EXT_SHADER_OCP_MICROSCALING_TYPES_EXTENSION_NAME
                                                               , pattern EXT_SHADER_OCP_MICROSCALING_TYPES_EXTENSION_NAME
                                                               , ComponentTypeKHR(..)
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
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_OCP_MICROSCALING_TYPES_FEATURES_EXT))
import Vulkan.Extensions.VK_KHR_cooperative_matrix (ComponentTypeKHR(..))
-- | VkPhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT - Structure
-- describing OCP microscaling types features that can be supported by an
-- implementation
--
-- = Members
--
-- This structure describes the following features:
--
-- = Description
--
-- If the 'PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT' structure
-- is included in the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFeatures2',
-- it is filled in to indicate whether each corresponding feature is
-- supported. If the application wishes to use a
-- 'Vulkan.Core10.Handles.Device' with any features described by
-- 'PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT', it /must/ add an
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_shader_ocp_microscaling_types VK_EXT_shader_ocp_microscaling_types>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT = PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT
  { -- | #features-shaderFloat4# @shaderFloat4@ indicates whether the
    -- implementation supports shaders with the @Float4EXT@ or
    -- @BitcastExtractEXT@ capabilities.
    shaderFloat4 :: Bool
  , -- | #features-shaderFloat6# @shaderFloat6@ indicates whether the
    -- implementation supports shaders with the @Float6EXT@ or
    -- @BitcastExtractEXT@ capabilities.
    shaderFloat6 :: Bool
  , -- | #features-shaderFloat8UnsignedE8M0# @shaderFloat8UnsignedE8M0@ indicates
    -- whether the implementation supports shaders with the
    -- @Float8UnsignedE8M0EXT@ capability.
    shaderFloat8UnsignedE8M0 :: Bool
  , -- | #features-shaderMXInt8# @shaderMXInt8@ indicates whether the
    -- implementation supports shaders with the @MXInt8EXT@ capability.
    shaderMXInt8 :: Bool
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT)
#endif
deriving instance Show PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT

instance ToCStruct PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_OCP_MICROSCALING_TYPES_FEATURES_EXT)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (shaderFloat4))
    poke ((p `plusPtr` 20 :: Ptr Bool32)) (boolToBool32 (shaderFloat6))
    poke ((p `plusPtr` 24 :: Ptr Bool32)) (boolToBool32 (shaderFloat8UnsignedE8M0))
    poke ((p `plusPtr` 28 :: Ptr Bool32)) (boolToBool32 (shaderMXInt8))
    f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_OCP_MICROSCALING_TYPES_FEATURES_EXT)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 20 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 24 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 28 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT where
  peekCStruct p = do
    shaderFloat4 <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    shaderFloat6 <- peek @Bool32 ((p `plusPtr` 20 :: Ptr Bool32))
    shaderFloat8UnsignedE8M0 <- peek @Bool32 ((p `plusPtr` 24 :: Ptr Bool32))
    shaderMXInt8 <- peek @Bool32 ((p `plusPtr` 28 :: Ptr Bool32))
    pure $ PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT
             (bool32ToBool shaderFloat4)
             (bool32ToBool shaderFloat6)
             (bool32ToBool shaderFloat8UnsignedE8M0)
             (bool32ToBool shaderMXInt8)

instance Storable PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT where
  sizeOf ~_ = 32
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT where
  zero = PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT
           zero
           zero
           zero
           zero


type EXT_SHADER_OCP_MICROSCALING_TYPES_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_EXT_SHADER_OCP_MICROSCALING_TYPES_SPEC_VERSION"
pattern EXT_SHADER_OCP_MICROSCALING_TYPES_SPEC_VERSION :: forall a . Integral a => a
pattern EXT_SHADER_OCP_MICROSCALING_TYPES_SPEC_VERSION = 1


type EXT_SHADER_OCP_MICROSCALING_TYPES_EXTENSION_NAME = "VK_EXT_shader_ocp_microscaling_types"

-- No documentation found for TopLevel "VK_EXT_SHADER_OCP_MICROSCALING_TYPES_EXTENSION_NAME"
pattern EXT_SHADER_OCP_MICROSCALING_TYPES_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern EXT_SHADER_OCP_MICROSCALING_TYPES_EXTENSION_NAME = "VK_EXT_shader_ocp_microscaling_types"

