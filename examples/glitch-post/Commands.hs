-- | Command buffers to record anew for each frame, outside of the window loop.
module Commands
  ( allocateCommands
  , oneTime
  ) where

import Control.Monad.IO.Class (MonadIO)
import Control.Monad.Trans.Resource (ResourceT, allocate)
import qualified Data.Vector as V
import qualified Vulkan.Core10 as CommandBufferBeginInfo (CommandBufferBeginInfo (..))
import qualified Vulkan.Core10 as CommandPoolCreateInfo (CommandPoolCreateInfo (..))
import qualified Vulkan.Core10 as Vk
import Vulkan.Utils.QueueAssignment (QueueFamilyIndex (..))
import Vulkan.Zero (zero)

import PingPong (PingPong)
import qualified PingPong

allocateCommands :: Vk.Device -> QueueFamilyIndex -> ResourceT IO (PingPong Vk.CommandBuffer)
allocateCommands device (QueueFamilyIndex family) = do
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
