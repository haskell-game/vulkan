{-# LANGUAGE OverloadedLists #-}
{-# LANGUAGE OverloadedRecordDot #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE QuasiQuotes #-}
{-# LANGUAGE NoFieldSelectors #-}

{-| Like "WindowedBoot" and "HeadlessBoot", plus queues for video commands.

Discrete GPUs are preferred.
-}
module VideoBoot
  ( VideoConfig (..)
  , Operation (..)
  , Booted (..)
  , VideoQueue (..)
  , bootWindowed
  , bootHeadless
  ) where

import Control.Monad.IO.Class (MonadIO, liftIO)
import Control.Monad.Trans.Resource (ResourceT, allocate)
import Data.ByteString (ByteString)
import Data.Foldable (toList)
import Data.Text (Text)
import Data.Text.Encoding (decodeUtf8, encodeUtf8)
import Data.Vector (Vector)
import qualified Data.Vector as V
import Data.Word (Word32)
import Say (sayErr)
import Vulkan.CStruct.Extends (SomeStruct (..), pattern (:&), pattern (::&))
import qualified Vulkan.Core10 as Vk
import qualified Vulkan.Core11 as Vk
import Vulkan.Core13 (pattern API_VERSION_1_3)
import Vulkan.Extensions.VK_EXT_debug_utils (withDebugUtilsMessengerEXT, pattern EXT_DEBUG_UTILS_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_surface (SurfaceKHR)
import Vulkan.Requirement (DeviceRequirement (..), InstanceRequirement (..))
import Vulkan.Utils.Frame (frameDeviceRequirements, frameInstanceRequirements, syncDeviceRequirements)
import qualified Vulkan.Utils.Init.Headless as Headless
import Vulkan.Utils.Initialization (allocateDeviceFromRequirements, pickPhysicalDevice)
import Vulkan.Utils.Misc ((.&&.))
import Vulkan.Utils.QueueAssignment (QueueFamilyIndex (..), QueueSpec (..), assignQueues, isGraphicsQueueFamily, isPresentQueueFamily)
import Vulkan.Utils.Swapchain (Swapchain, SwapchainConfig, allocateSwapchain)
import Vulkan.Utils.VulkanContext (VulkanContext, mkVulkanContext)
import Vulkan.Utils.WindowAdapter (WindowAdapter (..))
import qualified Vulkan.Video as Vk
import Vulkan.Zero (zero)
import qualified VulkanMemoryAllocator as VMA
import VulkanMemoryAllocator.Utils (allocatorCreateInfo)
import WindowedBoot (debugMessengerCreateInfo)

data VideoConfig f = VideoConfig
  { appName :: Text
  , operations :: f Operation
  -- ^ Each one gets its own queue.
  , deviceReqs :: [DeviceRequirement]
  }

data Operation = DecodeH264 | EncodeH264
  deriving (Show)

data Booted f rr = Booted
  { context :: VulkanContext rr
  , allocator :: VMA.Allocator
  , video :: f VideoQueue
  }

data VideoQueue = VideoQueue
  { family :: Word32
  , queue :: Vk.Queue
  }

bootWindowed :: (Traversable f) => VideoConfig f -> SwapchainConfig -> WindowAdapter (ResourceT IO) -> ResourceT IO (Booted f rr, Swapchain)
bootWindowed config swapchainConfig adapter = do
  inst <- adapter.waAllocateInstance (applicationInfo config) (debugUtils : frameInstanceRequirements) validation
  surface <- adapter.waAllocateSurface inst
  (physical, device, booted) <- bootDevice config frameDeviceRequirements (Just surface) inst
  size <- adapter.waDrawableSize
  swapchain <- allocateSwapchain physical device swapchainConfig Vk.NULL_HANDLE size surface
  pure (booted, swapchain)

bootHeadless :: (Traversable f) => VideoConfig f -> ResourceT IO (Booted f rr)
bootHeadless config = do
  inst <- Headless.allocateInstance (applicationInfo config) [debugUtils] validation
  (_, _, booted) <- bootDevice config syncDeviceRequirements Nothing inst
  pure booted

applicationInfo :: VideoConfig f -> Maybe Vk.ApplicationInfo
applicationInfo config = Just zero{Vk.applicationName = Just (encodeUtf8 config.appName), Vk.apiVersion = API_VERSION_1_3}

debugUtils :: InstanceRequirement
debugUtils = RequireInstanceExtension Nothing EXT_DEBUG_UTILS_EXTENSION_NAME minBound

validation :: [InstanceRequirement]
validation = [RequireInstanceLayer "VK_LAYER_KHRONOS_validation" minBound]

data Roles f a = Roles
  { draw :: a
  , video :: f a
  }
  deriving (Functor, Foldable, Traversable)

bootDevice :: (Traversable f) => VideoConfig f -> [DeviceRequirement] -> Maybe SurfaceKHR -> Vk.Instance -> ResourceT IO (Vk.PhysicalDevice, Vk.Device, Booted f rr)
bootDevice config baseReqs surface inst = do
  _ <- withDebugUtilsMessengerEXT inst debugMessengerCreateInfo Nothing allocate
  candidate <- pickPhysicalDevice inst (suitable config.operations surface) fst
  ((_, (queueInfos, getQueues)), physical) <- maybe (fail noDevice) pure candidate
  properties <- Vk.getPhysicalDeviceProperties physical
  sayErr $ "Using device: " <> decodeUtf8 properties.deviceName

  device <- allocateDeviceFromRequirements requirements [] physical zero{Vk.queueCreateInfos = SomeStruct <$> queueInfos}
  queues <- liftIO (getQueues device)
  (_, allocator) <- VMA.withAllocator (allocatorCreateInfo zero API_VERSION_1_3 inst physical device) allocate
  context <- liftIO $ mkVulkanContext inst physical device (pure queues.draw)
  let video = (\(QueueFamilyIndex family, queue) -> VideoQueue{family, queue}) <$> queues.video
  pure (physical, device, Booted{context, allocator, video})
  where
    noDevice = "no device can draw and do " <> show (toList config.operations)
    requirements =
      baseReqs
        <> config.deviceReqs
        <> map
          (\extension -> RequireDeviceExtension Nothing extension minBound)
          (Vk.KHR_VIDEO_QUEUE_EXTENSION_NAME : foldMap extensions config.operations)

extensions :: Operation -> [ByteString]
extensions = \case
  DecodeH264 -> [Vk.KHR_VIDEO_DECODE_QUEUE_EXTENSION_NAME, Vk.KHR_VIDEO_DECODE_H264_EXTENSION_NAME]
  EncodeH264 -> [Vk.KHR_VIDEO_ENCODE_QUEUE_EXTENSION_NAME, Vk.KHR_VIDEO_ENCODE_H264_EXTENSION_NAME]

operationFlag :: Operation -> Vk.VideoCodecOperationFlagBitsKHR
operationFlag = \case
  DecodeH264 -> Vk.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR
  EncodeH264 -> Vk.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR

type Assignment f = (Vector (Vk.DeviceQueueCreateInfo '[]), Vk.Device -> IO (Roles f (QueueFamilyIndex, Vk.Queue)))

suitable :: (Traversable f, MonadIO m) => f Operation -> Maybe SurfaceKHR -> Vk.PhysicalDevice -> m (Maybe (Bool, Assignment f))
suitable wanted surface physical = do
  properties <- Vk.getPhysicalDeviceProperties physical
  families <- Vk.getPhysicalDeviceQueueFamilyProperties2 physical
  let
    isDiscrete = properties.deviceType == Vk.PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
    supports operation (QueueFamilyIndex index) = supported (families V.! fromIntegral index) .&&. operationFlag operation
  assignment <-
    assignQueues
      physical
      Roles
        { draw = QueueSpec 1 \index family ->
            (isGraphicsQueueFamily family &&) <$> maybe (pure True) (\target -> isPresentQueueFamily physical target index) surface
        , video = (\operation -> QueueSpec 1 \index _ -> pure (supports operation index)) <$> wanted
        }
  pure $ (isDiscrete,) <$> assignment

supported :: Vk.QueueFamilyProperties2 '[Vk.QueueFamilyVideoPropertiesKHR] -> Vk.VideoCodecOperationFlagsKHR
supported (_ ::& video :& ()) = video.videoCodecOperations
