{-# LANGUAGE QuasiQuotes #-}

{-| A ray-marched television set, with the video on its screen.

The colors are linear. The swapchain format does the encoding.
-}
module Tv.Shader
  ( vertCode
  , fragCode
  ) where

import Data.ByteString (ByteString)
import Vulkan.Utils.ShaderQQ.GLSL.Glslang (frag, vert)

-- | A fullscreen triangle, which also averages the picture to light the room.
vertCode :: ByteString
vertCode =
  [vert|
    #version 450

    layout(set = 0, binding = 0) uniform sampler2D video;

    layout(push_constant, std430) uniform Scene {
      vec2 resolution;
      vec2 visible;
      float aspect;
      float time;
    } scene;

    layout(location = 0) flat out vec3 glow;

    void main() {
      const ivec2 taps = ivec2(12, 9);
      vec3 sum = vec3(0.0);
      for (int y = 0; y < taps.y; y++) {
        for (int x = 0; x < taps.x; x++) {
          vec2 uv = (vec2(x, y) + 0.5) / vec2(taps);
          sum += pow(clamp(textureLod(video, uv * scene.visible, 0.0).rgb, 0.0, 1.0), vec3(2.2));
        }
      }
      glow = sum / float(taps.x * taps.y);

      vec2 corner = vec2((gl_VertexIndex << 1) & 2, gl_VertexIndex & 2);
      gl_Position = vec4(corner * 2.0 - 1.0, 0.0, 1.0);
    }
  |]

fragCode :: ByteString
fragCode =
  [frag|
    #version 450

    layout(set = 0, binding = 0) uniform sampler2D video;

    layout(push_constant, std430) uniform Scene {
      vec2 resolution;
      vec2 visible;
      float aspect;
      float time;
    } scene;

    layout(location = 0) flat in vec3 glow;

    layout(location = 0) out vec4 outColor;

    const int TABLE = 0;
    const int WALL = 1;
    const int WOOD = 2;
    const int BEZEL = 3;
    const int GLASS = 4;
    const int METAL = 5;
    const int KNOB = 6;

    const vec3 BODY = vec3(0.0, 1.02, 0.0);
    const vec3 BODY_SIZE = vec3(1.05, 0.72, 0.5);
    const vec2 SCREEN = vec2(-0.24, 1.04);
    const vec2 SCREEN_SIZE = vec2(0.68, 0.51);
    const float FRONT = 0.5;
    const float BULGE = 2.6;
    const vec3 LAMP = vec3(-2.6, 3.4, 3.0);

    float box(vec3 p, vec3 size, float radius) {
      vec3 q = abs(p) - size + radius;
      return length(max(q, 0.0)) + min(max(q.x, max(q.y, q.z)), 0.0) - radius;
    }

    float plate(vec2 p, vec2 size, float radius) {
      vec2 q = abs(p) - size + radius;
      return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - radius;
    }

    float rod(vec3 p, vec3 a, vec3 b, float radius) {
      vec3 pa = p - a, ba = b - a;
      return length(pa - ba * clamp(dot(pa, ba) / dot(ba, ba), 0.0, 1.0)) - radius;
    }

    float disc(vec3 p, float radius, float depth) {
      vec2 q = vec2(length(p.xy) - radius, abs(p.z) - depth) + 0.02;
      return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - 0.02;
    }

    vec2 nearer(vec2 a, vec2 b) {
      return a.x < b.x ? a : b;
    }

    float glass(vec3 p) {
      float dome = length(p - vec3(SCREEN, FRONT + 0.03 - BULGE)) - BULGE;
      return max(max(dome, plate(p.xy - SCREEN, SCREEN_SIZE, 0.14)), FRONT - 0.2 - p.z);
    }

    vec2 map(vec3 p) {
      float opening = max(plate(p.xy - SCREEN, SCREEN_SIZE, 0.14), FRONT - 0.15 - p.z);
      float rim = abs(plate(p.xy - SCREEN, SCREEN_SIZE + 0.03, 0.17)) - 0.03;

      vec2 hit = vec2(p.y, TABLE);
      hit = nearer(hit, vec2(p.z + 1.6, WALL));
      hit = nearer(hit, vec2(max(box(p - BODY, BODY_SIZE, 0.1), -opening), WOOD));
      hit = nearer(hit, vec2(max(rim, abs(p.z - FRONT) - 0.05) - 0.01, BEZEL));
      hit = nearer(hit, vec2(glass(p), GLASS));

      hit = nearer(hit, vec2(disc(p - vec3(0.77, 1.42, FRONT + 0.04), 0.13, 0.07), KNOB));
      hit = nearer(hit, vec2(disc(p - vec3(0.77, 1.08, FRONT + 0.04), 0.13, 0.07), KNOB));

      vec3 leg = vec3(abs(p.x), p.y, abs(p.z));
      hit = nearer(hit, vec2(rod(leg, vec3(0.8, 0.35, 0.3), vec3(0.92, 0.03, 0.4), 0.035), METAL));

      vec3 antenna = vec3(abs(p.x), p.yz);
      hit = nearer(hit, vec2(rod(antenna, vec3(0.03, 1.75, -0.1), vec3(0.75, 2.6, -0.3), 0.012), METAL));
      hit = nearer(hit, vec2(length(antenna - vec3(0.75, 2.6, -0.3)) - 0.035, METAL));
      hit = nearer(hit, vec2(length(p - vec3(0.0, 1.72, -0.1)) - 0.12, METAL));
      return hit;
    }

    vec3 normalAt(vec3 p) {
      const vec2 e = vec2(1.0, -1.0) * 0.0006;
      return normalize(
        e.xyy * map(p + e.xyy).x + e.yyx * map(p + e.yyx).x +
        e.yxy * map(p + e.yxy).x + e.xxx * map(p + e.xxx).x);
    }

    float shadow(vec3 origin, vec3 direction, float limit) {
      float lit = 1.0;
      float t = 0.03;
      for (int i = 0; i < 32 && t < limit; i++) {
        float d = map(origin + direction * t).x;
        lit = min(lit, 10.0 * d / t);
        if (lit < 0.01) return 0.0;
        t += clamp(d, 0.03, 0.3);
      }
      return lit;
    }

    float hash(vec2 p) {
      return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
    }

    float noise(vec2 p) {
      vec2 i = floor(p), f = fract(p);
      f = f * f * (3.0 - 2.0 * f);
      return mix(
        mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x),
        mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x), f.y);
    }

    vec3 wood(vec2 p, vec3 dark, vec3 light) {
      float grain = noise(p * vec2(1.5, 14.0)) * 0.6 + noise(p * vec2(4.0, 70.0)) * 0.4;
      return mix(dark, light, grain);
    }

    vec3 albedo(int material, vec3 p) {
      if (material == TABLE) return wood(p.xz * vec2(1.0, 1.3), vec3(0.10, 0.045, 0.02), vec3(0.26, 0.13, 0.06));
      if (material == WALL) {
        float stripe = smoothstep(0.45, 0.55, abs(fract(p.x * 1.6) - 0.5) * 2.0);
        return mix(vec3(0.10, 0.20, 0.19), vec3(0.14, 0.26, 0.24), stripe);
      }
      if (material == WOOD) {
        float front = step(FRONT - 0.02, p.z);
        float grille = front * step(abs(p.x - 0.77), 0.17) * step(abs(p.y - 0.66), 0.15);
        float slats = grille * smoothstep(-0.2, 0.2, sin(p.y * 150.0));
        return wood(p.xy + p.zz, vec3(0.20, 0.07, 0.025), vec3(0.42, 0.18, 0.07)) * (1.0 - 0.9 * slats);
      }
      if (material == BEZEL) return vec3(0.55, 0.50, 0.38);
      if (material == KNOB) {
        vec2 dial = vec2(p.x - 0.77, abs(p.y - 1.25) - 0.17);
        return mix(vec3(0.6, 0.55, 0.42), vec3(0.03), step(abs(dial.x + dial.y), 0.012));
      }
      return vec3(0.5);
    }

    vec3 picture(vec3 p, float footprint) {
      vec2 at = (p.xy - SCREEN) / SCREEN_SIZE;
      vec2 tube = at * (1.0 + 0.04 * dot(at, at));
      float fit = scene.aspect / (SCREEN_SIZE.x / SCREEN_SIZE.y);
      vec2 uv = tube * vec2(max(1.0, 1.0 / fit), max(1.0, fit)) * vec2(0.5, -0.5) + 0.5;
      vec2 inside = step(abs(uv - 0.5), vec2(0.5));

      vec3 color = pow(clamp(textureLod(video, clamp(uv, 0.0, 1.0) * scene.visible, 0.0).rgb, 0.0, 1.0), vec3(2.2));
      const float lines = 160.0;
      float visibility = 1.0 - smoothstep(0.2, 0.6, footprint * lines / SCREEN_SIZE.y);
      float scanline = 1.0 - 0.35 * visibility * (0.5 + 0.5 * cos(tube.y * lines * 3.14159));
      float vignette = 1.0 - 0.3 * dot(at, at) * 0.5;
      return color * inside.x * inside.y * scanline * vignette * 1.15 + 0.004;
    }

    vec3 shade(vec3 p, vec3 normal, vec3 view, int material) {
      vec3 base = albedo(material, p);
      float gloss = material == METAL || material == KNOB ? 0.9 : material == WOOD ? 0.25 : 0.08;

      vec3 toLamp = LAMP - p;
      float lampDistance = length(toLamp);
      toLamp /= lampDistance;
      float lit = shadow(p + normal * 0.002, toLamp, lampDistance);
      float highlight = pow(max(dot(normal, normalize(toLamp - view)), 0.0), 50.0);
      vec3 lamp = vec3(1.0, 0.72, 0.45) * 9.0 * lit / (1.0 + lampDistance * lampDistance);
      vec3 color = lamp * (base * max(dot(normal, toLamp), 0.0) + gloss * highlight);

      vec3 toScreen = vec3(SCREEN, FRONT + 0.05) - p;
      float screenDistance = length(toScreen);
      toScreen /= screenDistance;
      float facing = max(dot(normal, toScreen), 0.0) * max(-toScreen.z, 0.0);
      color += base * glow * 6.0 * facing / (0.3 + screenDistance * screenDistance);

      float corner = clamp(map(p + normal * 0.15).x / 0.15, 0.0, 1.0);
      return color + base * vec3(0.05, 0.06, 0.08) * corner;
    }

    void main() {
      float angle = 0.45 * sin(scene.time * 0.25);
      vec3 eye = vec3(5.4 * sin(angle), 1.9 + 0.2 * sin(scene.time * 0.17), 5.4 * cos(angle));
      vec3 forward = normalize(vec3(0.0, 1.2, 0.0) - eye);
      vec3 right = normalize(cross(forward, vec3(0.0, 1.0, 0.0)));
      vec3 up = cross(right, forward);

      const float focal = 2.9;
      float unit = min(scene.resolution.x / 1.25, scene.resolution.y);
      vec2 pixel = (2.0 * gl_FragCoord.xy - scene.resolution) / unit;
      vec3 ray = normalize(forward * focal + right * pixel.x - up * pixel.y);

      float t = 2.0;
      vec2 hit = vec2(1.0, -1.0);
      for (int i = 0; i < 128 && t < 30.0; i++) {
        hit = map(eye + ray * t);
        if (hit.x < 0.0005 * t) break;
        t += hit.x * 0.9;
      }

      vec3 p = eye + ray * t;
      vec3 normal = normalAt(p);
      int material = int(hit.y);

      vec3 color;
      if (material == GLASS) {
        float footprint = 2.0 * t / (focal * unit);
        float fresnel = 0.03 + 0.5 * pow(1.0 - max(dot(normal, -ray), 0.0), 5.0);
        vec3 bounced = reflect(ray, normal);
        float window = pow(max(dot(bounced, normalize(LAMP - p)), 0.0), 300.0);
        color = picture(p, footprint) + fresnel * (vec3(0.04, 0.035, 0.03) + window * 6.0);
      } else {
        color = shade(p, normal, ray, material);
        color = color / (1.0 + 0.4 * color);
      }
      outColor = vec4(color, 1.0);
    }
  |]
