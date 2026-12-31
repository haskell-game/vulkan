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
module Vulkan.Extensions.VK_NV_cooperative_matrix_decode_vector  ( PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV(..)
                                                                 , NV_COOPERATIVE_MATRIX_DECODE_VECTOR_SPEC_VERSION
                                                                 , pattern NV_COOPERATIVE_MATRIX_DECODE_VECTOR_SPEC_VERSION
                                                                 , NV_COOPERATIVE_MATRIX_DECODE_VECTOR_EXTENSION_NAME
                                                                 , pattern NV_COOPERATIVE_MATRIX_DECODE_VECTOR_EXTENSION_NAME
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
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_DECODE_VECTOR_FEATURES_NV))
-- | VkPhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV - Structure
-- describing cooperative matrix decode vector features that can be
-- supported by an implementation
--
-- = Members
--
-- This structure describes the following features:
--
-- = Description
--
-- If the 'PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV' structure
-- is included in the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFeatures2',
-- it is filled in to indicate whether each corresponding feature is
-- supported. If the application wishes to use a
-- 'Vulkan.Core10.Handles.Device' with any features described by
-- 'PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV', it /must/ add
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_cooperative_matrix_decode_vector VK_NV_cooperative_matrix_decode_vector>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV = PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV
  { -- | #features-cooperativeMatrixDecodeVector# @cooperativeMatrixDecodeVector@
    -- indicates that the implementation supports the
    -- @CooperativeMatrixDecodeVectorNV@ SPIR-V capability. This allows
    -- @OpCooperativeMatrixLoadTensorNV@ to use an optional
    -- __DecodeVectorFunc__ operand to decode multiple block-adjacent elements
    -- per callback, as defined in @SPV_NV_cooperative_matrix_decode_vector@.
    cooperativeMatrixDecodeVector :: Bool }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV)
#endif
deriving instance Show PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV

instance ToCStruct PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_DECODE_VECTOR_FEATURES_NV)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (cooperativeMatrixDecodeVector))
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_DECODE_VECTOR_FEATURES_NV)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV where
  peekCStruct p = do
    cooperativeMatrixDecodeVector <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    pure $ PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV
             (bool32ToBool cooperativeMatrixDecodeVector)

instance Storable PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV where
  zero = PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV
           zero


type NV_COOPERATIVE_MATRIX_DECODE_VECTOR_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_NV_COOPERATIVE_MATRIX_DECODE_VECTOR_SPEC_VERSION"
pattern NV_COOPERATIVE_MATRIX_DECODE_VECTOR_SPEC_VERSION :: forall a . Integral a => a
pattern NV_COOPERATIVE_MATRIX_DECODE_VECTOR_SPEC_VERSION = 1


type NV_COOPERATIVE_MATRIX_DECODE_VECTOR_EXTENSION_NAME = "VK_NV_cooperative_matrix_decode_vector"

-- No documentation found for TopLevel "VK_NV_COOPERATIVE_MATRIX_DECODE_VECTOR_EXTENSION_NAME"
pattern NV_COOPERATIVE_MATRIX_DECODE_VECTOR_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern NV_COOPERATIVE_MATRIX_DECODE_VECTOR_EXTENSION_NAME = "VK_NV_cooperative_matrix_decode_vector"

