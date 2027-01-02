{-# LANGUAGE OverloadedRecordDot #-}
{-# LANGUAGE NoFieldSelectors #-}

{-| Records what the window shows, from one key press to the next.

Each take overwrites the one before it. It keeps the size that the window had at
the start.
-}
module Camcorder
  ( Camcorder
  , allocateCamcorder
  , toggle
  , shoot
  ) where

import Control.Exception (IOException, try)
import Control.Monad (when)
import Control.Monad.IO.Class (liftIO)
import Control.Monad.Trans.Resource (ReleaseKey, ResourceT, getInternalState, release, runInternalState)
import Data.IORef (IORef, atomicModifyIORef', newIORef, readIORef, writeIORef)
import Say (sayErrString)
import qualified Vulkan.Core10 as Vk
import Vulkan.Utils.QueueAssignment (QueueFamilyIndex)
import Vulkan.Utils.VulkanContext (VulkanContext)
import qualified Vulkan.Video.Utils.Encoder as Encoder
import Vulkan.Video.Utils.Recording (Recording, Shot)
import qualified Vulkan.Video.Utils.Recording as Recording
import qualified VulkanMemoryAllocator as VMA

data Camcorder = Camcorder
  { start :: Maybe (Vk.Extent2D -> IO (ReleaseKey, Recording))
  -- ^ 'Nothing' if the device can't encode videos.
  , toggled :: IORef Bool
  , running :: IORef (Maybe Take)
  }

data Take = Take
  { key :: ReleaseKey
  , recording :: Recording
  , startedAt :: Double
  }

-- | The takes belong to the current scope, so it has to outlive the frames.
allocateCamcorder :: VulkanContext rr -> VMA.Allocator -> Maybe (QueueFamilyIndex, Vk.Queue) -> ResourceT IO Camcorder
allocateCamcorder context allocator encodeQueue = do
  scope <- getInternalState
  let start queue extent = runInternalState (Recording.allocateRecording context allocator queue (Encoder.defaultConfig extent) path) scope
  toggled <- liftIO $ newIORef False
  running <- liftIO $ newIORef Nothing
  pure Camcorder{start = start <$> encodeQueue, toggled, running}

path :: FilePath
path = "visibility-buffer-live.mp4"

-- | Start or stop recording with the next frame.
toggle :: Camcorder -> IO ()
toggle camcorder = atomicModifyIORef' camcorder.toggled \was -> (not was, ())

-- | A place in the recording for this frame, and its time there.
shoot :: Camcorder -> Vk.Extent2D -> Double -> IO (Maybe (Shot, Double))
shoot camcorder extent now = do
  wanted <- atomicModifyIORef' camcorder.toggled (False,)
  when wanted $
    readIORef camcorder.running >>= \case
      Nothing -> begin camcorder extent now
      Just current -> end camcorder current
  readIORef camcorder.running >>= \case
    Nothing -> pure Nothing
    Just current -> fmap (,now - current.startedAt) <$> Recording.tryNext current.recording

begin :: Camcorder -> Vk.Extent2D -> Double -> IO ()
begin camcorder extent startedAt = case camcorder.start of
  Nothing -> sayErrString "this device can't encode videos"
  Just start ->
    try (start extent) >>= \case
      Left problem -> sayErrString $ "can't record: " <> show @IOException problem
      Right (key, recording) -> do
        writeIORef camcorder.running (Just Take{..})
        sayErrString $ "recording to " <> path

end :: Camcorder -> Take -> IO ()
end camcorder current = do
  release current.key
  writeIORef camcorder.running Nothing
  sayErrString $ "recorded " <> path
