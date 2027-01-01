{-# language CPP #-}
{-# language NoDuplicateRecordFields #-}
-- No documentation found for Chapter "Dynamic"
module Vulkan.Video.Dynamic  ( VideoInstanceCmds(..)
                             , getVideoInstanceCmds
                             , VideoDeviceCmds(..)
                             , getVideoDeviceCmds
                             ) where

import Vulkan.Dynamic.Extension (GetProcAddr)
import qualified Vulkan.Dynamic.Extension (load)
import Foreign.C.Types (CSize)
import Foreign.Ptr (FunPtr)
import Foreign.Ptr (Ptr)
import GHC.Ptr (Ptr(Ptr))
import Data.Word (Word32)
import Vulkan.NamedType ((:::))
import Vulkan.Core10.AllocationCallbacks (AllocationCallbacks)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_queue (BindVideoSessionMemoryInfoKHR)
import Vulkan.Core10.Handles (CommandBuffer_T)
import Vulkan.Dynamic (DeviceCmds(deviceExtensionCmds))
import Vulkan.Core10.Handles (Device_T)
import Vulkan.Dynamic (InstanceCmds(instanceExtensionCmds))
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_queue (PhysicalDeviceVideoEncodeQualityLevelInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_queue (PhysicalDeviceVideoFormatInfoKHR)
import Vulkan.Core10.Handles (PhysicalDevice_T)
import Vulkan.Core10.Enums.Result (Result)
import Vulkan.CStruct.Extends (SomeStruct)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_queue (VideoBeginCodingInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_queue (VideoCapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_queue (VideoCodingControlInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_decode_queue (VideoDecodeInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_queue (VideoEncodeInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_queue (VideoEncodeQualityLevelPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_queue (VideoEncodeSessionParametersFeedbackInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_encode_queue (VideoEncodeSessionParametersGetInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_queue (VideoEndCodingInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_queue (VideoFormatPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_queue (VideoProfileInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_queue (VideoSessionCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Video.Handles (VideoSessionKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_queue (VideoSessionMemoryRequirementsKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_queue (VideoSessionParametersCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Video.Handles (VideoSessionParametersKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_video_queue (VideoSessionParametersUpdateInfoKHR)
data VideoInstanceCmds = VideoInstanceCmds
  { pVkGetPhysicalDeviceVideoCapabilitiesKHR :: FunPtr (Ptr PhysicalDevice_T -> ("pVideoProfile" ::: Ptr (SomeStruct VideoProfileInfoKHR)) -> ("pCapabilities" ::: Ptr (SomeStruct VideoCapabilitiesKHR)) -> IO Result)
  , pVkGetPhysicalDeviceVideoFormatPropertiesKHR :: FunPtr (Ptr PhysicalDevice_T -> ("pVideoFormatInfo" ::: Ptr (SomeStruct PhysicalDeviceVideoFormatInfoKHR)) -> ("pVideoFormatPropertyCount" ::: Ptr Word32) -> ("pVideoFormatProperties" ::: Ptr (SomeStruct VideoFormatPropertiesKHR)) -> IO Result)
  , pVkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR :: FunPtr (Ptr PhysicalDevice_T -> ("pQualityLevelInfo" ::: Ptr PhysicalDeviceVideoEncodeQualityLevelInfoKHR) -> ("pQualityLevelProperties" ::: Ptr (SomeStruct VideoEncodeQualityLevelPropertiesKHR)) -> IO Result)
  }
deriving instance Eq VideoInstanceCmds
deriving instance Show VideoInstanceCmds

getVideoInstanceCmds :: InstanceCmds -> IO VideoInstanceCmds
getVideoInstanceCmds cmds = Vulkan.Dynamic.Extension.load fill (instanceExtensionCmds cmds)
 where
  fill :: GetProcAddr -> IO VideoInstanceCmds
  fill getProcAddr = do
    pVkGetPhysicalDeviceVideoCapabilitiesKHR <- getProcAddr (Ptr "vkGetPhysicalDeviceVideoCapabilitiesKHR"#)
    pVkGetPhysicalDeviceVideoFormatPropertiesKHR <- getProcAddr (Ptr "vkGetPhysicalDeviceVideoFormatPropertiesKHR"#)
    pVkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR <- getProcAddr (Ptr "vkGetPhysicalDeviceVideoEncodeQualityLevelPropertiesKHR"#)
    pure VideoInstanceCmds{..}

data VideoDeviceCmds = VideoDeviceCmds
  { pVkCreateVideoSessionKHR :: FunPtr (Ptr Device_T -> ("pCreateInfo" ::: Ptr (SomeStruct VideoSessionCreateInfoKHR)) -> ("pAllocator" ::: Ptr AllocationCallbacks) -> ("pVideoSession" ::: Ptr VideoSessionKHR) -> IO Result)
  , pVkDestroyVideoSessionKHR :: FunPtr (Ptr Device_T -> VideoSessionKHR -> ("pAllocator" ::: Ptr AllocationCallbacks) -> IO ())
  , pVkCreateVideoSessionParametersKHR :: FunPtr (Ptr Device_T -> ("pCreateInfo" ::: Ptr (SomeStruct VideoSessionParametersCreateInfoKHR)) -> ("pAllocator" ::: Ptr AllocationCallbacks) -> ("pVideoSessionParameters" ::: Ptr VideoSessionParametersKHR) -> IO Result)
  , pVkUpdateVideoSessionParametersKHR :: FunPtr (Ptr Device_T -> VideoSessionParametersKHR -> ("pUpdateInfo" ::: Ptr (SomeStruct VideoSessionParametersUpdateInfoKHR)) -> IO Result)
  , pVkGetEncodedVideoSessionParametersKHR :: FunPtr (Ptr Device_T -> ("pVideoSessionParametersInfo" ::: Ptr (SomeStruct VideoEncodeSessionParametersGetInfoKHR)) -> ("pFeedbackInfo" ::: Ptr (SomeStruct VideoEncodeSessionParametersFeedbackInfoKHR)) -> ("pDataSize" ::: Ptr CSize) -> ("pData" ::: Ptr ()) -> IO Result)
  , pVkDestroyVideoSessionParametersKHR :: FunPtr (Ptr Device_T -> VideoSessionParametersKHR -> ("pAllocator" ::: Ptr AllocationCallbacks) -> IO ())
  , pVkGetVideoSessionMemoryRequirementsKHR :: FunPtr (Ptr Device_T -> VideoSessionKHR -> ("pMemoryRequirementsCount" ::: Ptr Word32) -> ("pMemoryRequirements" ::: Ptr VideoSessionMemoryRequirementsKHR) -> IO Result)
  , pVkBindVideoSessionMemoryKHR :: FunPtr (Ptr Device_T -> VideoSessionKHR -> ("bindSessionMemoryInfoCount" ::: Word32) -> ("pBindSessionMemoryInfos" ::: Ptr BindVideoSessionMemoryInfoKHR) -> IO Result)
  , pVkCmdDecodeVideoKHR :: FunPtr (Ptr CommandBuffer_T -> ("pDecodeInfo" ::: Ptr (SomeStruct VideoDecodeInfoKHR)) -> IO ())
  , pVkCmdBeginVideoCodingKHR :: FunPtr (Ptr CommandBuffer_T -> ("pBeginInfo" ::: Ptr (SomeStruct VideoBeginCodingInfoKHR)) -> IO ())
  , pVkCmdControlVideoCodingKHR :: FunPtr (Ptr CommandBuffer_T -> ("pCodingControlInfo" ::: Ptr (SomeStruct VideoCodingControlInfoKHR)) -> IO ())
  , pVkCmdEndVideoCodingKHR :: FunPtr (Ptr CommandBuffer_T -> ("pEndCodingInfo" ::: Ptr VideoEndCodingInfoKHR) -> IO ())
  , pVkCmdEncodeVideoKHR :: FunPtr (Ptr CommandBuffer_T -> ("pEncodeInfo" ::: Ptr (SomeStruct VideoEncodeInfoKHR)) -> IO ())
  }
deriving instance Eq VideoDeviceCmds
deriving instance Show VideoDeviceCmds

getVideoDeviceCmds :: DeviceCmds -> IO VideoDeviceCmds
getVideoDeviceCmds cmds = Vulkan.Dynamic.Extension.load fill (deviceExtensionCmds cmds)
 where
  fill :: GetProcAddr -> IO VideoDeviceCmds
  fill getProcAddr = do
    pVkCreateVideoSessionKHR <- getProcAddr (Ptr "vkCreateVideoSessionKHR"#)
    pVkDestroyVideoSessionKHR <- getProcAddr (Ptr "vkDestroyVideoSessionKHR"#)
    pVkCreateVideoSessionParametersKHR <- getProcAddr (Ptr "vkCreateVideoSessionParametersKHR"#)
    pVkUpdateVideoSessionParametersKHR <- getProcAddr (Ptr "vkUpdateVideoSessionParametersKHR"#)
    pVkGetEncodedVideoSessionParametersKHR <- getProcAddr (Ptr "vkGetEncodedVideoSessionParametersKHR"#)
    pVkDestroyVideoSessionParametersKHR <- getProcAddr (Ptr "vkDestroyVideoSessionParametersKHR"#)
    pVkGetVideoSessionMemoryRequirementsKHR <- getProcAddr (Ptr "vkGetVideoSessionMemoryRequirementsKHR"#)
    pVkBindVideoSessionMemoryKHR <- getProcAddr (Ptr "vkBindVideoSessionMemoryKHR"#)
    pVkCmdDecodeVideoKHR <- getProcAddr (Ptr "vkCmdDecodeVideoKHR"#)
    pVkCmdBeginVideoCodingKHR <- getProcAddr (Ptr "vkCmdBeginVideoCodingKHR"#)
    pVkCmdControlVideoCodingKHR <- getProcAddr (Ptr "vkCmdControlVideoCodingKHR"#)
    pVkCmdEndVideoCodingKHR <- getProcAddr (Ptr "vkCmdEndVideoCodingKHR"#)
    pVkCmdEncodeVideoKHR <- getProcAddr (Ptr "vkCmdEncodeVideoKHR"#)
    pure VideoDeviceCmds{..}

