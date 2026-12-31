{-# language CPP #-}
-- | = Name
--
-- VK_INTEL_device_info - device extension
--
-- = VK_INTEL_device_info
--
-- [__Name String__]
--     @VK_INTEL_device_info@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     709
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
--     -   Jakub Szymczyk
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_INTEL_device_info] @jakubszy%0A*Here describe the issue or question you have about the VK_INTEL_device_info extension* >
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2026-09-08
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Jakub Szymczyk, Intel
--
--     -   Sławomir Grajewski, Intel
--
-- == Description
--
-- This extension adds a new query to obtain the version of the graphics
-- intellectual property (IP) block implemented by a physical device.
--
-- The IP version is reported as three separate values: an architecture
-- generation, a release within that generation, and a revision within that
-- release.
-- 'Vulkan.Core10.DeviceInitialization.PhysicalDeviceProperties'::@deviceID@
-- identifies a device precisely, but does not indicate which graphics IP
-- that device implements without a lookup table maintained by the
-- application. These values expose the graphics IP directly, and are
-- ordered, so an application can compare them in order of significance to
-- select between code paths tuned for a minimum graphics IP version.
--
-- A physical device which does not report an IP version reports zero for
-- all three values, so an application should check for this case rather
-- than treating the values as an IP version.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceProperties2':
--
--     -   'PhysicalDeviceInfoPropertiesINTEL'
--
-- == New Enum Constants
--
-- -   'INTEL_DEVICE_INFO_EXTENSION_NAME'
--
-- -   'INTEL_DEVICE_INFO_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_INFO_PROPERTIES_INTEL'
--
-- == Examples
--
-- Query the IP version of a physical device:
--
-- > VkPhysicalDeviceInfoPropertiesINTEL deviceInfoProps = {};
-- > deviceInfoProps.sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_INFO_PROPERTIES_INTEL;
-- >
-- > VkPhysicalDeviceProperties2 props2 = {};
-- > props2.sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_PROPERTIES_2;
-- > props2.pNext = &deviceInfoProps;
-- >
-- > vkGetPhysicalDeviceProperties2(physicalDevice, &props2);
--
-- Reported values could be used to gate certain code paths based on
-- minimum requirements:
--
-- > bool meetsMinimumIpVersion(const VkPhysicalDeviceInfoPropertiesINTEL& props,
-- >                            uint32_t arch, uint32_t release, uint32_t revision)
-- > {
-- >     if (props.deviceIpVersionArch != arch)
-- >     {
-- >         return props.deviceIpVersionArch > arch;
-- >     }
-- >     if (props.deviceIpVersionRelease != release)
-- >     {
-- >         return props.deviceIpVersionRelease > release;
-- >     }
-- >     return props.deviceIpVersionRevision >= revision;
-- > }
--
-- == Version History
--
-- -   Revision 1, 2026-09-08 (Jakub Szymczyk)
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
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_INTEL_device_info Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_INTEL_device_info  ( PhysicalDeviceInfoPropertiesINTEL(..)
                                               , INTEL_DEVICE_INFO_SPEC_VERSION
                                               , pattern INTEL_DEVICE_INFO_SPEC_VERSION
                                               , INTEL_DEVICE_INFO_EXTENSION_NAME
                                               , pattern INTEL_DEVICE_INFO_EXTENSION_NAME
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
import Data.Word (Word32)
import Data.Kind (Type)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_INFO_PROPERTIES_INTEL))
-- | VkPhysicalDeviceInfoPropertiesINTEL - Structure containing the IP
-- version of a physical device
--
-- = Description
--
-- Together these three values identify the graphics IP of the physical
-- device, ordered from most to least significant. @deviceIpVersionRelease@
-- is only meaningful relative to a given @deviceIpVersionArch@, and
-- @deviceIpVersionRevision@ is only meaningful relative to a given
-- @deviceIpVersionRelease@.
--
-- A physical device implementing a later graphics IP /must/ report values
-- that compare greater, in that order of significance, than the values
-- reported by a physical device implementing an earlier graphics IP.
-- Applications /can/ rely on this ordering to determine whether a physical
-- device implements at least a given graphics IP.
--
-- If the physical device does not report an IP version, all three values
-- will be zero.
--
-- If the 'PhysicalDeviceInfoPropertiesINTEL' structure is included in the
-- @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceProperties2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceProperties2',
-- it is filled in with each corresponding implementation-dependent
-- property.
--
-- These are properties of the IP version of a physical device.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceProperties2'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_INTEL_device_info VK_INTEL_device_info>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data PhysicalDeviceInfoPropertiesINTEL = PhysicalDeviceInfoPropertiesINTEL
  { -- | @deviceIpVersionArch@ is the major architecture generation of the
    -- intellectual property (IP) block implemented by the physical device.
    deviceIpVersionArch :: Word32
  , -- | @deviceIpVersionRelease@ is the release of that architecture generation
    -- implemented by the physical device.
    deviceIpVersionRelease :: Word32
  , -- | @deviceIpVersionRevision@ is the revision, or stepping, of that release
    -- implemented by the physical device.
    deviceIpVersionRevision :: Word32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceInfoPropertiesINTEL)
#endif
deriving instance Show PhysicalDeviceInfoPropertiesINTEL

instance ToCStruct PhysicalDeviceInfoPropertiesINTEL where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceInfoPropertiesINTEL{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_INFO_PROPERTIES_INTEL)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (deviceIpVersionArch)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (deviceIpVersionRelease)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (deviceIpVersionRevision)
    f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_INFO_PROPERTIES_INTEL)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    f

instance FromCStruct PhysicalDeviceInfoPropertiesINTEL where
  peekCStruct p = do
    deviceIpVersionArch <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    deviceIpVersionRelease <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    deviceIpVersionRevision <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    pure $ PhysicalDeviceInfoPropertiesINTEL
             deviceIpVersionArch deviceIpVersionRelease deviceIpVersionRevision

instance Storable PhysicalDeviceInfoPropertiesINTEL where
  sizeOf ~_ = 32
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDeviceInfoPropertiesINTEL where
  zero = PhysicalDeviceInfoPropertiesINTEL
           zero
           zero
           zero


type INTEL_DEVICE_INFO_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_INTEL_DEVICE_INFO_SPEC_VERSION"
pattern INTEL_DEVICE_INFO_SPEC_VERSION :: forall a . Integral a => a
pattern INTEL_DEVICE_INFO_SPEC_VERSION = 1


type INTEL_DEVICE_INFO_EXTENSION_NAME = "VK_INTEL_device_info"

-- No documentation found for TopLevel "VK_INTEL_DEVICE_INFO_EXTENSION_NAME"
pattern INTEL_DEVICE_INFO_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern INTEL_DEVICE_INFO_EXTENSION_NAME = "VK_INTEL_device_info"

