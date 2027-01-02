{-| Queues for video coding.

Pass them to 'Vulkan.Utils.Queues.allocateDeviceWith'. They are optional until
you set 'isRequired'.
-}
module Vulkan.Video.Utils.Queues
  ( decodeH264
  , encodeH264
  ) where

import Data.ByteString (ByteString)
import Data.Vector qualified as V
import Vulkan.CStruct.Extends (pattern (:&), pattern (::&))
import Vulkan.Core10 (PhysicalDeviceFeatures (..))
import Vulkan.Core11 qualified as Vk
import Vulkan.Requirement (DeviceRequirement (..))
import Vulkan.Utils.Frame (syncDeviceRequirements)
import Vulkan.Utils.Misc ((.&&.))
import Vulkan.Utils.QueueAssignment (QueueFamilyIndex (..))
import Vulkan.Utils.Queues (ExtraQueue (..))
import Vulkan.Video qualified as Vk

decodeH264 :: ExtraQueue
decodeH264 = codingQueue Vk.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR [Vk.KHR_VIDEO_DECODE_QUEUE_EXTENSION_NAME, Vk.KHR_VIDEO_DECODE_H264_EXTENSION_NAME]

-- | Comes with everything that "Vulkan.Video.Utils.Recording" needs.
encodeH264 :: ExtraQueue
encodeH264 = queue{requirements = storageFormats : syncDeviceRequirements <> queue.requirements}
  where
    queue = codingQueue Vk.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR [Vk.KHR_VIDEO_ENCODE_QUEUE_EXTENSION_NAME, Vk.KHR_VIDEO_ENCODE_H264_EXTENSION_NAME]
    storageFormats =
      RequireDeviceFeature
        { featureName = "shaderStorageImageExtendedFormats"
        , checkFeature = \features -> features.shaderStorageImageExtendedFormats
        , enableFeature = \features -> features{shaderStorageImageExtendedFormats = True}
        }

codingQueue :: Vk.VideoCodecOperationFlagBitsKHR -> [ByteString] -> ExtraQueue
codingQueue operation extensions =
  ExtraQueue
    { isRequired = False
    , isSuitable = \physical (QueueFamilyIndex family) -> do
        families <- Vk.getPhysicalDeviceQueueFamilyProperties2 @'[Vk.QueueFamilyVideoPropertiesKHR] physical
        let _ ::& video :& () = families V.! fromIntegral family
        pure $ video.videoCodecOperations .&&. operation
    , requirements = [RequireDeviceExtension Nothing extension minBound | extension <- Vk.KHR_VIDEO_QUEUE_EXTENSION_NAME : extensions]
    }
