-- | Recording the image that a frame graph ends up with.
module Vulkan.Video.Utils.FrameGraph
  ( addRecording
  , signalling
  ) where

import Control.Monad.IO.Class (MonadIO)
import Fragr qualified as FG
import Vulkan.Core10 qualified as Vk
import Vulkan.Utils.Frame (SubmitExtras (..))
import Vulkan.Utils.FrameGraph.Driver (SubmitConfig (..))
import Vulkan.Utils.FrameGraph.Image (ManagedImage, Usage (..))
import Vulkan.Utils.FrameGraph.Recorder (Recorder, recordingCommandBuffer)
import Vulkan.Video.Utils.Recording (Shot)
import Vulkan.Video.Utils.Recording qualified as Recording

{- | Add a pass that reads the image through the view and records it.

The image needs @SAMPLED@ usage, and its colors have to be ready to be shown.
Submit the graph with 'signalling', and call 'Recording.encode' after that.
-}
addRecording :: (MonadIO m) => FG.FrameGraph Recorder () -> Shot -> FG.Handle ManagedImage -> Vk.ImageView -> m ()
addRecording graph shot image view =
  FG.addPass_ graph "record" (FG.readWith image (Sampled Vk.PIPELINE_STAGE_COMPUTE_SHADER_BIT) >> FG.setSideEffect) do
    Recording.convert shot view Vk.IMAGE_LAYOUT_SHADER_READ_ONLY_OPTIMAL =<< recordingCommandBuffer

-- | Let the encoder know when the graph's work is done.
signalling :: Shot -> SubmitConfig -> SubmitConfig
signalling shot config = config{extras = extrasFor}
  where
    extrasFor queue
      | queue == FG.defaultQueue = let extras = config.extras queue in extras{signals = Recording.rendered shot : extras.signals}
      | otherwise = config.extras queue
