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
module Vulkan.Extensions.VK_NV_private_data_base_handle  ( PhysicalDevicePrivateDataBaseHandleFeaturesNV(..)
                                                         , NV_PRIVATE_DATA_BASE_HANDLE_SPEC_VERSION
                                                         , pattern NV_PRIVATE_DATA_BASE_HANDLE_SPEC_VERSION
                                                         , NV_PRIVATE_DATA_BASE_HANDLE_EXTENSION_NAME
                                                         , pattern NV_PRIVATE_DATA_BASE_HANDLE_EXTENSION_NAME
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
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_PRIVATE_DATA_BASE_HANDLE_FEATURES_NV))
-- | VkPhysicalDevicePrivateDataBaseHandleFeaturesNV - Structure describing
-- private data base handle features that can be supported by an
-- implementation
--
-- = Members
--
-- This structure describes the following feature:
--
-- = Description
--
-- If the 'PhysicalDevicePrivateDataBaseHandleFeaturesNV' structure is
-- included in the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFeatures2',
-- it is filled in to indicate whether each corresponding feature is
-- supported. If the application wishes to use a
-- 'Vulkan.Core10.Handles.Device' with any features described by
-- 'PhysicalDevicePrivateDataBaseHandleFeaturesNV', it /must/ add an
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_private_data_base_handle VK_NV_private_data_base_handle>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data PhysicalDevicePrivateDataBaseHandleFeaturesNV = PhysicalDevicePrivateDataBaseHandleFeaturesNV
  { -- | #features-privateDataBaseHandle# @privateDataBaseHandle@ indicates that
    -- the implementation supports querying its base handle for any
    -- device-level object by creating a
    -- 'Vulkan.Core13.Handles.PrivateDataSlot' with
    -- 'Vulkan.Core13.Enums.PrivateDataSlotCreateFlagBits.PRIVATE_DATA_SLOT_CREATE_BASE_OBJECT_HANDLE_BIT_NV'
    -- and calling
    -- 'Vulkan.Core13.Promoted_From_VK_EXT_private_data.getPrivateData'.
    privateDataBaseHandle :: Bool }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDevicePrivateDataBaseHandleFeaturesNV)
#endif
deriving instance Show PhysicalDevicePrivateDataBaseHandleFeaturesNV

instance ToCStruct PhysicalDevicePrivateDataBaseHandleFeaturesNV where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDevicePrivateDataBaseHandleFeaturesNV{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_PRIVATE_DATA_BASE_HANDLE_FEATURES_NV)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (privateDataBaseHandle))
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_PRIVATE_DATA_BASE_HANDLE_FEATURES_NV)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct PhysicalDevicePrivateDataBaseHandleFeaturesNV where
  peekCStruct p = do
    privateDataBaseHandle <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    pure $ PhysicalDevicePrivateDataBaseHandleFeaturesNV
             (bool32ToBool privateDataBaseHandle)

instance Storable PhysicalDevicePrivateDataBaseHandleFeaturesNV where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDevicePrivateDataBaseHandleFeaturesNV where
  zero = PhysicalDevicePrivateDataBaseHandleFeaturesNV
           zero


type NV_PRIVATE_DATA_BASE_HANDLE_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_NV_PRIVATE_DATA_BASE_HANDLE_SPEC_VERSION"
pattern NV_PRIVATE_DATA_BASE_HANDLE_SPEC_VERSION :: forall a . Integral a => a
pattern NV_PRIVATE_DATA_BASE_HANDLE_SPEC_VERSION = 1


type NV_PRIVATE_DATA_BASE_HANDLE_EXTENSION_NAME = "VK_NV_private_data_base_handle"

-- No documentation found for TopLevel "VK_NV_PRIVATE_DATA_BASE_HANDLE_EXTENSION_NAME"
pattern NV_PRIVATE_DATA_BASE_HANDLE_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern NV_PRIVATE_DATA_BASE_HANDLE_EXTENSION_NAME = "VK_NV_private_data_base_handle"

