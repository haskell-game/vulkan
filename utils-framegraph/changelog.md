# Change Log

## WIP

## [0.2.0.0] - 2027-01-02

- Fix missing synchronization when several queues use one version of a resource.
  All of these could race before.
  - Readers that need an image in different layouts take turns. Readers that share
    a layout still run in parallel.
  - A queue gets the barrier for its own earlier access even if another queue used
    the resource in between.
  - An unshared resource stays with its queue family until the last reader there is
    done. It can also go back to a family that had it before.
  - A pass that uses a resource in two ways is waited for in both. This one also
    affects graphs on a single queue.
  - A host read no longer rewinds the tracked state of an image that the device has
    moved on with.
- Add `Vulkan.Utils.FrameGraph.Fanout.order`, which adds the waits between readers
  to a compiled graph. `submitGraphQueued` and `recordGraph` call it. A custom
  driver over several queues has to call it between `compile` and `executeQueued`.
- An unshared image is refused if only the host still reads it when another queue
  family needs it in a different layout. Mark it with `sharedAcrossQueues`.
- `ManagedImage` and `ManagedBuffer` have a new field, `othersRef`.
- `recordGraph` and `recordGraphSyncs` moved from `Vulkan.Utils.FrameGraph.Recorder`
  to `Vulkan.Utils.FrameGraph.Driver`.
- Export `usageWrites` for images and buffers.
- Require `vulkan-3.28`

## [0.1.0.0] - 2026-08-22

- Initial release
