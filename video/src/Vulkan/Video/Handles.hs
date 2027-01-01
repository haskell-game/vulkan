{-# language CPP #-}
-- No documentation found for Chapter "Handles"
module Vulkan.Video.Handles  ( VideoSessionKHR(..)
                             , VideoSessionParametersKHR(..)
                             , PhysicalDevice(..)
                             , Device(..)
                             , CommandBuffer(..)
                             , DeviceMemory(..)
                             , Buffer(..)
                             , ImageView(..)
                             , QueryPool(..)
                             ) where

import GHC.Show (showParen)
import Numeric (showHex)
import Vulkan.Zero (Zero)
import Foreign.Storable (Storable)
import Data.Word (Word64)
import Vulkan.Core10.APIConstants (HasObjectType(..))
import Vulkan.Core10.APIConstants (IsHandle)
import Vulkan.Core10.Enums.ObjectType (ObjectType(OBJECT_TYPE_VIDEO_SESSION_KHR))
import Vulkan.Core10.Enums.ObjectType (ObjectType(OBJECT_TYPE_VIDEO_SESSION_PARAMETERS_KHR))
import Vulkan.Core10.Handles (Buffer(..))
import Vulkan.Core10.Handles (CommandBuffer(..))
import Vulkan.Core10.Handles (Device(..))
import Vulkan.Core10.Handles (DeviceMemory(..))
import Vulkan.Core10.Handles (ImageView(..))
import Vulkan.Core10.Handles (PhysicalDevice(..))
import Vulkan.Core10.Handles (QueryPool(..))
-- | VkVideoSessionKHR - Opaque handle to a video session object
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_DEFINE_NON_DISPATCHABLE_HANDLE VK_DEFINE_NON_DISPATCHABLE_HANDLE>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR',
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR',
-- 'Vulkan.Extensions.VK_KHR_video_queue.bindVideoSessionMemoryKHR',
-- 'Vulkan.Extensions.VK_KHR_video_queue.createVideoSessionKHR',
-- 'Vulkan.Extensions.VK_KHR_video_queue.destroyVideoSessionKHR',
-- 'Vulkan.Extensions.VK_KHR_video_queue.getVideoSessionMemoryRequirementsKHR'
newtype VideoSessionKHR = VideoSessionKHR Word64
  deriving newtype (Eq, Ord, Storable, Zero)
  deriving anyclass (IsHandle)
instance HasObjectType VideoSessionKHR where
  objectTypeAndHandle (VideoSessionKHR h) = (OBJECT_TYPE_VIDEO_SESSION_KHR, h)
instance Show VideoSessionKHR where
  showsPrec p (VideoSessionKHR x) = showParen (p >= 11) (showString "VideoSessionKHR 0x" . showHex x)


-- | VkVideoSessionParametersKHR - Opaque handle to a video session
-- parameters object
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_DEFINE_NON_DISPATCHABLE_HANDLE VK_DEFINE_NON_DISPATCHABLE_HANDLE>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_queue VK_KHR_video_queue>,
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR',
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeSessionParametersGetInfoKHR',
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR',
-- 'Vulkan.Extensions.VK_KHR_video_queue.createVideoSessionParametersKHR',
-- 'Vulkan.Extensions.VK_KHR_video_queue.destroyVideoSessionParametersKHR',
-- 'Vulkan.Extensions.VK_KHR_video_queue.updateVideoSessionParametersKHR'
newtype VideoSessionParametersKHR = VideoSessionParametersKHR Word64
  deriving newtype (Eq, Ord, Storable, Zero)
  deriving anyclass (IsHandle)
instance HasObjectType VideoSessionParametersKHR where
  objectTypeAndHandle (VideoSessionParametersKHR h) = ( OBJECT_TYPE_VIDEO_SESSION_PARAMETERS_KHR
                                                      , h )
instance Show VideoSessionParametersKHR where
  showsPrec p (VideoSessionParametersKHR x) = showParen (p >= 11) (showString "VideoSessionParametersKHR 0x" . showHex x)

