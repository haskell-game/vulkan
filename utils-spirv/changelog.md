# Change Log

## [0.2.0.0] - 2026-12-30

### Breaking changes
- `geomancyTypeMap` maps 3-component vectors to `Geomancy.Vec3.Packed`,
  `Geomancy.IVec3.Packed` and `Geomancy.UVec3.Packed`. Shaders place a scalar that
  follows a `vec3` into its fourth lane, and the padded types were overwriting it.
  Splice sites have to import these modules qualified. Use `geomancy-0.4` or newer,
  because `IVec3.Packed` has a wrong layout in older versions.
- The splice fails when a block declares offsets or array strides that differ from
  std140 (uniform buffers) or std430 (storage buffers and push constants).
  Such records were generated with a wrong layout before.
- Fixed-size arrays are offered to a `TypeMap` whole, with their dimensions in
  `array`. A map that ignores `array` has to return `Nothing` when it isn't empty.
  Maps made with `mkTypeMap` already do.
- `ScalarType` has new constructors for 16-bit scalars.
- Type-level signatures store `SigSlots` instead of a list of `SigSlot`.

### Changes
- Block members can go in any order. Records with a lower-aligned field before a
  higher-aligned one are no longer refused.
- `float16_t`, `int16_t` and `uint16_t` members map to `Half`, `Int16` and `Word16`.
  `geomancyTypeMap` maps vectors of them to `Geomancy.F16Vec4`, `Geomancy.F16Vec3.Packed`
  and the like, which need `geomancy-0.4.2`.
- Large arrays no longer exceed GHC's reduction depth in layout signatures.
- `std140Stride` and `std430Stride` are re-exported from gl-block.
- Requires `gl-block-1.2` and `spirv-reflect-ffi-0.4.2`.
