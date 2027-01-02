# vulkan-utils-framegraph

Vulkan adapter for the [`fragr`](https://gitlab.com/dpwiz/fragr) frame graph.
Passes declare how they use images and buffers. The graph records the barriers,
splits the work between queues and submits it.

```haskell
import Fragr qualified as FG
import Vulkan.Utils.FrameGraph.Driver (frameSubmitConfig, submitGraphQueued)
import Vulkan.Utils.FrameGraph.Image (Usage (..), importManagedImage, newManagedImage, newSliceRegistry)
import Vulkan.Utils.FrameGraph.Recorder (recordingCommandBuffer)

-- once
registry <- newSliceRegistry
scene <- newManagedImage registry image Vk.IMAGE_ASPECT_COLOR_BIT

-- every frame
graph <- FG.newFrameGraph
sceneH <- importManagedImage graph "scene" scene
drawn <- FG.addPass graph "draw" (FG.writeWith sceneH ColorAttachment) \_ -> do
  cb <- recordingCommandBuffer
  drawScene cb
FG.addPass graph "measure" (FG.setQueue async *> FG.readWith drawn (Sampled Vk.PIPELINE_STAGE_COMPUTE_SHADER_BIT) *> FG.setSideEffect) \_ -> do
  cb <- recordingCommandBuffer
  dispatchMeasure cb
FG.compileWith [(FG.defaultQueue, FG.FamilyId 0), (async, FG.FamilyId 1)] graph
submitGraphQueued graph (frameSubmitConfig device frame imageIndex queues)
```

## Modules

- `Image` and `Buffer` wrap a resource together with its tracked state.
- `Driver` records a compiled graph and submits it to one or more queues.
- `Swapchain` brings in the presentable image.
- `Aliasing` finds resources that can share memory.
- `Fanout` and `Recorder` are the parts for writing your own driver.

## Queues

Resources shared between queue families can be allocated in two ways:

- `CONCURRENT`, marked with `sharedAcrossQueues`. Every queue can use it at any time.
- `EXCLUSIVE`, the default. The graph transfers the ownership between passes. Use
  `importOwnedImage` or `importOwnedBuffer` if the first pass of a frame is in
  another family than the last one of the previous frame.

Passes that only read a resource run in parallel, unless they need an image in
different layouts or are in different families of an `EXCLUSIVE` resource. Those take
turns in the order they were added.

## Scope

The graph tracks imported resources and doesn't allocate its own. Synchronization
between frames is up to the application, and goes into the `extras` of
`SubmitConfig`.
