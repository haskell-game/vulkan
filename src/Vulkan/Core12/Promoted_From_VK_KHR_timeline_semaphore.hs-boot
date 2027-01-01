{-# language CPP #-}
-- No documentation found for Chapter "Promoted_From_VK_KHR_timeline_semaphore"
module Vulkan.Core12.Promoted_From_VK_KHR_timeline_semaphore  ( PhysicalDeviceTimelineSemaphoreFeatures
                                                              , PhysicalDeviceTimelineSemaphoreProperties
                                                              , SemaphoreTypeCreateInfo
                                                              , TimelineSemaphoreSubmitInfo
                                                              , SemaphoreSignalInfo
                                                              , SemaphoreWaitInfo
                                                              ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)

data PhysicalDeviceTimelineSemaphoreFeatures

instance ToCStruct PhysicalDeviceTimelineSemaphoreFeatures
instance Show PhysicalDeviceTimelineSemaphoreFeatures

instance FromCStruct PhysicalDeviceTimelineSemaphoreFeatures


data PhysicalDeviceTimelineSemaphoreProperties

instance ToCStruct PhysicalDeviceTimelineSemaphoreProperties
instance Show PhysicalDeviceTimelineSemaphoreProperties

instance FromCStruct PhysicalDeviceTimelineSemaphoreProperties


data SemaphoreTypeCreateInfo

instance ToCStruct SemaphoreTypeCreateInfo
instance Show SemaphoreTypeCreateInfo

instance FromCStruct SemaphoreTypeCreateInfo


data TimelineSemaphoreSubmitInfo

instance ToCStruct TimelineSemaphoreSubmitInfo
instance Show TimelineSemaphoreSubmitInfo

instance FromCStruct TimelineSemaphoreSubmitInfo


data SemaphoreSignalInfo

instance ToCStruct SemaphoreSignalInfo
instance Show SemaphoreSignalInfo

instance FromCStruct SemaphoreSignalInfo


data SemaphoreWaitInfo

instance ToCStruct SemaphoreWaitInfo
instance Show SemaphoreWaitInfo

instance FromCStruct SemaphoreWaitInfo

