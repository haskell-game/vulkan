# vulkan-video

Bindings to the Vulkan video extensions, split from the
[`vulkan`](https://hackage.haskell.org/package/vulkan) package.

`Vulkan.Video` exports everything. The extensions keep their
`Vulkan.Extensions.VK_KHR_video_*` module names, and the structs from the C
codec headers live in modules such as `Vulkan.Video.H264` and
`Vulkan.Video.H264Decode`.

The structs here extend the ones from `vulkan` as usual:

```haskell
import Vulkan.CStruct.Extends (pattern (:&), pattern (::&))
import Vulkan.Video
import Vulkan.Zero (zero)

h264Decode :: VideoProfileInfoKHR '[VideoDecodeH264ProfileInfoKHR]
h264Decode =
  VideoProfileInfoKHR
    { next = ()
    , videoCodecOperation = VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR
    , chromaSubsampling = VIDEO_CHROMA_SUBSAMPLING_420_BIT_KHR
    , lumaBitDepth = VIDEO_COMPONENT_BIT_DEPTH_8_BIT_KHR
    , chromaBitDepth = VIDEO_COMPONENT_BIT_DEPTH_8_BIT_KHR
    }
    ::& VideoDecodeH264ProfileInfoKHR
      { stdProfileIdc = STD_VIDEO_H264_PROFILE_IDC_HIGH
      , pictureLayout = zero
      }
    :& ()
```

The [`tiny-tv`](https://github.com/haskell-game/vulkan/tree/main/examples/tiny-tv)
example is a complete H.264 player.

## Differences from C

- Single-bit flags are `Bool`.
- Reserved members are left out and always written as 0.
- Fixed arrays shorter than their capacity are padded with 0.
- `pSubLayerHrdParametersNal`, `pSubLayerHrdParametersVcl` and
  `pBufferRemovalTimes` are plain pointers, since their lengths are only known
  from other structs.

## Limitations

`vulkan` doesn't know about the structs in this package. Peeking a
`SomeStruct` of one of its own types fails if there is a video struct in the
chain.
