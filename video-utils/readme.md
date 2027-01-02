# vulkan-video-utils

Record Vulkan frames to video files. The GPU encodes H.264 straight from the
rendered images, and the result is an MP4 file without sound.

## Setting up

The encoder needs a queue of its own. `encodeH264` describes it to
`Vulkan.Utils.Queues.allocateDeviceWith`, together with the extensions and the
features. The queue comes back as `Nothing` if the device can't encode, and
`encodeH264{isRequired = True}` skips such devices instead.

```haskell
import Vulkan.Utils.Queues (allocateDeviceWith)
import Vulkan.Video.Utils.Queues (encodeH264)

(physical, device, queues, Identity encodeQueue) <-
  allocateDeviceWith (Identity encodeH264) vulkan (Just surface) requirements
```

## Recording

```haskell
import Vulkan.Video.Utils.Encoder qualified as Encoder
import Vulkan.Video.Utils.Recording qualified as Recording

(stop, recording) <-
  Recording.allocateRecording context allocator queue (Encoder.defaultConfig extent) "video.mp4"

-- every frame
shot <- Recording.next recording
-- ... record the commands that render the image
Recording.convert shot view layout commands
-- ... submit them, signalling `Recording.rendered shot`
Recording.encode shot time
```

There are two ways to get a place for the next picture.

- `next` waits for it. Every frame is recorded, and rendering can be faster or
  slower than the video.
- `tryNext` returns `Nothing` when the encoder is behind. The application keeps
  its pace, and the recording skips that frame.

The times are up to the caller, and they don't have to be regular. Add the sound
later with `ffmpeg -i video.mp4 -i sound.wav -c:v copy video-with-sound.mp4`.

## Frame graphs

`Vulkan.Video.Utils.FrameGraph` has the same for `vulkan-utils-framegraph`. It
takes one more pass and one more signal.

```haskell
import Vulkan.Video.Utils.FrameGraph qualified as VideoGraph

VideoGraph.addRecording graph shot image view
-- ... compile the graph
submitGraphQueued graph (VideoGraph.signalling shot submitConfig)
Recording.encode shot time
```

## Examples

`glitch-post`, `tiny-tv` and `visibility-buffer` in
[vulkan-examples](https://github.com/haskell-game/vulkan/tree/main/examples) can
all record themselves.
