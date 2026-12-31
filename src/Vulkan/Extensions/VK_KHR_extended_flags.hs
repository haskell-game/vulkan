{-# language CPP #-}
-- | = Name
--
-- VK_KHR_extended_flags - device extension
--
-- = VK_KHR_extended_flags
--
-- [__Name String__]
--     @VK_KHR_extended_flags@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     669
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_get_physical_device_properties2 VK_KHR_get_physical_device_properties2>
--     or
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.1 Vulkan Version 1.1>
--
-- [__API Interactions__]
--
--     -   Interacts with VK_VERSION_1_0
--
--     -   Interacts with VK_VERSION_1_2
--
--     -   Interacts with VK_VERSION_1_3
--
--     -   Interacts with VK_VERSION_1_4
--
--     -   Interacts with VK_ARM_pipeline_opacity_micromap
--
--     -   Interacts with VK_ARM_tensors
--
--     -   Interacts with VK_EXT_attachment_feedback_loop_layout
--
--     -   Interacts with VK_EXT_buffer_device_address
--
--     -   Interacts with VK_EXT_conditional_rendering
--
--     -   Interacts with VK_EXT_descriptor_buffer
--
--     -   Interacts with VK_EXT_fragment_density_map
--
--     -   Interacts with VK_EXT_fragment_density_map_offset
--
--     -   Interacts with VK_EXT_graphics_pipeline_library
--
--     -   Interacts with VK_EXT_image_2d_view_of_3d
--
--     -   Interacts with VK_EXT_multisampled_render_to_single_sampled
--
--     -   Interacts with VK_EXT_opacity_micromap
--
--     -   Interacts with VK_EXT_pipeline_creation_cache_control
--
--     -   Interacts with VK_EXT_sample_locations
--
--     -   Interacts with VK_EXT_separate_stencil_usage
--
--     -   Interacts with VK_EXT_transform_feedback
--
--     -   Interacts with VK_HUAWEI_invocation_mask
--
--     -   Interacts with VK_KHR_acceleration_structure
--
--     -   Interacts with VK_KHR_buffer_device_address
--
--     -   Interacts with VK_KHR_dynamic_rendering
--
--     -   Interacts with VK_KHR_fragment_shading_rate
--
--     -   Interacts with VK_KHR_pipeline_executable_properties
--
--     -   Interacts with VK_KHR_pipeline_library
--
--     -   Interacts with VK_KHR_ray_tracing_pipeline
--
--     -   Interacts with VK_KHR_shared_presentable_image
--
--     -   Interacts with VK_KHR_video_decode_queue
--
--     -   Interacts with VK_KHR_video_encode_quantization_map
--
--     -   Interacts with VK_KHR_video_encode_queue
--
--     -   Interacts with VK_KHR_video_maintenance1
--
--     -   Interacts with VK_NV_corner_sampled_image
--
--     -   Interacts with VK_NV_device_generated_commands
--
--     -   Interacts with VK_NV_displacement_micromap
--
--     -   Interacts with VK_NV_ray_tracing
--
--     -   Interacts with VK_NV_ray_tracing_motion_blur
--
--     -   Interacts with VK_QCOM_image_processing
--
--     -   Interacts with VK_QCOM_tile_memory_heap
--
-- [__Contact__]
--
--     -   Jon Leech
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_extended_flags] @oddhack%0A*Here describe the issue or question you have about the VK_KHR_extended_flags extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_extended_flags.adoc VK_KHR_extended_flags>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2025-12-17
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Andreas Süßenbach, NVIDIA
--
--     -   Daniel Koch, NVIDIA
--
--     -   Daniel Rakos, RasterGrid
--
--     -   Jon Leech, Independent
--
--     -   Matthew Netsch, QUALCOMM
--
--     -   Noah Fredriks, AMD
--
--     -   Spencer Fricke, LunarG
--
--     -   Ting Wei, ARM
--
--     -   Žiga Markuš, LunarG
--
-- == Description
--
-- This extension adds a new 'FormatFeatureFlagBits4KHR' format feature
-- flag type, supporting up to 64 additional flags beyond those defined by
-- 'Vulkan.Core13.Enums.FormatFeatureFlags2.FormatFeatureFlagBits2'; and a
-- new 'FormatProperties4KHR' structure to extend
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.FormatProperties2'.
-- The new structure does not replace format feature flag bits specified by
-- existing commands and structures, unlike
-- 'Vulkan.Core13.Promoted_From_VK_KHR_format_feature_flags2.FormatProperties3'.
-- Instead, it adds new flags to the existing APIs. Initially, no new
-- format flag bits are defined.
--
-- This extension also adds a new 'ImageCreateFlagBits2KHR' image create
-- flag type, supporting up to 32 additional flags, and a new
-- 'ImageCreateFlags2CreateInfoKHR' structure to extend
-- 'Vulkan.Core10.Image.ImageCreateInfo' and other commands that specify
-- image create flag bits. The new structure duplicates image create flag
-- bits specified by existing commands and structures, while also adding up
-- to 32 new flags. All the existing
-- 'Vulkan.Core10.Enums.ImageCreateFlagBits.ImageCreateFlagBits' are given
-- corresponding 'ImageCreateFlagBits2KHR' bits with the same meaning.
-- Initially, no new image create flag bits are defined.
--
-- This extension also adds a new 'ImageUsageFlagBits2KHR' image usage flag
-- type, supporting up to 32 additional flags, and a new
-- 'ImageUsageFlags2CreateInfoKHR' structure to extend
-- 'Vulkan.Core10.Image.ImageCreateInfo' and other commands that specify
-- image usage flag bits. The new structure duplicates image usage flag
-- bits specified by existing commands and structures, while also adding up
-- to 32 new flags. All the existing
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.ImageUsageFlagBits' are given
-- corresponding 'ImageUsageFlagBits2KHR' bits with the same meaning.
-- Initially, no new image usage flag bits are defined.
--
-- The extension is infrastructure used because the API is running out of
-- available bits in the
-- 'Vulkan.Core13.Enums.FormatFeatureFlags2.FormatFeatureFlagBits2' and
-- 'Vulkan.Core10.Enums.ImageUsageFlagBits.ImageUsageFlagBits' types, and
-- will soon thereafter run out of bits in
-- 'Vulkan.Core10.Enums.ImageCreateFlagBits.ImageCreateFlagBits'.
--
-- Finally, this extension adds all the same 64-bit flag types first
-- introduced by
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_maintenance5 VK_KHR_maintenance5>.
-- This will allow API variants like Vulkan SC to support the extended
-- flags without requiring other, unrelated functionality of
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_maintenance5 VK_KHR_maintenance5>.
--
-- == New Structures
--
-- -   Extending 'Vulkan.Core10.BufferView.BufferViewCreateInfo',
--     'Vulkan.Core10.Buffer.BufferCreateInfo',
--     'Vulkan.Core11.Promoted_From_VK_KHR_external_memory_capabilities.PhysicalDeviceExternalBufferInfo',
--     'Vulkan.Extensions.VK_EXT_descriptor_buffer.DescriptorBufferBindingInfoEXT':
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.BufferUsageFlags2CreateInfoKHR'
--
-- -   Extending 'Vulkan.Core10.ComputePipeline.ComputePipelineCreateInfo',
--     'Vulkan.Core10.GraphicsPipeline.GraphicsPipelineCreateInfo',
--     'Vulkan.Extensions.VK_NV_ray_tracing.RayTracingPipelineCreateInfoNV',
--     'Vulkan.Extensions.VK_KHR_ray_tracing_pipeline.RayTracingPipelineCreateInfoKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.PipelineCreateFlags2CreateInfoKHR'
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.FormatProperties2':
--
--     -   'FormatProperties4KHR'
--
-- -   Extending
--     'Vulkan.Core12.Promoted_From_VK_KHR_imageless_framebuffer.FramebufferAttachmentImageInfo',
--     'Vulkan.Core10.Image.ImageCreateInfo',
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceImageFormatInfo2',
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceSparseImageFormatInfo2',
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkPhysicalDeviceVideoFormatInfoKHR VkPhysicalDeviceVideoFormatInfoKHR>,
--     'Vulkan.Extensions.VK_KHR_get_surface_capabilities2.SurfaceCapabilities2KHR',
--     'Vulkan.Extensions.VK_KHR_swapchain.SwapchainCreateInfoKHR',
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkVideoFormatPropertiesKHR VkVideoFormatPropertiesKHR>:
--
--     -   'ImageUsageFlags2CreateInfoKHR'
--
-- -   Extending 'Vulkan.Core10.Image.ImageCreateInfo',
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceImageFormatInfo2',
--     'Vulkan.Core12.Promoted_From_VK_KHR_imageless_framebuffer.FramebufferAttachmentImageInfo',
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkVideoFormatPropertiesKHR VkVideoFormatPropertiesKHR>:
--
--     -   'ImageCreateFlags2CreateInfoKHR'
--
-- -   Extending 'Vulkan.Core10.ImageView.ImageViewCreateInfo':
--
--     -   'ImageViewUsage2CreateInfoKHR'
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceExtendedFlagsFeaturesKHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_shared_presentable_image VK_KHR_shared_presentable_image>
-- is supported:
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_get_surface_capabilities2.SurfaceCapabilities2KHR':
--
--     -   'SharedPresentSurfaceCapabilities2KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.2 Vulkan Version 1.2>
-- or
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_separate_stencil_usage VK_EXT_separate_stencil_usage>
-- is supported:
--
-- -   Extending 'Vulkan.Core10.Image.ImageCreateInfo',
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceImageFormatInfo2':
--
--     -   'ImageStencilUsage2CreateInfoKHR'
--
-- == New Enums
--
-- -   'Vulkan.Extensions.VK_KHR_maintenance5.BufferUsageFlagBits2KHR'
--
-- -   'FormatFeatureFlagBits4KHR'
--
-- -   'ImageCreateFlagBits2KHR'
--
-- -   'ImageUsageFlagBits2KHR'
--
-- -   'Vulkan.Extensions.VK_KHR_maintenance5.PipelineCreateFlagBits2KHR'
--
-- == New Bitmasks
--
-- -   'Vulkan.Extensions.VK_KHR_maintenance5.BufferUsageFlags2KHR'
--
-- -   'FormatFeatureFlags4KHR'
--
-- -   'ImageCreateFlags2KHR'
--
-- -   'ImageUsageFlags2KHR'
--
-- -   'Vulkan.Extensions.VK_KHR_maintenance5.PipelineCreateFlags2KHR'
--
-- == New Enum Constants
--
-- -   'KHR_EXTENDED_FLAGS_EXTENSION_NAME'
--
-- -   'KHR_EXTENDED_FLAGS_SPEC_VERSION'
--
-- -   Extending
--     'Vulkan.Core14.Enums.BufferUsageFlags2.BufferUsageFlagBits2':
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.BUFFER_USAGE_2_INDEX_BUFFER_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.BUFFER_USAGE_2_INDIRECT_BUFFER_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.BUFFER_USAGE_2_STORAGE_BUFFER_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.BUFFER_USAGE_2_STORAGE_TEXEL_BUFFER_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.BUFFER_USAGE_2_TRANSFER_DST_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.BUFFER_USAGE_2_TRANSFER_SRC_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.BUFFER_USAGE_2_UNIFORM_BUFFER_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.BUFFER_USAGE_2_UNIFORM_TEXEL_BUFFER_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.BUFFER_USAGE_2_VERTEX_BUFFER_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Core14.Enums.PipelineCreateFlags2.PipelineCreateFlagBits2':
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.PIPELINE_CREATE_2_ALLOW_DERIVATIVES_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.PIPELINE_CREATE_2_DERIVATIVE_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.PIPELINE_CREATE_2_DISABLE_OPTIMIZATION_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.PIPELINE_CREATE_2_DISPATCH_BASE_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.PIPELINE_CREATE_2_VIEW_INDEX_FROM_DEVICE_INDEX_BIT_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.STRUCTURE_TYPE_BUFFER_USAGE_FLAGS_2_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_FORMAT_PROPERTIES_4_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_IMAGE_CREATE_FLAGS_2_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_IMAGE_USAGE_FLAGS_2_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_IMAGE_VIEW_USAGE_2_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_EXTENDED_FLAGS_FEATURES_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.STRUCTURE_TYPE_PIPELINE_CREATE_FLAGS_2_CREATE_INFO_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_dynamic_rendering VK_KHR_dynamic_rendering>
-- or
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.3 Vulkan Version 1.3>
-- and
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_fragment_density_map VK_EXT_fragment_density_map>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.PipelineCreateFlags2.PipelineCreateFlagBits2':
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_RENDERING_FRAGMENT_DENSITY_MAP_ATTACHMENT_BIT_EXT'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_dynamic_rendering VK_KHR_dynamic_rendering>
-- or
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.3 Vulkan Version 1.3>
-- and
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_fragment_shading_rate VK_KHR_fragment_shading_rate>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.PipelineCreateFlags2.PipelineCreateFlagBits2':
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_RENDERING_FRAGMENT_SHADING_RATE_ATTACHMENT_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_ARM_pipeline_opacity_micromap VK_ARM_pipeline_opacity_micromap>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.PipelineCreateFlags2.PipelineCreateFlagBits2':
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_DISALLOW_OPACITY_MICROMAP_BIT_ARM'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_ARM_tensors VK_ARM_tensors>
-- is supported:
--
-- -   Extending 'ImageUsageFlagBits2KHR':
--
--     -   'IMAGE_USAGE_2_TENSOR_ALIASING_BIT_ARM'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_attachment_feedback_loop_layout VK_EXT_attachment_feedback_loop_layout>
-- is supported:
--
-- -   Extending 'ImageUsageFlagBits2KHR':
--
--     -   'IMAGE_USAGE_2_ATTACHMENT_FEEDBACK_LOOP_BIT_EXT'
--
-- -   Extending
--     'Vulkan.Core14.Enums.PipelineCreateFlags2.PipelineCreateFlagBits2':
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_COLOR_ATTACHMENT_FEEDBACK_LOOP_BIT_EXT'
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_DEPTH_STENCIL_ATTACHMENT_FEEDBACK_LOOP_BIT_EXT'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_conditional_rendering VK_EXT_conditional_rendering>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.BufferUsageFlags2.BufferUsageFlagBits2':
--
--     -   'Vulkan.Core14.Enums.BufferUsageFlags2.BUFFER_USAGE_2_CONDITIONAL_RENDERING_BIT_EXT'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_descriptor_buffer VK_EXT_descriptor_buffer>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.BufferUsageFlags2.BufferUsageFlagBits2':
--
--     -   'Vulkan.Core14.Enums.BufferUsageFlags2.BUFFER_USAGE_2_PUSH_DESCRIPTORS_DESCRIPTOR_BUFFER_BIT_EXT'
--
--     -   'Vulkan.Core14.Enums.BufferUsageFlags2.BUFFER_USAGE_2_RESOURCE_DESCRIPTOR_BUFFER_BIT_EXT'
--
--     -   'Vulkan.Core14.Enums.BufferUsageFlags2.BUFFER_USAGE_2_SAMPLER_DESCRIPTOR_BUFFER_BIT_EXT'
--
-- -   Extending 'ImageCreateFlagBits2KHR':
--
--     -   'IMAGE_CREATE_2_DESCRIPTOR_BUFFER_CAPTURE_REPLAY_BIT_EXT'
--
-- -   Extending
--     'Vulkan.Core14.Enums.PipelineCreateFlags2.PipelineCreateFlagBits2':
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_DESCRIPTOR_BUFFER_BIT_EXT'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_fragment_density_map VK_EXT_fragment_density_map>
-- is supported:
--
-- -   Extending 'ImageCreateFlagBits2KHR':
--
--     -   'IMAGE_CREATE_2_SUBSAMPLED_BIT_EXT'
--
-- -   Extending 'ImageUsageFlagBits2KHR':
--
--     -   'IMAGE_USAGE_2_FRAGMENT_DENSITY_MAP_BIT_EXT'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_fragment_density_map_offset VK_EXT_fragment_density_map_offset>
-- is supported:
--
-- -   Extending 'ImageCreateFlagBits2KHR':
--
--     -   'IMAGE_CREATE_2_FRAGMENT_DENSITY_MAP_OFFSET_BIT_EXT'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_graphics_pipeline_library VK_EXT_graphics_pipeline_library>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.PipelineCreateFlags2.PipelineCreateFlagBits2':
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_LINK_TIME_OPTIMIZATION_BIT_EXT'
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_RETAIN_LINK_TIME_OPTIMIZATION_INFO_BIT_EXT'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_image_2d_view_of_3d VK_EXT_image_2d_view_of_3d>
-- is supported:
--
-- -   Extending 'ImageCreateFlagBits2KHR':
--
--     -   'IMAGE_CREATE_2_2D_VIEW_COMPATIBLE_BIT_EXT'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_multisampled_render_to_single_sampled VK_EXT_multisampled_render_to_single_sampled>
-- is supported:
--
-- -   Extending 'ImageCreateFlagBits2KHR':
--
--     -   'IMAGE_CREATE_2_MULTISAMPLED_RENDER_TO_SINGLE_SAMPLED_BIT_EXT'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_opacity_micromap VK_EXT_opacity_micromap>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.BufferUsageFlags2.BufferUsageFlagBits2':
--
--     -   'Vulkan.Core14.Enums.BufferUsageFlags2.BUFFER_USAGE_2_MICROMAP_BUILD_INPUT_READ_ONLY_BIT_EXT'
--
--     -   'Vulkan.Core14.Enums.BufferUsageFlags2.BUFFER_USAGE_2_MICROMAP_STORAGE_BIT_EXT'
--
-- -   Extending
--     'Vulkan.Core14.Enums.PipelineCreateFlags2.PipelineCreateFlagBits2':
--
--     -   'PIPELINE_CREATE_2_RAY_TRACING_OPACITY_MICROMAP_BIT_EXT'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_sample_locations VK_EXT_sample_locations>
-- is supported:
--
-- -   Extending 'ImageCreateFlagBits2KHR':
--
--     -   'IMAGE_CREATE_2_SAMPLE_LOCATIONS_COMPATIBLE_DEPTH_BIT_EXT'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_transform_feedback VK_EXT_transform_feedback>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.BufferUsageFlags2.BufferUsageFlagBits2':
--
--     -   'Vulkan.Core14.Enums.BufferUsageFlags2.BUFFER_USAGE_2_TRANSFORM_FEEDBACK_BUFFER_BIT_EXT'
--
--     -   'Vulkan.Core14.Enums.BufferUsageFlags2.BUFFER_USAGE_2_TRANSFORM_FEEDBACK_COUNTER_BUFFER_BIT_EXT'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_HUAWEI_invocation_mask VK_HUAWEI_invocation_mask>
-- is supported:
--
-- -   Extending 'ImageUsageFlagBits2KHR':
--
--     -   'IMAGE_USAGE_2_INVOCATION_MASK_BIT_HUAWEI'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_acceleration_structure VK_KHR_acceleration_structure>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.BufferUsageFlags2.BufferUsageFlagBits2':
--
--     -   'Vulkan.Core14.Enums.BufferUsageFlags2.BUFFER_USAGE_2_ACCELERATION_STRUCTURE_BUILD_INPUT_READ_ONLY_BIT_KHR'
--
--     -   'Vulkan.Core14.Enums.BufferUsageFlags2.BUFFER_USAGE_2_ACCELERATION_STRUCTURE_STORAGE_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_fragment_shading_rate VK_KHR_fragment_shading_rate>
-- is supported:
--
-- -   Extending 'ImageUsageFlagBits2KHR':
--
--     -   'IMAGE_USAGE_2_FRAGMENT_SHADING_RATE_ATTACHMENT_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_pipeline_executable_properties VK_KHR_pipeline_executable_properties>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.PipelineCreateFlags2.PipelineCreateFlagBits2':
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_CAPTURE_INTERNAL_REPRESENTATIONS_BIT_KHR'
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_CAPTURE_STATISTICS_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_pipeline_library VK_KHR_pipeline_library>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.PipelineCreateFlags2.PipelineCreateFlagBits2':
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_LIBRARY_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_ray_tracing_pipeline VK_KHR_ray_tracing_pipeline>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.BufferUsageFlags2.BufferUsageFlagBits2':
--
--     -   'Vulkan.Core14.Enums.BufferUsageFlags2.BUFFER_USAGE_2_SHADER_BINDING_TABLE_BIT_KHR'
--
-- -   Extending
--     'Vulkan.Core14.Enums.PipelineCreateFlags2.PipelineCreateFlagBits2':
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_RAY_TRACING_NO_NULL_ANY_HIT_SHADERS_BIT_KHR'
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_RAY_TRACING_NO_NULL_CLOSEST_HIT_SHADERS_BIT_KHR'
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_RAY_TRACING_NO_NULL_INTERSECTION_SHADERS_BIT_KHR'
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_RAY_TRACING_NO_NULL_MISS_SHADERS_BIT_KHR'
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_RAY_TRACING_SHADER_GROUP_HANDLE_CAPTURE_REPLAY_BIT_KHR'
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_RAY_TRACING_SKIP_AABBS_BIT_KHR'
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_RAY_TRACING_SKIP_TRIANGLES_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_shared_presentable_image VK_KHR_shared_presentable_image>
-- is supported:
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_SHARED_PRESENT_SURFACE_CAPABILITIES_2_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_queue VK_KHR_video_decode_queue>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.BufferUsageFlags2.BufferUsageFlagBits2':
--
--     -   'Vulkan.Core14.Enums.BufferUsageFlags2.BUFFER_USAGE_2_VIDEO_DECODE_DST_BIT_KHR'
--
--     -   'Vulkan.Core14.Enums.BufferUsageFlags2.BUFFER_USAGE_2_VIDEO_DECODE_SRC_BIT_KHR'
--
-- -   Extending 'ImageUsageFlagBits2KHR':
--
--     -   'IMAGE_USAGE_2_VIDEO_DECODE_DPB_BIT_KHR'
--
--     -   'IMAGE_USAGE_2_VIDEO_DECODE_DST_BIT_KHR'
--
--     -   'IMAGE_USAGE_2_VIDEO_DECODE_SRC_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_quantization_map VK_KHR_video_encode_quantization_map>
-- is supported:
--
-- -   Extending 'ImageUsageFlagBits2KHR':
--
--     -   'IMAGE_USAGE_2_VIDEO_ENCODE_EMPHASIS_MAP_BIT_KHR'
--
--     -   'IMAGE_USAGE_2_VIDEO_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.BufferUsageFlags2.BufferUsageFlagBits2':
--
--     -   'Vulkan.Core14.Enums.BufferUsageFlags2.BUFFER_USAGE_2_VIDEO_ENCODE_DST_BIT_KHR'
--
--     -   'Vulkan.Core14.Enums.BufferUsageFlags2.BUFFER_USAGE_2_VIDEO_ENCODE_SRC_BIT_KHR'
--
-- -   Extending 'ImageUsageFlagBits2KHR':
--
--     -   'IMAGE_USAGE_2_VIDEO_ENCODE_DPB_BIT_KHR'
--
--     -   'IMAGE_USAGE_2_VIDEO_ENCODE_DST_BIT_KHR'
--
--     -   'IMAGE_USAGE_2_VIDEO_ENCODE_SRC_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_maintenance1 VK_KHR_video_maintenance1>
-- is supported:
--
-- -   Extending 'ImageCreateFlagBits2KHR':
--
--     -   'IMAGE_CREATE_2_VIDEO_PROFILE_INDEPENDENT_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_corner_sampled_image VK_NV_corner_sampled_image>
-- is supported:
--
-- -   Extending 'ImageCreateFlagBits2KHR':
--
--     -   'IMAGE_CREATE_2_CORNER_SAMPLED_BIT_NV'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_device_generated_commands VK_NV_device_generated_commands>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.PipelineCreateFlags2.PipelineCreateFlagBits2':
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_INDIRECT_BINDABLE_BIT_NV'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_displacement_micromap VK_NV_displacement_micromap>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.PipelineCreateFlags2.PipelineCreateFlagBits2':
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_RAY_TRACING_DISPLACEMENT_MICROMAP_BIT_NV'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_ray_tracing VK_NV_ray_tracing>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.PipelineCreateFlags2.PipelineCreateFlagBits2':
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_DEFER_COMPILE_BIT_NV'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_ray_tracing_motion_blur VK_NV_ray_tracing_motion_blur>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.PipelineCreateFlags2.PipelineCreateFlagBits2':
--
--     -   'Vulkan.Core14.Enums.PipelineCreateFlags2.PIPELINE_CREATE_2_RAY_TRACING_ALLOW_MOTION_BIT_NV'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_QCOM_image_processing VK_QCOM_image_processing>
-- is supported:
--
-- -   Extending 'ImageUsageFlagBits2KHR':
--
--     -   'IMAGE_USAGE_2_SAMPLE_BLOCK_MATCH_BIT_QCOM'
--
--     -   'IMAGE_USAGE_2_SAMPLE_WEIGHT_BIT_QCOM'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_QCOM_tile_memory_heap VK_QCOM_tile_memory_heap>
-- is supported:
--
-- -   Extending 'ImageUsageFlagBits2KHR':
--
--     -   'IMAGE_USAGE_2_TILE_MEMORY_BIT_QCOM'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.0 Vulkan Version 1.0>
-- is supported:
--
-- -   Extending 'ImageCreateFlagBits2KHR':
--
--     -   'IMAGE_CREATE_2_2D_ARRAY_COMPATIBLE_BIT_KHR'
--
--     -   'IMAGE_CREATE_2_ALIAS_BIT_KHR'
--
--     -   'IMAGE_CREATE_2_BLOCK_TEXEL_VIEW_COMPATIBLE_BIT_KHR'
--
--     -   'IMAGE_CREATE_2_DISJOINT_BIT_KHR'
--
--     -   'IMAGE_CREATE_2_EXTENDED_USAGE_BIT_KHR'
--
--     -   'IMAGE_CREATE_2_PROTECTED_BIT_KHR'
--
--     -   'IMAGE_CREATE_2_SPLIT_INSTANCE_BIND_REGIONS_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.2 Vulkan Version 1.2>
-- or
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_separate_stencil_usage VK_EXT_separate_stencil_usage>
-- is supported:
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_IMAGE_STENCIL_USAGE_2_CREATE_INFO_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.2 Vulkan Version 1.2>
-- or
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_buffer_device_address VK_KHR_buffer_device_address>
-- or
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_buffer_device_address VK_EXT_buffer_device_address>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.BufferUsageFlags2.BufferUsageFlagBits2':
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.BUFFER_USAGE_2_SHADER_DEVICE_ADDRESS_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.3 Vulkan Version 1.3>
-- or
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_pipeline_creation_cache_control VK_EXT_pipeline_creation_cache_control>
-- is supported:
--
-- -   Extending
--     'Vulkan.Core14.Enums.PipelineCreateFlags2.PipelineCreateFlagBits2':
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.PIPELINE_CREATE_2_EARLY_RETURN_ON_FAILURE_BIT_KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_maintenance5.PIPELINE_CREATE_2_FAIL_ON_PIPELINE_COMPILE_REQUIRED_BIT_KHR'
--
-- If
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.4 Vulkan Version 1.4>
-- is supported:
--
-- -   Extending 'ImageUsageFlagBits2KHR':
--
--     -   'IMAGE_USAGE_2_HOST_TRANSFER_BIT_KHR'
--
-- == Version History
--
-- -   Revision 0.1, 2025-12-17 (Jon Leech)
--
--     -   Initial draft
--
-- -   Revision 0.2, 2026-01-19 (Jon Leech)
--
--     -   Add VkImageCreateFlags2KHR and import 64-bit flags types from
--         VK_KHR_maintenance5.
--
-- -   Revision 0.3, 2026-02-14 (Jon Leech)
--
--     -   Add a feature structure.
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_extended_flags Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_extended_flags  ( pattern PIPELINE_CREATE_2_RAY_TRACING_OPACITY_MICROMAP_BIT_EXT
                                                , ImageCreateFlags2CreateInfoKHR(..)
                                                , ImageUsageFlags2CreateInfoKHR(..)
                                                , SharedPresentSurfaceCapabilities2KHR(..)
                                                , ImageViewUsage2CreateInfoKHR(..)
                                                , ImageStencilUsage2CreateInfoKHR(..)
                                                , PhysicalDeviceExtendedFlagsFeaturesKHR(..)
                                                , FormatProperties4KHR(..)
                                                , ImageUsageFlags2KHR
                                                , ImageUsageFlagBits2KHR( IMAGE_USAGE_2_TRANSFER_SRC_BIT_KHR
                                                                        , IMAGE_USAGE_2_TRANSFER_DST_BIT_KHR
                                                                        , IMAGE_USAGE_2_SAMPLED_BIT_KHR
                                                                        , IMAGE_USAGE_2_STORAGE_BIT_KHR
                                                                        , IMAGE_USAGE_2_COLOR_ATTACHMENT_BIT_KHR
                                                                        , IMAGE_USAGE_2_DEPTH_STENCIL_ATTACHMENT_BIT_KHR
                                                                        , IMAGE_USAGE_2_TRANSIENT_ATTACHMENT_BIT_KHR
                                                                        , IMAGE_USAGE_2_INPUT_ATTACHMENT_BIT_KHR
                                                                        , IMAGE_USAGE_2_TILE_MEMORY_BIT_QCOM
                                                                        , IMAGE_USAGE_2_VIDEO_ENCODE_EMPHASIS_MAP_BIT_KHR
                                                                        , IMAGE_USAGE_2_VIDEO_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR
                                                                        , IMAGE_USAGE_2_TENSOR_ALIASING_BIT_ARM
                                                                        , IMAGE_USAGE_2_HOST_TRANSFER_BIT_KHR
                                                                        , IMAGE_USAGE_2_SAMPLE_BLOCK_MATCH_BIT_QCOM
                                                                        , IMAGE_USAGE_2_SAMPLE_WEIGHT_BIT_QCOM
                                                                        , IMAGE_USAGE_2_ATTACHMENT_FEEDBACK_LOOP_BIT_EXT
                                                                        , IMAGE_USAGE_2_INVOCATION_MASK_BIT_HUAWEI
                                                                        , IMAGE_USAGE_2_VIDEO_ENCODE_DPB_BIT_KHR
                                                                        , IMAGE_USAGE_2_VIDEO_ENCODE_SRC_BIT_KHR
                                                                        , IMAGE_USAGE_2_VIDEO_ENCODE_DST_BIT_KHR
                                                                        , IMAGE_USAGE_2_VIDEO_DECODE_DPB_BIT_KHR
                                                                        , IMAGE_USAGE_2_VIDEO_DECODE_SRC_BIT_KHR
                                                                        , IMAGE_USAGE_2_VIDEO_DECODE_DST_BIT_KHR
                                                                        , IMAGE_USAGE_2_FRAGMENT_DENSITY_MAP_BIT_EXT
                                                                        , IMAGE_USAGE_2_FRAGMENT_SHADING_RATE_ATTACHMENT_BIT_KHR
                                                                        , ..
                                                                        )
                                                , ImageCreateFlags2KHR
                                                , ImageCreateFlagBits2KHR( IMAGE_CREATE_2_SPARSE_BINDING_BIT_KHR
                                                                         , IMAGE_CREATE_2_SPARSE_RESIDENCY_BIT_KHR
                                                                         , IMAGE_CREATE_2_SPARSE_ALIASED_BIT_KHR
                                                                         , IMAGE_CREATE_2_MUTABLE_FORMAT_BIT_KHR
                                                                         , IMAGE_CREATE_2_CUBE_COMPATIBLE_BIT_KHR
                                                                         , IMAGE_CREATE_2_VIDEO_PROFILE_INDEPENDENT_BIT_KHR
                                                                         , IMAGE_CREATE_2_MULTISAMPLED_RENDER_TO_SINGLE_SAMPLED_BIT_EXT
                                                                         , IMAGE_CREATE_2_2D_VIEW_COMPATIBLE_BIT_EXT
                                                                         , IMAGE_CREATE_2_DESCRIPTOR_BUFFER_CAPTURE_REPLAY_BIT_EXT
                                                                         , IMAGE_CREATE_2_FRAGMENT_DENSITY_MAP_OFFSET_BIT_EXT
                                                                         , IMAGE_CREATE_2_SUBSAMPLED_BIT_EXT
                                                                         , IMAGE_CREATE_2_CORNER_SAMPLED_BIT_NV
                                                                         , IMAGE_CREATE_2_SAMPLE_LOCATIONS_COMPATIBLE_DEPTH_BIT_EXT
                                                                         , IMAGE_CREATE_2_PROTECTED_BIT_KHR
                                                                         , IMAGE_CREATE_2_ALIAS_BIT_KHR
                                                                         , IMAGE_CREATE_2_DISJOINT_BIT_KHR
                                                                         , IMAGE_CREATE_2_EXTENDED_USAGE_BIT_KHR
                                                                         , IMAGE_CREATE_2_BLOCK_TEXEL_VIEW_COMPATIBLE_BIT_KHR
                                                                         , IMAGE_CREATE_2_SPLIT_INSTANCE_BIND_REGIONS_BIT_KHR
                                                                         , IMAGE_CREATE_2_2D_ARRAY_COMPATIBLE_BIT_KHR
                                                                         , IMAGE_CREATE_2_ALIAS_SINGLE_LAYER_DESCRIPTOR_BIT_KHR
                                                                         , ..
                                                                         )
                                                , FormatFeatureFlags4KHR
                                                , FormatFeatureFlagBits4KHR(..)
                                                , KHR_EXTENDED_FLAGS_SPEC_VERSION
                                                , pattern KHR_EXTENDED_FLAGS_SPEC_VERSION
                                                , KHR_EXTENDED_FLAGS_EXTENSION_NAME
                                                , pattern KHR_EXTENDED_FLAGS_EXTENSION_NAME
                                                , PipelineCreateFlags2KHR
                                                , BufferUsageFlags2KHR
                                                , PipelineCreateFlagBits2KHR
                                                , BufferUsageFlagBits2KHR
                                                , BufferUsageFlags2CreateInfoKHR
                                                , PipelineCreateFlags2CreateInfoKHR
                                                , pattern PIPELINE_CREATE_2_DISABLE_OPTIMIZATION_BIT_KHR
                                                , pattern PIPELINE_CREATE_2_ALLOW_DERIVATIVES_BIT_KHR
                                                , pattern PIPELINE_CREATE_2_DERIVATIVE_BIT_KHR
                                                , pattern PIPELINE_CREATE_2_VIEW_INDEX_FROM_DEVICE_INDEX_BIT_KHR
                                                , pattern PIPELINE_CREATE_2_DISPATCH_BASE_BIT_KHR
                                                , pattern BUFFER_USAGE_2_TRANSFER_SRC_BIT_KHR
                                                , pattern BUFFER_USAGE_2_TRANSFER_DST_BIT_KHR
                                                , pattern BUFFER_USAGE_2_UNIFORM_TEXEL_BUFFER_BIT_KHR
                                                , pattern BUFFER_USAGE_2_STORAGE_TEXEL_BUFFER_BIT_KHR
                                                , pattern BUFFER_USAGE_2_UNIFORM_BUFFER_BIT_KHR
                                                , pattern BUFFER_USAGE_2_STORAGE_BUFFER_BIT_KHR
                                                , pattern BUFFER_USAGE_2_INDEX_BUFFER_BIT_KHR
                                                , pattern BUFFER_USAGE_2_VERTEX_BUFFER_BIT_KHR
                                                , pattern BUFFER_USAGE_2_INDIRECT_BUFFER_BIT_KHR
                                                , pattern STRUCTURE_TYPE_PIPELINE_CREATE_FLAGS_2_CREATE_INFO_KHR
                                                , pattern STRUCTURE_TYPE_BUFFER_USAGE_FLAGS_2_CREATE_INFO_KHR
                                                , pattern PIPELINE_CREATE_2_FAIL_ON_PIPELINE_COMPILE_REQUIRED_BIT_KHR
                                                , pattern PIPELINE_CREATE_2_EARLY_RETURN_ON_FAILURE_BIT_KHR
                                                , pattern BUFFER_USAGE_2_SHADER_DEVICE_ADDRESS_BIT_KHR
                                                ) where

import Data.Bits (Bits)
import Data.Bits (FiniteBits)
import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import GHC.Show (showString)
import Numeric (showHex)
import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (FromCStruct(..))
import Vulkan.CStruct (ToCStruct)
import Vulkan.CStruct (ToCStruct(..))
import Vulkan.Zero (Zero)
import Vulkan.Zero (Zero(..))
import Data.String (IsString)
import Data.Typeable (Typeable)
import Foreign.Storable (Storable)
import Foreign.Storable (Storable(peek))
import Foreign.Storable (Storable(poke))
import qualified Foreign.Storable (Storable(..))
import GHC.Generics (Generic)
import Foreign.Ptr (Ptr)
import GHC.Read (Read(readPrec))
import GHC.Show (Show(showsPrec))
import Data.Kind (Type)
import Vulkan.Core10.FundamentalTypes (bool32ToBool)
import Vulkan.Core10.FundamentalTypes (boolToBool32)
import Vulkan.Core10.FundamentalTypes (Bool32)
import Vulkan.Core10.FundamentalTypes (Flags64)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core14.Enums.PipelineCreateFlags2 (PipelineCreateFlags2)
import Vulkan.Core14.Enums.PipelineCreateFlags2 (PipelineCreateFlagBits2(PIPELINE_CREATE_2_RAY_TRACING_OPACITY_MICROMAP_BIT_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_FORMAT_PROPERTIES_4_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_IMAGE_CREATE_FLAGS_2_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_IMAGE_STENCIL_USAGE_2_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_IMAGE_USAGE_FLAGS_2_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_IMAGE_VIEW_USAGE_2_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_EXTENDED_FLAGS_FEATURES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_SHARED_PRESENT_SURFACE_CAPABILITIES_2_KHR))
import Vulkan.Extensions.VK_KHR_maintenance5 (BufferUsageFlagBits2KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (BufferUsageFlags2CreateInfoKHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (BufferUsageFlags2KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (PipelineCreateFlagBits2KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (PipelineCreateFlags2CreateInfoKHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (PipelineCreateFlags2KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern BUFFER_USAGE_2_INDEX_BUFFER_BIT_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern BUFFER_USAGE_2_INDIRECT_BUFFER_BIT_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern BUFFER_USAGE_2_SHADER_DEVICE_ADDRESS_BIT_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern BUFFER_USAGE_2_STORAGE_BUFFER_BIT_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern BUFFER_USAGE_2_STORAGE_TEXEL_BUFFER_BIT_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern BUFFER_USAGE_2_TRANSFER_DST_BIT_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern BUFFER_USAGE_2_TRANSFER_SRC_BIT_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern BUFFER_USAGE_2_UNIFORM_BUFFER_BIT_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern BUFFER_USAGE_2_UNIFORM_TEXEL_BUFFER_BIT_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern BUFFER_USAGE_2_VERTEX_BUFFER_BIT_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern PIPELINE_CREATE_2_ALLOW_DERIVATIVES_BIT_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern PIPELINE_CREATE_2_DERIVATIVE_BIT_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern PIPELINE_CREATE_2_DISABLE_OPTIMIZATION_BIT_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern PIPELINE_CREATE_2_DISPATCH_BASE_BIT_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern PIPELINE_CREATE_2_EARLY_RETURN_ON_FAILURE_BIT_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern PIPELINE_CREATE_2_FAIL_ON_PIPELINE_COMPILE_REQUIRED_BIT_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern PIPELINE_CREATE_2_VIEW_INDEX_FROM_DEVICE_INDEX_BIT_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern STRUCTURE_TYPE_BUFFER_USAGE_FLAGS_2_CREATE_INFO_KHR)
import Vulkan.Extensions.VK_KHR_maintenance5 (pattern STRUCTURE_TYPE_PIPELINE_CREATE_FLAGS_2_CREATE_INFO_KHR)
-- No documentation found for TopLevel "VK_PIPELINE_CREATE_2_RAY_TRACING_OPACITY_MICROMAP_BIT_EXT"
pattern PIPELINE_CREATE_2_RAY_TRACING_OPACITY_MICROMAP_BIT_EXT = PIPELINE_CREATE_2_RAY_TRACING_OPACITY_MICROMAP_BIT_KHR


-- | VkImageCreateFlags2CreateInfoKHR - Extended image usage flags
--
-- = Description
--
-- If this structure is included in the @pNext@ chain of an image creation
-- structure, @flags@ is used instead of the corresponding @flags@ value
-- passed in that creation structure, allowing additional create flags to
-- be specified.
--
-- If this structure is included in the @pNext@ chain of a query structure
-- including 'Vulkan.Core10.Enums.ImageCreateFlagBits.ImageCreateFlags',
-- the create flags of the image are returned in @flags@ of this structure,
-- allowing additional create flags to be queried. The flags representable
-- in 'Vulkan.Core10.Enums.ImageCreateFlagBits.ImageCreateFlags' are still
-- returned in the query structure in this case.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structures>]
--
--     -   'Vulkan.Core12.Promoted_From_VK_KHR_imageless_framebuffer.FramebufferAttachmentImageInfo'
--
--     -   'Vulkan.Core10.Image.ImageCreateInfo'
--
--     -   'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceImageFormatInfo2'
--
--     -   <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkVideoFormatPropertiesKHR VkVideoFormatPropertiesKHR>
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_extended_flags VK_KHR_extended_flags>,
-- 'ImageCreateFlags2KHR',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data ImageCreateFlags2CreateInfoKHR = ImageCreateFlags2CreateInfoKHR
  { -- | @flags@ is a bitmask of 'ImageCreateFlagBits2KHR' specifying creation
    -- flags of the image.
    --
    -- #VUID-VkImageCreateFlags2CreateInfoKHR-flags-parameter# @flags@ /must/
    -- be a valid combination of 'ImageCreateFlagBits2KHR' values
    flags :: ImageCreateFlags2KHR }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (ImageCreateFlags2CreateInfoKHR)
#endif
deriving instance Show ImageCreateFlags2CreateInfoKHR

instance ToCStruct ImageCreateFlags2CreateInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p ImageCreateFlags2CreateInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_IMAGE_CREATE_FLAGS_2_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr ImageCreateFlags2KHR)) (flags)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_IMAGE_CREATE_FLAGS_2_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr ImageCreateFlags2KHR)) (zero)
    f

instance FromCStruct ImageCreateFlags2CreateInfoKHR where
  peekCStruct p = do
    flags <- peek @ImageCreateFlags2KHR ((p `plusPtr` 16 :: Ptr ImageCreateFlags2KHR))
    pure $ ImageCreateFlags2CreateInfoKHR
             flags

instance Storable ImageCreateFlags2CreateInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero ImageCreateFlags2CreateInfoKHR where
  zero = ImageCreateFlags2CreateInfoKHR
           zero


-- | VkImageUsageFlags2CreateInfoKHR - Extended image usage flags
--
-- = Description
--
-- If this structure is included in the @pNext@ chain of an image creation
-- structure, @usage@ is used instead of the corresponding @usage@ value
-- passed in that creation structure, allowing additional usage flags to be
-- specified.
--
-- If this structure is included in the @pNext@ chain of a query structure
-- including 'Vulkan.Core10.Enums.ImageCreateFlagBits.ImageCreateFlags',
-- the usage flags of the image are returned in @flags@ of this structure,
-- allowing additional usage flags to be queried. The flags representable
-- in 'Vulkan.Core10.Enums.ImageUsageFlagBits.ImageUsageFlags' are still
-- returned in the query structure in this case.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structures>]
--
--     -   'Vulkan.Core12.Promoted_From_VK_KHR_imageless_framebuffer.FramebufferAttachmentImageInfo'
--
--     -   'Vulkan.Core10.Image.ImageCreateInfo'
--
--     -   'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceImageFormatInfo2'
--
--     -   'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceSparseImageFormatInfo2'
--
--     -   <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkPhysicalDeviceVideoFormatInfoKHR VkPhysicalDeviceVideoFormatInfoKHR>
--
--     -   'Vulkan.Extensions.VK_KHR_get_surface_capabilities2.SurfaceCapabilities2KHR'
--
--     -   'Vulkan.Extensions.VK_KHR_swapchain.SwapchainCreateInfoKHR'
--
--     -   <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkVideoFormatPropertiesKHR VkVideoFormatPropertiesKHR>
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_extended_flags VK_KHR_extended_flags>,
-- 'ImageUsageFlags2KHR', 'Vulkan.Core10.Enums.StructureType.StructureType'
data ImageUsageFlags2CreateInfoKHR = ImageUsageFlags2CreateInfoKHR
  { -- | @usage@ is a bitmask of 'ImageUsageFlagBits2KHR' specifying allowed
    -- usages of the image.
    --
    -- #VUID-VkImageUsageFlags2CreateInfoKHR-usage-parameter# @usage@ /must/ be
    -- a valid combination of 'ImageUsageFlagBits2KHR' values
    usage :: ImageUsageFlags2KHR }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (ImageUsageFlags2CreateInfoKHR)
#endif
deriving instance Show ImageUsageFlags2CreateInfoKHR

instance ToCStruct ImageUsageFlags2CreateInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p ImageUsageFlags2CreateInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_IMAGE_USAGE_FLAGS_2_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr ImageUsageFlags2KHR)) (usage)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_IMAGE_USAGE_FLAGS_2_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr ImageUsageFlags2KHR)) (zero)
    f

instance FromCStruct ImageUsageFlags2CreateInfoKHR where
  peekCStruct p = do
    usage <- peek @ImageUsageFlags2KHR ((p `plusPtr` 16 :: Ptr ImageUsageFlags2KHR))
    pure $ ImageUsageFlags2CreateInfoKHR
             usage

instance Storable ImageUsageFlags2CreateInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero ImageUsageFlags2CreateInfoKHR where
  zero = ImageUsageFlags2CreateInfoKHR
           zero


-- | VkSharedPresentSurfaceCapabilities2KHR - Structure describing
-- capabilities of a surface for shared presentation
--
-- = Description
--
-- This structure /can/ be included in the @pNext@ chain of
-- 'Vulkan.Extensions.VK_KHR_get_surface_capabilities2.SurfaceCapabilities2KHR'
-- to determine supported usage when using
-- 'Vulkan.Extensions.VK_KHR_surface.PRESENT_MODE_SHARED_DEMAND_REFRESH_KHR'
-- or
-- 'Vulkan.Extensions.VK_KHR_surface.PRESENT_MODE_SHARED_CONTINUOUS_REFRESH_KHR'
-- presentation mode.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_get_surface_capabilities2.SurfaceCapabilities2KHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_extended_flags VK_KHR_extended_flags>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_shared_presentable_image VK_KHR_shared_presentable_image>,
-- 'ImageUsageFlags2KHR', 'Vulkan.Core10.Enums.StructureType.StructureType'
data SharedPresentSurfaceCapabilities2KHR = SharedPresentSurfaceCapabilities2KHR
  { -- | @sharedPresentSupportedUsageFlags@ is a bitmask of
    -- 'ImageUsageFlagBits2KHR' representing the ways the application /can/ use
    -- the shared presentable image from a swapchain created with
    -- 'Vulkan.Extensions.VK_KHR_surface.PresentModeKHR' set to
    -- 'Vulkan.Extensions.VK_KHR_surface.PRESENT_MODE_SHARED_DEMAND_REFRESH_KHR'
    -- or
    -- 'Vulkan.Extensions.VK_KHR_surface.PRESENT_MODE_SHARED_CONTINUOUS_REFRESH_KHR'
    -- for the surface on the specified device.
    -- 'IMAGE_USAGE_2_COLOR_ATTACHMENT_BIT_KHR' /must/ be included in the set
    -- but implementations /may/ support additional usages.
    sharedPresentSupportedUsageFlags :: ImageUsageFlags2KHR }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (SharedPresentSurfaceCapabilities2KHR)
#endif
deriving instance Show SharedPresentSurfaceCapabilities2KHR

instance ToCStruct SharedPresentSurfaceCapabilities2KHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p SharedPresentSurfaceCapabilities2KHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_SHARED_PRESENT_SURFACE_CAPABILITIES_2_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr ImageUsageFlags2KHR)) (sharedPresentSupportedUsageFlags)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_SHARED_PRESENT_SURFACE_CAPABILITIES_2_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    f

instance FromCStruct SharedPresentSurfaceCapabilities2KHR where
  peekCStruct p = do
    sharedPresentSupportedUsageFlags <- peek @ImageUsageFlags2KHR ((p `plusPtr` 16 :: Ptr ImageUsageFlags2KHR))
    pure $ SharedPresentSurfaceCapabilities2KHR
             sharedPresentSupportedUsageFlags

instance Storable SharedPresentSurfaceCapabilities2KHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero SharedPresentSurfaceCapabilities2KHR where
  zero = SharedPresentSurfaceCapabilities2KHR
           zero


-- | VkImageViewUsage2CreateInfoKHR - Specify the intended usage of an image
-- view
--
-- = Description
--
-- When this structure is chained to
-- 'Vulkan.Core10.ImageView.ImageViewCreateInfo' the @usage@ field
-- overrides the implicit @usage@ parameter inherited from image creation
-- time and its value is used instead for the purposes of determining the
-- valid usage conditions of 'Vulkan.Core10.ImageView.ImageViewCreateInfo'.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Core10.ImageView.ImageViewCreateInfo'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_extended_flags VK_KHR_extended_flags>,
-- 'ImageUsageFlags2KHR', 'Vulkan.Core10.Enums.StructureType.StructureType'
data ImageViewUsage2CreateInfoKHR = ImageViewUsage2CreateInfoKHR
  { -- | @usage@ is a bitmask of 'ImageUsageFlagBits2KHR' specifying allowed
    -- usages of the image view.
    --
    -- #VUID-VkImageViewUsage2CreateInfoKHR-usage-parameter# @usage@ /must/ be
    -- a valid combination of 'ImageUsageFlagBits2KHR' values
    usage :: ImageUsageFlags2KHR }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (ImageViewUsage2CreateInfoKHR)
#endif
deriving instance Show ImageViewUsage2CreateInfoKHR

instance ToCStruct ImageViewUsage2CreateInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p ImageViewUsage2CreateInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_IMAGE_VIEW_USAGE_2_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr ImageUsageFlags2KHR)) (usage)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_IMAGE_VIEW_USAGE_2_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr ImageUsageFlags2KHR)) (zero)
    f

instance FromCStruct ImageViewUsage2CreateInfoKHR where
  peekCStruct p = do
    usage <- peek @ImageUsageFlags2KHR ((p `plusPtr` 16 :: Ptr ImageUsageFlags2KHR))
    pure $ ImageViewUsage2CreateInfoKHR
             usage

instance Storable ImageViewUsage2CreateInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero ImageViewUsage2CreateInfoKHR where
  zero = ImageViewUsage2CreateInfoKHR
           zero


-- | VkImageStencilUsage2CreateInfoKHR - Specify separate 64-bit usage flags
-- for the stencil aspect of a depth-stencil image
--
-- = Description
--
-- If the @pNext@ chain of 'Vulkan.Core10.Image.ImageCreateInfo' includes a
-- 'ImageStencilUsage2CreateInfoKHR' structure, then that structure
-- includes the usage flags specific to the stencil aspect of the image for
-- an image with a depth-stencil format.
--
-- This structure specifies image usages which only apply to the stencil
-- aspect of a depth\/stencil format image. When this structure is included
-- in the @pNext@ chain of 'Vulkan.Core10.Image.ImageCreateInfo', the
-- stencil aspect of the image /must/ only be used as specified by
-- @stencilUsage@. Use of other aspects of an image are unaffected by this
-- structure.
--
-- This structure /can/ also be included in the @pNext@ chain of
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceImageFormatInfo2'
-- to query additional capabilities specific to image creation parameter
-- combinations including a separate set of usage flags for the stencil
-- aspect of the image using
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceImageFormatProperties2'.
-- When this structure is not included in the @pNext@ chain of
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceImageFormatInfo2'
-- then the implicit value of @stencilUsage@ matches that of
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceImageFormatInfo2'::@usage@.
--
-- == Valid Usage
--
-- -   #VUID-VkImageStencilUsage2CreateInfoKHR-stencilUsage-12443# If
--     @stencilUsage@ includes
--     'IMAGE_USAGE_2_TRANSIENT_ATTACHMENT_BIT_KHR', it /must/ not include
--     bits other than 'IMAGE_USAGE_2_DEPTH_STENCIL_ATTACHMENT_BIT_KHR' or
--     'IMAGE_USAGE_2_INPUT_ATTACHMENT_BIT_KHR'
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkImageStencilUsage2CreateInfoKHR-sType-sType# @sType@ /must/
--     be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_IMAGE_STENCIL_USAGE_2_CREATE_INFO_KHR'
--
-- -   #VUID-VkImageStencilUsage2CreateInfoKHR-stencilUsage-parameter#
--     @stencilUsage@ /must/ be a valid combination of
--     'ImageUsageFlagBits2KHR' values
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structures>]
--
--     -   'Vulkan.Core10.Image.ImageCreateInfo'
--
--     -   'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceImageFormatInfo2'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_separate_stencil_usage VK_EXT_separate_stencil_usage>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_extended_flags VK_KHR_extended_flags>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_VERSION_1_2 VK_VERSION_1_2>,
-- 'ImageUsageFlags2KHR', 'Vulkan.Core10.Enums.StructureType.StructureType'
data ImageStencilUsage2CreateInfoKHR = ImageStencilUsage2CreateInfoKHR
  { -- | @stencilUsage@ is a bitmask of 'ImageUsageFlagBits2KHR' describing the
    -- intended usage of the stencil aspect of the image.
    stencilUsage :: ImageUsageFlags2KHR }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (ImageStencilUsage2CreateInfoKHR)
#endif
deriving instance Show ImageStencilUsage2CreateInfoKHR

instance ToCStruct ImageStencilUsage2CreateInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p ImageStencilUsage2CreateInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_IMAGE_STENCIL_USAGE_2_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr ImageUsageFlags2KHR)) (stencilUsage)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_IMAGE_STENCIL_USAGE_2_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr ImageUsageFlags2KHR)) (zero)
    f

instance FromCStruct ImageStencilUsage2CreateInfoKHR where
  peekCStruct p = do
    stencilUsage <- peek @ImageUsageFlags2KHR ((p `plusPtr` 16 :: Ptr ImageUsageFlags2KHR))
    pure $ ImageStencilUsage2CreateInfoKHR
             stencilUsage

instance Storable ImageStencilUsage2CreateInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero ImageStencilUsage2CreateInfoKHR where
  zero = ImageStencilUsage2CreateInfoKHR
           zero


-- | VkPhysicalDeviceExtendedFlagsFeaturesKHR - Structure describing whether
-- the implementation supports extended flags functionality
--
-- = Members
--
-- This structure describes the following feature:
--
-- -   @sType@ is a 'Vulkan.Core10.Enums.StructureType.StructureType' value
--     identifying this structure.
--
-- -   @pNext@ is @NULL@ or a pointer to a structure extending this
--     structure.
--
-- -   #features-extendedFlags# @extendedFlags@ indicates that the
--     implementation supports the following:
--
-- -   'FormatProperties4KHR', extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.FormatProperties2',
--     and corresponding 'FormatFeatureFlagBits4KHR' and
--     'FormatFeatureFlags4KHR' types providing up to 64 new format feature
--     flags.
--
-- -   'ImageCreateFlags2CreateInfoKHR', extending structures passed to
--     image create and query functions, and corresponding
--     'ImageCreateFlagBits2KHR' and 'ImageCreateFlags2KHR' types providing
--     up to 32 new image create flags.
--
-- -   'ImageUsageFlags2CreateInfoKHR', extending structures passed to
--     image create and query functions, and corresponding
--     'ImageUsageFlagBits2KHR' and 'ImageUsageFlags2KHR' types providing
--     up to 32 new image usage flags.
--
-- -   The
--     'Vulkan.Extensions.VK_KHR_maintenance5.PipelineCreateFlags2CreateInfoKHR',
--     'Vulkan.Extensions.VK_KHR_maintenance5.PipelineCreateFlags2KHR',
--     'Vulkan.Extensions.VK_KHR_maintenance5.PipelineCreateFlagBits2KHR',
--     'Vulkan.Extensions.VK_KHR_maintenance5.BufferUsageFlags2CreateInfoKHR',
--     'Vulkan.Extensions.VK_KHR_maintenance5.BufferUsageFlags2KHR', and
--     'Vulkan.Extensions.VK_KHR_maintenance5.BufferUsageFlagBits2KHR'
--     types originally introduced by
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_maintenance5 VK_KHR_maintenance5>.
--
-- = Description
--
-- If the 'PhysicalDeviceExtendedFlagsFeaturesKHR' structure is included in
-- the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFeatures2',
-- it is filled in to indicate whether each corresponding feature is
-- supported. If the application wishes to use a
-- 'Vulkan.Core10.Handles.Device' with any features described by
-- 'PhysicalDeviceExtendedFlagsFeaturesKHR', it /must/ add an instance of
-- the structure, with the desired feature members set to
-- 'Vulkan.Core10.FundamentalTypes.TRUE', to the @pNext@ chain of
-- 'Vulkan.Core10.Device.DeviceCreateInfo' when creating the
-- 'Vulkan.Core10.Handles.Device'.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structures>]
--
--     -   'Vulkan.Core10.Device.DeviceCreateInfo'
--
--     -   'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_extended_flags VK_KHR_extended_flags>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data PhysicalDeviceExtendedFlagsFeaturesKHR = PhysicalDeviceExtendedFlagsFeaturesKHR
  { -- No documentation found for Nested "VkPhysicalDeviceExtendedFlagsFeaturesKHR" "extendedFlags"
    extendedFlags :: Bool }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceExtendedFlagsFeaturesKHR)
#endif
deriving instance Show PhysicalDeviceExtendedFlagsFeaturesKHR

instance ToCStruct PhysicalDeviceExtendedFlagsFeaturesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceExtendedFlagsFeaturesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_EXTENDED_FLAGS_FEATURES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (extendedFlags))
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_EXTENDED_FLAGS_FEATURES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct PhysicalDeviceExtendedFlagsFeaturesKHR where
  peekCStruct p = do
    extendedFlags <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    pure $ PhysicalDeviceExtendedFlagsFeaturesKHR
             (bool32ToBool extendedFlags)

instance Storable PhysicalDeviceExtendedFlagsFeaturesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDeviceExtendedFlagsFeaturesKHR where
  zero = PhysicalDeviceExtendedFlagsFeaturesKHR
           zero


-- | VkFormatProperties4KHR - Structure specifying additional image format
-- properties
--
-- = Description
--
-- To query supported format extended features which are properties of the
-- physical device, add a 'FormatProperties4KHR' structure to the @pNext@
-- chain of
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.FormatProperties2'.
--
-- 'FormatProperties4KHR' supports additional format feature bits beyond
-- those in
-- 'Vulkan.Core13.Promoted_From_VK_KHR_format_feature_flags2.FormatProperties3'.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.FormatProperties2'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_extended_flags VK_KHR_extended_flags>,
-- 'FormatFeatureFlags4KHR',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data FormatProperties4KHR = FormatProperties4KHR
  { -- | @linearTilingFeatures@ is a bitmask of 'FormatFeatureFlagBits4KHR'
    -- specifying features supported by images created with a @tiling@
    -- parameter of 'Vulkan.Core10.Enums.ImageTiling.IMAGE_TILING_LINEAR'.
    linearTilingFeatures :: FormatFeatureFlags4KHR
  , -- | @optimalTilingFeatures@ is a bitmask of 'FormatFeatureFlagBits4KHR'
    -- specifying features supported by images created with a @tiling@
    -- parameter of 'Vulkan.Core10.Enums.ImageTiling.IMAGE_TILING_OPTIMAL'.
    optimalTilingFeatures :: FormatFeatureFlags4KHR
  , -- | @bufferFeatures@ is a bitmask of 'FormatFeatureFlagBits4KHR' specifying
    -- features supported by buffers.
    bufferFeatures :: FormatFeatureFlags4KHR
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (FormatProperties4KHR)
#endif
deriving instance Show FormatProperties4KHR

instance ToCStruct FormatProperties4KHR where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p FormatProperties4KHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_FORMAT_PROPERTIES_4_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr FormatFeatureFlags4KHR)) (linearTilingFeatures)
    poke ((p `plusPtr` 24 :: Ptr FormatFeatureFlags4KHR)) (optimalTilingFeatures)
    poke ((p `plusPtr` 32 :: Ptr FormatFeatureFlags4KHR)) (bufferFeatures)
    f
  cStructSize = 40
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_FORMAT_PROPERTIES_4_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    f

instance FromCStruct FormatProperties4KHR where
  peekCStruct p = do
    linearTilingFeatures <- peek @FormatFeatureFlags4KHR ((p `plusPtr` 16 :: Ptr FormatFeatureFlags4KHR))
    optimalTilingFeatures <- peek @FormatFeatureFlags4KHR ((p `plusPtr` 24 :: Ptr FormatFeatureFlags4KHR))
    bufferFeatures <- peek @FormatFeatureFlags4KHR ((p `plusPtr` 32 :: Ptr FormatFeatureFlags4KHR))
    pure $ FormatProperties4KHR
             linearTilingFeatures optimalTilingFeatures bufferFeatures

instance Storable FormatProperties4KHR where
  sizeOf ~_ = 40
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero FormatProperties4KHR where
  zero = FormatProperties4KHR
           zero
           zero
           zero


type ImageUsageFlags2KHR = ImageUsageFlagBits2KHR

-- | VkImageUsageFlagBits2KHR - Bitmask specifying intended use of an image
--
-- = Description
--
-- -   'IMAGE_USAGE_2_TRANSFER_SRC_BIT_KHR' specifies that the image /can/
--     be used as the source of a transfer command.
--
-- -   'IMAGE_USAGE_2_TRANSFER_DST_BIT_KHR' specifies that the image /can/
--     be used as the destination of a transfer command.
--
-- -   'IMAGE_USAGE_2_SAMPLED_BIT_KHR' specifies that the image /can/ be
--     used to create a 'Vulkan.Core10.Handles.ImageView' suitable for
--     occupying a 'Vulkan.Core10.Handles.DescriptorSet' slot either of
--     type
--     'Vulkan.Core10.Enums.DescriptorType.DESCRIPTOR_TYPE_SAMPLED_IMAGE'
--     or
--     'Vulkan.Core10.Enums.DescriptorType.DESCRIPTOR_TYPE_COMBINED_IMAGE_SAMPLER',
--     and be sampled by a shader.
--
-- -   'IMAGE_USAGE_2_STORAGE_BIT_KHR' specifies that the image /can/ be
--     used to create a 'Vulkan.Core10.Handles.ImageView' suitable for
--     occupying a 'Vulkan.Core10.Handles.DescriptorSet' slot of type
--     'Vulkan.Core10.Enums.DescriptorType.DESCRIPTOR_TYPE_STORAGE_IMAGE'.
--
-- -   'IMAGE_USAGE_2_COLOR_ATTACHMENT_BIT_KHR' specifies that the image
--     /can/ be used to create a 'Vulkan.Core10.Handles.ImageView' suitable
--     for use as a color or resolve attachment in a
--     'Vulkan.Core10.Handles.Framebuffer'.
--
-- -   'IMAGE_USAGE_2_DEPTH_STENCIL_ATTACHMENT_BIT_KHR' specifies that the
--     image /can/ be used to create a 'Vulkan.Core10.Handles.ImageView'
--     suitable for use as a depth\/stencil or depth\/stencil resolve
--     attachment in a 'Vulkan.Core10.Handles.Framebuffer'.
--
-- -   'IMAGE_USAGE_2_TRANSIENT_ATTACHMENT_BIT_KHR' specifies that
--     implementations /may/ support using
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#memory memory allocations>
--     with the
--     'Vulkan.Core10.Enums.MemoryPropertyFlagBits.MEMORY_PROPERTY_LAZILY_ALLOCATED_BIT'
--     to back an image with this usage. This bit /can/ be set for any
--     image that /can/ be used to create a
--     'Vulkan.Core10.Handles.ImageView' suitable for use as a color,
--     resolve, depth\/stencil, or input attachment.
--
-- -   'IMAGE_USAGE_2_INPUT_ATTACHMENT_BIT_KHR' specifies that the image
--     /can/ be used to create a 'Vulkan.Core10.Handles.ImageView' suitable
--     for occupying 'Vulkan.Core10.Handles.DescriptorSet' slot of type
--     'Vulkan.Core10.Enums.DescriptorType.DESCRIPTOR_TYPE_INPUT_ATTACHMENT';
--     be read from a shader as an input attachment; and be used as an
--     input attachment in a framebuffer.
--
-- -   'IMAGE_USAGE_2_FRAGMENT_DENSITY_MAP_BIT_EXT' specifies that the
--     image /can/ be used to create a 'Vulkan.Core10.Handles.ImageView'
--     suitable for use as a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#fragmentdensitymapops fragment density map image>.
--
-- -   'IMAGE_USAGE_2_FRAGMENT_SHADING_RATE_ATTACHMENT_BIT_KHR' specifies
--     that the image /can/ be used to create a
--     'Vulkan.Core10.Handles.ImageView' suitable for use as a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#primsrast-fragment-shading-rate-attachment fragment shading rate attachment>
--     or
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#primsrast-shading-rate-image shading rate image>
--
-- -   'IMAGE_USAGE_2_VIDEO_DECODE_DST_BIT_KHR' specifies that the image
--     /can/ be used as a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-output-picture decode output picture>
--     in a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-decode-operations video decode operation>.
--
-- -   'IMAGE_USAGE_2_VIDEO_DECODE_SRC_BIT_KHR' is reserved for future use.
--
-- -   'IMAGE_USAGE_2_VIDEO_DECODE_DPB_BIT_KHR' specifies that the image
--     /can/ be used as an output
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reconstructed-picture reconstructed picture>
--     or an input
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reference-picture reference picture>
--     in a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-decode-operations video decode operation>.
--
-- -   'IMAGE_USAGE_2_VIDEO_ENCODE_DST_BIT_KHR' is reserved for future use.
--
-- -   'IMAGE_USAGE_2_VIDEO_ENCODE_SRC_BIT_KHR' specifies that the image
--     /can/ be used as an
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-input-picture encode input picture>
--     in a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-encode-operations video encode operation>.
--
-- -   'IMAGE_USAGE_2_VIDEO_ENCODE_DPB_BIT_KHR' specifies that the image
--     /can/ be used as an output
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reconstructed-picture reconstructed picture>
--     or an input
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reference-picture reference picture>
--     in a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-encode-operations video encode operation>.
--
-- -   'IMAGE_USAGE_2_ATTACHMENT_FEEDBACK_LOOP_BIT_EXT' specifies that the
--     image /can/ be used as a color or depth\/stencil attachment with
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#renderpass-feedbackloop feedback loop enabled>.
--
-- -   'IMAGE_USAGE_2_TILE_MEMORY_BIT_QCOM' specifies that the image /can/
--     be bound to 'Vulkan.Core10.Handles.DeviceMemory' allocated from a
--     'Vulkan.Core10.DeviceInitialization.MemoryHeap' with the
--     'Vulkan.Core10.Enums.MemoryHeapFlagBits.MEMORY_HEAP_TILE_MEMORY_BIT_QCOM'
--     property.
--
-- -   'IMAGE_USAGE_2_HOST_TRANSFER_BIT_KHR' specifies that the image /can/
--     be used with host copy commands and host layout transitions.
--
-- -   'IMAGE_USAGE_2_VIDEO_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR'
--     specifies that the image /can/ be used as a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-quantization-delta-map quantization delta map>
--     in a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-encode-operations video encode operation>.
--
-- -   'IMAGE_USAGE_2_VIDEO_ENCODE_EMPHASIS_MAP_BIT_KHR' specifies that the
--     image /can/ be used as an
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-emphasis-map emphasis map>
--     in a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-encode-operations video encode operation>.
--
-- -   'IMAGE_USAGE_2_TENSOR_ALIASING_BIT_ARM' specifies that the image
--     /can/ be transitioned to the
--     'Vulkan.Core10.Enums.ImageLayout.IMAGE_LAYOUT_TENSOR_ALIASING_ARM'
--     layout. See
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#resources-memory-aliasing>
--     for a complete set of rules for tensor\/image aliasing.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_extended_flags VK_KHR_extended_flags>,
-- 'ImageUsageFlags2KHR'
newtype ImageUsageFlagBits2KHR = ImageUsageFlagBits2KHR Flags64
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_TRANSFER_SRC_BIT_KHR"
pattern IMAGE_USAGE_2_TRANSFER_SRC_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000000000001

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_TRANSFER_DST_BIT_KHR"
pattern IMAGE_USAGE_2_TRANSFER_DST_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000000000002

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_SAMPLED_BIT_KHR"
pattern IMAGE_USAGE_2_SAMPLED_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000000000004

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_STORAGE_BIT_KHR"
pattern IMAGE_USAGE_2_STORAGE_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000000000008

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_COLOR_ATTACHMENT_BIT_KHR"
pattern IMAGE_USAGE_2_COLOR_ATTACHMENT_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000000000010

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_DEPTH_STENCIL_ATTACHMENT_BIT_KHR"
pattern IMAGE_USAGE_2_DEPTH_STENCIL_ATTACHMENT_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000000000020

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_TRANSIENT_ATTACHMENT_BIT_KHR"
pattern IMAGE_USAGE_2_TRANSIENT_ATTACHMENT_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000000000040

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_INPUT_ATTACHMENT_BIT_KHR"
pattern IMAGE_USAGE_2_INPUT_ATTACHMENT_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000000000080

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_TILE_MEMORY_BIT_QCOM"
pattern IMAGE_USAGE_2_TILE_MEMORY_BIT_QCOM = ImageUsageFlagBits2KHR 0x0000000008000000

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_VIDEO_ENCODE_EMPHASIS_MAP_BIT_KHR"
pattern IMAGE_USAGE_2_VIDEO_ENCODE_EMPHASIS_MAP_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000004000000

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_VIDEO_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR"
pattern IMAGE_USAGE_2_VIDEO_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000002000000

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_TENSOR_ALIASING_BIT_ARM"
pattern IMAGE_USAGE_2_TENSOR_ALIASING_BIT_ARM = ImageUsageFlagBits2KHR 0x0000000000800000

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_HOST_TRANSFER_BIT_KHR"
pattern IMAGE_USAGE_2_HOST_TRANSFER_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000000400000

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_SAMPLE_BLOCK_MATCH_BIT_QCOM"
pattern IMAGE_USAGE_2_SAMPLE_BLOCK_MATCH_BIT_QCOM = ImageUsageFlagBits2KHR 0x0000000000200000

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_SAMPLE_WEIGHT_BIT_QCOM"
pattern IMAGE_USAGE_2_SAMPLE_WEIGHT_BIT_QCOM = ImageUsageFlagBits2KHR 0x0000000000100000

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_ATTACHMENT_FEEDBACK_LOOP_BIT_EXT"
pattern IMAGE_USAGE_2_ATTACHMENT_FEEDBACK_LOOP_BIT_EXT = ImageUsageFlagBits2KHR 0x0000000000080000

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_INVOCATION_MASK_BIT_HUAWEI"
pattern IMAGE_USAGE_2_INVOCATION_MASK_BIT_HUAWEI = ImageUsageFlagBits2KHR 0x0000000000040000

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_VIDEO_ENCODE_DPB_BIT_KHR"
pattern IMAGE_USAGE_2_VIDEO_ENCODE_DPB_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000000008000

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_VIDEO_ENCODE_SRC_BIT_KHR"
pattern IMAGE_USAGE_2_VIDEO_ENCODE_SRC_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000000004000

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_VIDEO_ENCODE_DST_BIT_KHR"
pattern IMAGE_USAGE_2_VIDEO_ENCODE_DST_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000000002000

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_VIDEO_DECODE_DPB_BIT_KHR"
pattern IMAGE_USAGE_2_VIDEO_DECODE_DPB_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000000001000

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_VIDEO_DECODE_SRC_BIT_KHR"
pattern IMAGE_USAGE_2_VIDEO_DECODE_SRC_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000000000800

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_VIDEO_DECODE_DST_BIT_KHR"
pattern IMAGE_USAGE_2_VIDEO_DECODE_DST_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000000000400

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_FRAGMENT_DENSITY_MAP_BIT_EXT"
pattern IMAGE_USAGE_2_FRAGMENT_DENSITY_MAP_BIT_EXT = ImageUsageFlagBits2KHR 0x0000000000000200

-- No documentation found for Nested "VkImageUsageFlagBits2KHR" "VK_IMAGE_USAGE_2_FRAGMENT_SHADING_RATE_ATTACHMENT_BIT_KHR"
pattern IMAGE_USAGE_2_FRAGMENT_SHADING_RATE_ATTACHMENT_BIT_KHR = ImageUsageFlagBits2KHR 0x0000000000000100

conNameImageUsageFlagBits2KHR :: String
conNameImageUsageFlagBits2KHR = "ImageUsageFlagBits2KHR"

enumPrefixImageUsageFlagBits2KHR :: String
enumPrefixImageUsageFlagBits2KHR = "IMAGE_USAGE_2_"

showTableImageUsageFlagBits2KHR :: [(ImageUsageFlagBits2KHR, String)]
showTableImageUsageFlagBits2KHR =
  [
    ( IMAGE_USAGE_2_TRANSFER_SRC_BIT_KHR
    , "TRANSFER_SRC_BIT_KHR"
    )
  ,
    ( IMAGE_USAGE_2_TRANSFER_DST_BIT_KHR
    , "TRANSFER_DST_BIT_KHR"
    )
  ,
    ( IMAGE_USAGE_2_SAMPLED_BIT_KHR
    , "SAMPLED_BIT_KHR"
    )
  ,
    ( IMAGE_USAGE_2_STORAGE_BIT_KHR
    , "STORAGE_BIT_KHR"
    )
  ,
    ( IMAGE_USAGE_2_COLOR_ATTACHMENT_BIT_KHR
    , "COLOR_ATTACHMENT_BIT_KHR"
    )
  ,
    ( IMAGE_USAGE_2_DEPTH_STENCIL_ATTACHMENT_BIT_KHR
    , "DEPTH_STENCIL_ATTACHMENT_BIT_KHR"
    )
  ,
    ( IMAGE_USAGE_2_TRANSIENT_ATTACHMENT_BIT_KHR
    , "TRANSIENT_ATTACHMENT_BIT_KHR"
    )
  ,
    ( IMAGE_USAGE_2_INPUT_ATTACHMENT_BIT_KHR
    , "INPUT_ATTACHMENT_BIT_KHR"
    )
  ,
    ( IMAGE_USAGE_2_TILE_MEMORY_BIT_QCOM
    , "TILE_MEMORY_BIT_QCOM"
    )
  ,
    ( IMAGE_USAGE_2_VIDEO_ENCODE_EMPHASIS_MAP_BIT_KHR
    , "VIDEO_ENCODE_EMPHASIS_MAP_BIT_KHR"
    )
  ,
    ( IMAGE_USAGE_2_VIDEO_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR
    , "VIDEO_ENCODE_QUANTIZATION_DELTA_MAP_BIT_KHR"
    )
  ,
    ( IMAGE_USAGE_2_TENSOR_ALIASING_BIT_ARM
    , "TENSOR_ALIASING_BIT_ARM"
    )
  ,
    ( IMAGE_USAGE_2_HOST_TRANSFER_BIT_KHR
    , "HOST_TRANSFER_BIT_KHR"
    )
  ,
    ( IMAGE_USAGE_2_SAMPLE_BLOCK_MATCH_BIT_QCOM
    , "SAMPLE_BLOCK_MATCH_BIT_QCOM"
    )
  ,
    ( IMAGE_USAGE_2_SAMPLE_WEIGHT_BIT_QCOM
    , "SAMPLE_WEIGHT_BIT_QCOM"
    )
  ,
    ( IMAGE_USAGE_2_ATTACHMENT_FEEDBACK_LOOP_BIT_EXT
    , "ATTACHMENT_FEEDBACK_LOOP_BIT_EXT"
    )
  ,
    ( IMAGE_USAGE_2_INVOCATION_MASK_BIT_HUAWEI
    , "INVOCATION_MASK_BIT_HUAWEI"
    )
  ,
    ( IMAGE_USAGE_2_VIDEO_ENCODE_DPB_BIT_KHR
    , "VIDEO_ENCODE_DPB_BIT_KHR"
    )
  ,
    ( IMAGE_USAGE_2_VIDEO_ENCODE_SRC_BIT_KHR
    , "VIDEO_ENCODE_SRC_BIT_KHR"
    )
  ,
    ( IMAGE_USAGE_2_VIDEO_ENCODE_DST_BIT_KHR
    , "VIDEO_ENCODE_DST_BIT_KHR"
    )
  ,
    ( IMAGE_USAGE_2_VIDEO_DECODE_DPB_BIT_KHR
    , "VIDEO_DECODE_DPB_BIT_KHR"
    )
  ,
    ( IMAGE_USAGE_2_VIDEO_DECODE_SRC_BIT_KHR
    , "VIDEO_DECODE_SRC_BIT_KHR"
    )
  ,
    ( IMAGE_USAGE_2_VIDEO_DECODE_DST_BIT_KHR
    , "VIDEO_DECODE_DST_BIT_KHR"
    )
  ,
    ( IMAGE_USAGE_2_FRAGMENT_DENSITY_MAP_BIT_EXT
    , "FRAGMENT_DENSITY_MAP_BIT_EXT"
    )
  ,
    ( IMAGE_USAGE_2_FRAGMENT_SHADING_RATE_ATTACHMENT_BIT_KHR
    , "FRAGMENT_SHADING_RATE_ATTACHMENT_BIT_KHR"
    )
  ]

instance Show ImageUsageFlagBits2KHR where
  showsPrec =
    enumShowsPrec
      enumPrefixImageUsageFlagBits2KHR
      showTableImageUsageFlagBits2KHR
      conNameImageUsageFlagBits2KHR
      (\(ImageUsageFlagBits2KHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read ImageUsageFlagBits2KHR where
  readPrec =
    enumReadPrec
      enumPrefixImageUsageFlagBits2KHR
      showTableImageUsageFlagBits2KHR
      conNameImageUsageFlagBits2KHR
      ImageUsageFlagBits2KHR

type ImageCreateFlags2KHR = ImageCreateFlagBits2KHR

-- | VkImageCreateFlagBits2KHR - Bitmask specifying additional parameters of
-- an image
--
-- = Description
--
-- -   'IMAGE_CREATE_2_SPARSE_BINDING_BIT_KHR' specifies that the image
--     will be backed using sparse memory binding.
--
-- -   'IMAGE_CREATE_2_SPARSE_RESIDENCY_BIT_KHR' specifies that the image
--     /can/ be partially backed using sparse memory binding. Images
--     created with this flag /must/ also be created with the
--     'IMAGE_CREATE_2_SPARSE_BINDING_BIT_KHR' flag.
--
-- -   'IMAGE_CREATE_2_SPARSE_ALIASED_BIT_KHR' specifies that the image
--     will be backed using sparse memory binding with memory ranges that
--     might also simultaneously be backing another image (or another
--     portion of the same image). Images created with this flag /must/
--     also be created with the 'IMAGE_CREATE_2_SPARSE_BINDING_BIT_KHR'
--     flag.
--
-- -   'IMAGE_CREATE_2_MUTABLE_FORMAT_BIT_KHR' specifies that the image
--     /can/ be used to create a 'Vulkan.Core10.Handles.ImageView' with a
--     different format from the image. For
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#formats-multiplanar multi-planar formats>,
--     'IMAGE_CREATE_2_MUTABLE_FORMAT_BIT_KHR' specifies that a
--     'Vulkan.Core10.Handles.ImageView' can be created of a /plane/ of the
--     image.
--
-- -   'IMAGE_CREATE_2_CUBE_COMPATIBLE_BIT_KHR' specifies that the image
--     /can/ be used to create a 'Vulkan.Core10.Handles.ImageView' of type
--     'Vulkan.Core10.Enums.ImageViewType.IMAGE_VIEW_TYPE_CUBE' or
--     'Vulkan.Core10.Enums.ImageViewType.IMAGE_VIEW_TYPE_CUBE_ARRAY'.
--
-- -   'IMAGE_CREATE_2_2D_ARRAY_COMPATIBLE_BIT_KHR' specifies that the
--     image /can/ be used to create a 'Vulkan.Core10.Handles.ImageView' of
--     type 'Vulkan.Core10.Enums.ImageViewType.IMAGE_VIEW_TYPE_2D' or
--     'Vulkan.Core10.Enums.ImageViewType.IMAGE_VIEW_TYPE_2D_ARRAY'.
--
-- -   'IMAGE_CREATE_2_2D_VIEW_COMPATIBLE_BIT_EXT' specifies that the image
--     /can/ be used to create a 'Vulkan.Core10.Handles.ImageView' of type
--     'Vulkan.Core10.Enums.ImageViewType.IMAGE_VIEW_TYPE_2D'.
--
-- -   'IMAGE_CREATE_2_PROTECTED_BIT_KHR' specifies that the image is a
--     protected image.
--
-- -   'IMAGE_CREATE_2_SPLIT_INSTANCE_BIND_REGIONS_BIT_KHR' specifies that
--     the image /can/ be used with a non-zero value of the
--     @splitInstanceBindRegionCount@ member of a
--     'Vulkan.Core11.Promoted_From_VK_KHR_device_groupAndVK_KHR_bind_memory2.BindImageMemoryDeviceGroupInfo'
--     structure passed into
--     'Vulkan.Core11.Promoted_From_VK_KHR_bind_memory2.bindImageMemory2'.
--     This flag also has the effect of making the image use the standard
--     sparse image block dimensions.
--
-- -   'IMAGE_CREATE_2_BLOCK_TEXEL_VIEW_COMPATIBLE_BIT_KHR' specifies that
--     the image having a compressed format /can/ be used to create a
--     'Vulkan.Core10.Handles.ImageView' with an uncompressed format where
--     each texel in the image view corresponds to a compressed texel block
--     of the image.
--
-- -   'IMAGE_CREATE_2_EXTENDED_USAGE_BIT_KHR' specifies that the image
--     /can/ be created with usage flags that are not supported for the
--     format the image is created with but are supported for at least one
--     format a 'Vulkan.Core10.Handles.ImageView' created from the image
--     /can/ have.
--
-- -   'IMAGE_CREATE_2_DISJOINT_BIT_KHR' specifies that an image with a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#formats-multiplanar multi-planar format>
--     /must/ have each plane separately bound to memory, rather than
--     having a single memory binding for the whole image; the presence of
--     this bit distinguishes a /disjoint image/ from an image without this
--     bit set.
--
-- -   'IMAGE_CREATE_2_ALIAS_BIT_KHR' specifies that two images created
--     with the same creation parameters and aliased to the same memory
--     /can/ interpret the contents of the memory consistently with each
--     other, subject to the rules described in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#resources-memory-aliasing Memory Aliasing>
--     section. This flag further specifies that each plane of a /disjoint/
--     image /can/ share an in-memory non-linear representation with
--     single-plane images, and that a single-plane image /can/ share an
--     in-memory non-linear representation with a plane of a multi-planar
--     disjoint image, according to the rules in
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#formats-compatible-planes>.
--     If the @pNext@ chain includes a
--     'Vulkan.Core11.Promoted_From_VK_KHR_external_memory.ExternalMemoryImageCreateInfo'
--     or
--     'Vulkan.Extensions.VK_NV_external_memory.ExternalMemoryImageCreateInfoNV'
--     structure whose @handleTypes@ member is not @0@, it is as if
--     'IMAGE_CREATE_2_ALIAS_BIT_KHR' is set.
--
-- -   'IMAGE_CREATE_2_SAMPLE_LOCATIONS_COMPATIBLE_DEPTH_BIT_EXT' specifies
--     that an image with a depth or depth\/stencil format /can/ be used
--     with custom sample locations when used as a depth\/stencil
--     attachment.
--
-- -   'IMAGE_CREATE_2_CORNER_SAMPLED_BIT_NV' specifies that the image is a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#resources-images-corner-sampled corner-sampled image>.
--
-- -   'IMAGE_CREATE_2_SUBSAMPLED_BIT_EXT' specifies that an image /can/ be
--     in a subsampled format which /may/ be more optimal when written as
--     an attachment by a render pass that has a fragment density map
--     attachment. Accessing a subsampled image has additional
--     considerations:
--
--     -   Image data read as an image sampler will have undefined values
--         if the sampler was not created with @flags@ containing
--         'Vulkan.Core10.Enums.SamplerCreateFlagBits.SAMPLER_CREATE_SUBSAMPLED_BIT_EXT'
--         or was not sampled through the use of a combined image sampler
--         with an immutable sampler in
--         'Vulkan.Core10.DescriptorSet.DescriptorSetLayoutBinding'.
--
--     -   Image data read with an input attachment will have undefined
--         values if the contents were not written as an attachment in an
--         earlier subpass of the same render pass.
--
--     -   Image data read as an image sampler in the fragment shader will
--         be additionally be read by the device during
--         'Vulkan.Core10.Enums.PipelineStageFlagBits.PIPELINE_STAGE_VERTEX_SHADER_BIT'
--         if
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-subsampledCoarseReconstructionEarlyAccess ::subsampledCoarseReconstructionEarlyAccess>
--         is 'Vulkan.Core10.FundamentalTypes.TRUE' and the sampler was
--         created with @flags@ containing
--         'Vulkan.Core10.Enums.SamplerCreateFlagBits.SAMPLER_CREATE_SUBSAMPLED_COARSE_RECONSTRUCTION_BIT_EXT'.
--
--     -   Image data read with load operations are resampled to the
--         fragment density of the render pass if
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-subsampledLoads ::subsampledLoads>
--         is 'Vulkan.Core10.FundamentalTypes.TRUE'. Otherwise, values of
--         image data are undefined.
--
--     -   Image contents outside of the render area take on undefined
--         values if the image is stored as a render pass attachment.
--
-- -   'IMAGE_CREATE_2_FRAGMENT_DENSITY_MAP_OFFSET_BIT_EXT' specifies that
--     an image /can/ be used in a render pass with non-zero
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#renderpass-fragmentdensitymapoffsets fragment density map offsets>.
--     In a render pass with non-zero offsets, fragment density map
--     attachments, input attachments, color attachments, depth\/stencil
--     attachment, resolve attachments, and preserve attachments /must/ be
--     created with 'IMAGE_CREATE_2_FRAGMENT_DENSITY_MAP_OFFSET_BIT_EXT'.
--
-- -   'IMAGE_CREATE_2_DESCRIPTOR_BUFFER_CAPTURE_REPLAY_BIT_EXT' specifies
--     that the image /can/ be used with descriptor buffers when capturing
--     and replaying (e.g. for trace capture and replay), see
--     'Vulkan.Extensions.VK_EXT_descriptor_buffer.OpaqueCaptureDescriptorDataCreateInfoEXT'
--     for more detail.
--
-- -   'IMAGE_CREATE_2_MULTISAMPLED_RENDER_TO_SINGLE_SAMPLED_BIT_EXT'
--     specifies that an image /can/ be used with
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#multisampled-render-to-single-sampled multisampled rendering as a single-sampled framebuffer attachment>
--
-- -   'IMAGE_CREATE_2_VIDEO_PROFILE_INDEPENDENT_BIT_KHR' specifies that
--     the image /can/ be used in
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-coding video coding operations>
--     without having to specify at image creation time the set of video
--     profiles the image will be used with, except for images used only as
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb DPB>
--     pictures, as long as the image is otherwise
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profile-compatibility compatible>
--     with the video profile in question.
--
--     This enables exchanging video picture data without additional copies
--     or conversions when used as:
--
--     -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-output-picture Decode output pictures>,
--         regardless of the video profile used to produce them.
--
--     -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-input-picture Encode input pictures>,
--         regardless of the video profile used to consume them.
--
--     This includes images created with both
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkImageUsageFlagBits VK_IMAGE_USAGE_VIDEO_DECODE_DST_BIT_KHR>
--     and
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkImageUsageFlagBits VK_IMAGE_USAGE_VIDEO_DECODE_DPB_BIT_KHR>,
--     which is necessary to use the same video picture as the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reconstructed-picture reconstructed picture>
--     and
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-output-picture decode output picture>
--     in a video decode operation on implementations supporting
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkVideoDecodeCapabilityFlagBitsKHR VK_VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_COINCIDE_BIT_KHR>.
--
--     However, images with only DPB usage remain tied to the video
--     profiles the image was created with, as the data layout of such
--     DPB-only images /may/ be implementation- and codec-dependent.
--
--     If an application would like to share or reuse the device memory
--     backing such images (e.g. for the purposes of temporal aliasing),
--     then it /should/ create separate image objects for each video
--     profile and bind them to the same underlying device memory range,
--     similar to how memory resources /can/ be shared across separate
--     video sessions or any other memory-backed resource.
--
-- See
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#sparsememory-sparseresourcefeatures Sparse Resource Features>
-- and
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#sparsememory-physicalfeatures Sparse Physical Device Features>
-- for more details.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_extended_flags VK_KHR_extended_flags>,
-- 'ImageCreateFlags2KHR'
newtype ImageCreateFlagBits2KHR = ImageCreateFlagBits2KHR Flags64
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_SPARSE_BINDING_BIT_KHR"
pattern IMAGE_CREATE_2_SPARSE_BINDING_BIT_KHR = ImageCreateFlagBits2KHR 0x0000000000000001

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_SPARSE_RESIDENCY_BIT_KHR"
pattern IMAGE_CREATE_2_SPARSE_RESIDENCY_BIT_KHR = ImageCreateFlagBits2KHR 0x0000000000000002

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_SPARSE_ALIASED_BIT_KHR"
pattern IMAGE_CREATE_2_SPARSE_ALIASED_BIT_KHR = ImageCreateFlagBits2KHR 0x0000000000000004

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_MUTABLE_FORMAT_BIT_KHR"
pattern IMAGE_CREATE_2_MUTABLE_FORMAT_BIT_KHR = ImageCreateFlagBits2KHR 0x0000000000000008

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_CUBE_COMPATIBLE_BIT_KHR"
pattern IMAGE_CREATE_2_CUBE_COMPATIBLE_BIT_KHR = ImageCreateFlagBits2KHR 0x0000000000000010

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_VIDEO_PROFILE_INDEPENDENT_BIT_KHR"
pattern IMAGE_CREATE_2_VIDEO_PROFILE_INDEPENDENT_BIT_KHR = ImageCreateFlagBits2KHR 0x0000000000100000

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_MULTISAMPLED_RENDER_TO_SINGLE_SAMPLED_BIT_EXT"
pattern IMAGE_CREATE_2_MULTISAMPLED_RENDER_TO_SINGLE_SAMPLED_BIT_EXT = ImageCreateFlagBits2KHR 0x0000000000040000

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_2D_VIEW_COMPATIBLE_BIT_EXT"
pattern IMAGE_CREATE_2_2D_VIEW_COMPATIBLE_BIT_EXT = ImageCreateFlagBits2KHR 0x0000000000020000

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_DESCRIPTOR_BUFFER_CAPTURE_REPLAY_BIT_EXT"
pattern IMAGE_CREATE_2_DESCRIPTOR_BUFFER_CAPTURE_REPLAY_BIT_EXT = ImageCreateFlagBits2KHR 0x0000000000010000

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_FRAGMENT_DENSITY_MAP_OFFSET_BIT_EXT"
pattern IMAGE_CREATE_2_FRAGMENT_DENSITY_MAP_OFFSET_BIT_EXT = ImageCreateFlagBits2KHR 0x0000000000008000

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_SUBSAMPLED_BIT_EXT"
pattern IMAGE_CREATE_2_SUBSAMPLED_BIT_EXT = ImageCreateFlagBits2KHR 0x0000000000004000

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_CORNER_SAMPLED_BIT_NV"
pattern IMAGE_CREATE_2_CORNER_SAMPLED_BIT_NV = ImageCreateFlagBits2KHR 0x0000000000002000

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_SAMPLE_LOCATIONS_COMPATIBLE_DEPTH_BIT_EXT"
pattern IMAGE_CREATE_2_SAMPLE_LOCATIONS_COMPATIBLE_DEPTH_BIT_EXT = ImageCreateFlagBits2KHR 0x0000000000001000

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_PROTECTED_BIT_KHR"
pattern IMAGE_CREATE_2_PROTECTED_BIT_KHR = ImageCreateFlagBits2KHR 0x0000000000000800

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_ALIAS_BIT_KHR"
pattern IMAGE_CREATE_2_ALIAS_BIT_KHR = ImageCreateFlagBits2KHR 0x0000000000000400

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_DISJOINT_BIT_KHR"
pattern IMAGE_CREATE_2_DISJOINT_BIT_KHR = ImageCreateFlagBits2KHR 0x0000000000000200

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_EXTENDED_USAGE_BIT_KHR"
pattern IMAGE_CREATE_2_EXTENDED_USAGE_BIT_KHR = ImageCreateFlagBits2KHR 0x0000000000000100

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_BLOCK_TEXEL_VIEW_COMPATIBLE_BIT_KHR"
pattern IMAGE_CREATE_2_BLOCK_TEXEL_VIEW_COMPATIBLE_BIT_KHR = ImageCreateFlagBits2KHR 0x0000000000000080

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_SPLIT_INSTANCE_BIND_REGIONS_BIT_KHR"
pattern IMAGE_CREATE_2_SPLIT_INSTANCE_BIND_REGIONS_BIT_KHR = ImageCreateFlagBits2KHR 0x0000000000000040

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_2D_ARRAY_COMPATIBLE_BIT_KHR"
pattern IMAGE_CREATE_2_2D_ARRAY_COMPATIBLE_BIT_KHR = ImageCreateFlagBits2KHR 0x0000000000000020

-- No documentation found for Nested "VkImageCreateFlagBits2KHR" "VK_IMAGE_CREATE_2_ALIAS_SINGLE_LAYER_DESCRIPTOR_BIT_KHR"
pattern IMAGE_CREATE_2_ALIAS_SINGLE_LAYER_DESCRIPTOR_BIT_KHR = ImageCreateFlagBits2KHR 0x0000000000400000

conNameImageCreateFlagBits2KHR :: String
conNameImageCreateFlagBits2KHR = "ImageCreateFlagBits2KHR"

enumPrefixImageCreateFlagBits2KHR :: String
enumPrefixImageCreateFlagBits2KHR = "IMAGE_CREATE_2_"

showTableImageCreateFlagBits2KHR :: [(ImageCreateFlagBits2KHR, String)]
showTableImageCreateFlagBits2KHR =
  [
    ( IMAGE_CREATE_2_SPARSE_BINDING_BIT_KHR
    , "SPARSE_BINDING_BIT_KHR"
    )
  ,
    ( IMAGE_CREATE_2_SPARSE_RESIDENCY_BIT_KHR
    , "SPARSE_RESIDENCY_BIT_KHR"
    )
  ,
    ( IMAGE_CREATE_2_SPARSE_ALIASED_BIT_KHR
    , "SPARSE_ALIASED_BIT_KHR"
    )
  ,
    ( IMAGE_CREATE_2_MUTABLE_FORMAT_BIT_KHR
    , "MUTABLE_FORMAT_BIT_KHR"
    )
  ,
    ( IMAGE_CREATE_2_CUBE_COMPATIBLE_BIT_KHR
    , "CUBE_COMPATIBLE_BIT_KHR"
    )
  ,
    ( IMAGE_CREATE_2_VIDEO_PROFILE_INDEPENDENT_BIT_KHR
    , "VIDEO_PROFILE_INDEPENDENT_BIT_KHR"
    )
  ,
    ( IMAGE_CREATE_2_MULTISAMPLED_RENDER_TO_SINGLE_SAMPLED_BIT_EXT
    , "MULTISAMPLED_RENDER_TO_SINGLE_SAMPLED_BIT_EXT"
    )
  ,
    ( IMAGE_CREATE_2_2D_VIEW_COMPATIBLE_BIT_EXT
    , "2D_VIEW_COMPATIBLE_BIT_EXT"
    )
  ,
    ( IMAGE_CREATE_2_DESCRIPTOR_BUFFER_CAPTURE_REPLAY_BIT_EXT
    , "DESCRIPTOR_BUFFER_CAPTURE_REPLAY_BIT_EXT"
    )
  ,
    ( IMAGE_CREATE_2_FRAGMENT_DENSITY_MAP_OFFSET_BIT_EXT
    , "FRAGMENT_DENSITY_MAP_OFFSET_BIT_EXT"
    )
  ,
    ( IMAGE_CREATE_2_SUBSAMPLED_BIT_EXT
    , "SUBSAMPLED_BIT_EXT"
    )
  ,
    ( IMAGE_CREATE_2_CORNER_SAMPLED_BIT_NV
    , "CORNER_SAMPLED_BIT_NV"
    )
  ,
    ( IMAGE_CREATE_2_SAMPLE_LOCATIONS_COMPATIBLE_DEPTH_BIT_EXT
    , "SAMPLE_LOCATIONS_COMPATIBLE_DEPTH_BIT_EXT"
    )
  ,
    ( IMAGE_CREATE_2_PROTECTED_BIT_KHR
    , "PROTECTED_BIT_KHR"
    )
  ,
    ( IMAGE_CREATE_2_ALIAS_BIT_KHR
    , "ALIAS_BIT_KHR"
    )
  ,
    ( IMAGE_CREATE_2_DISJOINT_BIT_KHR
    , "DISJOINT_BIT_KHR"
    )
  ,
    ( IMAGE_CREATE_2_EXTENDED_USAGE_BIT_KHR
    , "EXTENDED_USAGE_BIT_KHR"
    )
  ,
    ( IMAGE_CREATE_2_BLOCK_TEXEL_VIEW_COMPATIBLE_BIT_KHR
    , "BLOCK_TEXEL_VIEW_COMPATIBLE_BIT_KHR"
    )
  ,
    ( IMAGE_CREATE_2_SPLIT_INSTANCE_BIND_REGIONS_BIT_KHR
    , "SPLIT_INSTANCE_BIND_REGIONS_BIT_KHR"
    )
  ,
    ( IMAGE_CREATE_2_2D_ARRAY_COMPATIBLE_BIT_KHR
    , "2D_ARRAY_COMPATIBLE_BIT_KHR"
    )
  ,
    ( IMAGE_CREATE_2_ALIAS_SINGLE_LAYER_DESCRIPTOR_BIT_KHR
    , "ALIAS_SINGLE_LAYER_DESCRIPTOR_BIT_KHR"
    )
  ]

instance Show ImageCreateFlagBits2KHR where
  showsPrec =
    enumShowsPrec
      enumPrefixImageCreateFlagBits2KHR
      showTableImageCreateFlagBits2KHR
      conNameImageCreateFlagBits2KHR
      (\(ImageCreateFlagBits2KHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read ImageCreateFlagBits2KHR where
  readPrec =
    enumReadPrec
      enumPrefixImageCreateFlagBits2KHR
      showTableImageCreateFlagBits2KHR
      conNameImageCreateFlagBits2KHR
      ImageCreateFlagBits2KHR

type FormatFeatureFlags4KHR = FormatFeatureFlagBits4KHR

-- | VkFormatFeatureFlagBits4KHR - Bitmask specifying features supported by a
-- buffer
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_extended_flags VK_KHR_extended_flags>,
-- 'FormatFeatureFlags4KHR'
newtype FormatFeatureFlagBits4KHR = FormatFeatureFlagBits4KHR Flags64
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

conNameFormatFeatureFlagBits4KHR :: String
conNameFormatFeatureFlagBits4KHR = "FormatFeatureFlagBits4KHR"

enumPrefixFormatFeatureFlagBits4KHR :: String
enumPrefixFormatFeatureFlagBits4KHR = ""

showTableFormatFeatureFlagBits4KHR :: [(FormatFeatureFlagBits4KHR, String)]
showTableFormatFeatureFlagBits4KHR = []

instance Show FormatFeatureFlagBits4KHR where
  showsPrec =
    enumShowsPrec
      enumPrefixFormatFeatureFlagBits4KHR
      showTableFormatFeatureFlagBits4KHR
      conNameFormatFeatureFlagBits4KHR
      (\(FormatFeatureFlagBits4KHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read FormatFeatureFlagBits4KHR where
  readPrec =
    enumReadPrec
      enumPrefixFormatFeatureFlagBits4KHR
      showTableFormatFeatureFlagBits4KHR
      conNameFormatFeatureFlagBits4KHR
      FormatFeatureFlagBits4KHR

type KHR_EXTENDED_FLAGS_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_KHR_EXTENDED_FLAGS_SPEC_VERSION"
pattern KHR_EXTENDED_FLAGS_SPEC_VERSION :: forall a . Integral a => a
pattern KHR_EXTENDED_FLAGS_SPEC_VERSION = 1


type KHR_EXTENDED_FLAGS_EXTENSION_NAME = "VK_KHR_extended_flags"

-- No documentation found for TopLevel "VK_KHR_EXTENDED_FLAGS_EXTENSION_NAME"
pattern KHR_EXTENDED_FLAGS_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern KHR_EXTENDED_FLAGS_EXTENSION_NAME = "VK_KHR_extended_flags"

