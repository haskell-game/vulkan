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
import HeadlessBoot (HeadlessConfig (..), HeadlessVk (..), withHeadlessVkExtra)
import qualified PingPong
import qualified Vulkan.Core10 as Vk
import Vulkan.Utils.Frame (SubmitExtras (..), allocateCommandPool, noExtras)
import Vulkan.Utils.QueueAssignment (QueueFamilyIndex (..))
import Vulkan.Utils.Queues (Queues (..))
import Vulkan.Utils.VulkanContext (mkVulkanContext)
import qualified Vulkan.Video.Utils.Encoder as Encoder
import qualified Vulkan.Video.Utils.Recording as Recording
import Vulkan.Zero (zero)

import Player (Coding (..))
import qualified Player
import Tv.Canvas (Canvas (..))
import qualified Tv.Canvas as Canvas
import Video.Reel (Reel (..))

framesPerSecond :: (Num a) => a
framesPerSecond = 60

render :: FilePath -> Reel -> IO ()
render path reel = runResourceT do
  (vk, queues) <- withHeadlessVkExtra (Player.codingQueues (Just path)) headlessConfig
  Just Coding{decode, encode = Just encode} <- pure (sequenceA queues)
  context <- liftIO $ mkVulkanContext vk.inst vk.physicalDevice vk.device vk.queues
  let
    QueueFamilyIndex decodeFamily = fst decode
    QueueFamilyIndex drawFamily = fst vk.queues.qGraphics
  player <- Player.allocatePlayer context vk.allocator decode Canvas.format reel
  (canvases, _) <- Canvas.allocateCanvases vk.allocator vk.device Player.frameSize
  commands <- Commands.allocateCommands vk.device drawFamily
  (_, recording) <- Recording.allocateRecording context vk.allocator encode (Encoder.defaultConfig Player.frameSize) path
  scopes <- PingPong.twice allocateScope
  _ <- register (Vk.deviceWaitIdle vk.device)

  liftIO $ for_ (V.enumFromN 0 (ceiling (reel.duration * framesPerSecond))) \number -> do
    let
      slot = PingPong.slot number
      frame = PingPong.current slot commands
      canvas = PingPong.current slot canvases
      time = fromIntegral (number :: Int) / framesPerSecond
    shot <- Recording.next recording
    scope <- renew (PingPong.current slot scopes)
    shown <- flip runInternalState scope do
      pool <- allocateCommandPool vk.device decodeFamily
      Player.watch player pool time
    Commands.oneTime frame do
      Player.drawOn canvas Player.frameSize player shown time frame
      Recording.convert shot canvas.shown Vk.IMAGE_LAYOUT_GENERAL frame
    Player.submit player noExtras{signals = [Recording.rendered shot]} frame
    Recording.encode shot time

headlessConfig :: HeadlessConfig
headlessConfig =
  HeadlessConfig
    { appName = Player.appName
    , instanceReqs = []
    , deviceReqs = Player.deviceRequirements
    , vmaFlags = zero
    }

-- | What a frame needs until its slot is free again.
allocateScope :: ResourceT IO (IORef InternalState)
allocateScope = snd <$> allocate (newIORef =<< createInternalState) (closeInternalState <=< readIORef)

renew :: IORef InternalState -> IO InternalState
renew scope = do
  fresh <- createInternalState
  closeInternalState =<< readIORef scope
  writeIORef scope fresh
  pure fresh
