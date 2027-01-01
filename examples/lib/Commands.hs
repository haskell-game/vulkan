{-# LANGUAGE OverloadedRecordDot #-}

-- | Recording and submitting commands outside of the window loop.
module Commands
  ( allocateCommands
  , oneTime
  , submit
  ) where

import Control.Monad.IO.Class (MonadIO)
import Control.Monad.Trans.Resource (ResourceT, allocate)
import qualified Data.Vector as V
import Data.Word (Word32)
import Vulkan.CStruct.Extends (SomeStruct (..))
import qualified Vulkan.Core10 as CommandBufferBeginInfo (CommandBufferBeginInfo (..))
import qualified Vulkan.Core10 as CommandPoolCreateInfo (CommandPoolCreateInfo (..))
import qualified Vulkan.Core10 as Vk
import qualified Vulkan.Core13 as Vk
import Vulkan.Utils.Frame (SubmitExtras (..))
import Vulkan.Zero (zero)

import PingPong (PingPong)
import qualified PingPong

-- | A command buffer for each frame in flight, to record anew every time.
allocateCommands :: Vk.Device -> Word32 -> ResourceT IO (PingPong Vk.CommandBuffer)
allocateCommands device family = do
  (_, pool) <- Vk.withCommandPool device poolInfo Nothing allocate
  PingPong.twice $ V.head . snd <$> Vk.withCommandBuffers device (buffersInfo pool) allocate
  where
    poolInfo =
      zero
        { CommandPoolCreateInfo.flags = Vk.COMMAND_POOL_CREATE_RESET_COMMAND_BUFFER_BIT
        , CommandPoolCreateInfo.queueFamilyIndex = family
        }
    buffersInfo pool =
      zero
        { Vk.commandPool = pool
        , Vk.level = Vk.COMMAND_BUFFER_LEVEL_PRIMARY
        , Vk.commandBufferCount = 1
        }

-- | Record commands to submit once.
oneTime :: (MonadIO m) => Vk.CommandBuffer -> m () -> m ()
oneTime commands = Vk.useCommandBuffer commands zero{CommandBufferBeginInfo.flags = Vk.COMMAND_BUFFER_USAGE_ONE_TIME_SUBMIT_BIT}

submit :: Vk.Queue -> SubmitExtras -> Vk.CommandBuffer -> IO ()
submit queue extras commands = Vk.queueSubmit2 queue (V.singleton (SomeStruct info)) Vk.NULL_HANDLE
  where
    info =
      zero
        { Vk.waitSemaphoreInfos = V.fromList [semaphoreInfo semaphore stage value | (semaphore, stage, value) <- extras.waits]
        , Vk.commandBufferInfos = V.singleton (SomeStruct Vk.CommandBufferSubmitInfo{next = (), commandBuffer = Vk.commandBufferHandle commands, deviceMask = 0})
        , Vk.signalSemaphoreInfos = V.fromList [semaphoreInfo semaphore Vk.PIPELINE_STAGE_2_ALL_COMMANDS_BIT value | (semaphore, value) <- extras.signals]
        }
    semaphoreInfo semaphore stageMask value = Vk.SemaphoreSubmitInfo{semaphore, value, stageMask, deviceIndex = 0}
