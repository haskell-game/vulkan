{-# LANGUAGE QuasiQuotes #-}

{-| RGB to BT.709 Y′CbCr in the limited range, fit into the recorded picture.

Chroma is sited the way H.264 assumes: on the even columns, between two rows.
The picture's edge is repeated into the padding of the last macroblocks.
-}
module Recording.Nv12.Shader
  ( code
  ) where

import Data.ByteString (ByteString)
import Vulkan.Utils.ShaderQQ.GLSL.Glslang (comp)

code :: ByteString
code =
  [comp|
    #version 450

    layout(local_size_x = 8, local_size_y = 8, local_size_z = 1) in;

    layout(set = 0, binding = 0) uniform sampler2D glitched;
    layout(set = 0, binding = 1, r8) uniform writeonly image2D luma;
    layout(set = 0, binding = 2, rg8) uniform writeonly image2D chroma;

    layout(push_constant, std430) uniform Framing {
      uint width;
      uint height;
    } push;

    vec3 fetch(ivec2 position) {
      ivec2 visible = ivec2(push.width, push.height);
      vec2 original = vec2(textureSize(glitched, 0));
      float zoom = max(original.x / visible.x, original.y / visible.y);
      vec2 fromCenter = vec2(clamp(position, ivec2(0), visible - 1)) + 0.5 - 0.5 * visible;
      vec2 uv = 0.5 + fromCenter * zoom / original;
      bool letterbox = any(lessThan(uv, vec2(0.0))) || any(greaterThan(uv, vec2(1.0)));
      return letterbox ? vec3(0.0) : textureLod(glitched, uv, 0.0).rgb;
    }

    float brightness(vec3 rgb) {
      return dot(rgb, vec3(0.2126, 0.7152, 0.0722));
    }

    void storeLuma(ivec2 position) {
      imageStore(luma, position, vec4((16.0 + 219.0 * brightness(fetch(position))) / 255.0));
    }

    vec3 fetchRow(ivec2 position) {
      return 0.25 * fetch(position + ivec2(-1, 0)) + 0.5 * fetch(position) + 0.25 * fetch(position + ivec2(1, 0));
    }

    void storeChroma(ivec2 block, vec3 rgb) {
      vec2 difference = (rgb.br - brightness(rgb)) / vec2(1.8556, 1.5748);
      imageStore(chroma, block, vec4((128.0 + 224.0 * difference) / 255.0, 0.0, 0.0));
    }

    void main() {
      ivec2 block = ivec2(gl_GlobalInvocationID.xy);
      ivec2 corner = 2 * block;

      storeLuma(corner);
      storeLuma(corner + ivec2(1, 0));
      storeLuma(corner + ivec2(0, 1));
      storeLuma(corner + ivec2(1, 1));
      storeChroma(block, 0.5 * (fetchRow(corner) + fetchRow(corner + ivec2(0, 1))));
    }
  |]
