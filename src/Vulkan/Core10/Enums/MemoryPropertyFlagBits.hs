{-# language CPP #-}
-- No documentation found for Chapter "MemoryPropertyFlagBits"
module Vulkan.Core10.Enums.MemoryPropertyFlagBits  ( MemoryPropertyFlags
                                                   , MemoryPropertyFlagBits( MEMORY_PROPERTY_DEVICE_LOCAL_BIT
                                                                           , MEMORY_PROPERTY_HOST_VISIBLE_BIT
                                                                           , MEMORY_PROPERTY_HOST_COHERENT_BIT
                                                                           , MEMORY_PROPERTY_HOST_CACHED_BIT
                                                                           , MEMORY_PROPERTY_LAZILY_ALLOCATED_BIT
                                                                           , MEMORY_PROPERTY_RDMA_CAPABLE_BIT_NV
                                                                           , MEMORY_PROPERTY_DEVICE_UNCACHED_BIT_AMD
                                                                           , MEMORY_PROPERTY_DEVICE_COHERENT_BIT_AMD
                                                                           , MEMORY_PROPERTY_PROTECTED_BIT
                                                                           , ..
                                                                           )
                                                   ) where

import Data.Bits (Bits)
import Data.Bits (FiniteBits)
import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import GHC.Show (showString)
import Numeric (showHex)
import Vulkan.Zero (Zero)
import Foreign.Storable (Storable)
import GHC.Read (Read(readPrec))
import GHC.Show (Show(showsPrec))
import Vulkan.Core10.FundamentalTypes (Flags)
type MemoryPropertyFlags = MemoryPropertyFlagBits

-- | VkMemoryPropertyFlagBits - Bitmask specifying properties for a memory
-- type
--
-- = Description
--
-- -   'MEMORY_PROPERTY_DEVICE_LOCAL_BIT' bit specifies that memory
--     allocated with this type is the most efficient for device access.
--     This property will be set if and only if the memory type belongs to
--     a heap with the
--     'Vulkan.Core10.Enums.MemoryHeapFlagBits.MEMORY_HEAP_DEVICE_LOCAL_BIT'
--     set.
--
-- -   'MEMORY_PROPERTY_HOST_VISIBLE_BIT' bit specifies that memory
--     allocated with this type /can/ be mapped for host access using
--     'Vulkan.Core10.Memory.mapMemory'.
--
-- -   #memory-coherent# 'MEMORY_PROPERTY_HOST_COHERENT_BIT' bit specifies
--     that the host cache management commands
--     'Vulkan.Core10.Memory.flushMappedMemoryRanges' and
--     'Vulkan.Core10.Memory.invalidateMappedMemoryRanges' are not needed
--     to manage
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#synchronization-dependencies-available-and-visible availability and visibility>
--     on the host.
--
-- -   'MEMORY_PROPERTY_HOST_CACHED_BIT' bit specifies that memory
--     allocated with this type is cached on the host. Host memory read
--     accesses to uncached memory are slower than to cached memory,
--     however uncached memory is always host coherent.
--
-- -   'MEMORY_PROPERTY_LAZILY_ALLOCATED_BIT' bit specifies that the memory
--     type only allows device access to the memory. Memory types /must/
--     not have both 'MEMORY_PROPERTY_LAZILY_ALLOCATED_BIT' and
--     'MEMORY_PROPERTY_HOST_VISIBLE_BIT' set. Additionally, the object’s
--     backing memory /may/ be provided by the implementation lazily as
--     specified in
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#memory-device-lazy_allocation Lazily Allocated Memory>.
--
-- -   'MEMORY_PROPERTY_PROTECTED_BIT' bit specifies that the memory type
--     only allows device access to the memory, and allows protected queue
--     operations to access the memory. Memory types /must/ not have
--     'MEMORY_PROPERTY_PROTECTED_BIT' set and any of
--     'MEMORY_PROPERTY_HOST_VISIBLE_BIT' set, or
--     'MEMORY_PROPERTY_HOST_COHERENT_BIT' set, or
--     'MEMORY_PROPERTY_HOST_CACHED_BIT' set.
--
-- -   'MEMORY_PROPERTY_DEVICE_COHERENT_BIT_AMD' bit specifies that device
--     accesses to allocations of this memory type are automatically made
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#synchronization-dependencies-available-and-visible available and visible>
--     on the device. If paired with 'MEMORY_PROPERTY_HOST_COHERENT_BIT',
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#synchronization-dependencies-available-and-visible memory domain operations>
--     are also performed automatically between host and device.
--
-- -   'MEMORY_PROPERTY_DEVICE_UNCACHED_BIT_AMD' bit specifies that memory
--     allocated with this type is not cached on the device. Uncached
--     device memory is always device coherent.
--
-- -   'MEMORY_PROPERTY_RDMA_CAPABLE_BIT_NV' bit specifies that external
--     devices can access this memory directly.
--
-- For any memory allocated with both the
-- 'MEMORY_PROPERTY_HOST_COHERENT_BIT' and the
-- 'MEMORY_PROPERTY_DEVICE_COHERENT_BIT_AMD', host or device accesses also
-- perform automatic memory domain transfer operations, such that writes
-- are always automatically available and visible to both host and device
-- memory domains.
--
-- Device coherence is a useful property for certain debugging use cases
-- (e.g. crash analysis, where performing separate coherence actions could
-- mean values are not reported correctly). However, device coherent
-- accesses may be slower than equivalent accesses without device
-- coherence, particularly if they are also device uncached. For device
-- uncached memory in particular, repeated accesses to the same or
-- neighboring memory locations over a short time period (e.g. within a
-- frame) may be slower than it would be for the equivalent cached memory
-- type. As such, it is generally inadvisable to use device coherent or
-- device uncached memory except when really needed.
--
-- Between the memory types which support
-- 'MEMORY_PROPERTY_HOST_VISIBLE_BIT' on any particular implementation,
-- there may be different properties which cater to different memory access
-- patterns.
--
-- 'MEMORY_PROPERTY_HOST_CACHED_BIT' is expected to be used when the host
-- performs any read or read-modify-write operations on the memory. The
-- typical scenario for this is when data flows from device to host. A
-- typical implementation of this is normal @malloc@-like memory.
--
-- 'MEMORY_PROPERTY_HOST_COHERENT_BIT' without
-- 'MEMORY_PROPERTY_HOST_CACHED_BIT' is expected for upload operations
-- where data flows from host to device, for purposes of initializing
-- resources or similar. A typical implementation of this memory type is
-- write-combined memory which avoids polluting caches on the host, but has
-- severe performance penalties if it is read from. The host is also
-- expected to write complete cache lines for maximum performance.
--
-- Some implementations may not support uncached memory types. The
-- expectation is that applications will end up using a memory type that
-- support 'MEMORY_PROPERTY_HOST_COHERENT_BIT' and
-- 'MEMORY_PROPERTY_HOST_CACHED_BIT' together. Either way, applications are
-- expected to look for the first memory type which supports
-- 'MEMORY_PROPERTY_HOST_COHERENT_BIT' and use that. On
-- 'Vulkan.Core10.Enums.PhysicalDeviceType.PHYSICAL_DEVICE_TYPE_INTEGRATED_GPU'
-- with a unified memory architecture, 'MEMORY_PROPERTY_DEVICE_LOCAL_BIT'
-- is less of a concern since all memory is effectively device-local, but
-- on
-- 'Vulkan.Core10.Enums.PhysicalDeviceType.PHYSICAL_DEVICE_TYPE_DISCRETE_GPU',
-- there may be a distinction between a 'MEMORY_PROPERTY_HOST_VISIBLE_BIT'
-- memory type which is additionally 'MEMORY_PROPERTY_DEVICE_LOCAL_BIT' or
-- not.
--
-- On discrete GPUs, using 'MEMORY_PROPERTY_HOST_VISIBLE_BIT',
-- 'MEMORY_PROPERTY_HOST_COHERENT_BIT', and
-- 'MEMORY_PROPERTY_DEVICE_LOCAL_BIT' together is intended for small
-- uploads to device memory which is optimized for fast device access
-- without the need to go through a separate copy operation. Also known as
-- BAR on PCI-e platforms. Peak write performance may be lower than system
-- memory, and is not recommended for large uploads to the device. Common
-- use cases for this type may be updating descriptors in a descriptor heap
-- with
-- 'Vulkan.Extensions.VK_EXT_descriptor_heap.writeResourceDescriptorsEXT'
-- and
-- 'Vulkan.Extensions.VK_EXT_descriptor_heap.writeSamplerDescriptorsEXT',
-- updating descriptors in a descriptor buffer with
-- 'Vulkan.Extensions.VK_EXT_descriptor_buffer.getDescriptorEXT', or
-- writing uniform buffer data.
--
-- Some implementations may support host visible types which are
-- 'MEMORY_PROPERTY_HOST_CACHED_BIT', where some types support
-- 'MEMORY_PROPERTY_HOST_COHERENT_BIT' alongside CACHED, and some types
-- which do not support 'MEMORY_PROPERTY_HOST_COHERENT_BIT' in combination
-- with CACHED. Unless coherency is required by the application’s usage
-- patterns, the 'MEMORY_PROPERTY_HOST_COHERENT_BIT' supporting type is
-- likely to be less optimal. If an application only looks for the CACHED
-- property, it must come before the CACHED | COHERENT memory type in the
-- memory types list, so this suggestion will be followed by default.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_VERSION_1_0 VK_VERSION_1_0>,
-- 'MemoryPropertyFlags'
newtype MemoryPropertyFlagBits = MemoryPropertyFlagBits Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkMemoryPropertyFlagBits" "VK_MEMORY_PROPERTY_DEVICE_LOCAL_BIT"
pattern MEMORY_PROPERTY_DEVICE_LOCAL_BIT = MemoryPropertyFlagBits 0x00000001

-- No documentation found for Nested "VkMemoryPropertyFlagBits" "VK_MEMORY_PROPERTY_HOST_VISIBLE_BIT"
pattern MEMORY_PROPERTY_HOST_VISIBLE_BIT = MemoryPropertyFlagBits 0x00000002

-- No documentation found for Nested "VkMemoryPropertyFlagBits" "VK_MEMORY_PROPERTY_HOST_COHERENT_BIT"
pattern MEMORY_PROPERTY_HOST_COHERENT_BIT = MemoryPropertyFlagBits 0x00000004

-- No documentation found for Nested "VkMemoryPropertyFlagBits" "VK_MEMORY_PROPERTY_HOST_CACHED_BIT"
pattern MEMORY_PROPERTY_HOST_CACHED_BIT = MemoryPropertyFlagBits 0x00000008

-- No documentation found for Nested "VkMemoryPropertyFlagBits" "VK_MEMORY_PROPERTY_LAZILY_ALLOCATED_BIT"
pattern MEMORY_PROPERTY_LAZILY_ALLOCATED_BIT = MemoryPropertyFlagBits 0x00000010

-- No documentation found for Nested "VkMemoryPropertyFlagBits" "VK_MEMORY_PROPERTY_RDMA_CAPABLE_BIT_NV"
pattern MEMORY_PROPERTY_RDMA_CAPABLE_BIT_NV = MemoryPropertyFlagBits 0x00000100

-- No documentation found for Nested "VkMemoryPropertyFlagBits" "VK_MEMORY_PROPERTY_DEVICE_UNCACHED_BIT_AMD"
pattern MEMORY_PROPERTY_DEVICE_UNCACHED_BIT_AMD = MemoryPropertyFlagBits 0x00000080

-- No documentation found for Nested "VkMemoryPropertyFlagBits" "VK_MEMORY_PROPERTY_DEVICE_COHERENT_BIT_AMD"
pattern MEMORY_PROPERTY_DEVICE_COHERENT_BIT_AMD = MemoryPropertyFlagBits 0x00000040

-- No documentation found for Nested "VkMemoryPropertyFlagBits" "VK_MEMORY_PROPERTY_PROTECTED_BIT"
pattern MEMORY_PROPERTY_PROTECTED_BIT = MemoryPropertyFlagBits 0x00000020

conNameMemoryPropertyFlagBits :: String
conNameMemoryPropertyFlagBits = "MemoryPropertyFlagBits"

enumPrefixMemoryPropertyFlagBits :: String
enumPrefixMemoryPropertyFlagBits = "MEMORY_PROPERTY_"

showTableMemoryPropertyFlagBits :: [(MemoryPropertyFlagBits, String)]
showTableMemoryPropertyFlagBits =
  [
    ( MEMORY_PROPERTY_DEVICE_LOCAL_BIT
    , "DEVICE_LOCAL_BIT"
    )
  ,
    ( MEMORY_PROPERTY_HOST_VISIBLE_BIT
    , "HOST_VISIBLE_BIT"
    )
  ,
    ( MEMORY_PROPERTY_HOST_COHERENT_BIT
    , "HOST_COHERENT_BIT"
    )
  ,
    ( MEMORY_PROPERTY_HOST_CACHED_BIT
    , "HOST_CACHED_BIT"
    )
  ,
    ( MEMORY_PROPERTY_LAZILY_ALLOCATED_BIT
    , "LAZILY_ALLOCATED_BIT"
    )
  ,
    ( MEMORY_PROPERTY_RDMA_CAPABLE_BIT_NV
    , "RDMA_CAPABLE_BIT_NV"
    )
  ,
    ( MEMORY_PROPERTY_DEVICE_UNCACHED_BIT_AMD
    , "DEVICE_UNCACHED_BIT_AMD"
    )
  ,
    ( MEMORY_PROPERTY_DEVICE_COHERENT_BIT_AMD
    , "DEVICE_COHERENT_BIT_AMD"
    )
  ,
    ( MEMORY_PROPERTY_PROTECTED_BIT
    , "PROTECTED_BIT"
    )
  ]

instance Show MemoryPropertyFlagBits where
  showsPrec =
    enumShowsPrec
      enumPrefixMemoryPropertyFlagBits
      showTableMemoryPropertyFlagBits
      conNameMemoryPropertyFlagBits
      (\(MemoryPropertyFlagBits x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read MemoryPropertyFlagBits where
  readPrec =
    enumReadPrec
      enumPrefixMemoryPropertyFlagBits
      showTableMemoryPropertyFlagBits
      conNameMemoryPropertyFlagBits
      MemoryPropertyFlagBits
