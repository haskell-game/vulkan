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
module Vulkan.Extensions.VK_VALVE_buffer_device_address_allocation_alignment  ( PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE(..)
                                                                              , PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE(..)
                                                                              , BufferDeviceAddressAlignmentAllocateInfoVALVE(..)
                                                                              , VALVE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_SPEC_VERSION
                                                                              , pattern VALVE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_SPEC_VERSION
                                                                              , VALVE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_EXTENSION_NAME
                                                                              , pattern VALVE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_EXTENSION_NAME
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
import Vulkan.Core10.FundamentalTypes (bool32ToBool)
import Vulkan.Core10.FundamentalTypes (boolToBool32)
import Vulkan.Core10.FundamentalTypes (Bool32)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_BUFFER_DEVICE_ADDRESS_ALIGNMENT_ALLOCATE_INFO_VALVE))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_FEATURES_VALVE))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_PROPERTIES_VALVE))
-- | VkPhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE -
-- Structure describing support for alignment request on buffer device
-- addresses
--
-- = Members
--
-- This structure describes the following features:
--
-- = Description
--
-- If the
-- 'PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE'
-- structure is included in the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFeatures2',
-- it is filled in to indicate whether each corresponding feature is
-- supported. If the application wishes to use a
-- 'Vulkan.Core10.Handles.Device' with any features described by
-- 'PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE', it
-- /must/ add an instance of the structure, with the desired feature
-- members set to 'Vulkan.Core10.FundamentalTypes.TRUE', to the @pNext@
-- chain of 'Vulkan.Core10.Device.DeviceCreateInfo' when creating the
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_VALVE_buffer_device_address_allocation_alignment VK_VALVE_buffer_device_address_allocation_alignment>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE = PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE
  { -- | #features-bufferDeviceAddressAllocationAlignment#
    -- @bufferDeviceAddressAllocationAlignment@ indicates whether the
    -- implementation supports requesting a minimum alignment for buffer device
    -- addresses when allocating memory or creating sparse buffers.
    bufferDeviceAddressAllocationAlignment :: Bool }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE)
#endif
deriving instance Show PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE

instance ToCStruct PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_FEATURES_VALVE)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (bufferDeviceAddressAllocationAlignment))
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_FEATURES_VALVE)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE where
  peekCStruct p = do
    bufferDeviceAddressAllocationAlignment <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    pure $ PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE
             (bool32ToBool bufferDeviceAddressAllocationAlignment)

instance Storable PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE where
  zero = PhysicalDeviceBufferDeviceAddressAllocationAlignmentFeaturesVALVE
           zero


-- | VkPhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE -
-- Structure describing maximum alignment request on buffer device
-- addresses
--
-- = Members
--
-- This structure describes the following features:
--
-- = Description
--
-- If the implementation already requires device memory allocation
-- alignments greater-or-equal to the minimum limit of 64 KiB,
-- implementations /should/ not advertise a larger limit than what the
-- implementation already uses internally, effectively making this
-- extension a no-op, while letting the application have some guarantees
-- for returned device addresses.
--
-- If the
-- 'PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE'
-- structure is included in the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceProperties2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceProperties2',
-- it is filled in with each corresponding implementation-dependent
-- property.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceProperties2'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_VALVE_buffer_device_address_allocation_alignment VK_VALVE_buffer_device_address_allocation_alignment>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE = PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE
  { -- | #limits-maxBufferDeviceAddressAllocationAlignment#
    -- @maxBufferDeviceAddressAllocationAlignment@ indicates the maximum
    -- alignment which /can/ be requested when allocating buffer device
    -- addresses.
    maxBufferDeviceAddressAllocationAlignment :: Word32 }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE)
#endif
deriving instance Show PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE

instance ToCStruct PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_PROPERTIES_VALVE)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (maxBufferDeviceAddressAllocationAlignment)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_PROPERTIES_VALVE)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    f

instance FromCStruct PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE where
  peekCStruct p = do
    maxBufferDeviceAddressAllocationAlignment <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    pure $ PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE
             maxBufferDeviceAddressAllocationAlignment

instance Storable PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE where
  zero = PhysicalDeviceBufferDeviceAddressAllocationAlignmentPropertiesVALVE
           zero


-- | VkBufferDeviceAddressAlignmentAllocateInfoVALVE - Specify minimum buffer
-- device address alignment
--
-- = Description
--
-- If this struct is not present in a @pNext@ chain, @alignment@ is assumed
-- to be 0. If @alignment@ is 0, this alignment request is ignored.
--
-- == Valid Usage
--
-- -   #VUID-VkBufferDeviceAddressAlignmentAllocateInfoVALVE-alignment-12512#
--     If @alignment@ is not 0, it /must/ be power-of-two
--
-- -   #VUID-VkBufferDeviceAddressAlignmentAllocateInfoVALVE-alignment-12513#
--     If @alignment@ is not 0,
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-bufferDeviceAddressAllocationAlignment bufferDeviceAddressAllocationAlignment>
--     /must/ be enabled
--
-- -   #VUID-VkBufferDeviceAddressAlignmentAllocateInfoVALVE-alignment-12514#
--     @alignment@ /must/ be less-than or equal-to
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-maxBufferDeviceAddressAllocationAlignment maxBufferDeviceAddressAllocationAlignment>
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkBufferDeviceAddressAlignmentAllocateInfoVALVE-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_BUFFER_DEVICE_ADDRESS_ALIGNMENT_ALLOCATE_INFO_VALVE'
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structures>]
--
--     -   'Vulkan.Core10.Buffer.BufferCreateInfo'
--
--     -   'Vulkan.Core10.Memory.MemoryAllocateInfo'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_VALVE_buffer_device_address_allocation_alignment VK_VALVE_buffer_device_address_allocation_alignment>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data BufferDeviceAddressAlignmentAllocateInfoVALVE = BufferDeviceAddressAlignmentAllocateInfoVALVE
  { -- | @alignment@ is the minimum alignment that implementation /must/ allocate
    -- for any buffer device addresses.
    alignment :: Word32 }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (BufferDeviceAddressAlignmentAllocateInfoVALVE)
#endif
deriving instance Show BufferDeviceAddressAlignmentAllocateInfoVALVE

instance ToCStruct BufferDeviceAddressAlignmentAllocateInfoVALVE where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p BufferDeviceAddressAlignmentAllocateInfoVALVE{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_BUFFER_DEVICE_ADDRESS_ALIGNMENT_ALLOCATE_INFO_VALVE)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (alignment)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_BUFFER_DEVICE_ADDRESS_ALIGNMENT_ALLOCATE_INFO_VALVE)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    f

instance FromCStruct BufferDeviceAddressAlignmentAllocateInfoVALVE where
  peekCStruct p = do
    alignment <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    pure $ BufferDeviceAddressAlignmentAllocateInfoVALVE
             alignment

instance Storable BufferDeviceAddressAlignmentAllocateInfoVALVE where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero BufferDeviceAddressAlignmentAllocateInfoVALVE where
  zero = BufferDeviceAddressAlignmentAllocateInfoVALVE
           zero


type VALVE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_VALVE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_SPEC_VERSION"
pattern VALVE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_SPEC_VERSION :: forall a . Integral a => a
pattern VALVE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_SPEC_VERSION = 1


type VALVE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_EXTENSION_NAME = "VK_VALVE_buffer_device_address_allocation_alignment"

-- No documentation found for TopLevel "VK_VALVE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_EXTENSION_NAME"
pattern VALVE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern VALVE_BUFFER_DEVICE_ADDRESS_ALLOCATION_ALIGNMENT_EXTENSION_NAME = "VK_VALVE_buffer_device_address_allocation_alignment"

