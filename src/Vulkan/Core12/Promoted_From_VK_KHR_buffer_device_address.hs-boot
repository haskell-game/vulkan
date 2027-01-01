{-# language CPP #-}
-- No documentation found for Chapter "Promoted_From_VK_KHR_buffer_device_address"
module Vulkan.Core12.Promoted_From_VK_KHR_buffer_device_address  ( BufferOpaqueCaptureAddressCreateInfo
                                                                 , MemoryOpaqueCaptureAddressAllocateInfo
                                                                 , PhysicalDeviceBufferDeviceAddressFeatures
                                                                 , BufferDeviceAddressInfo
                                                                 , DeviceMemoryOpaqueCaptureAddressInfo
                                                                 ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data BufferOpaqueCaptureAddressCreateInfo

instance ToCStruct BufferOpaqueCaptureAddressCreateInfo
instance Show BufferOpaqueCaptureAddressCreateInfo

instance FromCStruct BufferOpaqueCaptureAddressCreateInfo


data MemoryOpaqueCaptureAddressAllocateInfo

instance ToCStruct MemoryOpaqueCaptureAddressAllocateInfo
instance Show MemoryOpaqueCaptureAddressAllocateInfo

instance FromCStruct MemoryOpaqueCaptureAddressAllocateInfo


data PhysicalDeviceBufferDeviceAddressFeatures

instance ToCStruct PhysicalDeviceBufferDeviceAddressFeatures
instance Show PhysicalDeviceBufferDeviceAddressFeatures

instance FromCStruct PhysicalDeviceBufferDeviceAddressFeatures


data BufferDeviceAddressInfo

instance ToCStruct BufferDeviceAddressInfo
instance Show BufferDeviceAddressInfo

instance FromCStruct BufferDeviceAddressInfo


data DeviceMemoryOpaqueCaptureAddressInfo

instance ToCStruct DeviceMemoryOpaqueCaptureAddressInfo
instance Show DeviceMemoryOpaqueCaptureAddressInfo

instance FromCStruct DeviceMemoryOpaqueCaptureAddressInfo

