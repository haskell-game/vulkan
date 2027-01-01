{-# LANGUAGE OverloadedRecordDot #-}

-- | Records one pass of the reel at its own pace, without a window.
module Offline
  ( render
  ) where

import qualified Commands
import Control.Monad ((<=<))
import Control.Monad.IO.Class (liftIO)
import Control.Monad.Trans.Resource (InternalState, ResourceT, allocate, closeInternalState, createInternalState, register, runInternalState, runResourceT)
import Data.Foldable (for_)
import Data.IORef (IORef, newIORef, readIORef, writeIORef)
import qualified Data.Vector as V
import qualified PingPong
import qualified Recording
import VideoBoot (Booted (..), VideoQueue (..), bootHeadless)
import qualified Vulkan.Core10 as Vk
import Vulkan.Utils.Frame (SubmitExtras (..), allocateCommandPool, noExtras)
import Vulkan.Utils.QueueAssignment (QueueFamilyIndex (..))
import Vulkan.Utils.Queues (Queues (..))
import Vulkan.Utils.VulkanContext (VulkanContext (..))

import Canvas (Canvas (..))
import qualified Canvas
import Player (Recorded (..))
import qualified Player
import Reel (Reel (..))

framesPerSecond :: (Num a) => a
framesPerSecond = 60

render :: FilePath -> Reel -> IO ()
render path reel = runResourceT do
  booted <- bootHeadless Player.recordedConfig
  let
    device = booted.context.vcDevice
    QueueFamilyIndex drawFamily = fst booted.context.vcQueues.qGraphics
  player <- Player.allocatePlayer booted.context booted.allocator booted.video.decode Canvas.format reel
  (canvases, _) <- Canvas.allocateCanvases booted.allocator device Player.frameSize
  commands <- Commands.allocateCommands device drawFamily
  recording <- Recording.allocateRecording booted.context booted.allocator booted.video.encode path Player.frameSize
  (_, feed) <- Recording.allocateFeed recording ((.shown) <$> canvases)
  scopes <- PingPong.twice allocateScope
  _ <- register (Vk.deviceWaitIdle device)

  liftIO $ for_ (V.enumFromN 0 (ceiling (reel.duration * framesPerSecond))) \number -> do
    let
      slot = PingPong.slot number
      frame = PingPong.current slot commands
      time = fromIntegral (number :: Int) / framesPerSecond
    Recording.waitForRoom recording slot
    scope <- renew (PingPong.current slot scopes)
    shown <- flip runInternalState scope do
      pool <- allocateCommandPool device booted.video.decode.family
      Player.watch player pool time
    Commands.oneTime frame do
      Player.drawOn (PingPong.current slot canvases) Player.frameSize player shown time frame
      Recording.convert feed slot frame
    Recording.submit recording slot time \rendered ->
      Player.submit player noExtras{signals = [rendered]} frame

-- | What a frame needs until its slot is free again.
allocateScope :: ResourceT IO (IORef InternalState)
allocateScope = snd <$> allocate (newIORef =<< createInternalState) (closeInternalState <=< readIORef)

renew :: IORef InternalState -> IO InternalState
renew scope = do
  fresh <- createInternalState
  closeInternalState =<< readIORef scope
  writeIORef scope fresh
  pure fresh
