{-# language CPP #-}
-- No documentation found for Chapter "DeviceInitialization"
module Vulkan.Core10.DeviceInitialization  ( InstanceCreateInfo
                                           , FormatProperties
                                           , ImageFormatProperties
                                           , PhysicalDeviceFeatures
                                           , PhysicalDeviceMemoryProperties
                                           , PhysicalDeviceProperties
                                           , QueueFamilyProperties
                                           ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)
import {-# SOURCE #-} Vulkan.CStruct.Extends (Chain)
import {-# SOURCE #-} Vulkan.CStruct.Extends (Extendss)
import {-# SOURCE #-} Vulkan.CStruct.Extends (PeekChain)
import {-# SOURCE #-} Vulkan.CStruct.Extends (PokeChain)
type role InstanceCreateInfo nominal
data InstanceCreateInfo (es :: [Type])

instance ( Extendss InstanceCreateInfo es
         , PokeChain es ) => ToCStruct (InstanceCreateInfo es)
instance Show (Chain es) => Show (InstanceCreateInfo es)

instance ( Extendss InstanceCreateInfo es
         , PeekChain es ) => FromCStruct (InstanceCreateInfo es)


data FormatProperties

instance ToCStruct FormatProperties
instance Show FormatProperties

instance FromCStruct FormatProperties


data ImageFormatProperties

instance ToCStruct ImageFormatProperties
instance Show ImageFormatProperties

instance FromCStruct ImageFormatProperties


data PhysicalDeviceFeatures

instance ToCStruct PhysicalDeviceFeatures
instance Show PhysicalDeviceFeatures

instance FromCStruct PhysicalDeviceFeatures


data PhysicalDeviceMemoryProperties

instance ToCStruct PhysicalDeviceMemoryProperties
instance Show PhysicalDeviceMemoryProperties

instance FromCStruct PhysicalDeviceMemoryProperties


data PhysicalDeviceProperties

instance ToCStruct PhysicalDeviceProperties
instance Show PhysicalDeviceProperties

instance FromCStruct PhysicalDeviceProperties


data QueueFamilyProperties

instance ToCStruct QueueFamilyProperties
instance Show QueueFamilyProperties

instance FromCStruct QueueFamilyProperties

