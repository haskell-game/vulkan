{-# LANGUAGE OverloadedRecordDot #-}
{-# LANGUAGE QuasiQuotes #-}
{-# LANGUAGE TemplateHaskell #-}

{-| Like "WindowedBoot", but for devices that can decode H.264.

Video queues are usually in a family of their own, which can't do anything else.
-}
module Boot
  ( Booted (..)
  , boot
  ) where

import Control.Monad.IO.Class (MonadIO, liftIO)
import Control.Monad.Trans.Resource (ResourceT, allocate)
import Data.Text (Text)
import Data.Text.Encoding (decodeUtf8, encodeUtf8)
import Data.Vector (Vector)
import qualified Data.Vector as V
import Say (sayErr)
import Vulkan.CStruct.Extends (SomeStruct (..), pattern (:&), pattern (::&))
import qualified Vulkan.Core10 as Vk
import qualified Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2 as Vk
import Vulkan.Core11.Promoted_From_VK_KHR_sampler_ycbcr_conversion (PhysicalDeviceSamplerYcbcrConversionFeatures)
import Vulkan.Core13 (pattern API_VERSION_1_3)
import Vulkan.Extensions.VK_EXT_debug_utils (withDebugUtilsMessengerEXT, pattern EXT_DEBUG_UTILS_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_surface (SurfaceKHR)
import Vulkan.Requirement (DeviceRequirement (..), InstanceRequirement (..))
import Vulkan.Utils.DynamicRendering (dynamicRenderingRequirements)
import Vulkan.Utils.Frame (frameDeviceRequirements, frameInstanceRequirements)
import Vulkan.Utils.Initialization (allocateDeviceFromRequirements, pickPhysicalDevice)
import Vulkan.Utils.Misc ((.&&.))
import Vulkan.Utils.QueueAssignment (QueueFamilyIndex (..), QueueSpec (..), assignQueues, isGraphicsQueueFamily, isPresentQueueFamily)
import Vulkan.Utils.Requirements.TH (reqs)
import Vulkan.Utils.Swapchain (Swapchain, SwapchainConfig (..), allocateSwapchain, defaultSwapchainConfig, srgbEncoding)
import Vulkan.Utils.VulkanContext (VulkanContext, mkVulkanContext)
import Vulkan.Utils.WindowAdapter (WindowAdapter (..))
import qualified Vulkan.Video as Vk
import Vulkan.Zero (zero)
import qualified VulkanMemoryAllocator as VMA
import VulkanMemoryAllocator.Utils (allocatorCreateInfo)
import WindowedBoot (debugMessengerCreateInfo)

data Booted rr = Booted
  { context :: VulkanContext rr
  , allocator :: VMA.Allocator
  , swapchain :: Swapchain
  , decodeFamily :: QueueFamilyIndex
  , decodeQueue :: Vk.Queue
  }

data Roles a = Roles
  { draw :: a
  , decode :: a
  }
  deriving (Functor, Foldable, Traversable)

boot :: Text -> WindowAdapter (ResourceT IO) -> ResourceT IO (Booted rr)
boot name adapter = do
  inst <-
    adapter.waAllocateInstance
      (Just zero{Vk.applicationName = Just (encodeUtf8 name), Vk.apiVersion = API_VERSION_1_3})
      (RequireInstanceExtension Nothing EXT_DEBUG_UTILS_EXTENSION_NAME minBound : frameInstanceRequirements)
      [RequireInstanceLayer "VK_LAYER_KHRONOS_validation" minBound]
  _ <- withDebugUtilsMessengerEXT inst debugMessengerCreateInfo Nothing allocate
  surface <- adapter.waAllocateSurface inst

  candidate <- pickPhysicalDevice inst (suitable surface) fst
  ((_, (queueInfos, getQueues)), physical) <- maybe (fail "no device can decode H.264 and draw to the window") pure candidate
  properties <- Vk.getPhysicalDeviceProperties physical
  sayErr $ "Using device: " <> decodeUtf8 properties.deviceName

  device <- allocateDeviceFromRequirements requirements [] physical zero{Vk.queueCreateInfos = SomeStruct <$> queueInfos}
  queues <- liftIO (getQueues device)
  (_, allocator) <- VMA.withAllocator (allocatorCreateInfo zero API_VERSION_1_3 inst physical device) allocate
  context <- liftIO $ mkVulkanContext inst physical device (pure queues.draw)

  size <- adapter.waDrawableSize
  swapchain <- allocateSwapchain physical device swapchainConfig Vk.NULL_HANDLE size surface
  let (decodeFamily, decodeQueue) = queues.decode
  pure Booted{..}

requirements :: [DeviceRequirement]
requirements =
  frameDeviceRequirements
    <> dynamicRenderingRequirements
    <> [reqs|PhysicalDeviceSamplerYcbcrConversionFeatures.samplerYcbcrConversion|]
    <> map
      (\extension -> RequireDeviceExtension Nothing extension minBound)
      [ Vk.KHR_VIDEO_QUEUE_EXTENSION_NAME
      , Vk.KHR_VIDEO_DECODE_QUEUE_EXTENSION_NAME
      , Vk.KHR_VIDEO_DECODE_H264_EXTENSION_NAME
      ]

swapchainConfig :: SwapchainConfig
swapchainConfig = defaultSwapchainConfig{scSurfaceFormatPreferences = [srgbEncoding]}

type Assignment = (Vector (Vk.DeviceQueueCreateInfo '[]), Vk.Device -> IO (Roles (QueueFamilyIndex, Vk.Queue)))

suitable :: (MonadIO m) => SurfaceKHR -> Vk.PhysicalDevice -> m (Maybe (Bool, Assignment))
suitable surface physical = do
  properties <- Vk.getPhysicalDeviceProperties physical
  families <- Vk.getPhysicalDeviceQueueFamilyProperties2 physical
  let
    isDiscrete = properties.deviceType == Vk.PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
    canDecode (QueueFamilyIndex index) = decodesH264 (families V.! fromIntegral index)
  assignment <-
    assignQueues
      physical
      Roles
        { draw = QueueSpec 1 \index family ->
            (isGraphicsQueueFamily family &&) <$> isPresentQueueFamily physical surface index
        , decode = QueueSpec 1 \index _ -> pure (canDecode index)
        }
  pure $ (isDiscrete,) <$> assignment

decodesH264 :: Vk.QueueFamilyProperties2 '[Vk.QueueFamilyVideoPropertiesKHR] -> Bool
decodesH264 (_ ::& video :& ()) = video.videoCodecOperations .&&. Vk.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR
