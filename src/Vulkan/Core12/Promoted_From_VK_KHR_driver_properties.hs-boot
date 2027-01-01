{-# language CPP #-}
-- No documentation found for Chapter "Promoted_From_VK_KHR_driver_properties"
module Vulkan.Core12.Promoted_From_VK_KHR_driver_properties  ( PhysicalDeviceDriverProperties
                                                             , ConformanceVersion
                                                             ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data PhysicalDeviceDriverProperties

instance ToCStruct PhysicalDeviceDriverProperties
instance Show PhysicalDeviceDriverProperties

instance FromCStruct PhysicalDeviceDriverProperties


data ConformanceVersion

instance ToCStruct ConformanceVersion
instance Show ConformanceVersion

instance FromCStruct ConformanceVersion

