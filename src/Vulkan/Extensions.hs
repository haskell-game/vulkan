{-# language CPP #-}
-- No documentation found for Chapter "Extensions"
module Vulkan.Extensions  ( module Vulkan.Extensions.Dependencies
                          , module Vulkan.Extensions.Handles
                          , module Vulkan.Extensions.VK_EXT_4444_formats
                          , module Vulkan.Extensions.VK_EXT_acquire_drm_display
                          , module Vulkan.Extensions.VK_EXT_acquire_xlib_display
                          , module Vulkan.Extensions.VK_EXT_astc_decode_mode
                          , module Vulkan.Extensions.VK_EXT_attachment_feedback_loop_dynamic_state
                          , module Vulkan.Extensions.VK_EXT_attachment_feedback_loop_layout
                          , module Vulkan.Extensions.VK_EXT_blend_operation_advanced
                          , module Vulkan.Extensions.VK_EXT_border_color_swizzle
                          , module Vulkan.Extensions.VK_EXT_buffer_device_address
                          , module Vulkan.Extensions.VK_EXT_calibrated_timestamps
                          , module Vulkan.Extensions.VK_EXT_color_write_enable
                          , module Vulkan.Extensions.VK_EXT_conditional_rendering
                          , module Vulkan.Extensions.VK_EXT_conservative_rasterization
                          , module Vulkan.Extensions.VK_EXT_cooperative_matrix_maintenance1
                          , module Vulkan.Extensions.VK_EXT_custom_border_color
                          , module Vulkan.Extensions.VK_EXT_custom_resolve
                          , module Vulkan.Extensions.VK_EXT_debug_marker
                          , module Vulkan.Extensions.VK_EXT_debug_report
                          , module Vulkan.Extensions.VK_EXT_debug_utils
                          , module Vulkan.Extensions.VK_EXT_depth_bias_control
                          , module Vulkan.Extensions.VK_EXT_depth_clamp_control
                          , module Vulkan.Extensions.VK_EXT_depth_clamp_zero_one
                          , module Vulkan.Extensions.VK_EXT_depth_clip_control
                          , module Vulkan.Extensions.VK_EXT_depth_clip_enable
                          , module Vulkan.Extensions.VK_EXT_depth_range_unrestricted
                          , module Vulkan.Extensions.VK_EXT_descriptor_buffer
                          , module Vulkan.Extensions.VK_EXT_descriptor_heap
                          , module Vulkan.Extensions.VK_EXT_descriptor_indexing
                          , module Vulkan.Extensions.VK_EXT_device_address_binding_report
                          , module Vulkan.Extensions.VK_EXT_device_fault
                          , module Vulkan.Extensions.VK_EXT_device_generated_commands
                          , module Vulkan.Extensions.VK_EXT_device_memory_report
                          , module Vulkan.Extensions.VK_EXT_direct_mode_display
                          , module Vulkan.Extensions.VK_EXT_directfb_surface
                          , module Vulkan.Extensions.VK_EXT_discard_rectangles
                          , module Vulkan.Extensions.VK_EXT_display_control
                          , module Vulkan.Extensions.VK_EXT_display_surface_counter
                          , module Vulkan.Extensions.VK_EXT_dynamic_rendering_unused_attachments
                          , module Vulkan.Extensions.VK_EXT_extended_dynamic_state
                          , module Vulkan.Extensions.VK_EXT_extended_dynamic_state2
                          , module Vulkan.Extensions.VK_EXT_extended_dynamic_state3
                          , module Vulkan.Extensions.VK_EXT_external_memory_acquire_unmodified
                          , module Vulkan.Extensions.VK_EXT_external_memory_dma_buf
                          , module Vulkan.Extensions.VK_EXT_external_memory_host
                          , module Vulkan.Extensions.VK_EXT_external_memory_metal
                          , module Vulkan.Extensions.VK_EXT_filter_cubic
                          , module Vulkan.Extensions.VK_EXT_fragment_density_map
                          , module Vulkan.Extensions.VK_EXT_fragment_density_map2
                          , module Vulkan.Extensions.VK_EXT_fragment_density_map_offset
                          , module Vulkan.Extensions.VK_EXT_fragment_shader_interlock
                          , module Vulkan.Extensions.VK_EXT_frame_boundary
                          , module Vulkan.Extensions.VK_EXT_full_screen_exclusive
                          , module Vulkan.Extensions.VK_EXT_global_priority
                          , module Vulkan.Extensions.VK_EXT_global_priority_query
                          , module Vulkan.Extensions.VK_EXT_graphics_pipeline_library
                          , module Vulkan.Extensions.VK_EXT_hdr_metadata
                          , module Vulkan.Extensions.VK_EXT_headless_surface
                          , module Vulkan.Extensions.VK_EXT_host_image_copy
                          , module Vulkan.Extensions.VK_EXT_host_query_reset
                          , module Vulkan.Extensions.VK_EXT_image_2d_view_of_3d
                          , module Vulkan.Extensions.VK_EXT_image_compression_control
                          , module Vulkan.Extensions.VK_EXT_image_compression_control_swapchain
                          , module Vulkan.Extensions.VK_EXT_image_drm_format_modifier
                          , module Vulkan.Extensions.VK_EXT_image_robustness
                          , module Vulkan.Extensions.VK_EXT_image_sliced_view_of_3d
                          , module Vulkan.Extensions.VK_EXT_image_tiling_control
                          , module Vulkan.Extensions.VK_EXT_image_view_min_lod
                          , module Vulkan.Extensions.VK_EXT_index_type_uint8
                          , module Vulkan.Extensions.VK_EXT_inline_uniform_block
                          , module Vulkan.Extensions.VK_EXT_layer_settings
                          , module Vulkan.Extensions.VK_EXT_legacy_dithering
                          , module Vulkan.Extensions.VK_EXT_legacy_vertex_attributes
                          , module Vulkan.Extensions.VK_EXT_line_rasterization
                          , module Vulkan.Extensions.VK_EXT_load_store_op_none
                          , module Vulkan.Extensions.VK_EXT_map_memory_placed
                          , module Vulkan.Extensions.VK_EXT_memory_budget
                          , module Vulkan.Extensions.VK_EXT_memory_decompression
                          , module Vulkan.Extensions.VK_EXT_memory_priority
                          , module Vulkan.Extensions.VK_EXT_mesh_shader
                          , module Vulkan.Extensions.VK_EXT_metal_objects
                          , module Vulkan.Extensions.VK_EXT_metal_surface
                          , module Vulkan.Extensions.VK_EXT_multi_draw
                          , module Vulkan.Extensions.VK_EXT_multisampled_render_to_single_sampled
                          , module Vulkan.Extensions.VK_EXT_multisampled_render_to_swapchain
                          , module Vulkan.Extensions.VK_EXT_mutable_descriptor_type
                          , module Vulkan.Extensions.VK_EXT_nested_command_buffer
                          , module Vulkan.Extensions.VK_EXT_non_seamless_cube_map
                          , module Vulkan.Extensions.VK_EXT_opacity_micromap
                          , module Vulkan.Extensions.VK_EXT_pageable_device_local_memory
                          , module Vulkan.Extensions.VK_EXT_pci_bus_info
                          , module Vulkan.Extensions.VK_EXT_physical_device_drm
                          , module Vulkan.Extensions.VK_EXT_pipeline_creation_cache_control
                          , module Vulkan.Extensions.VK_EXT_pipeline_creation_feedback
                          , module Vulkan.Extensions.VK_EXT_pipeline_library_group_handles
                          , module Vulkan.Extensions.VK_EXT_pipeline_properties
                          , module Vulkan.Extensions.VK_EXT_pipeline_protected_access
                          , module Vulkan.Extensions.VK_EXT_pipeline_robustness
                          , module Vulkan.Extensions.VK_EXT_post_depth_coverage
                          , module Vulkan.Extensions.VK_EXT_present_mode_fifo_latest_ready
                          , module Vulkan.Extensions.VK_EXT_present_timing
                          , module Vulkan.Extensions.VK_EXT_primitive_restart_index
                          , module Vulkan.Extensions.VK_EXT_primitive_topology_list_restart
                          , module Vulkan.Extensions.VK_EXT_primitives_generated_query
                          , module Vulkan.Extensions.VK_EXT_private_data
                          , module Vulkan.Extensions.VK_EXT_provoking_vertex
                          , module Vulkan.Extensions.VK_EXT_queue_family_foreign
                          , module Vulkan.Extensions.VK_EXT_rasterization_order_attachment_access
                          , module Vulkan.Extensions.VK_EXT_ray_tracing_invocation_reorder
                          , module Vulkan.Extensions.VK_EXT_rgba10x6_formats
                          , module Vulkan.Extensions.VK_EXT_robustness2
                          , module Vulkan.Extensions.VK_EXT_sample_locations
                          , module Vulkan.Extensions.VK_EXT_sampler_filter_minmax
                          , module Vulkan.Extensions.VK_EXT_scalar_block_layout
                          , module Vulkan.Extensions.VK_EXT_separate_stencil_usage
                          , module Vulkan.Extensions.VK_EXT_shader_64bit_indexing
                          , module Vulkan.Extensions.VK_EXT_shader_atomic_float
                          , module Vulkan.Extensions.VK_EXT_shader_atomic_float2
                          , module Vulkan.Extensions.VK_EXT_shader_demote_to_helper_invocation
                          , module Vulkan.Extensions.VK_EXT_shader_float8
                          , module Vulkan.Extensions.VK_EXT_shader_image_atomic_int64
                          , module Vulkan.Extensions.VK_EXT_shader_long_vector
                          , module Vulkan.Extensions.VK_EXT_shader_module_identifier
                          , module Vulkan.Extensions.VK_EXT_shader_object
                          , module Vulkan.Extensions.VK_EXT_shader_ocp_microscaling_types
                          , module Vulkan.Extensions.VK_EXT_shader_replicated_composites
                          , module Vulkan.Extensions.VK_EXT_shader_split_barrier
                          , module Vulkan.Extensions.VK_EXT_shader_stencil_export
                          , module Vulkan.Extensions.VK_EXT_shader_subgroup_ballot
                          , module Vulkan.Extensions.VK_EXT_shader_subgroup_partitioned
                          , module Vulkan.Extensions.VK_EXT_shader_subgroup_vote
                          , module Vulkan.Extensions.VK_EXT_shader_tile_image
                          , module Vulkan.Extensions.VK_EXT_shader_uniform_buffer_unsized_array
                          , module Vulkan.Extensions.VK_EXT_shader_viewport_index_layer
                          , module Vulkan.Extensions.VK_EXT_subgroup_size_control
                          , module Vulkan.Extensions.VK_EXT_subpass_merge_feedback
                          , module Vulkan.Extensions.VK_EXT_surface_maintenance1
                          , module Vulkan.Extensions.VK_EXT_swapchain_colorspace
                          , module Vulkan.Extensions.VK_EXT_swapchain_maintenance1
                          , module Vulkan.Extensions.VK_EXT_texel_buffer_alignment
                          , module Vulkan.Extensions.VK_EXT_texture_compression_astc_3d
                          , module Vulkan.Extensions.VK_EXT_texture_compression_astc_hdr
                          , module Vulkan.Extensions.VK_EXT_tooling_info
                          , module Vulkan.Extensions.VK_EXT_transform_feedback
                          , module Vulkan.Extensions.VK_EXT_validation_cache
                          , module Vulkan.Extensions.VK_EXT_validation_features
                          , module Vulkan.Extensions.VK_EXT_validation_flags
                          , module Vulkan.Extensions.VK_EXT_vertex_attribute_divisor
                          , module Vulkan.Extensions.VK_EXT_vertex_attribute_robustness
                          , module Vulkan.Extensions.VK_EXT_vertex_input_dynamic_state
                          , module Vulkan.Extensions.VK_EXT_ycbcr_2plane_444_formats
                          , module Vulkan.Extensions.VK_EXT_ycbcr_image_arrays
                          , module Vulkan.Extensions.VK_EXT_zero_initialize_device_memory
                          , module Vulkan.Extensions.VK_KHR_16bit_storage
                          , module Vulkan.Extensions.VK_KHR_8bit_storage
                          , module Vulkan.Extensions.VK_KHR_acceleration_structure
                          , module Vulkan.Extensions.VK_KHR_android_surface
                          , module Vulkan.Extensions.VK_KHR_bind_memory2
                          , module Vulkan.Extensions.VK_KHR_buffer_device_address
                          , module Vulkan.Extensions.VK_KHR_calibrated_timestamps
                          , module Vulkan.Extensions.VK_KHR_compute_shader_derivatives
                          , module Vulkan.Extensions.VK_KHR_cooperative_matrix
                          , module Vulkan.Extensions.VK_KHR_copy_commands2
                          , module Vulkan.Extensions.VK_KHR_copy_memory_indirect
                          , module Vulkan.Extensions.VK_KHR_create_renderpass2
                          , module Vulkan.Extensions.VK_KHR_dedicated_allocation
                          , module Vulkan.Extensions.VK_KHR_deferred_host_operations
                          , module Vulkan.Extensions.VK_KHR_depth_clamp_zero_one
                          , module Vulkan.Extensions.VK_KHR_depth_stencil_resolve
                          , module Vulkan.Extensions.VK_KHR_descriptor_update_template
                          , module Vulkan.Extensions.VK_KHR_device_address_commands
                          , module Vulkan.Extensions.VK_KHR_device_fault
                          , module Vulkan.Extensions.VK_KHR_device_group
                          , module Vulkan.Extensions.VK_KHR_device_group_creation
                          , module Vulkan.Extensions.VK_KHR_display
                          , module Vulkan.Extensions.VK_KHR_display_swapchain
                          , module Vulkan.Extensions.VK_KHR_draw_indirect_count
                          , module Vulkan.Extensions.VK_KHR_driver_properties
                          , module Vulkan.Extensions.VK_KHR_dynamic_rendering
                          , module Vulkan.Extensions.VK_KHR_dynamic_rendering_local_read
                          , module Vulkan.Extensions.VK_KHR_extended_flags
                          , module Vulkan.Extensions.VK_KHR_external_fence
                          , module Vulkan.Extensions.VK_KHR_external_fence_capabilities
                          , module Vulkan.Extensions.VK_KHR_external_fence_fd
                          , module Vulkan.Extensions.VK_KHR_external_fence_win32
                          , module Vulkan.Extensions.VK_KHR_external_memory
                          , module Vulkan.Extensions.VK_KHR_external_memory_capabilities
                          , module Vulkan.Extensions.VK_KHR_external_memory_fd
                          , module Vulkan.Extensions.VK_KHR_external_memory_win32
                          , module Vulkan.Extensions.VK_KHR_external_semaphore
                          , module Vulkan.Extensions.VK_KHR_external_semaphore_capabilities
                          , module Vulkan.Extensions.VK_KHR_external_semaphore_fd
                          , module Vulkan.Extensions.VK_KHR_external_semaphore_win32
                          , module Vulkan.Extensions.VK_KHR_format_feature_flags2
                          , module Vulkan.Extensions.VK_KHR_fragment_shader_barycentric
                          , module Vulkan.Extensions.VK_KHR_fragment_shading_rate
                          , module Vulkan.Extensions.VK_KHR_get_display_properties2
                          , module Vulkan.Extensions.VK_KHR_get_memory_requirements2
                          , module Vulkan.Extensions.VK_KHR_get_physical_device_properties2
                          , module Vulkan.Extensions.VK_KHR_get_surface_capabilities2
                          , module Vulkan.Extensions.VK_KHR_global_priority
                          , module Vulkan.Extensions.VK_KHR_image_format_list
                          , module Vulkan.Extensions.VK_KHR_imageless_framebuffer
                          , module Vulkan.Extensions.VK_KHR_incremental_present
                          , module Vulkan.Extensions.VK_KHR_index_type_uint8
                          , module Vulkan.Extensions.VK_KHR_internally_synchronized_queues
                          , module Vulkan.Extensions.VK_KHR_line_rasterization
                          , module Vulkan.Extensions.VK_KHR_load_store_op_none
                          , module Vulkan.Extensions.VK_KHR_maintenance1
                          , module Vulkan.Extensions.VK_KHR_maintenance10
                          , module Vulkan.Extensions.VK_KHR_maintenance11
                          , module Vulkan.Extensions.VK_KHR_maintenance2
                          , module Vulkan.Extensions.VK_KHR_maintenance3
                          , module Vulkan.Extensions.VK_KHR_maintenance4
                          , module Vulkan.Extensions.VK_KHR_maintenance5
                          , module Vulkan.Extensions.VK_KHR_maintenance6
                          , module Vulkan.Extensions.VK_KHR_maintenance7
                          , module Vulkan.Extensions.VK_KHR_maintenance8
                          , module Vulkan.Extensions.VK_KHR_maintenance9
                          , module Vulkan.Extensions.VK_KHR_map_memory2
                          , module Vulkan.Extensions.VK_KHR_multiview
                          , module Vulkan.Extensions.VK_KHR_opacity_micromap
                          , module Vulkan.Extensions.VK_KHR_performance_query
                          , module Vulkan.Extensions.VK_KHR_pipeline_binary
                          , module Vulkan.Extensions.VK_KHR_pipeline_executable_properties
                          , module Vulkan.Extensions.VK_KHR_pipeline_library
                          , module Vulkan.Extensions.VK_KHR_pipeline_library_group_handles
                          , module Vulkan.Extensions.VK_KHR_portability_enumeration
                          , module Vulkan.Extensions.VK_KHR_portability_subset
                          , module Vulkan.Extensions.VK_KHR_present_id
                          , module Vulkan.Extensions.VK_KHR_present_id2
                          , module Vulkan.Extensions.VK_KHR_present_mode_fifo_latest_ready
                          , module Vulkan.Extensions.VK_KHR_present_wait
                          , module Vulkan.Extensions.VK_KHR_present_wait2
                          , module Vulkan.Extensions.VK_KHR_push_descriptor
                          , module Vulkan.Extensions.VK_KHR_ray_query
                          , module Vulkan.Extensions.VK_KHR_ray_tracing_maintenance1
                          , module Vulkan.Extensions.VK_KHR_ray_tracing_pipeline
                          , module Vulkan.Extensions.VK_KHR_ray_tracing_position_fetch
                          , module Vulkan.Extensions.VK_KHR_relaxed_block_layout
                          , module Vulkan.Extensions.VK_KHR_robustness2
                          , module Vulkan.Extensions.VK_KHR_sampler_mirror_clamp_to_edge
                          , module Vulkan.Extensions.VK_KHR_sampler_ycbcr_conversion
                          , module Vulkan.Extensions.VK_KHR_separate_depth_stencil_layouts
                          , module Vulkan.Extensions.VK_KHR_shader_abort
                          , module Vulkan.Extensions.VK_KHR_shader_atomic_int64
                          , module Vulkan.Extensions.VK_KHR_shader_bfloat16
                          , module Vulkan.Extensions.VK_KHR_shader_clock
                          , module Vulkan.Extensions.VK_KHR_shader_constant_data
                          , module Vulkan.Extensions.VK_KHR_shader_draw_parameters
                          , module Vulkan.Extensions.VK_KHR_shader_expect_assume
                          , module Vulkan.Extensions.VK_KHR_shader_float16_int8
                          , module Vulkan.Extensions.VK_KHR_shader_float_controls
                          , module Vulkan.Extensions.VK_KHR_shader_float_controls2
                          , module Vulkan.Extensions.VK_KHR_shader_fma
                          , module Vulkan.Extensions.VK_KHR_shader_integer_dot_product
                          , module Vulkan.Extensions.VK_KHR_shader_maximal_reconvergence
                          , module Vulkan.Extensions.VK_KHR_shader_non_semantic_info
                          , module Vulkan.Extensions.VK_KHR_shader_quad_control
                          , module Vulkan.Extensions.VK_KHR_shader_relaxed_extended_instruction
                          , module Vulkan.Extensions.VK_KHR_shader_subgroup_extended_types
                          , module Vulkan.Extensions.VK_KHR_shader_subgroup_rotate
                          , module Vulkan.Extensions.VK_KHR_shader_subgroup_uniform_control_flow
                          , module Vulkan.Extensions.VK_KHR_shader_terminate_invocation
                          , module Vulkan.Extensions.VK_KHR_shader_untyped_pointers
                          , module Vulkan.Extensions.VK_KHR_shared_presentable_image
                          , module Vulkan.Extensions.VK_KHR_spirv_1_4
                          , module Vulkan.Extensions.VK_KHR_storage_buffer_storage_class
                          , module Vulkan.Extensions.VK_KHR_surface
                          , module Vulkan.Extensions.VK_KHR_surface_maintenance1
                          , module Vulkan.Extensions.VK_KHR_surface_protected_capabilities
                          , module Vulkan.Extensions.VK_KHR_swapchain
                          , module Vulkan.Extensions.VK_KHR_swapchain_maintenance1
                          , module Vulkan.Extensions.VK_KHR_swapchain_mutable_format
                          , module Vulkan.Extensions.VK_KHR_synchronization2
                          , module Vulkan.Extensions.VK_KHR_timeline_semaphore
                          , module Vulkan.Extensions.VK_KHR_unified_image_layouts
                          , module Vulkan.Extensions.VK_KHR_uniform_buffer_standard_layout
                          , module Vulkan.Extensions.VK_KHR_variable_pointers
                          , module Vulkan.Extensions.VK_KHR_vertex_attribute_divisor
                          , module Vulkan.Extensions.VK_KHR_vulkan_memory_model
                          , module Vulkan.Extensions.VK_KHR_wayland_surface
                          , module Vulkan.Extensions.VK_KHR_win32_keyed_mutex
                          , module Vulkan.Extensions.VK_KHR_win32_surface
                          , module Vulkan.Extensions.VK_KHR_workgroup_memory_explicit_layout
                          , module Vulkan.Extensions.VK_KHR_xcb_surface
                          , module Vulkan.Extensions.VK_KHR_xlib_surface
                          , module Vulkan.Extensions.VK_KHR_zero_initialize_workgroup_memory
                          ) where
import Vulkan.Extensions.Dependencies
import Vulkan.Extensions.Handles
import Vulkan.Extensions.VK_EXT_4444_formats
import Vulkan.Extensions.VK_EXT_acquire_drm_display
import Vulkan.Extensions.VK_EXT_acquire_xlib_display
import Vulkan.Extensions.VK_EXT_astc_decode_mode
import Vulkan.Extensions.VK_EXT_attachment_feedback_loop_dynamic_state
import Vulkan.Extensions.VK_EXT_attachment_feedback_loop_layout
import Vulkan.Extensions.VK_EXT_blend_operation_advanced
import Vulkan.Extensions.VK_EXT_border_color_swizzle
import Vulkan.Extensions.VK_EXT_buffer_device_address
import Vulkan.Extensions.VK_EXT_calibrated_timestamps
import Vulkan.Extensions.VK_EXT_color_write_enable
import Vulkan.Extensions.VK_EXT_conditional_rendering
import Vulkan.Extensions.VK_EXT_conservative_rasterization
import Vulkan.Extensions.VK_EXT_cooperative_matrix_maintenance1
import Vulkan.Extensions.VK_EXT_custom_border_color
import Vulkan.Extensions.VK_EXT_custom_resolve
import Vulkan.Extensions.VK_EXT_debug_marker
import Vulkan.Extensions.VK_EXT_debug_report
import Vulkan.Extensions.VK_EXT_debug_utils
import Vulkan.Extensions.VK_EXT_depth_bias_control
import Vulkan.Extensions.VK_EXT_depth_clamp_control
import Vulkan.Extensions.VK_EXT_depth_clamp_zero_one
import Vulkan.Extensions.VK_EXT_depth_clip_control
import Vulkan.Extensions.VK_EXT_depth_clip_enable
import Vulkan.Extensions.VK_EXT_depth_range_unrestricted
import Vulkan.Extensions.VK_EXT_descriptor_buffer
import Vulkan.Extensions.VK_EXT_descriptor_heap
import Vulkan.Extensions.VK_EXT_descriptor_indexing
import Vulkan.Extensions.VK_EXT_device_address_binding_report
import Vulkan.Extensions.VK_EXT_device_fault
import Vulkan.Extensions.VK_EXT_device_generated_commands
import Vulkan.Extensions.VK_EXT_device_memory_report
import Vulkan.Extensions.VK_EXT_direct_mode_display
import Vulkan.Extensions.VK_EXT_directfb_surface
import Vulkan.Extensions.VK_EXT_discard_rectangles
import Vulkan.Extensions.VK_EXT_display_control
import Vulkan.Extensions.VK_EXT_display_surface_counter
import Vulkan.Extensions.VK_EXT_dynamic_rendering_unused_attachments
import Vulkan.Extensions.VK_EXT_extended_dynamic_state
import Vulkan.Extensions.VK_EXT_extended_dynamic_state2
import Vulkan.Extensions.VK_EXT_extended_dynamic_state3
import Vulkan.Extensions.VK_EXT_external_memory_acquire_unmodified
import Vulkan.Extensions.VK_EXT_external_memory_dma_buf
import Vulkan.Extensions.VK_EXT_external_memory_host
import Vulkan.Extensions.VK_EXT_external_memory_metal
import Vulkan.Extensions.VK_EXT_filter_cubic
import Vulkan.Extensions.VK_EXT_fragment_density_map
import Vulkan.Extensions.VK_EXT_fragment_density_map2
import Vulkan.Extensions.VK_EXT_fragment_density_map_offset
import Vulkan.Extensions.VK_EXT_fragment_shader_interlock
import Vulkan.Extensions.VK_EXT_frame_boundary
import Vulkan.Extensions.VK_EXT_full_screen_exclusive
import Vulkan.Extensions.VK_EXT_global_priority
import Vulkan.Extensions.VK_EXT_global_priority_query
import Vulkan.Extensions.VK_EXT_graphics_pipeline_library
import Vulkan.Extensions.VK_EXT_hdr_metadata
import Vulkan.Extensions.VK_EXT_headless_surface
import Vulkan.Extensions.VK_EXT_host_image_copy
import Vulkan.Extensions.VK_EXT_host_query_reset
import Vulkan.Extensions.VK_EXT_image_2d_view_of_3d
import Vulkan.Extensions.VK_EXT_image_compression_control
import Vulkan.Extensions.VK_EXT_image_compression_control_swapchain
import Vulkan.Extensions.VK_EXT_image_drm_format_modifier
import Vulkan.Extensions.VK_EXT_image_robustness
import Vulkan.Extensions.VK_EXT_image_sliced_view_of_3d
import Vulkan.Extensions.VK_EXT_image_tiling_control
import Vulkan.Extensions.VK_EXT_image_view_min_lod
import Vulkan.Extensions.VK_EXT_index_type_uint8
import Vulkan.Extensions.VK_EXT_inline_uniform_block
import Vulkan.Extensions.VK_EXT_layer_settings
import Vulkan.Extensions.VK_EXT_legacy_dithering
import Vulkan.Extensions.VK_EXT_legacy_vertex_attributes
import Vulkan.Extensions.VK_EXT_line_rasterization
import Vulkan.Extensions.VK_EXT_load_store_op_none
import Vulkan.Extensions.VK_EXT_map_memory_placed
import Vulkan.Extensions.VK_EXT_memory_budget
import Vulkan.Extensions.VK_EXT_memory_decompression
import Vulkan.Extensions.VK_EXT_memory_priority
import Vulkan.Extensions.VK_EXT_mesh_shader
import Vulkan.Extensions.VK_EXT_metal_objects
import Vulkan.Extensions.VK_EXT_metal_surface
import Vulkan.Extensions.VK_EXT_multi_draw
import Vulkan.Extensions.VK_EXT_multisampled_render_to_single_sampled
import Vulkan.Extensions.VK_EXT_multisampled_render_to_swapchain
import Vulkan.Extensions.VK_EXT_mutable_descriptor_type
import Vulkan.Extensions.VK_EXT_nested_command_buffer
import Vulkan.Extensions.VK_EXT_non_seamless_cube_map
import Vulkan.Extensions.VK_EXT_opacity_micromap
import Vulkan.Extensions.VK_EXT_pageable_device_local_memory
import Vulkan.Extensions.VK_EXT_pci_bus_info
import Vulkan.Extensions.VK_EXT_physical_device_drm
import Vulkan.Extensions.VK_EXT_pipeline_creation_cache_control
import Vulkan.Extensions.VK_EXT_pipeline_creation_feedback
import Vulkan.Extensions.VK_EXT_pipeline_library_group_handles
import Vulkan.Extensions.VK_EXT_pipeline_properties
import Vulkan.Extensions.VK_EXT_pipeline_protected_access
import Vulkan.Extensions.VK_EXT_pipeline_robustness
import Vulkan.Extensions.VK_EXT_post_depth_coverage
import Vulkan.Extensions.VK_EXT_present_mode_fifo_latest_ready
import Vulkan.Extensions.VK_EXT_present_timing
import Vulkan.Extensions.VK_EXT_primitive_restart_index
import Vulkan.Extensions.VK_EXT_primitive_topology_list_restart
import Vulkan.Extensions.VK_EXT_primitives_generated_query
import Vulkan.Extensions.VK_EXT_private_data
import Vulkan.Extensions.VK_EXT_provoking_vertex
import Vulkan.Extensions.VK_EXT_queue_family_foreign
import Vulkan.Extensions.VK_EXT_rasterization_order_attachment_access
import Vulkan.Extensions.VK_EXT_ray_tracing_invocation_reorder
import Vulkan.Extensions.VK_EXT_rgba10x6_formats
import Vulkan.Extensions.VK_EXT_robustness2
import Vulkan.Extensions.VK_EXT_sample_locations
import Vulkan.Extensions.VK_EXT_sampler_filter_minmax
import Vulkan.Extensions.VK_EXT_scalar_block_layout
import Vulkan.Extensions.VK_EXT_separate_stencil_usage
import Vulkan.Extensions.VK_EXT_shader_64bit_indexing
import Vulkan.Extensions.VK_EXT_shader_atomic_float
import Vulkan.Extensions.VK_EXT_shader_atomic_float2
import Vulkan.Extensions.VK_EXT_shader_demote_to_helper_invocation
import Vulkan.Extensions.VK_EXT_shader_float8
import Vulkan.Extensions.VK_EXT_shader_image_atomic_int64
import Vulkan.Extensions.VK_EXT_shader_long_vector
import Vulkan.Extensions.VK_EXT_shader_module_identifier
import Vulkan.Extensions.VK_EXT_shader_object
import Vulkan.Extensions.VK_EXT_shader_ocp_microscaling_types
import Vulkan.Extensions.VK_EXT_shader_replicated_composites
import Vulkan.Extensions.VK_EXT_shader_split_barrier
import Vulkan.Extensions.VK_EXT_shader_stencil_export
import Vulkan.Extensions.VK_EXT_shader_subgroup_ballot
import Vulkan.Extensions.VK_EXT_shader_subgroup_partitioned
import Vulkan.Extensions.VK_EXT_shader_subgroup_vote
import Vulkan.Extensions.VK_EXT_shader_tile_image
import Vulkan.Extensions.VK_EXT_shader_uniform_buffer_unsized_array
import Vulkan.Extensions.VK_EXT_shader_viewport_index_layer
import Vulkan.Extensions.VK_EXT_subgroup_size_control
import Vulkan.Extensions.VK_EXT_subpass_merge_feedback
import Vulkan.Extensions.VK_EXT_surface_maintenance1
import Vulkan.Extensions.VK_EXT_swapchain_colorspace
import Vulkan.Extensions.VK_EXT_swapchain_maintenance1
import Vulkan.Extensions.VK_EXT_texel_buffer_alignment
import Vulkan.Extensions.VK_EXT_texture_compression_astc_3d
import Vulkan.Extensions.VK_EXT_texture_compression_astc_hdr
import Vulkan.Extensions.VK_EXT_tooling_info
import Vulkan.Extensions.VK_EXT_transform_feedback
import Vulkan.Extensions.VK_EXT_validation_cache
import Vulkan.Extensions.VK_EXT_validation_features
import Vulkan.Extensions.VK_EXT_validation_flags
import Vulkan.Extensions.VK_EXT_vertex_attribute_divisor
import Vulkan.Extensions.VK_EXT_vertex_attribute_robustness
import Vulkan.Extensions.VK_EXT_vertex_input_dynamic_state
import Vulkan.Extensions.VK_EXT_ycbcr_2plane_444_formats
import Vulkan.Extensions.VK_EXT_ycbcr_image_arrays
import Vulkan.Extensions.VK_EXT_zero_initialize_device_memory
import Vulkan.Extensions.VK_KHR_16bit_storage
import Vulkan.Extensions.VK_KHR_8bit_storage
import Vulkan.Extensions.VK_KHR_acceleration_structure
import Vulkan.Extensions.VK_KHR_android_surface
import Vulkan.Extensions.VK_KHR_bind_memory2
import Vulkan.Extensions.VK_KHR_buffer_device_address
import Vulkan.Extensions.VK_KHR_calibrated_timestamps
import Vulkan.Extensions.VK_KHR_compute_shader_derivatives
import Vulkan.Extensions.VK_KHR_cooperative_matrix
import Vulkan.Extensions.VK_KHR_copy_commands2
import Vulkan.Extensions.VK_KHR_copy_memory_indirect
import Vulkan.Extensions.VK_KHR_create_renderpass2
import Vulkan.Extensions.VK_KHR_dedicated_allocation
import Vulkan.Extensions.VK_KHR_deferred_host_operations
import Vulkan.Extensions.VK_KHR_depth_clamp_zero_one
import Vulkan.Extensions.VK_KHR_depth_stencil_resolve
import Vulkan.Extensions.VK_KHR_descriptor_update_template
import Vulkan.Extensions.VK_KHR_device_address_commands
import Vulkan.Extensions.VK_KHR_device_fault
import Vulkan.Extensions.VK_KHR_device_group
import Vulkan.Extensions.VK_KHR_device_group_creation
import Vulkan.Extensions.VK_KHR_display
import Vulkan.Extensions.VK_KHR_display_swapchain
import Vulkan.Extensions.VK_KHR_draw_indirect_count
import Vulkan.Extensions.VK_KHR_driver_properties
import Vulkan.Extensions.VK_KHR_dynamic_rendering
import Vulkan.Extensions.VK_KHR_dynamic_rendering_local_read
import Vulkan.Extensions.VK_KHR_extended_flags
import Vulkan.Extensions.VK_KHR_external_fence
import Vulkan.Extensions.VK_KHR_external_fence_capabilities
import Vulkan.Extensions.VK_KHR_external_fence_fd
import Vulkan.Extensions.VK_KHR_external_fence_win32
import Vulkan.Extensions.VK_KHR_external_memory
import Vulkan.Extensions.VK_KHR_external_memory_capabilities
import Vulkan.Extensions.VK_KHR_external_memory_fd
import Vulkan.Extensions.VK_KHR_external_memory_win32
import Vulkan.Extensions.VK_KHR_external_semaphore
import Vulkan.Extensions.VK_KHR_external_semaphore_capabilities
import Vulkan.Extensions.VK_KHR_external_semaphore_fd
import Vulkan.Extensions.VK_KHR_external_semaphore_win32
import Vulkan.Extensions.VK_KHR_format_feature_flags2
import Vulkan.Extensions.VK_KHR_fragment_shader_barycentric
import Vulkan.Extensions.VK_KHR_fragment_shading_rate
import Vulkan.Extensions.VK_KHR_get_display_properties2
import Vulkan.Extensions.VK_KHR_get_memory_requirements2
import Vulkan.Extensions.VK_KHR_get_physical_device_properties2
import Vulkan.Extensions.VK_KHR_get_surface_capabilities2
import Vulkan.Extensions.VK_KHR_global_priority
import Vulkan.Extensions.VK_KHR_image_format_list
import Vulkan.Extensions.VK_KHR_imageless_framebuffer
import Vulkan.Extensions.VK_KHR_incremental_present
import Vulkan.Extensions.VK_KHR_index_type_uint8
import Vulkan.Extensions.VK_KHR_internally_synchronized_queues
import Vulkan.Extensions.VK_KHR_line_rasterization
import Vulkan.Extensions.VK_KHR_load_store_op_none
import Vulkan.Extensions.VK_KHR_maintenance1
import Vulkan.Extensions.VK_KHR_maintenance10
import Vulkan.Extensions.VK_KHR_maintenance11
import Vulkan.Extensions.VK_KHR_maintenance2
import Vulkan.Extensions.VK_KHR_maintenance3
import Vulkan.Extensions.VK_KHR_maintenance4
import Vulkan.Extensions.VK_KHR_maintenance5
import Vulkan.Extensions.VK_KHR_maintenance6
import Vulkan.Extensions.VK_KHR_maintenance7
import Vulkan.Extensions.VK_KHR_maintenance8
import Vulkan.Extensions.VK_KHR_maintenance9
import Vulkan.Extensions.VK_KHR_map_memory2
import Vulkan.Extensions.VK_KHR_multiview
import Vulkan.Extensions.VK_KHR_opacity_micromap
import Vulkan.Extensions.VK_KHR_performance_query
import Vulkan.Extensions.VK_KHR_pipeline_binary
import Vulkan.Extensions.VK_KHR_pipeline_executable_properties
import Vulkan.Extensions.VK_KHR_pipeline_library
import Vulkan.Extensions.VK_KHR_pipeline_library_group_handles
import Vulkan.Extensions.VK_KHR_portability_enumeration
import Vulkan.Extensions.VK_KHR_portability_subset
import Vulkan.Extensions.VK_KHR_present_id
import Vulkan.Extensions.VK_KHR_present_id2
import Vulkan.Extensions.VK_KHR_present_mode_fifo_latest_ready
import Vulkan.Extensions.VK_KHR_present_wait
import Vulkan.Extensions.VK_KHR_present_wait2
import Vulkan.Extensions.VK_KHR_push_descriptor
import Vulkan.Extensions.VK_KHR_ray_query
import Vulkan.Extensions.VK_KHR_ray_tracing_maintenance1
import Vulkan.Extensions.VK_KHR_ray_tracing_pipeline
import Vulkan.Extensions.VK_KHR_ray_tracing_position_fetch
import Vulkan.Extensions.VK_KHR_relaxed_block_layout
import Vulkan.Extensions.VK_KHR_robustness2
import Vulkan.Extensions.VK_KHR_sampler_mirror_clamp_to_edge
import Vulkan.Extensions.VK_KHR_sampler_ycbcr_conversion
import Vulkan.Extensions.VK_KHR_separate_depth_stencil_layouts
import Vulkan.Extensions.VK_KHR_shader_abort
import Vulkan.Extensions.VK_KHR_shader_atomic_int64
import Vulkan.Extensions.VK_KHR_shader_bfloat16
import Vulkan.Extensions.VK_KHR_shader_clock
import Vulkan.Extensions.VK_KHR_shader_constant_data
import Vulkan.Extensions.VK_KHR_shader_draw_parameters
import Vulkan.Extensions.VK_KHR_shader_expect_assume
import Vulkan.Extensions.VK_KHR_shader_float16_int8
import Vulkan.Extensions.VK_KHR_shader_float_controls
import Vulkan.Extensions.VK_KHR_shader_float_controls2
import Vulkan.Extensions.VK_KHR_shader_fma
import Vulkan.Extensions.VK_KHR_shader_integer_dot_product
import Vulkan.Extensions.VK_KHR_shader_maximal_reconvergence
import Vulkan.Extensions.VK_KHR_shader_non_semantic_info
import Vulkan.Extensions.VK_KHR_shader_quad_control
import Vulkan.Extensions.VK_KHR_shader_relaxed_extended_instruction
import Vulkan.Extensions.VK_KHR_shader_subgroup_extended_types
import Vulkan.Extensions.VK_KHR_shader_subgroup_rotate
import Vulkan.Extensions.VK_KHR_shader_subgroup_uniform_control_flow
import Vulkan.Extensions.VK_KHR_shader_terminate_invocation
import Vulkan.Extensions.VK_KHR_shader_untyped_pointers
import Vulkan.Extensions.VK_KHR_shared_presentable_image
import Vulkan.Extensions.VK_KHR_spirv_1_4
import Vulkan.Extensions.VK_KHR_storage_buffer_storage_class
import Vulkan.Extensions.VK_KHR_surface
import Vulkan.Extensions.VK_KHR_surface_maintenance1
import Vulkan.Extensions.VK_KHR_surface_protected_capabilities
import Vulkan.Extensions.VK_KHR_swapchain
import Vulkan.Extensions.VK_KHR_swapchain_maintenance1
import Vulkan.Extensions.VK_KHR_swapchain_mutable_format
import Vulkan.Extensions.VK_KHR_synchronization2
import Vulkan.Extensions.VK_KHR_timeline_semaphore
import Vulkan.Extensions.VK_KHR_unified_image_layouts
import Vulkan.Extensions.VK_KHR_uniform_buffer_standard_layout
import Vulkan.Extensions.VK_KHR_variable_pointers
import Vulkan.Extensions.VK_KHR_vertex_attribute_divisor
import Vulkan.Extensions.VK_KHR_vulkan_memory_model
import Vulkan.Extensions.VK_KHR_wayland_surface
import Vulkan.Extensions.VK_KHR_win32_keyed_mutex
import Vulkan.Extensions.VK_KHR_win32_surface
import Vulkan.Extensions.VK_KHR_workgroup_memory_explicit_layout
import Vulkan.Extensions.VK_KHR_xcb_surface
import Vulkan.Extensions.VK_KHR_xlib_surface
import Vulkan.Extensions.VK_KHR_zero_initialize_workgroup_memory

