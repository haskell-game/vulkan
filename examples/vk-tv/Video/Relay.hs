{-# LANGUAGE OverloadedLists #-}
{-# LANGUAGE OverloadedRecordDot #-}

{-| Takes turns between the decode queue and the graphics queue.

A picture can be on the screen and a reference for the next one at the same
time, but these uses need different image layouts. Each submission waits for the
one before it, on whichever queue that was.
-}
module Video.Relay
  ( Relay
  , allocateRelay
  , submit
  ) where

import Control.Monad.IO.Class (liftIO)
import Control.Monad.Trans.Resource (ResourceT)
import Data.IORef (IORef, newIORef, readIORef, writeIORef)
import qualified Data.Vector as V
import Data.Word (Word64)
import Vulkan.CStruct.Extends (SomeStruct (..))
import qualified Vulkan.Core10 as Vk
import qualified Vulkan.Core13 as Vk
import Vulkan.Utils.Frame (SubmitExtras (..), allocateTimelineSemaphore)
import Vulkan.Zero (zero)

data Relay = Relay
  { semaphore :: Vk.Semaphore
  , turn :: IORef Word64
  }

allocateRelay :: Vk.Device -> ResourceT IO Relay
allocateRelay device = do
  (_, semaphore) <- allocateTimelineSemaphore device 0
  turn <- liftIO $ newIORef 0
  pure Relay{semaphore, turn}

{- | Submit the commands that use the picture in the given stages.

They wait for the previous turn to end, and the next turn waits for them.
-}
submit :: Relay -> Vk.Queue -> Vk.PipelineStageFlags2 -> SubmitExtras -> Vk.CommandBuffer -> IO ()
submit relay queue stages extras commands = do
  turn <- readIORef relay.turn
  let info =
        zero
          { Vk.waitSemaphoreInfos =
              V.fromList (handOver turn : [semaphoreInfo semaphore stage value | (semaphore, stage, value) <- extras.waits])
          , Vk.commandBufferInfos = [SomeStruct (commandBufferInfo commands)]
          , Vk.signalSemaphoreInfos =
              V.fromList (handOver (turn + 1) : [semaphoreInfo semaphore Vk.PIPELINE_STAGE_2_ALL_COMMANDS_BIT value | (semaphore, value) <- extras.signals])
          }
  Vk.queueSubmit2 queue [SomeStruct info] Vk.NULL_HANDLE
  writeIORef relay.turn (turn + 1)
  where
    handOver = semaphoreInfo relay.semaphore stages
    semaphoreInfo semaphore stageMask value = Vk.SemaphoreSubmitInfo{semaphore, value, stageMask, deviceIndex = 0}
    commandBufferInfo buffer = Vk.CommandBufferSubmitInfo{next = (), commandBuffer = Vk.commandBufferHandle buffer, deviceMask = 0}
