{-# LANGUAGE OverloadedLists #-}
{-# LANGUAGE OverloadedRecordDot #-}
{-# LANGUAGE OverloadedStrings #-}

{-| The scene, up to the glitched image.

'render' lays out the first three stages of a frame and the barriers between
them. Where the time comes from and where the image goes is up to the caller.
-}
module Demo
  ( appName
  , frameSize
  , Demo (..)
  , allocateDemo
  , Cue (..)
  , cueAt
  , render
  , record
  ) where

import Control.Monad (forM_, when)
import Control.Monad.IO.Class (MonadIO, liftIO)
import Control.Monad.Trans.Resource (ResourceT)
import Data.Bits ((.|.))
import Data.IORef (IORef, newIORef, readIORef, writeIORef)
import Data.Text (Text)
import Debug.Trace (traceM)
import Vulkan.CStruct.Extends (SomeStruct (..))
import qualified Vulkan.Core10 as Vk
import qualified Vulkan.Core13 as Vk
import Vulkan.Utils.Barrier (bufferBarrier, imageBarrier, transitionColorAttachment, transitionDepthAttachment)
import qualified Vulkan.Utils.DynamicRendering as Dynamic
import Vulkan.Utils.DynamicState (DynamicState (..), allDynamicStates, applyDynamicStates, dynamicStateFor, fullScissor)
import Vulkan.Utils.Pipeline (Pipeline)
import Vulkan.Video.Utils.Recording (Shot)
import qualified Vulkan.Video.Utils.Recording as Recording
import Vulkan.Zero (zero)
import qualified VulkanMemoryAllocator as VMA

import Camera (Camera)
import qualified Camera
import qualified Glitch
import Particles (Particles)
import qualified Particles
import PingPong (PingPong, Slot)
import qualified PingPong
import Targets (Target (..), Targets (..))
import qualified Targets
import Tune (Knobs (..), knobsAt)
import qualified Tune
import Tunnel (Tunnel)
import qualified Tunnel

appName :: Text
appName = "Haskell 😍 Vulkan"

-- | The size of the recording, and of the window at first.
frameSize :: Vk.Extent2D
frameSize = Vk.Extent2D 1280 720

-- | Everything built once at startup that a frame needs.
data Demo = Demo
  { tunnel :: Tunnel
  , particles :: Particles
  , glitch :: Pipeline
  , cameras :: PingPong Camera
  , previous :: IORef Previous
  , submitted :: IORef Int
  {- ^ Frames whose commands reached the queue. A swapchain error aborts a
  frame mid-record while its index still advances, so the first-frame one-shots
  and the ping-pong key on this count instead.
  -}
  }

-- | What the previous frame left behind for this one.
data Previous = Previous
  { frameAt :: Double
  , songPos :: Float
  , twist :: Double
  -- ^ The tunnel's accumulated rotation angle (see 'Tunnel.twistRate').
  }

allocateDemo :: VMA.Allocator -> Vk.Device -> ResourceT IO Demo
allocateDemo vma dev = do
  cameras <- Camera.allocateSlots vma
  tunnel <- Tunnel.allocateTunnel vma dev Targets.sceneFormat Targets.depthFormat cameras
  particles <- Particles.allocateParticles vma dev Targets.sceneFormat Targets.depthFormat cameras
  glitch <- Glitch.allocateGlitch dev
  previous <- liftIO $ newIORef Previous{frameAt = 0, songPos = Tune.beforeStart, twist = 0}
  submitted <- liftIO $ newIORef 0
  pure Demo{tunnel, particles, glitch, cameras, previous, submitted}

-- | What a frame's commands run off, sampled once on the CPU.
data Cue = Cue
  { time :: Float
  -- ^ Seconds since startup: the motion.
  , dt :: Float
  , twist :: Float
  , knobs :: Knobs
  -- ^ Read off the song position: the sync.
  , slot :: Slot
  , firstFrame :: Bool
  }

-- | Clamped so a debugger pause or a window drag can't slingshot the sim.
maxFrameStep :: Double
maxFrameStep = 0.1

-- | The next frame, at the given time since the start and song position.
cueAt :: Demo -> Double -> Float -> IO Cue
cueAt demo now songNow = do
  submitted <- readIORef demo.submitted
  was <- readIORef demo.previous
  let
    knobs = knobsAt songNow
    dt = min maxFrameStep (now - was.frameAt)
    twist = was.twist + realToFrac (Tunnel.twistRate * knobs.spin) * dt
  writeIORef demo.previous Previous{frameAt = now, songPos = songNow, twist}
  traceEvents was.songPos songNow
  pure
    Cue
      { time = realToFrac now
      , dt = realToFrac dt
      , twist = realToFrac twist
      , knobs
      , slot = PingPong.slot submitted
      , firstFrame = submitted == 0
      }

{- | Trace every tune boundary crossed this frame: scheduled versus actual song
position shows the frame-quantization lag, and listening along shows the drift.
-}
traceEvents :: Float -> Float -> IO ()
traceEvents from to =
  forM_ (Tune.eventsBetween from to) \(scheduled, label) ->
    traceM $ label <> " (scheduled @ " <> show scheduled <> ") happens @ " <> show to

-- | Leaves the frame in the post target, just written by a compute shader.
render :: (MonadIO m) => Demo -> Cue -> Targets -> Vk.Extent2D -> Vk.CommandBuffer -> m ()
render demo cue targets extent cb = do
  Camera.write (PingPong.current cue.slot demo.cameras) (Camera.projection (aspect extent))
  when cue.firstFrame $ Particles.zeroState demo.particles cb

  awaitPreviousFrame demo cue cb
  Tunnel.grow demo.tunnel cue.time cue.twist cue.knobs cb
  Particles.step demo.particles cue.slot cue.time cue.dt cue.knobs cb
  handToVertexPull demo cue cb

  transitionColorAttachment cb targets.scene.image
  transitionDepthAttachment cb targets.depth.image
  Vk.cmdUseRendering cb (sceneRenderingInfo extent targets) do
    applyDynamicStates
      allDynamicStates
      cb
      (dynamicStateFor extent)
        { depthTest = True
        , depthWrite = True
        , depthCompareOp = Vk.COMPARE_OP_LESS
        }
    Tunnel.draw demo.tunnel cue.slot cb
    Particles.drawSwarm demo.particles cue.slot cue.knobs cb

  handSceneToGlitch targets cb
  Glitch.dispatch demo.glitch extent targets.glitchSet cue.time cue.knobs cb

aspect :: Vk.Extent2D -> Float
aspect extent = fromIntegral extent.width / fromIntegral extent.height

sceneRenderingInfo :: Vk.Extent2D -> Targets -> Vk.RenderingInfo '[]
sceneRenderingInfo extent targets =
  Dynamic.renderingInfo
    (fullScissor extent)
    [(targets.scene.view, background)]
    (Just (targets.depth.view, farPlane))
  where
    background = Vk.Float32 0.015 0 0.03 1
    farPlane = 1.0

----------------------------------------------------------------
-- Barriers
----------------------------------------------------------------

{- | Close the cross-frame buffer hazards before the geometry dispatches: the
previous frame's vertex pulls, and its sim write. Queue submission order carries
this across command buffers.
-}
awaitPreviousFrame :: (MonadIO m) => Demo -> Cue -> Vk.CommandBuffer -> m ()
awaitPreviousFrame demo cue cb =
  Vk.cmdPipelineBarrier
    cb
    (Vk.PIPELINE_STAGE_VERTEX_SHADER_BIT .|. Vk.PIPELINE_STAGE_COMPUTE_SHADER_BIT)
    Vk.PIPELINE_STAGE_COMPUTE_SHADER_BIT
    zero
    []
    [ readBeforeWrite demo.tunnel.vertices
    , writeBeforeRead (PingPong.previous cue.slot demo.particles.state)
    , readBeforeWrite (PingPong.current cue.slot demo.particles.state)
    ]
    []

-- | The freshly grown buffers, handed to this frame's vertex shaders.
handToVertexPull :: (MonadIO m) => Demo -> Cue -> Vk.CommandBuffer -> m ()
handToVertexPull demo cue cb =
  Vk.cmdPipelineBarrier
    cb
    Vk.PIPELINE_STAGE_COMPUTE_SHADER_BIT
    Vk.PIPELINE_STAGE_VERTEX_SHADER_BIT
    zero
    []
    [ writeBeforeRead demo.tunnel.vertices
    , writeBeforeRead (PingPong.current cue.slot demo.particles.state)
    ]
    []

-- | Reads must finish before the writes that overwrite what they read.
readBeforeWrite :: Vk.Buffer -> SomeStruct Vk.BufferMemoryBarrier
readBeforeWrite = bufferBarrier Vk.ACCESS_SHADER_READ_BIT Vk.ACCESS_SHADER_WRITE_BIT

-- | Writes must be visible to the reads that consume them.
writeBeforeRead :: Vk.Buffer -> SomeStruct Vk.BufferMemoryBarrier
writeBeforeRead = bufferBarrier Vk.ACCESS_SHADER_WRITE_BIT Vk.ACCESS_SHADER_READ_BIT

{- | The scene, just written as a colour attachment, handed to the glitch
dispatch as a read-only storage image (storage access needs @GENERAL@), and the
glitch target opened for writing.
-}
handSceneToGlitch :: (MonadIO m) => Targets -> Vk.CommandBuffer -> m ()
handSceneToGlitch targets cb =
  Vk.cmdPipelineBarrier
    cb
    Vk.PIPELINE_STAGE_COLOR_ATTACHMENT_OUTPUT_BIT
    Vk.PIPELINE_STAGE_COMPUTE_SHADER_BIT
    zero
    []
    []
    [ imageBarrier
        Vk.IMAGE_ASPECT_COLOR_BIT
        Vk.ACCESS_COLOR_ATTACHMENT_WRITE_BIT
        Vk.ACCESS_SHADER_READ_BIT
        Vk.IMAGE_LAYOUT_COLOR_ATTACHMENT_OPTIMAL
        Vk.IMAGE_LAYOUT_GENERAL
        targets.scene.image
    , imageBarrier
        Vk.IMAGE_ASPECT_COLOR_BIT
        zero
        Vk.ACCESS_SHADER_WRITE_BIT
        Vk.IMAGE_LAYOUT_UNDEFINED
        Vk.IMAGE_LAYOUT_GENERAL
        targets.post.image
    ]

-- | Record the finished image, after 'render'.
record :: (MonadIO m) => Shot -> Targets -> Vk.CommandBuffer -> m ()
record shot target cb = do
  Vk.cmdPipelineBarrier
    cb
    Vk.PIPELINE_STAGE_COMPUTE_SHADER_BIT
    Vk.PIPELINE_STAGE_COMPUTE_SHADER_BIT
    zero
    [Vk.MemoryBarrier Vk.ACCESS_SHADER_WRITE_BIT Vk.ACCESS_SHADER_READ_BIT]
    []
    []
  Recording.convert shot target.post.view Vk.IMAGE_LAYOUT_GENERAL cb
