{-# language CPP #-}
{-# language OverloadedLists #-}
{-# language TupleSections #-}
-- No documentation found for Chapter "SPIRVRequirements"
module Vulkan.SPIRVRequirements  ( spirvExtensionRequirements
                                 , spirvCapabilityRequirements
                                 ) where

import Data.Bits (Bits)
import Data.Bits (zeroBits)
import Vulkan.Requirement (DeviceRequirement(..))
import Vulkan.Requirement (InstanceRequirement(..))
import Data.Bits ((.&.))
import Data.ByteString (ByteString)
import Vulkan.Core10.Handles (Instance)
import Vulkan.Core10.Handles (PhysicalDevice)
import Vulkan.Core11.Promoted_From_VK_KHR_16bit_storage (PhysicalDevice16BitStorageFeatures(..))
import Vulkan.Extensions.VK_EXT_buffer_device_address (PhysicalDeviceBufferDeviceAddressFeaturesEXT(..))
import Vulkan.Extensions.VK_HUAWEI_cluster_culling_shader (PhysicalDeviceClusterCullingShaderFeaturesHUAWEI(..))
import Vulkan.Extensions.VK_KHR_compute_shader_derivatives (PhysicalDeviceComputeShaderDerivativesFeaturesKHR(..))
import Vulkan.Extensions.VK_NV_compute_shader_derivatives (PhysicalDeviceComputeShaderDerivativesFeaturesNV)
import Vulkan.Extensions.VK_KHR_compute_shader_derivatives (PhysicalDeviceComputeShaderDerivativesFeaturesKHR(..))
import Vulkan.Extensions.VK_NV_cooperative_matrix2 (PhysicalDeviceCooperativeMatrix2FeaturesNV(..))
import Vulkan.Extensions.VK_QCOM_cooperative_matrix_conversion (PhysicalDeviceCooperativeMatrixConversionFeaturesQCOM(..))
import Vulkan.Extensions.VK_NV_cooperative_matrix_decode_vector (PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV(..))
import Vulkan.Extensions.VK_KHR_cooperative_matrix (PhysicalDeviceCooperativeMatrixFeaturesKHR(..))
import Vulkan.Extensions.VK_NV_cooperative_matrix (PhysicalDeviceCooperativeMatrixFeaturesNV(..))
import Vulkan.Extensions.VK_EXT_cooperative_matrix_maintenance1 (PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT(..))
import Vulkan.Extensions.VK_NV_cooperative_vector (PhysicalDeviceCooperativeVectorFeaturesNV(..))
import Vulkan.Extensions.VK_ARM_data_graph (PhysicalDeviceDataGraphFeaturesARM(..))
import Vulkan.Extensions.VK_EXT_descriptor_heap (PhysicalDeviceDescriptorHeapFeaturesEXT(..))
import Vulkan.Core10.DeviceInitialization (PhysicalDeviceFeatures(..))
import Vulkan.Extensions.VK_EXT_fragment_density_map (PhysicalDeviceFragmentDensityMapFeaturesEXT(..))
import Vulkan.Extensions.VK_KHR_fragment_shader_barycentric (PhysicalDeviceFragmentShaderBarycentricFeaturesKHR(..))
import Vulkan.Extensions.VK_NV_fragment_shader_barycentric (PhysicalDeviceFragmentShaderBarycentricFeaturesNV)
import Vulkan.Extensions.VK_KHR_fragment_shader_barycentric (PhysicalDeviceFragmentShaderBarycentricFeaturesKHR(..))
import Vulkan.Extensions.VK_EXT_fragment_shader_interlock (PhysicalDeviceFragmentShaderInterlockFeaturesEXT(..))
import Vulkan.Extensions.VK_KHR_fragment_shading_rate (PhysicalDeviceFragmentShadingRateFeaturesKHR(..))
import Vulkan.Extensions.VK_QCOM_image_processing2 (PhysicalDeviceImageProcessing2FeaturesQCOM(..))
import Vulkan.Extensions.VK_QCOM_image_processing3 (PhysicalDeviceImageProcessing3FeaturesQCOM(..))
import Vulkan.Extensions.VK_QCOM_image_processing (PhysicalDeviceImageProcessingFeaturesQCOM(..))
import Vulkan.Core11.Promoted_From_VK_KHR_multiview (PhysicalDeviceMultiviewFeatures(..))
import Vulkan.Extensions.VK_KHR_opacity_micromap (PhysicalDeviceOpacityMicromapFeaturesKHR(..))
import Vulkan.Extensions.VK_NV_push_constant_bank (PhysicalDevicePushConstantBankFeaturesNV(..))
import Vulkan.Extensions.VK_NV_raw_access_chains (PhysicalDeviceRawAccessChainsFeaturesNV(..))
import Vulkan.Extensions.VK_KHR_ray_query (PhysicalDeviceRayQueryFeaturesKHR(..))
import Vulkan.Extensions.VK_NV_ray_tracing_linear_swept_spheres (PhysicalDeviceRayTracingLinearSweptSpheresFeaturesNV(..))
import Vulkan.Extensions.VK_KHR_ray_tracing_maintenance1 (PhysicalDeviceRayTracingMaintenance1FeaturesKHR(..))
import Vulkan.Extensions.VK_NV_ray_tracing_motion_blur (PhysicalDeviceRayTracingMotionBlurFeaturesNV(..))
import Vulkan.Extensions.VK_KHR_ray_tracing_pipeline (PhysicalDeviceRayTracingPipelineFeaturesKHR(..))
import Vulkan.Extensions.VK_KHR_ray_tracing_position_fetch (PhysicalDeviceRayTracingPositionFetchFeaturesKHR(..))
import Vulkan.Extensions.VK_EXT_shader_64bit_indexing (PhysicalDeviceShader64BitIndexingFeaturesEXT(..))
import Vulkan.Extensions.VK_KHR_shader_abort (PhysicalDeviceShaderAbortFeaturesKHR(..))
import Vulkan.Extensions.VK_NV_shader_atomic_float16_vector (PhysicalDeviceShaderAtomicFloat16VectorFeaturesNV(..))
import Vulkan.Extensions.VK_EXT_shader_atomic_float2 (PhysicalDeviceShaderAtomicFloat2FeaturesEXT(..))
import Vulkan.Extensions.VK_EXT_shader_atomic_float (PhysicalDeviceShaderAtomicFloatFeaturesEXT(..))
import Vulkan.Extensions.VK_KHR_shader_bfloat16 (PhysicalDeviceShaderBfloat16FeaturesKHR(..))
import Vulkan.Extensions.VK_KHR_shader_constant_data (PhysicalDeviceShaderConstantDataFeaturesKHR(..))
import Vulkan.Extensions.VK_ARM_shader_core_builtins (PhysicalDeviceShaderCoreBuiltinsFeaturesARM(..))
import Vulkan.Extensions.VK_EXT_shader_demote_to_helper_invocation (PhysicalDeviceShaderDemoteToHelperInvocationFeaturesEXT)
import Vulkan.Core13.Promoted_From_VK_EXT_shader_demote_to_helper_invocation (PhysicalDeviceShaderDemoteToHelperInvocationFeatures(..))
import Vulkan.Core11.Promoted_From_VK_KHR_shader_draw_parameters (PhysicalDeviceShaderDrawParametersFeatures(..))
import Vulkan.Extensions.VK_AMDX_shader_enqueue (PhysicalDeviceShaderEnqueueFeaturesAMDX(..))
import Vulkan.Core14.Promoted_From_VK_KHR_shader_expect_assume (PhysicalDeviceShaderExpectAssumeFeatures(..))
import Vulkan.Extensions.VK_EXT_shader_float8 (PhysicalDeviceShaderFloat8FeaturesEXT(..))
import Vulkan.Core14.Promoted_From_VK_KHR_shader_float_controls2 (PhysicalDeviceShaderFloatControls2Features(..))
import Vulkan.Extensions.VK_KHR_shader_fma (PhysicalDeviceShaderFmaFeaturesKHR(..))
import Vulkan.Extensions.VK_EXT_shader_image_atomic_int64 (PhysicalDeviceShaderImageAtomicInt64FeaturesEXT(..))
import Vulkan.Extensions.VK_NV_shader_image_footprint (PhysicalDeviceShaderImageFootprintFeaturesNV(..))
import Vulkan.Extensions.VK_KHR_shader_integer_dot_product (PhysicalDeviceShaderIntegerDotProductFeaturesKHR)
import Vulkan.Core13.Promoted_From_VK_KHR_shader_integer_dot_product (PhysicalDeviceShaderIntegerDotProductFeatures(..))
import Vulkan.Extensions.VK_INTEL_shader_integer_functions2 (PhysicalDeviceShaderIntegerFunctions2FeaturesINTEL(..))
import Vulkan.Extensions.VK_EXT_shader_long_vector (PhysicalDeviceShaderLongVectorFeaturesEXT(..))
import Vulkan.Extensions.VK_VALVE_shader_mixed_float_dot_product (PhysicalDeviceShaderMixedFloatDotProductFeaturesVALVE(..))
import Vulkan.Extensions.VK_QCOM_shader_multiple_wait_queues (PhysicalDeviceShaderMultipleWaitQueuesFeaturesQCOM(..))
import Vulkan.Extensions.VK_EXT_shader_ocp_microscaling_types (PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT(..))
import Vulkan.Extensions.VK_KHR_shader_quad_control (PhysicalDeviceShaderQuadControlFeaturesKHR(..))
import Vulkan.Extensions.VK_EXT_shader_replicated_composites (PhysicalDeviceShaderReplicatedCompositesFeaturesEXT(..))
import Vulkan.Extensions.VK_NV_shader_sm_builtins (PhysicalDeviceShaderSMBuiltinsFeaturesNV(..))
import Vulkan.Extensions.VK_EXT_shader_split_barrier (PhysicalDeviceShaderSplitBarrierFeaturesEXT(..))
import Vulkan.Extensions.VK_EXT_shader_subgroup_partitioned (PhysicalDeviceShaderSubgroupPartitionedFeaturesEXT(..))
import Vulkan.Core14.Promoted_From_VK_KHR_shader_subgroup_rotate (PhysicalDeviceShaderSubgroupRotateFeatures(..))
import Vulkan.Extensions.VK_EXT_shader_tile_image (PhysicalDeviceShaderTileImageFeaturesEXT(..))
import Vulkan.Extensions.VK_KHR_shader_untyped_pointers (PhysicalDeviceShaderUntypedPointersFeaturesKHR(..))
import Vulkan.Extensions.VK_NV_shading_rate_image (PhysicalDeviceShadingRateImageFeaturesNV(..))
import Vulkan.Extensions.VK_ARM_tensors (PhysicalDeviceTensorFeaturesARM(..))
import Vulkan.Extensions.VK_QCOM_tile_shading (PhysicalDeviceTileShadingFeaturesQCOM(..))
import Vulkan.Extensions.VK_EXT_transform_feedback (PhysicalDeviceTransformFeedbackFeaturesEXT(..))
import Vulkan.Core11.Promoted_From_VK_KHR_variable_pointers (PhysicalDeviceVariablePointersFeatures(..))
import Vulkan.Core12 (PhysicalDeviceVulkan11Features(..))
import Vulkan.Core12 (PhysicalDeviceVulkan11Properties)
import Vulkan.Core12 (PhysicalDeviceVulkan11Properties(..))
import Vulkan.Core12 (PhysicalDeviceVulkan12Features(..))
import Vulkan.Core12 (PhysicalDeviceVulkan12Properties)
import Vulkan.Core12 (PhysicalDeviceVulkan12Properties(..))
import Vulkan.Core13 (PhysicalDeviceVulkan13Features(..))
import Vulkan.Core14 (PhysicalDeviceVulkan14Features(..))
import Vulkan.Extensions.VK_KHR_workgroup_memory_explicit_layout (PhysicalDeviceWorkgroupMemoryExplicitLayoutFeaturesKHR(..))
import Vulkan.Extensions.VK_AMDX_shader_enqueue (pattern AMDX_SHADER_ENQUEUE_EXTENSION_NAME)
import Vulkan.Extensions.VK_AMD_gcn_shader (pattern AMD_GCN_SHADER_EXTENSION_NAME)
import Vulkan.Extensions.VK_AMD_gpu_shader_half_float (pattern AMD_GPU_SHADER_HALF_FLOAT_EXTENSION_NAME)
import Vulkan.Extensions.VK_AMD_gpu_shader_int16 (pattern AMD_GPU_SHADER_INT16_EXTENSION_NAME)
import Vulkan.Extensions.VK_AMD_shader_ballot (pattern AMD_SHADER_BALLOT_EXTENSION_NAME)
import Vulkan.Extensions.VK_AMD_shader_early_and_late_fragment_tests (pattern AMD_SHADER_EARLY_AND_LATE_FRAGMENT_TESTS_EXTENSION_NAME)
import Vulkan.Extensions.VK_AMD_shader_explicit_vertex_parameter (pattern AMD_SHADER_EXPLICIT_VERTEX_PARAMETER_EXTENSION_NAME)
import Vulkan.Extensions.VK_AMD_shader_fragment_mask (pattern AMD_SHADER_FRAGMENT_MASK_EXTENSION_NAME)
import Vulkan.Extensions.VK_AMD_shader_image_load_store_lod (pattern AMD_SHADER_IMAGE_LOAD_STORE_LOD_EXTENSION_NAME)
import Vulkan.Extensions.VK_AMD_shader_trinary_minmax (pattern AMD_SHADER_TRINARY_MINMAX_EXTENSION_NAME)
import Vulkan.Extensions.VK_AMD_texture_gather_bias_lod (pattern AMD_TEXTURE_GATHER_BIAS_LOD_EXTENSION_NAME)
import Vulkan.Extensions.VK_ARM_data_graph (pattern ARM_DATA_GRAPH_EXTENSION_NAME)
import Vulkan.Extensions.VK_ARM_shader_core_builtins (pattern ARM_SHADER_CORE_BUILTINS_EXTENSION_NAME)
import Vulkan.Extensions.VK_ARM_tensors (pattern ARM_TENSORS_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_buffer_device_address (pattern EXT_BUFFER_DEVICE_ADDRESS_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_conservative_rasterization (pattern EXT_CONSERVATIVE_RASTERIZATION_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_cooperative_matrix_maintenance1 (pattern EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_descriptor_heap (pattern EXT_DESCRIPTOR_HEAP_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_descriptor_indexing (pattern EXT_DESCRIPTOR_INDEXING_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_fragment_density_map (pattern EXT_FRAGMENT_DENSITY_MAP_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_fragment_shader_interlock (pattern EXT_FRAGMENT_SHADER_INTERLOCK_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_mesh_shader (pattern EXT_MESH_SHADER_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_opacity_micromap (pattern EXT_OPACITY_MICROMAP_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_post_depth_coverage (pattern EXT_POST_DEPTH_COVERAGE_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_ray_tracing_invocation_reorder (pattern EXT_RAY_TRACING_INVOCATION_REORDER_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_shader_64bit_indexing (pattern EXT_SHADER_64BIT_INDEXING_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_shader_atomic_float2 (pattern EXT_SHADER_ATOMIC_FLOAT_2_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_shader_atomic_float (pattern EXT_SHADER_ATOMIC_FLOAT_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_shader_demote_to_helper_invocation (pattern EXT_SHADER_DEMOTE_TO_HELPER_INVOCATION_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_shader_float8 (pattern EXT_SHADER_FLOAT8_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_shader_image_atomic_int64 (pattern EXT_SHADER_IMAGE_ATOMIC_INT64_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_shader_long_vector (pattern EXT_SHADER_LONG_VECTOR_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_shader_ocp_microscaling_types (pattern EXT_SHADER_OCP_MICROSCALING_TYPES_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_shader_replicated_composites (pattern EXT_SHADER_REPLICATED_COMPOSITES_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_shader_split_barrier (pattern EXT_SHADER_SPLIT_BARRIER_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_shader_stencil_export (pattern EXT_SHADER_STENCIL_EXPORT_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_shader_subgroup_ballot (pattern EXT_SHADER_SUBGROUP_BALLOT_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_shader_subgroup_partitioned (pattern EXT_SHADER_SUBGROUP_PARTITIONED_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_shader_subgroup_vote (pattern EXT_SHADER_SUBGROUP_VOTE_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_shader_tile_image (pattern EXT_SHADER_TILE_IMAGE_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_shader_viewport_index_layer (pattern EXT_SHADER_VIEWPORT_INDEX_LAYER_EXTENSION_NAME)
import Vulkan.Extensions.VK_EXT_transform_feedback (pattern EXT_TRANSFORM_FEEDBACK_EXTENSION_NAME)
import Vulkan.Extensions.VK_GOOGLE_decorate_string (pattern GOOGLE_DECORATE_STRING_EXTENSION_NAME)
import Vulkan.Extensions.VK_GOOGLE_hlsl_functionality1 (pattern GOOGLE_HLSL_FUNCTIONALITY_1_EXTENSION_NAME)
import Vulkan.Extensions.VK_GOOGLE_user_type (pattern GOOGLE_USER_TYPE_EXTENSION_NAME)
import Vulkan.Extensions.VK_HUAWEI_cluster_culling_shader (pattern HUAWEI_CLUSTER_CULLING_SHADER_EXTENSION_NAME)
import Vulkan.Extensions.VK_HUAWEI_subpass_shading (pattern HUAWEI_SUBPASS_SHADING_EXTENSION_NAME)
import Vulkan.Extensions.VK_INTEL_shader_integer_functions2 (pattern INTEL_SHADER_INTEGER_FUNCTIONS_2_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_16bit_storage (pattern KHR_16BIT_STORAGE_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_8bit_storage (pattern KHR_8BIT_STORAGE_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_buffer_device_address (pattern KHR_BUFFER_DEVICE_ADDRESS_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_compute_shader_derivatives (pattern KHR_COMPUTE_SHADER_DERIVATIVES_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_cooperative_matrix (pattern KHR_COOPERATIVE_MATRIX_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_device_group (pattern KHR_DEVICE_GROUP_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_format_feature_flags2 (pattern KHR_FORMAT_FEATURE_FLAGS_2_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_fragment_shader_barycentric (pattern KHR_FRAGMENT_SHADER_BARYCENTRIC_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_fragment_shading_rate (pattern KHR_FRAGMENT_SHADING_RATE_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_multiview (pattern KHR_MULTIVIEW_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_opacity_micromap (pattern KHR_OPACITY_MICROMAP_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_ray_query (pattern KHR_RAY_QUERY_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_ray_tracing_maintenance1 (pattern KHR_RAY_TRACING_MAINTENANCE_1_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_ray_tracing_pipeline (pattern KHR_RAY_TRACING_PIPELINE_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_ray_tracing_position_fetch (pattern KHR_RAY_TRACING_POSITION_FETCH_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_abort (pattern KHR_SHADER_ABORT_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_atomic_int64 (pattern KHR_SHADER_ATOMIC_INT64_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_bfloat16 (pattern KHR_SHADER_BFLOAT16_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_clock (pattern KHR_SHADER_CLOCK_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_constant_data (pattern KHR_SHADER_CONSTANT_DATA_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_draw_parameters (pattern KHR_SHADER_DRAW_PARAMETERS_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_expect_assume (pattern KHR_SHADER_EXPECT_ASSUME_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_float16_int8 (pattern KHR_SHADER_FLOAT16_INT8_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_float_controls2 (pattern KHR_SHADER_FLOAT_CONTROLS_2_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_float_controls (pattern KHR_SHADER_FLOAT_CONTROLS_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_fma (pattern KHR_SHADER_FMA_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_integer_dot_product (pattern KHR_SHADER_INTEGER_DOT_PRODUCT_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_maximal_reconvergence (pattern KHR_SHADER_MAXIMAL_RECONVERGENCE_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_non_semantic_info (pattern KHR_SHADER_NON_SEMANTIC_INFO_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_quad_control (pattern KHR_SHADER_QUAD_CONTROL_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_relaxed_extended_instruction (pattern KHR_SHADER_RELAXED_EXTENDED_INSTRUCTION_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_subgroup_rotate (pattern KHR_SHADER_SUBGROUP_ROTATE_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_subgroup_uniform_control_flow (pattern KHR_SHADER_SUBGROUP_UNIFORM_CONTROL_FLOW_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_terminate_invocation (pattern KHR_SHADER_TERMINATE_INVOCATION_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_shader_untyped_pointers (pattern KHR_SHADER_UNTYPED_POINTERS_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_storage_buffer_storage_class (pattern KHR_STORAGE_BUFFER_STORAGE_CLASS_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_variable_pointers (pattern KHR_VARIABLE_POINTERS_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_vulkan_memory_model (pattern KHR_VULKAN_MEMORY_MODEL_EXTENSION_NAME)
import Vulkan.Extensions.VK_KHR_workgroup_memory_explicit_layout (pattern KHR_WORKGROUP_MEMORY_EXPLICIT_LAYOUT_EXTENSION_NAME)
import Vulkan.Version (pattern MAKE_API_VERSION)
import Vulkan.Extensions.VK_NVX_multiview_per_view_attributes (pattern NVX_MULTIVIEW_PER_VIEW_ATTRIBUTES_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_compute_shader_derivatives (pattern NV_COMPUTE_SHADER_DERIVATIVES_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_cooperative_matrix2 (pattern NV_COOPERATIVE_MATRIX_2_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_cooperative_matrix_decode_vector (pattern NV_COOPERATIVE_MATRIX_DECODE_VECTOR_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_cooperative_matrix (pattern NV_COOPERATIVE_MATRIX_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_cooperative_vector (pattern NV_COOPERATIVE_VECTOR_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_fragment_shader_barycentric (pattern NV_FRAGMENT_SHADER_BARYCENTRIC_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_geometry_shader_passthrough (pattern NV_GEOMETRY_SHADER_PASSTHROUGH_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_mesh_shader (pattern NV_MESH_SHADER_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_push_constant_bank (pattern NV_PUSH_CONSTANT_BANK_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_raw_access_chains (pattern NV_RAW_ACCESS_CHAINS_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_ray_tracing (pattern NV_RAY_TRACING_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_ray_tracing_invocation_reorder (pattern NV_RAY_TRACING_INVOCATION_REORDER_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_ray_tracing_linear_swept_spheres (pattern NV_RAY_TRACING_LINEAR_SWEPT_SPHERES_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_ray_tracing_motion_blur (pattern NV_RAY_TRACING_MOTION_BLUR_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_sample_mask_override_coverage (pattern NV_SAMPLE_MASK_OVERRIDE_COVERAGE_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_shader_atomic_float16_vector (pattern NV_SHADER_ATOMIC_FLOAT16_VECTOR_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_shader_image_footprint (pattern NV_SHADER_IMAGE_FOOTPRINT_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_shader_sm_builtins (pattern NV_SHADER_SM_BUILTINS_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_shader_subgroup_partitioned (pattern NV_SHADER_SUBGROUP_PARTITIONED_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_shading_rate_image (pattern NV_SHADING_RATE_IMAGE_EXTENSION_NAME)
import Vulkan.Extensions.VK_NV_viewport_array2 (pattern NV_VIEWPORT_ARRAY_2_EXTENSION_NAME)
import Vulkan.Extensions.VK_QCOM_cooperative_matrix_conversion (pattern QCOM_COOPERATIVE_MATRIX_CONVERSION_EXTENSION_NAME)
import Vulkan.Extensions.VK_QCOM_image_processing2 (pattern QCOM_IMAGE_PROCESSING_2_EXTENSION_NAME)
import Vulkan.Extensions.VK_QCOM_image_processing3 (pattern QCOM_IMAGE_PROCESSING_3_EXTENSION_NAME)
import Vulkan.Extensions.VK_QCOM_image_processing (pattern QCOM_IMAGE_PROCESSING_EXTENSION_NAME)
import Vulkan.Extensions.VK_QCOM_shader_multiple_wait_queues (pattern QCOM_SHADER_MULTIPLE_WAIT_QUEUES_EXTENSION_NAME)
import Vulkan.Extensions.VK_QCOM_tile_shading (pattern QCOM_TILE_SHADING_EXTENSION_NAME)
import Vulkan.Core11.Enums.SubgroupFeatureFlagBits (SubgroupFeatureFlags)
import Vulkan.Core11.Enums.SubgroupFeatureFlagBits (SubgroupFeatureFlagBits(SUBGROUP_FEATURE_ARITHMETIC_BIT))
import Vulkan.Core11.Enums.SubgroupFeatureFlagBits (SubgroupFeatureFlags)
import Vulkan.Core11.Enums.SubgroupFeatureFlagBits (SubgroupFeatureFlagBits(SUBGROUP_FEATURE_BALLOT_BIT))
import Vulkan.Core11.Enums.SubgroupFeatureFlagBits (SubgroupFeatureFlags)
import Vulkan.Core11.Enums.SubgroupFeatureFlagBits (SubgroupFeatureFlagBits(SUBGROUP_FEATURE_BASIC_BIT))
import Vulkan.Core11.Enums.SubgroupFeatureFlagBits (SubgroupFeatureFlags)
import Vulkan.Core11.Enums.SubgroupFeatureFlagBits (SubgroupFeatureFlagBits(SUBGROUP_FEATURE_CLUSTERED_BIT))
import Vulkan.Extensions.VK_NV_shader_subgroup_partitioned (pattern SUBGROUP_FEATURE_PARTITIONED_BIT_NV)
import Vulkan.Core11.Enums.SubgroupFeatureFlagBits (SubgroupFeatureFlags)
import Vulkan.Core11.Enums.SubgroupFeatureFlagBits (SubgroupFeatureFlagBits(SUBGROUP_FEATURE_QUAD_BIT))
import Vulkan.Core11.Enums.SubgroupFeatureFlagBits (SubgroupFeatureFlags)
import Vulkan.Core11.Enums.SubgroupFeatureFlagBits (SubgroupFeatureFlagBits(SUBGROUP_FEATURE_SHUFFLE_BIT))
import Vulkan.Core11.Enums.SubgroupFeatureFlagBits (SubgroupFeatureFlags)
import Vulkan.Core11.Enums.SubgroupFeatureFlagBits (SubgroupFeatureFlagBits(SUBGROUP_FEATURE_SHUFFLE_RELATIVE_BIT))
import Vulkan.Core11.Enums.SubgroupFeatureFlagBits (SubgroupFeatureFlags)
import Vulkan.Core11.Enums.SubgroupFeatureFlagBits (SubgroupFeatureFlagBits(SUBGROUP_FEATURE_VOTE_BIT))
import Vulkan.Extensions.VK_VALVE_shader_mixed_float_dot_product (pattern VALVE_SHADER_MIXED_FLOAT_DOT_PRODUCT_EXTENSION_NAME)
-- | Check if the intersection of bits is non-zero
(.&&.) :: (Bits a) => a -> a -> Bool
x .&&. y = (x .&. y) /= zeroBits

spirvExtensionRequirements :: ByteString -> ([InstanceRequirement], [DeviceRequirement])
spirvExtensionRequirements = \case
  "SPV_KHR_variable_pointers" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 1 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 1 0]
  "SPV_AMD_shader_explicit_vertex_parameter" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = AMD_SHADER_EXPLICIT_VERTEX_PARAMETER_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_AMD_gcn_shader" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = AMD_GCN_SHADER_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_AMD_gpu_shader_half_float" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = AMD_GPU_SHADER_HALF_FLOAT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_AMD_gpu_shader_int16" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = AMD_GPU_SHADER_INT16_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_AMD_shader_ballot" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = AMD_SHADER_BALLOT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_AMD_shader_fragment_mask" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = AMD_SHADER_FRAGMENT_MASK_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_AMD_shader_image_load_store_lod" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = AMD_SHADER_IMAGE_LOAD_STORE_LOD_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_AMD_shader_trinary_minmax" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = AMD_SHADER_TRINARY_MINMAX_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_AMD_texture_gather_bias_lod" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = AMD_TEXTURE_GATHER_BIAS_LOD_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_AMD_shader_early_and_late_fragment_tests" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = AMD_SHADER_EARLY_AND_LATE_FRAGMENT_TESTS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_shader_draw_parameters" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 1 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 1 0]
  "SPV_KHR_8bit_storage" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 2 0]
  "SPV_KHR_16bit_storage" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 1 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 1 0]
  "SPV_KHR_shader_clock" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_CLOCK_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_float_controls" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 2 0]
  "SPV_KHR_storage_buffer_storage_class" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 1 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 1 0]
  "SPV_KHR_post_depth_coverage" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_POST_DEPTH_COVERAGE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_shader_stencil_export" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_STENCIL_EXPORT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_shader_ballot" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_SUBGROUP_BALLOT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_subgroup_vote" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_SUBGROUP_VOTE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_sample_mask_override_coverage" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_SAMPLE_MASK_OVERRIDE_COVERAGE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_geometry_shader_passthrough" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_GEOMETRY_SHADER_PASSTHROUGH_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_mesh_shader" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_MESH_SHADER_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_viewport_array2" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_VIEWPORT_ARRAY_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_shader_subgroup_partitioned" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_SHADER_SUBGROUP_PARTITIONED_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_shader_subgroup_partitioned" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_SUBGROUP_PARTITIONED_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_shader_invocation_reorder" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_RAY_TRACING_INVOCATION_REORDER_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_shader_viewport_index_layer" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 2 0]
  "SPV_NVX_multiview_per_view_attributes" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NVX_MULTIVIEW_PER_VIEW_ATTRIBUTES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_descriptor_indexing" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 2 0]
  "SPV_KHR_vulkan_memory_model" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 2 0]
  "SPV_NV_compute_shader_derivatives" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_COMPUTE_SHADER_DERIVATIVES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_fragment_shader_barycentric" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_FRAGMENT_SHADER_BARYCENTRIC_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_shader_image_footprint" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_SHADER_IMAGE_FOOTPRINT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_shading_rate" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_SHADING_RATE_IMAGE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_ray_tracing" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_RAY_TRACING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_ray_tracing" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_RAY_TRACING_PIPELINE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_ray_query" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_RAY_QUERY_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_ray_cull_mask" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_RAY_TRACING_MAINTENANCE_1_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_GOOGLE_hlsl_functionality1" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = GOOGLE_HLSL_FUNCTIONALITY_1_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_GOOGLE_user_type" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = GOOGLE_USER_TYPE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_GOOGLE_decorate_string" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = GOOGLE_DECORATE_STRING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_fragment_invocation_density" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_FRAGMENT_DENSITY_MAP_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_physical_storage_buffer" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 2 0]
  "SPV_EXT_physical_storage_buffer" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_BUFFER_DEVICE_ADDRESS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_cooperative_matrix" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_COOPERATIVE_MATRIX_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_shader_sm_builtins" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_SHADER_SM_BUILTINS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_fragment_shader_interlock" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_FRAGMENT_SHADER_INTERLOCK_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_demote_to_helper_invocation" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 3 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 3 0]
  "SPV_KHR_fragment_shading_rate" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_FRAGMENT_SHADING_RATE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_non_semantic_info" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 3 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 3 0]
  "SPV_EXT_shader_image_int64" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_IMAGE_ATOMIC_INT64_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_terminate_invocation" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 3 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 3 0]
  "SPV_KHR_multiview" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 1 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 1 0]
  "SPV_KHR_workgroup_memory_explicit_layout" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_WORKGROUP_MEMORY_EXPLICIT_LAYOUT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_shader_atomic_float_add" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_ATOMIC_FLOAT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_fragment_shader_barycentric" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_FRAGMENT_SHADER_BARYCENTRIC_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_subgroup_uniform_control_flow" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_SUBGROUP_UNIFORM_CONTROL_FLOW_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_shader_atomic_float_min_max" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_ATOMIC_FLOAT_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_shader_atomic_float16_add" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_ATOMIC_FLOAT_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_shader_atomic_fp16_vector" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_SHADER_ATOMIC_FLOAT16_VECTOR_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_fragment_fully_covered" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_CONSERVATIVE_RASTERIZATION_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_integer_dot_product" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 3 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 3 0]
  "SPV_INTEL_shader_integer_functions2" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = INTEL_SHADER_INTEGER_FUNCTIONS_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_device_group" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 1 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 1 0]
  "SPV_QCOM_image_processing" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = QCOM_IMAGE_PROCESSING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_QCOM_image_processing2" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = QCOM_IMAGE_PROCESSING_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_QCOM_image_processing3" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = QCOM_IMAGE_PROCESSING_3_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_QCOM_cooperative_matrix_conversion" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = QCOM_COOPERATIVE_MATRIX_CONVERSION_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_QCOM_multiple_wait_queues" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = QCOM_SHADER_MULTIPLE_WAIT_QUEUES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_mesh_shader" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_MESH_SHADER_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_ray_tracing_position_fetch" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_RAY_TRACING_POSITION_FETCH_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_shader_tile_image" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_TILE_IMAGE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_opacity_micromap" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_OPACITY_MICROMAP_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_opacity_micromap" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_OPACITY_MICROMAP_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_split_barrier" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_SPLIT_BARRIER_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_cooperative_matrix" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_COOPERATIVE_MATRIX_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_ARM_core_builtins" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = ARM_SHADER_CORE_BUILTINS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_HUAWEI_cluster_culling_shader" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = HUAWEI_CLUSTER_CULLING_SHADER_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_HUAWEI_subpass_shading" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = HUAWEI_SUBPASS_SHADING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_ray_tracing_motion_blur" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_RAY_TRACING_MOTION_BLUR_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_maximal_reconvergence" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_MAXIMAL_RECONVERGENCE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_subgroup_rotate" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 4 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 4 0]
  "SPV_KHR_expect_assume" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 4 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 4 0]
  "SPV_KHR_float_controls2" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 4 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 4 0]
  "SPV_KHR_fma" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_FMA_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_quad_control" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_QUAD_CONTROL_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_bfloat16" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_BFLOAT16_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_raw_access_chains" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_RAW_ACCESS_CHAINS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_compute_shader_derivatives" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_COMPUTE_SHADER_DERIVATIVES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_replicated_composites" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_REPLICATED_COMPOSITES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_relaxed_extended_instruction" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_RELAXED_EXTENDED_INSTRUCTION_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_cooperative_matrix2" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_COOPERATIVE_MATRIX_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_cooperative_matrix_decode_vector" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_COOPERATIVE_MATRIX_DECODE_VECTOR_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_tensor_addressing" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_COOPERATIVE_MATRIX_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_linear_swept_spheres" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_RAY_TRACING_LINEAR_SWEPT_SPHERES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_cluster_acceleration_structure" -> (,) [] []
  "SPV_NV_cooperative_vector" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_COOPERATIVE_VECTOR_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_NV_push_constant_bank" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_PUSH_CONSTANT_BANK_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_shader_invocation_reorder" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_RAY_TRACING_INVOCATION_REORDER_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_QCOM_tile_shading" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = QCOM_TILE_SHADING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_ARM_tensors" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = ARM_TENSORS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_float8" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_FLOAT8_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_ARM_graph" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = ARM_DATA_GRAPH_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_untyped_pointers" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_UNTYPED_POINTERS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_shader_64bit_indexing" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_64BIT_INDEXING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_long_vector" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_LONG_VECTOR_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_descriptor_heap" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_DESCRIPTOR_HEAP_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_VALVE_mixed_float_dot_product" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = VALVE_SHADER_MIXED_FLOAT_DOT_PRODUCT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_abort" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_ABORT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_KHR_constant_data" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_CONSTANT_DATA_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_ocp_microscaling_types" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_OCP_MICROSCALING_TYPES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SPV_EXT_cooperative_matrix_maintenance1" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  _ -> ([], [])

spirvCapabilityRequirements :: ByteString -> ([InstanceRequirement], [DeviceRequirement])
spirvCapabilityRequirements = \case
  "Matrix" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 0 0]
  "Shader" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 0 0]
  "InputAttachment" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 0 0]
  "Sampled1D" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 0 0]
  "Image1D" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 0 0]
  "SampledBuffer" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 0 0]
  "ImageBuffer" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 0 0]
  "ImageQuery" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 0 0]
  "DerivativeControl" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 0 0]
  "Geometry" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "geometryShader"
          , checkFeature = \PhysicalDeviceFeatures{geometryShader} -> geometryShader
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{geometryShader = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "Tessellation" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "tessellationShader"
          , checkFeature = \PhysicalDeviceFeatures{tessellationShader} -> tessellationShader
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{tessellationShader = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "Float64" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderFloat64"
          , checkFeature = \PhysicalDeviceFeatures{shaderFloat64} -> shaderFloat64
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderFloat64 = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "Int64" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderInt64"
          , checkFeature = \PhysicalDeviceFeatures{shaderInt64} -> shaderInt64
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderInt64 = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "Int64Atomics" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "shaderBufferInt64Atomics"
          , checkFeature = \PhysicalDeviceVulkan12Features{shaderBufferInt64Atomics} -> shaderBufferInt64Atomics
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{shaderBufferInt64Atomics = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_ATOMIC_INT64_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "AtomicFloat16AddEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderBufferFloat16AtomicAdd"
          , checkFeature = \PhysicalDeviceShaderAtomicFloat2FeaturesEXT{shaderBufferFloat16AtomicAdd} -> shaderBufferFloat16AtomicAdd
          , enableFeature = \PhysicalDeviceShaderAtomicFloat2FeaturesEXT{..} -> PhysicalDeviceShaderAtomicFloat2FeaturesEXT{shaderBufferFloat16AtomicAdd = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_ATOMIC_FLOAT_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "AtomicFloat32AddEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderBufferFloat32AtomicAdd"
          , checkFeature = \PhysicalDeviceShaderAtomicFloatFeaturesEXT{shaderBufferFloat32AtomicAdd} -> shaderBufferFloat32AtomicAdd
          , enableFeature = \PhysicalDeviceShaderAtomicFloatFeaturesEXT{..} -> PhysicalDeviceShaderAtomicFloatFeaturesEXT{shaderBufferFloat32AtomicAdd = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_ATOMIC_FLOAT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "AtomicFloat64AddEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderBufferFloat64AtomicAdd"
          , checkFeature = \PhysicalDeviceShaderAtomicFloatFeaturesEXT{shaderBufferFloat64AtomicAdd} -> shaderBufferFloat64AtomicAdd
          , enableFeature = \PhysicalDeviceShaderAtomicFloatFeaturesEXT{..} -> PhysicalDeviceShaderAtomicFloatFeaturesEXT{shaderBufferFloat64AtomicAdd = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_ATOMIC_FLOAT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "AtomicFloat16MinMaxEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderBufferFloat16AtomicMinMax"
          , checkFeature = \PhysicalDeviceShaderAtomicFloat2FeaturesEXT{shaderBufferFloat16AtomicMinMax} -> shaderBufferFloat16AtomicMinMax
          , enableFeature = \PhysicalDeviceShaderAtomicFloat2FeaturesEXT{..} -> PhysicalDeviceShaderAtomicFloat2FeaturesEXT{shaderBufferFloat16AtomicMinMax = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_ATOMIC_FLOAT_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "AtomicFloat32MinMaxEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderBufferFloat32AtomicMinMax"
          , checkFeature = \PhysicalDeviceShaderAtomicFloat2FeaturesEXT{shaderBufferFloat32AtomicMinMax} -> shaderBufferFloat32AtomicMinMax
          , enableFeature = \PhysicalDeviceShaderAtomicFloat2FeaturesEXT{..} -> PhysicalDeviceShaderAtomicFloat2FeaturesEXT{shaderBufferFloat32AtomicMinMax = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_ATOMIC_FLOAT_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "AtomicFloat64MinMaxEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderBufferFloat64AtomicMinMax"
          , checkFeature = \PhysicalDeviceShaderAtomicFloat2FeaturesEXT{shaderBufferFloat64AtomicMinMax} -> shaderBufferFloat64AtomicMinMax
          , enableFeature = \PhysicalDeviceShaderAtomicFloat2FeaturesEXT{..} -> PhysicalDeviceShaderAtomicFloat2FeaturesEXT{shaderBufferFloat64AtomicMinMax = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_ATOMIC_FLOAT_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "AtomicFloat16VectorNV" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderFloat16VectorAtomics"
          , checkFeature = \PhysicalDeviceShaderAtomicFloat16VectorFeaturesNV{shaderFloat16VectorAtomics} -> shaderFloat16VectorAtomics
          , enableFeature = \_ -> PhysicalDeviceShaderAtomicFloat16VectorFeaturesNV{shaderFloat16VectorAtomics = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_SHADER_ATOMIC_FLOAT16_VECTOR_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "Int64ImageEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderImageInt64Atomics"
          , checkFeature = \PhysicalDeviceShaderImageAtomicInt64FeaturesEXT{shaderImageInt64Atomics} -> shaderImageInt64Atomics
          , enableFeature = \PhysicalDeviceShaderImageAtomicInt64FeaturesEXT{..} -> PhysicalDeviceShaderImageAtomicInt64FeaturesEXT{shaderImageInt64Atomics = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_IMAGE_ATOMIC_INT64_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "Int16" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderInt16"
          , checkFeature = \PhysicalDeviceFeatures{shaderInt16} -> shaderInt16
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderInt16 = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "TessellationPointSize" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderTessellationAndGeometryPointSize"
          , checkFeature = \PhysicalDeviceFeatures{shaderTessellationAndGeometryPointSize} -> shaderTessellationAndGeometryPointSize
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderTessellationAndGeometryPointSize = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "GeometryPointSize" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderTessellationAndGeometryPointSize"
          , checkFeature = \PhysicalDeviceFeatures{shaderTessellationAndGeometryPointSize} -> shaderTessellationAndGeometryPointSize
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderTessellationAndGeometryPointSize = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "ImageGatherExtended" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderImageGatherExtended"
          , checkFeature = \PhysicalDeviceFeatures{shaderImageGatherExtended} -> shaderImageGatherExtended
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderImageGatherExtended = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "StorageImageMultisample" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderStorageImageMultisample"
          , checkFeature = \PhysicalDeviceFeatures{shaderStorageImageMultisample} -> shaderStorageImageMultisample
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderStorageImageMultisample = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "UniformBufferArrayDynamicIndexing" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderUniformBufferArrayDynamicIndexing"
          , checkFeature = \PhysicalDeviceFeatures{shaderUniformBufferArrayDynamicIndexing} -> shaderUniformBufferArrayDynamicIndexing
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderUniformBufferArrayDynamicIndexing = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "SampledImageArrayDynamicIndexing" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderSampledImageArrayDynamicIndexing"
          , checkFeature = \PhysicalDeviceFeatures{shaderSampledImageArrayDynamicIndexing} -> shaderSampledImageArrayDynamicIndexing
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderSampledImageArrayDynamicIndexing = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "StorageBufferArrayDynamicIndexing" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderStorageBufferArrayDynamicIndexing"
          , checkFeature = \PhysicalDeviceFeatures{shaderStorageBufferArrayDynamicIndexing} -> shaderStorageBufferArrayDynamicIndexing
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderStorageBufferArrayDynamicIndexing = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "StorageImageArrayDynamicIndexing" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderStorageImageArrayDynamicIndexing"
          , checkFeature = \PhysicalDeviceFeatures{shaderStorageImageArrayDynamicIndexing} -> shaderStorageImageArrayDynamicIndexing
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderStorageImageArrayDynamicIndexing = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "ClipDistance" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderClipDistance"
          , checkFeature = \PhysicalDeviceFeatures{shaderClipDistance} -> shaderClipDistance
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderClipDistance = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "CullDistance" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderCullDistance"
          , checkFeature = \PhysicalDeviceFeatures{shaderCullDistance} -> shaderCullDistance
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderCullDistance = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "ImageCubeArray" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "imageCubeArray"
          , checkFeature = \PhysicalDeviceFeatures{imageCubeArray} -> imageCubeArray
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{imageCubeArray = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "SampleRateShading" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "sampleRateShading"
          , checkFeature = \PhysicalDeviceFeatures{sampleRateShading} -> sampleRateShading
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{sampleRateShading = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "SparseResidency" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderResourceResidency"
          , checkFeature = \PhysicalDeviceFeatures{shaderResourceResidency} -> shaderResourceResidency
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderResourceResidency = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "MinLod" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderResourceMinLod"
          , checkFeature = \PhysicalDeviceFeatures{shaderResourceMinLod} -> shaderResourceMinLod
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderResourceMinLod = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "SampledCubeArray" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "imageCubeArray"
          , checkFeature = \PhysicalDeviceFeatures{imageCubeArray} -> imageCubeArray
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{imageCubeArray = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "ImageMSArray" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderStorageImageMultisample"
          , checkFeature = \PhysicalDeviceFeatures{shaderStorageImageMultisample} -> shaderStorageImageMultisample
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderStorageImageMultisample = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "StorageImageExtendedFormats" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 0 0]
  "InterpolationFunction" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "sampleRateShading"
          , checkFeature = \PhysicalDeviceFeatures{sampleRateShading} -> sampleRateShading
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{sampleRateShading = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "StorageImageReadWithoutFormat" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderStorageImageReadWithoutFormat"
          , checkFeature = \PhysicalDeviceFeatures{shaderStorageImageReadWithoutFormat} -> shaderStorageImageReadWithoutFormat
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderStorageImageReadWithoutFormat = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "StorageImageWriteWithoutFormat" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "shaderStorageImageWriteWithoutFormat"
          , checkFeature = \PhysicalDeviceFeatures{shaderStorageImageWriteWithoutFormat} -> shaderStorageImageWriteWithoutFormat
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{shaderStorageImageWriteWithoutFormat = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "MultiViewport" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 0 0]
      [ RequireDeviceFeature
          { featureName = "multiViewport"
          , checkFeature = \PhysicalDeviceFeatures{multiViewport} -> multiViewport
          , enableFeature = \PhysicalDeviceFeatures{..} -> PhysicalDeviceFeatures{multiViewport = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 0 0
      ]
  "DrawParameters" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "shaderDrawParameters"
          , checkFeature = \PhysicalDeviceVulkan11Features{shaderDrawParameters} -> shaderDrawParameters
          , enableFeature = \PhysicalDeviceVulkan11Features{..} -> PhysicalDeviceVulkan11Features{shaderDrawParameters = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      ]
  "MultiView" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "multiview"
          , checkFeature = \PhysicalDeviceVulkan11Features{multiview} -> multiview
          , enableFeature = \PhysicalDeviceVulkan11Features{..} -> PhysicalDeviceVulkan11Features{multiview = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      ]
  "DeviceGroup" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 1 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 1 0]
  "VariablePointersStorageBuffer" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "variablePointersStorageBuffer"
          , checkFeature = \PhysicalDeviceVulkan11Features{variablePointersStorageBuffer} -> variablePointersStorageBuffer
          , enableFeature = \PhysicalDeviceVulkan11Features{..} -> PhysicalDeviceVulkan11Features{variablePointersStorageBuffer = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      ]
  "VariablePointers" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "variablePointers"
          , checkFeature = \PhysicalDeviceVulkan11Features{variablePointers} -> variablePointers
          , enableFeature = \PhysicalDeviceVulkan11Features{..} -> PhysicalDeviceVulkan11Features{variablePointers = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      ]
  "ShaderClockKHR" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_CLOCK_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "StencilExportEXT" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_STENCIL_EXPORT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SubgroupBallotKHR" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_SUBGROUP_BALLOT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SubgroupVoteKHR" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_SUBGROUP_VOTE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ImageReadWriteLodAMD" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = AMD_SHADER_IMAGE_LOAD_STORE_LOD_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ImageGatherBiasLodAMD" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = AMD_TEXTURE_GATHER_BIAS_LOD_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "FragmentMaskAMD" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = AMD_SHADER_FRAGMENT_MASK_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SampleMaskOverrideCoverageNV" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_SAMPLE_MASK_OVERRIDE_COVERAGE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "GeometryShaderPassthroughNV" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_GEOMETRY_SHADER_PASSTHROUGH_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ShaderViewportIndex" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "shaderOutputViewportIndex"
          , checkFeature = \PhysicalDeviceVulkan12Features{shaderOutputViewportIndex} -> shaderOutputViewportIndex
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{shaderOutputViewportIndex = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      ]
  "ShaderLayer" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "shaderOutputLayer"
          , checkFeature = \PhysicalDeviceVulkan12Features{shaderOutputLayer} -> shaderOutputLayer
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{shaderOutputLayer = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      ]
  "ShaderViewportIndexLayerEXT" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_VIEWPORT_INDEX_LAYER_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ShaderViewportMaskNV" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_VIEWPORT_ARRAY_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "PerViewAttributesNV" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NVX_MULTIVIEW_PER_VIEW_ATTRIBUTES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "StorageBuffer16BitAccess" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "storageBuffer16BitAccess"
          , checkFeature = \PhysicalDeviceVulkan11Features{storageBuffer16BitAccess} -> storageBuffer16BitAccess
          , enableFeature = \PhysicalDeviceVulkan11Features{..} -> PhysicalDeviceVulkan11Features{storageBuffer16BitAccess = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      ]
  "UniformAndStorageBuffer16BitAccess" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "uniformAndStorageBuffer16BitAccess"
          , checkFeature = \PhysicalDeviceVulkan11Features{uniformAndStorageBuffer16BitAccess} -> uniformAndStorageBuffer16BitAccess
          , enableFeature = \PhysicalDeviceVulkan11Features{..} -> PhysicalDeviceVulkan11Features{uniformAndStorageBuffer16BitAccess = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      ]
  "StoragePushConstant16" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "storagePushConstant16"
          , checkFeature = \PhysicalDeviceVulkan11Features{storagePushConstant16} -> storagePushConstant16
          , enableFeature = \PhysicalDeviceVulkan11Features{..} -> PhysicalDeviceVulkan11Features{storagePushConstant16 = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      ]
  "StorageInputOutput16" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "storageInputOutput16"
          , checkFeature = \PhysicalDeviceVulkan11Features{storageInputOutput16} -> storageInputOutput16
          , enableFeature = \PhysicalDeviceVulkan11Features{..} -> PhysicalDeviceVulkan11Features{storageInputOutput16 = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      ]
  "GroupNonUniform" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 1 0]
      [ RequireDeviceProperty
          { propertyName = "VkPhysicalDeviceVulkan11Properties"
          , checkProperty = \p -> SUBGROUP_FEATURE_BASIC_BIT .&&. subgroupSupportedOperations (p :: PhysicalDeviceVulkan11Properties)
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 1 0
      ]
  "GroupNonUniformVote" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 1 0]
      [ RequireDeviceProperty
          { propertyName = "VkPhysicalDeviceVulkan11Properties"
          , checkProperty = \p -> SUBGROUP_FEATURE_VOTE_BIT .&&. subgroupSupportedOperations (p :: PhysicalDeviceVulkan11Properties)
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 1 0
      ]
  "GroupNonUniformArithmetic" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 1 0]
      [ RequireDeviceProperty
          { propertyName = "VkPhysicalDeviceVulkan11Properties"
          , checkProperty = \p -> SUBGROUP_FEATURE_ARITHMETIC_BIT .&&. subgroupSupportedOperations (p :: PhysicalDeviceVulkan11Properties)
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 1 0
      ]
  "GroupNonUniformBallot" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 1 0]
      [ RequireDeviceProperty
          { propertyName = "VkPhysicalDeviceVulkan11Properties"
          , checkProperty = \p -> SUBGROUP_FEATURE_BALLOT_BIT .&&. subgroupSupportedOperations (p :: PhysicalDeviceVulkan11Properties)
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 1 0
      ]
  "GroupNonUniformShuffle" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 1 0]
      [ RequireDeviceProperty
          { propertyName = "VkPhysicalDeviceVulkan11Properties"
          , checkProperty = \p -> SUBGROUP_FEATURE_SHUFFLE_BIT .&&. subgroupSupportedOperations (p :: PhysicalDeviceVulkan11Properties)
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 1 0
      ]
  "GroupNonUniformShuffleRelative" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 1 0]
      [ RequireDeviceProperty
          { propertyName = "VkPhysicalDeviceVulkan11Properties"
          , checkProperty = \p -> SUBGROUP_FEATURE_SHUFFLE_RELATIVE_BIT .&&. subgroupSupportedOperations (p :: PhysicalDeviceVulkan11Properties)
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 1 0
      ]
  "GroupNonUniformClustered" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 1 0]
      [ RequireDeviceProperty
          { propertyName = "VkPhysicalDeviceVulkan11Properties"
          , checkProperty = \p -> SUBGROUP_FEATURE_CLUSTERED_BIT .&&. subgroupSupportedOperations (p :: PhysicalDeviceVulkan11Properties)
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 1 0
      ]
  "GroupNonUniformQuad" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 1 0]
      [ RequireDeviceProperty
          { propertyName = "VkPhysicalDeviceVulkan11Properties"
          , checkProperty = \p -> SUBGROUP_FEATURE_QUAD_BIT .&&. subgroupSupportedOperations (p :: PhysicalDeviceVulkan11Properties)
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 1 0
      ]
  "GroupNonUniformPartitionedEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderSubgroupPartitioned"
          , checkFeature = \PhysicalDeviceShaderSubgroupPartitionedFeaturesEXT{shaderSubgroupPartitioned} -> shaderSubgroupPartitioned
          , enableFeature = \_ -> PhysicalDeviceShaderSubgroupPartitionedFeaturesEXT{shaderSubgroupPartitioned = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_SUBGROUP_PARTITIONED_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SampleMaskPostDepthCoverage" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_POST_DEPTH_COVERAGE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ShaderNonUniform" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [RequireDeviceVersion $ MAKE_API_VERSION 1 2 0]
  "RuntimeDescriptorArray" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "runtimeDescriptorArray"
          , checkFeature = \PhysicalDeviceVulkan12Features{runtimeDescriptorArray} -> runtimeDescriptorArray
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{runtimeDescriptorArray = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_DESCRIPTOR_INDEXING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "InputAttachmentArrayDynamicIndexing" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "shaderInputAttachmentArrayDynamicIndexing"
          , checkFeature = \PhysicalDeviceVulkan12Features{shaderInputAttachmentArrayDynamicIndexing} -> shaderInputAttachmentArrayDynamicIndexing
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{shaderInputAttachmentArrayDynamicIndexing = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_DESCRIPTOR_INDEXING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "UniformTexelBufferArrayDynamicIndexing" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "shaderUniformTexelBufferArrayDynamicIndexing"
          , checkFeature = \PhysicalDeviceVulkan12Features{shaderUniformTexelBufferArrayDynamicIndexing} -> shaderUniformTexelBufferArrayDynamicIndexing
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{shaderUniformTexelBufferArrayDynamicIndexing = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_DESCRIPTOR_INDEXING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "StorageTexelBufferArrayDynamicIndexing" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "shaderStorageTexelBufferArrayDynamicIndexing"
          , checkFeature = \PhysicalDeviceVulkan12Features{shaderStorageTexelBufferArrayDynamicIndexing} -> shaderStorageTexelBufferArrayDynamicIndexing
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{shaderStorageTexelBufferArrayDynamicIndexing = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_DESCRIPTOR_INDEXING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "UniformBufferArrayNonUniformIndexing" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "shaderUniformBufferArrayNonUniformIndexing"
          , checkFeature = \PhysicalDeviceVulkan12Features{shaderUniformBufferArrayNonUniformIndexing} -> shaderUniformBufferArrayNonUniformIndexing
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{shaderUniformBufferArrayNonUniformIndexing = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_DESCRIPTOR_INDEXING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SampledImageArrayNonUniformIndexing" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "shaderSampledImageArrayNonUniformIndexing"
          , checkFeature = \PhysicalDeviceVulkan12Features{shaderSampledImageArrayNonUniformIndexing} -> shaderSampledImageArrayNonUniformIndexing
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{shaderSampledImageArrayNonUniformIndexing = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_DESCRIPTOR_INDEXING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "StorageBufferArrayNonUniformIndexing" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "shaderStorageBufferArrayNonUniformIndexing"
          , checkFeature = \PhysicalDeviceVulkan12Features{shaderStorageBufferArrayNonUniformIndexing} -> shaderStorageBufferArrayNonUniformIndexing
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{shaderStorageBufferArrayNonUniformIndexing = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_DESCRIPTOR_INDEXING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "StorageImageArrayNonUniformIndexing" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "shaderStorageImageArrayNonUniformIndexing"
          , checkFeature = \PhysicalDeviceVulkan12Features{shaderStorageImageArrayNonUniformIndexing} -> shaderStorageImageArrayNonUniformIndexing
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{shaderStorageImageArrayNonUniformIndexing = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_DESCRIPTOR_INDEXING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "InputAttachmentArrayNonUniformIndexing" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "shaderInputAttachmentArrayNonUniformIndexing"
          , checkFeature = \PhysicalDeviceVulkan12Features{shaderInputAttachmentArrayNonUniformIndexing} -> shaderInputAttachmentArrayNonUniformIndexing
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{shaderInputAttachmentArrayNonUniformIndexing = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_DESCRIPTOR_INDEXING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "UniformTexelBufferArrayNonUniformIndexing" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "shaderUniformTexelBufferArrayNonUniformIndexing"
          , checkFeature = \PhysicalDeviceVulkan12Features{shaderUniformTexelBufferArrayNonUniformIndexing} -> shaderUniformTexelBufferArrayNonUniformIndexing
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{shaderUniformTexelBufferArrayNonUniformIndexing = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_DESCRIPTOR_INDEXING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "StorageTexelBufferArrayNonUniformIndexing" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "shaderStorageTexelBufferArrayNonUniformIndexing"
          , checkFeature = \PhysicalDeviceVulkan12Features{shaderStorageTexelBufferArrayNonUniformIndexing} -> shaderStorageTexelBufferArrayNonUniformIndexing
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{shaderStorageTexelBufferArrayNonUniformIndexing = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_DESCRIPTOR_INDEXING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "FragmentFullyCoveredEXT" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_CONSERVATIVE_RASTERIZATION_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "Float16" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "shaderFloat16"
          , checkFeature = \PhysicalDeviceVulkan12Features{shaderFloat16} -> shaderFloat16
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{shaderFloat16 = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_FLOAT16_INT8_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "Int8" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "shaderInt8"
          , checkFeature = \PhysicalDeviceVulkan12Features{shaderInt8} -> shaderInt8
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{shaderInt8 = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_FLOAT16_INT8_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "StorageBuffer8BitAccess" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "storageBuffer8BitAccess"
          , checkFeature = \PhysicalDeviceVulkan12Features{storageBuffer8BitAccess} -> storageBuffer8BitAccess
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{storageBuffer8BitAccess = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_8BIT_STORAGE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "UniformAndStorageBuffer8BitAccess" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "uniformAndStorageBuffer8BitAccess"
          , checkFeature = \PhysicalDeviceVulkan12Features{uniformAndStorageBuffer8BitAccess} -> uniformAndStorageBuffer8BitAccess
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{uniformAndStorageBuffer8BitAccess = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_8BIT_STORAGE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "StoragePushConstant8" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "storagePushConstant8"
          , checkFeature = \PhysicalDeviceVulkan12Features{storagePushConstant8} -> storagePushConstant8
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{storagePushConstant8 = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_8BIT_STORAGE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "VulkanMemoryModel" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "vulkanMemoryModel"
          , checkFeature = \PhysicalDeviceVulkan12Features{vulkanMemoryModel} -> vulkanMemoryModel
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{vulkanMemoryModel = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_VULKAN_MEMORY_MODEL_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "VulkanMemoryModelDeviceScope" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "vulkanMemoryModelDeviceScope"
          , checkFeature = \PhysicalDeviceVulkan12Features{vulkanMemoryModelDeviceScope} -> vulkanMemoryModelDeviceScope
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{vulkanMemoryModelDeviceScope = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_VULKAN_MEMORY_MODEL_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "DenormPreserve" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceProperty
          { propertyName = "VkPhysicalDeviceVulkan12Properties"
          , checkProperty = \p -> shaderDenormPreserveFloat16 (p :: PhysicalDeviceVulkan12Properties)
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_FLOAT_CONTROLS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "DenormFlushToZero" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceProperty
          { propertyName = "VkPhysicalDeviceVulkan12Properties"
          , checkProperty = \p -> shaderDenormFlushToZeroFloat16 (p :: PhysicalDeviceVulkan12Properties)
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_FLOAT_CONTROLS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SignedZeroInfNanPreserve" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceProperty
          { propertyName = "VkPhysicalDeviceVulkan12Properties"
          , checkProperty = \p -> shaderSignedZeroInfNanPreserveFloat16 (p :: PhysicalDeviceVulkan12Properties)
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_FLOAT_CONTROLS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "RoundingModeRTE" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceProperty
          { propertyName = "VkPhysicalDeviceVulkan12Properties"
          , checkProperty = \p -> shaderRoundingModeRTEFloat16 (p :: PhysicalDeviceVulkan12Properties)
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_FLOAT_CONTROLS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "RoundingModeRTZ" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceProperty
          { propertyName = "VkPhysicalDeviceVulkan12Properties"
          , checkProperty = \p -> shaderRoundingModeRTZFloat16 (p :: PhysicalDeviceVulkan12Properties)
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_FLOAT_CONTROLS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ComputeDerivativeGroupQuadsKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "computeDerivativeGroupQuads"
          , checkFeature = \PhysicalDeviceComputeShaderDerivativesFeaturesKHR{computeDerivativeGroupQuads} -> computeDerivativeGroupQuads
          , enableFeature = \PhysicalDeviceComputeShaderDerivativesFeaturesKHR{..} -> PhysicalDeviceComputeShaderDerivativesFeaturesKHR{computeDerivativeGroupQuads = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_COMPUTE_SHADER_DERIVATIVES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ComputeDerivativeGroupLinearKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "computeDerivativeGroupLinear"
          , checkFeature = \PhysicalDeviceComputeShaderDerivativesFeaturesKHR{computeDerivativeGroupLinear} -> computeDerivativeGroupLinear
          , enableFeature = \PhysicalDeviceComputeShaderDerivativesFeaturesKHR{..} -> PhysicalDeviceComputeShaderDerivativesFeaturesKHR{computeDerivativeGroupLinear = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_COMPUTE_SHADER_DERIVATIVES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ImageFootprintNV" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "imageFootprint"
          , checkFeature = \PhysicalDeviceShaderImageFootprintFeaturesNV{imageFootprint} -> imageFootprint
          , enableFeature = \_ -> PhysicalDeviceShaderImageFootprintFeaturesNV{imageFootprint = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_SHADER_IMAGE_FOOTPRINT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "MeshShadingNV" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_MESH_SHADER_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "RayTracingKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "rayTracingPipeline"
          , checkFeature = \PhysicalDeviceRayTracingPipelineFeaturesKHR{rayTracingPipeline} -> rayTracingPipeline
          , enableFeature = \PhysicalDeviceRayTracingPipelineFeaturesKHR{..} -> PhysicalDeviceRayTracingPipelineFeaturesKHR{rayTracingPipeline = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_RAY_TRACING_PIPELINE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "RayQueryKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "rayQuery"
          , checkFeature = \PhysicalDeviceRayQueryFeaturesKHR{rayQuery} -> rayQuery
          , enableFeature = \_ -> PhysicalDeviceRayQueryFeaturesKHR{rayQuery = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_RAY_QUERY_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "RayTraversalPrimitiveCullingKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "rayTraversalPrimitiveCulling"
          , checkFeature = \PhysicalDeviceRayTracingPipelineFeaturesKHR{rayTraversalPrimitiveCulling} -> rayTraversalPrimitiveCulling
          , enableFeature = \PhysicalDeviceRayTracingPipelineFeaturesKHR{..} -> PhysicalDeviceRayTracingPipelineFeaturesKHR{rayTraversalPrimitiveCulling = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_RAY_TRACING_PIPELINE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "RayCullMaskKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "rayTracingMaintenance1"
          , checkFeature = \PhysicalDeviceRayTracingMaintenance1FeaturesKHR{rayTracingMaintenance1} -> rayTracingMaintenance1
          , enableFeature = \PhysicalDeviceRayTracingMaintenance1FeaturesKHR{..} -> PhysicalDeviceRayTracingMaintenance1FeaturesKHR{rayTracingMaintenance1 = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_RAY_TRACING_MAINTENANCE_1_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "RayTracingNV" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_RAY_TRACING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "RayTracingMotionBlurNV" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "rayTracingMotionBlur"
          , checkFeature = \PhysicalDeviceRayTracingMotionBlurFeaturesNV{rayTracingMotionBlur} -> rayTracingMotionBlur
          , enableFeature = \PhysicalDeviceRayTracingMotionBlurFeaturesNV{..} -> PhysicalDeviceRayTracingMotionBlurFeaturesNV{rayTracingMotionBlur = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_RAY_TRACING_MOTION_BLUR_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "TransformFeedback" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "transformFeedback"
          , checkFeature = \PhysicalDeviceTransformFeedbackFeaturesEXT{transformFeedback} -> transformFeedback
          , enableFeature = \PhysicalDeviceTransformFeedbackFeaturesEXT{..} -> PhysicalDeviceTransformFeedbackFeaturesEXT{transformFeedback = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_TRANSFORM_FEEDBACK_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "GeometryStreams" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "geometryStreams"
          , checkFeature = \PhysicalDeviceTransformFeedbackFeaturesEXT{geometryStreams} -> geometryStreams
          , enableFeature = \PhysicalDeviceTransformFeedbackFeaturesEXT{..} -> PhysicalDeviceTransformFeedbackFeaturesEXT{geometryStreams = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_TRANSFORM_FEEDBACK_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "FragmentDensityEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "fragmentDensityMap"
          , checkFeature = \PhysicalDeviceFragmentDensityMapFeaturesEXT{fragmentDensityMap} -> fragmentDensityMap
          , enableFeature = \PhysicalDeviceFragmentDensityMapFeaturesEXT{..} -> PhysicalDeviceFragmentDensityMapFeaturesEXT{fragmentDensityMap = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_FRAGMENT_DENSITY_MAP_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "PhysicalStorageBufferAddresses" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 2 0]
      [ RequireDeviceFeature
          { featureName = "bufferDeviceAddress"
          , checkFeature = \PhysicalDeviceVulkan12Features{bufferDeviceAddress} -> bufferDeviceAddress
          , enableFeature = \PhysicalDeviceVulkan12Features{..} -> PhysicalDeviceVulkan12Features{bufferDeviceAddress = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 2 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_BUFFER_DEVICE_ADDRESS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "CooperativeMatrixNV" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "cooperativeMatrix"
          , checkFeature = \PhysicalDeviceCooperativeMatrixFeaturesNV{cooperativeMatrix} -> cooperativeMatrix
          , enableFeature = \PhysicalDeviceCooperativeMatrixFeaturesNV{..} -> PhysicalDeviceCooperativeMatrixFeaturesNV{cooperativeMatrix = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_COOPERATIVE_MATRIX_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "IntegerFunctions2INTEL" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderIntegerFunctions2"
          , checkFeature = \PhysicalDeviceShaderIntegerFunctions2FeaturesINTEL{shaderIntegerFunctions2} -> shaderIntegerFunctions2
          , enableFeature = \_ -> PhysicalDeviceShaderIntegerFunctions2FeaturesINTEL{shaderIntegerFunctions2 = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = INTEL_SHADER_INTEGER_FUNCTIONS_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ShaderSMBuiltinsNV" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderSMBuiltins"
          , checkFeature = \PhysicalDeviceShaderSMBuiltinsFeaturesNV{shaderSMBuiltins} -> shaderSMBuiltins
          , enableFeature = \_ -> PhysicalDeviceShaderSMBuiltinsFeaturesNV{shaderSMBuiltins = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_SHADER_SM_BUILTINS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "FragmentShaderSampleInterlockEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "fragmentShaderSampleInterlock"
          , checkFeature = \PhysicalDeviceFragmentShaderInterlockFeaturesEXT{fragmentShaderSampleInterlock} -> fragmentShaderSampleInterlock
          , enableFeature = \PhysicalDeviceFragmentShaderInterlockFeaturesEXT{..} -> PhysicalDeviceFragmentShaderInterlockFeaturesEXT{fragmentShaderSampleInterlock = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_FRAGMENT_SHADER_INTERLOCK_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "FragmentShaderPixelInterlockEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "fragmentShaderPixelInterlock"
          , checkFeature = \PhysicalDeviceFragmentShaderInterlockFeaturesEXT{fragmentShaderPixelInterlock} -> fragmentShaderPixelInterlock
          , enableFeature = \PhysicalDeviceFragmentShaderInterlockFeaturesEXT{..} -> PhysicalDeviceFragmentShaderInterlockFeaturesEXT{fragmentShaderPixelInterlock = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_FRAGMENT_SHADER_INTERLOCK_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "FragmentShaderShadingRateInterlockEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "fragmentShaderShadingRateInterlock"
          , checkFeature = \PhysicalDeviceFragmentShaderInterlockFeaturesEXT{fragmentShaderShadingRateInterlock} -> fragmentShaderShadingRateInterlock
          , enableFeature = \PhysicalDeviceFragmentShaderInterlockFeaturesEXT{..} -> PhysicalDeviceFragmentShaderInterlockFeaturesEXT{fragmentShaderShadingRateInterlock = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_FRAGMENT_SHADER_INTERLOCK_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "DemoteToHelperInvocation" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 3 0]
      [ RequireDeviceFeature
          { featureName = "shaderDemoteToHelperInvocation"
          , checkFeature = \PhysicalDeviceVulkan13Features{shaderDemoteToHelperInvocation} -> shaderDemoteToHelperInvocation
          , enableFeature = \PhysicalDeviceVulkan13Features{..} -> PhysicalDeviceVulkan13Features{shaderDemoteToHelperInvocation = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 3 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_DEMOTE_TO_HELPER_INVOCATION_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "FragmentShadingRateKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "pipelineFragmentShadingRate"
          , checkFeature = \PhysicalDeviceFragmentShadingRateFeaturesKHR{pipelineFragmentShadingRate} -> pipelineFragmentShadingRate
          , enableFeature = \PhysicalDeviceFragmentShadingRateFeaturesKHR{..} -> PhysicalDeviceFragmentShadingRateFeaturesKHR{pipelineFragmentShadingRate = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_FRAGMENT_SHADING_RATE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "WorkgroupMemoryExplicitLayoutKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "workgroupMemoryExplicitLayout"
          , checkFeature = \PhysicalDeviceWorkgroupMemoryExplicitLayoutFeaturesKHR{workgroupMemoryExplicitLayout} -> workgroupMemoryExplicitLayout
          , enableFeature = \PhysicalDeviceWorkgroupMemoryExplicitLayoutFeaturesKHR{..} -> PhysicalDeviceWorkgroupMemoryExplicitLayoutFeaturesKHR{workgroupMemoryExplicitLayout = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_WORKGROUP_MEMORY_EXPLICIT_LAYOUT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "WorkgroupMemoryExplicitLayout8BitAccessKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "workgroupMemoryExplicitLayout8BitAccess"
          , checkFeature = \PhysicalDeviceWorkgroupMemoryExplicitLayoutFeaturesKHR{workgroupMemoryExplicitLayout8BitAccess} -> workgroupMemoryExplicitLayout8BitAccess
          , enableFeature = \PhysicalDeviceWorkgroupMemoryExplicitLayoutFeaturesKHR{..} -> PhysicalDeviceWorkgroupMemoryExplicitLayoutFeaturesKHR{workgroupMemoryExplicitLayout8BitAccess = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_WORKGROUP_MEMORY_EXPLICIT_LAYOUT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "WorkgroupMemoryExplicitLayout16BitAccessKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "workgroupMemoryExplicitLayout16BitAccess"
          , checkFeature = \PhysicalDeviceWorkgroupMemoryExplicitLayoutFeaturesKHR{workgroupMemoryExplicitLayout16BitAccess} -> workgroupMemoryExplicitLayout16BitAccess
          , enableFeature = \PhysicalDeviceWorkgroupMemoryExplicitLayoutFeaturesKHR{..} -> PhysicalDeviceWorkgroupMemoryExplicitLayoutFeaturesKHR{workgroupMemoryExplicitLayout16BitAccess = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_WORKGROUP_MEMORY_EXPLICIT_LAYOUT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "DotProductInputAll" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 3 0]
      [ RequireDeviceFeature
          { featureName = "shaderIntegerDotProduct"
          , checkFeature = \PhysicalDeviceVulkan13Features{shaderIntegerDotProduct} -> shaderIntegerDotProduct
          , enableFeature = \PhysicalDeviceVulkan13Features{..} -> PhysicalDeviceVulkan13Features{shaderIntegerDotProduct = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 3 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_INTEGER_DOT_PRODUCT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "DotProductInput4x8Bit" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 3 0]
      [ RequireDeviceFeature
          { featureName = "shaderIntegerDotProduct"
          , checkFeature = \PhysicalDeviceVulkan13Features{shaderIntegerDotProduct} -> shaderIntegerDotProduct
          , enableFeature = \PhysicalDeviceVulkan13Features{..} -> PhysicalDeviceVulkan13Features{shaderIntegerDotProduct = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 3 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_INTEGER_DOT_PRODUCT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "DotProductInput4x8BitPacked" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 3 0]
      [ RequireDeviceFeature
          { featureName = "shaderIntegerDotProduct"
          , checkFeature = \PhysicalDeviceVulkan13Features{shaderIntegerDotProduct} -> shaderIntegerDotProduct
          , enableFeature = \PhysicalDeviceVulkan13Features{..} -> PhysicalDeviceVulkan13Features{shaderIntegerDotProduct = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 3 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_INTEGER_DOT_PRODUCT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "DotProduct" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 3 0]
      [ RequireDeviceFeature
          { featureName = "shaderIntegerDotProduct"
          , checkFeature = \PhysicalDeviceVulkan13Features{shaderIntegerDotProduct} -> shaderIntegerDotProduct
          , enableFeature = \PhysicalDeviceVulkan13Features{..} -> PhysicalDeviceVulkan13Features{shaderIntegerDotProduct = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 3 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_INTEGER_DOT_PRODUCT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "FragmentBarycentricKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "fragmentShaderBarycentric"
          , checkFeature = \PhysicalDeviceFragmentShaderBarycentricFeaturesKHR{fragmentShaderBarycentric} -> fragmentShaderBarycentric
          , enableFeature = \_ -> PhysicalDeviceFragmentShaderBarycentricFeaturesKHR{fragmentShaderBarycentric = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_FRAGMENT_SHADER_BARYCENTRIC_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "TextureSampleWeightedQCOM" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "textureSampleWeighted"
          , checkFeature = \PhysicalDeviceImageProcessingFeaturesQCOM{textureSampleWeighted} -> textureSampleWeighted
          , enableFeature = \PhysicalDeviceImageProcessingFeaturesQCOM{..} -> PhysicalDeviceImageProcessingFeaturesQCOM{textureSampleWeighted = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = QCOM_IMAGE_PROCESSING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "TextureBoxFilterQCOM" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "textureBoxFilter"
          , checkFeature = \PhysicalDeviceImageProcessingFeaturesQCOM{textureBoxFilter} -> textureBoxFilter
          , enableFeature = \PhysicalDeviceImageProcessingFeaturesQCOM{..} -> PhysicalDeviceImageProcessingFeaturesQCOM{textureBoxFilter = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = QCOM_IMAGE_PROCESSING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "TextureBlockMatchQCOM" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "textureBlockMatch"
          , checkFeature = \PhysicalDeviceImageProcessingFeaturesQCOM{textureBlockMatch} -> textureBlockMatch
          , enableFeature = \PhysicalDeviceImageProcessingFeaturesQCOM{..} -> PhysicalDeviceImageProcessingFeaturesQCOM{textureBlockMatch = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = QCOM_IMAGE_PROCESSING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "TextureBlockMatch2QCOM" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "textureBlockMatch2"
          , checkFeature = \PhysicalDeviceImageProcessing2FeaturesQCOM{textureBlockMatch2} -> textureBlockMatch2
          , enableFeature = \_ -> PhysicalDeviceImageProcessing2FeaturesQCOM{textureBlockMatch2 = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = QCOM_IMAGE_PROCESSING_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ImageGatherLinearQCOM" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "imageGatherLinear"
          , checkFeature = \PhysicalDeviceImageProcessing3FeaturesQCOM{imageGatherLinear} -> imageGatherLinear
          , enableFeature = \PhysicalDeviceImageProcessing3FeaturesQCOM{..} -> PhysicalDeviceImageProcessing3FeaturesQCOM{imageGatherLinear = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = QCOM_IMAGE_PROCESSING_3_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ImageGatherExtendedModesQCOM" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "imageGatherExtendedModes"
          , checkFeature = \PhysicalDeviceImageProcessing3FeaturesQCOM{imageGatherExtendedModes} -> imageGatherExtendedModes
          , enableFeature = \PhysicalDeviceImageProcessing3FeaturesQCOM{..} -> PhysicalDeviceImageProcessing3FeaturesQCOM{imageGatherExtendedModes = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = QCOM_IMAGE_PROCESSING_3_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "MeshShadingEXT" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_MESH_SHADER_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "RayTracingOpacityMicromapKHR" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_OPACITY_MICROMAP_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "RayTracingOpacityMicromapExecutionModeKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "micromap"
          , checkFeature = \PhysicalDeviceOpacityMicromapFeaturesKHR{micromap} -> micromap
          , enableFeature = \_ -> PhysicalDeviceOpacityMicromapFeaturesKHR{micromap = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_OPACITY_MICROMAP_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "CoreBuiltinsARM" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderCoreBuiltins"
          , checkFeature = \PhysicalDeviceShaderCoreBuiltinsFeaturesARM{shaderCoreBuiltins} -> shaderCoreBuiltins
          , enableFeature = \_ -> PhysicalDeviceShaderCoreBuiltinsFeaturesARM{shaderCoreBuiltins = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = ARM_SHADER_CORE_BUILTINS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ShaderInvocationReorderNV" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_RAY_TRACING_INVOCATION_REORDER_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ClusterCullingShadingHUAWEI" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "clustercullingShader"
          , checkFeature = \PhysicalDeviceClusterCullingShaderFeaturesHUAWEI{clustercullingShader} -> clustercullingShader
          , enableFeature = \PhysicalDeviceClusterCullingShaderFeaturesHUAWEI{..} -> PhysicalDeviceClusterCullingShaderFeaturesHUAWEI{clustercullingShader = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = HUAWEI_CLUSTER_CULLING_SHADER_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "RayTracingPositionFetchKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "rayTracingPositionFetch"
          , checkFeature = \PhysicalDeviceRayTracingPositionFetchFeaturesKHR{rayTracingPositionFetch} -> rayTracingPositionFetch
          , enableFeature = \_ -> PhysicalDeviceRayTracingPositionFetchFeaturesKHR{rayTracingPositionFetch = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_RAY_TRACING_POSITION_FETCH_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "RayQueryPositionFetchKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "rayTracingPositionFetch"
          , checkFeature = \PhysicalDeviceRayTracingPositionFetchFeaturesKHR{rayTracingPositionFetch} -> rayTracingPositionFetch
          , enableFeature = \_ -> PhysicalDeviceRayTracingPositionFetchFeaturesKHR{rayTracingPositionFetch = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_RAY_TRACING_POSITION_FETCH_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "TileImageColorReadAccessEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderTileImageColorReadAccess"
          , checkFeature = \PhysicalDeviceShaderTileImageFeaturesEXT{shaderTileImageColorReadAccess} -> shaderTileImageColorReadAccess
          , enableFeature = \PhysicalDeviceShaderTileImageFeaturesEXT{..} -> PhysicalDeviceShaderTileImageFeaturesEXT{shaderTileImageColorReadAccess = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_TILE_IMAGE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "TileImageDepthReadAccessEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderTileImageDepthReadAccess"
          , checkFeature = \PhysicalDeviceShaderTileImageFeaturesEXT{shaderTileImageDepthReadAccess} -> shaderTileImageDepthReadAccess
          , enableFeature = \PhysicalDeviceShaderTileImageFeaturesEXT{..} -> PhysicalDeviceShaderTileImageFeaturesEXT{shaderTileImageDepthReadAccess = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_TILE_IMAGE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "TileImageStencilReadAccessEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderTileImageStencilReadAccess"
          , checkFeature = \PhysicalDeviceShaderTileImageFeaturesEXT{shaderTileImageStencilReadAccess} -> shaderTileImageStencilReadAccess
          , enableFeature = \PhysicalDeviceShaderTileImageFeaturesEXT{..} -> PhysicalDeviceShaderTileImageFeaturesEXT{shaderTileImageStencilReadAccess = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_TILE_IMAGE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "CooperativeMatrixKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "cooperativeMatrix"
          , checkFeature = \PhysicalDeviceCooperativeMatrixFeaturesKHR{cooperativeMatrix} -> cooperativeMatrix
          , enableFeature = \PhysicalDeviceCooperativeMatrixFeaturesKHR{..} -> PhysicalDeviceCooperativeMatrixFeaturesKHR{cooperativeMatrix = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_COOPERATIVE_MATRIX_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "CooperativeMatrixConversionQCOM" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "cooperativeMatrixConversion"
          , checkFeature = \PhysicalDeviceCooperativeMatrixConversionFeaturesQCOM{cooperativeMatrixConversion} -> cooperativeMatrixConversion
          , enableFeature = \_ -> PhysicalDeviceCooperativeMatrixConversionFeaturesQCOM{cooperativeMatrixConversion = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = QCOM_COOPERATIVE_MATRIX_CONVERSION_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ShaderEnqueueAMDX" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderEnqueue"
          , checkFeature = \PhysicalDeviceShaderEnqueueFeaturesAMDX{shaderEnqueue} -> shaderEnqueue
          , enableFeature = \PhysicalDeviceShaderEnqueueFeaturesAMDX{..} -> PhysicalDeviceShaderEnqueueFeaturesAMDX{shaderEnqueue = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = AMDX_SHADER_ENQUEUE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "GroupNonUniformRotateKHR" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 4 0]
      [ RequireDeviceFeature
          { featureName = "shaderSubgroupRotate"
          , checkFeature = \PhysicalDeviceVulkan14Features{shaderSubgroupRotate} -> shaderSubgroupRotate
          , enableFeature = \PhysicalDeviceVulkan14Features{..} -> PhysicalDeviceVulkan14Features{shaderSubgroupRotate = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 4 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_SUBGROUP_ROTATE_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ExpectAssumeKHR" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 4 0]
      [ RequireDeviceFeature
          { featureName = "shaderExpectAssume"
          , checkFeature = \PhysicalDeviceVulkan14Features{shaderExpectAssume} -> shaderExpectAssume
          , enableFeature = \PhysicalDeviceVulkan14Features{..} -> PhysicalDeviceVulkan14Features{shaderExpectAssume = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 4 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_EXPECT_ASSUME_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "FloatControls2" ->
    (,)
      [RequireInstanceVersion $ MAKE_API_VERSION 1 4 0]
      [ RequireDeviceFeature
          { featureName = "shaderFloatControls2"
          , checkFeature = \PhysicalDeviceVulkan14Features{shaderFloatControls2} -> shaderFloatControls2
          , enableFeature = \PhysicalDeviceVulkan14Features{..} -> PhysicalDeviceVulkan14Features{shaderFloatControls2 = True, ..}
          }
      , RequireDeviceVersion $ MAKE_API_VERSION 1 4 0
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_FLOAT_CONTROLS_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "QuadControlKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderQuadControl"
          , checkFeature = \PhysicalDeviceShaderQuadControlFeaturesKHR{shaderQuadControl} -> shaderQuadControl
          , enableFeature = \_ -> PhysicalDeviceShaderQuadControlFeaturesKHR{shaderQuadControl = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_QUAD_CONTROL_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "BFloat16TypeKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderBFloat16Type"
          , checkFeature = \PhysicalDeviceShaderBfloat16FeaturesKHR{shaderBFloat16Type} -> shaderBFloat16Type
          , enableFeature = \PhysicalDeviceShaderBfloat16FeaturesKHR{..} -> PhysicalDeviceShaderBfloat16FeaturesKHR{shaderBFloat16Type = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_BFLOAT16_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "BFloat16DotProductKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderBFloat16DotProduct"
          , checkFeature = \PhysicalDeviceShaderBfloat16FeaturesKHR{shaderBFloat16DotProduct} -> shaderBFloat16DotProduct
          , enableFeature = \PhysicalDeviceShaderBfloat16FeaturesKHR{..} -> PhysicalDeviceShaderBfloat16FeaturesKHR{shaderBFloat16DotProduct = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_BFLOAT16_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "BFloat16CooperativeMatrixKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderBFloat16CooperativeMatrix"
          , checkFeature = \PhysicalDeviceShaderBfloat16FeaturesKHR{shaderBFloat16CooperativeMatrix} -> shaderBFloat16CooperativeMatrix
          , enableFeature = \PhysicalDeviceShaderBfloat16FeaturesKHR{..} -> PhysicalDeviceShaderBfloat16FeaturesKHR{shaderBFloat16CooperativeMatrix = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_BFLOAT16_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "RawAccessChainsNV" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderRawAccessChains"
          , checkFeature = \PhysicalDeviceRawAccessChainsFeaturesNV{shaderRawAccessChains} -> shaderRawAccessChains
          , enableFeature = \_ -> PhysicalDeviceRawAccessChainsFeaturesNV{shaderRawAccessChains = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_RAW_ACCESS_CHAINS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ReplicatedCompositesEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderReplicatedComposites"
          , checkFeature = \PhysicalDeviceShaderReplicatedCompositesFeaturesEXT{shaderReplicatedComposites} -> shaderReplicatedComposites
          , enableFeature = \_ -> PhysicalDeviceShaderReplicatedCompositesFeaturesEXT{shaderReplicatedComposites = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_REPLICATED_COMPOSITES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "TensorAddressingNV" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "cooperativeMatrixTensorAddressing"
          , checkFeature = \PhysicalDeviceCooperativeMatrix2FeaturesNV{cooperativeMatrixTensorAddressing} -> cooperativeMatrixTensorAddressing
          , enableFeature = \PhysicalDeviceCooperativeMatrix2FeaturesNV{..} -> PhysicalDeviceCooperativeMatrix2FeaturesNV{cooperativeMatrixTensorAddressing = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_COOPERATIVE_MATRIX_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "CooperativeMatrixConversionsNV" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "cooperativeMatrixConversions"
          , checkFeature = \PhysicalDeviceCooperativeMatrix2FeaturesNV{cooperativeMatrixConversions} -> cooperativeMatrixConversions
          , enableFeature = \PhysicalDeviceCooperativeMatrix2FeaturesNV{..} -> PhysicalDeviceCooperativeMatrix2FeaturesNV{cooperativeMatrixConversions = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_COOPERATIVE_MATRIX_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "CooperativeMatrixTensorAddressingNV" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "cooperativeMatrixTensorAddressing"
          , checkFeature = \PhysicalDeviceCooperativeMatrix2FeaturesNV{cooperativeMatrixTensorAddressing} -> cooperativeMatrixTensorAddressing
          , enableFeature = \PhysicalDeviceCooperativeMatrix2FeaturesNV{..} -> PhysicalDeviceCooperativeMatrix2FeaturesNV{cooperativeMatrixTensorAddressing = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_COOPERATIVE_MATRIX_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "CooperativeMatrixBlockLoadsNV" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "cooperativeMatrixBlockLoads"
          , checkFeature = \PhysicalDeviceCooperativeMatrix2FeaturesNV{cooperativeMatrixBlockLoads} -> cooperativeMatrixBlockLoads
          , enableFeature = \PhysicalDeviceCooperativeMatrix2FeaturesNV{..} -> PhysicalDeviceCooperativeMatrix2FeaturesNV{cooperativeMatrixBlockLoads = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_COOPERATIVE_MATRIX_2_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "CooperativeMatrixDecodeVectorNV" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "cooperativeMatrixDecodeVector"
          , checkFeature = \PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV{cooperativeMatrixDecodeVector} -> cooperativeMatrixDecodeVector
          , enableFeature = \_ -> PhysicalDeviceCooperativeMatrixDecodeVectorFeaturesNV{cooperativeMatrixDecodeVector = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_COOPERATIVE_MATRIX_DECODE_VECTOR_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "RayTracingSpheresGeometryNV" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "spheres"
          , checkFeature = \PhysicalDeviceRayTracingLinearSweptSpheresFeaturesNV{spheres} -> spheres
          , enableFeature = \PhysicalDeviceRayTracingLinearSweptSpheresFeaturesNV{..} -> PhysicalDeviceRayTracingLinearSweptSpheresFeaturesNV{spheres = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_RAY_TRACING_LINEAR_SWEPT_SPHERES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "RayTracingLinearSweptSpheresGeometryNV" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "linearSweptSpheres"
          , checkFeature = \PhysicalDeviceRayTracingLinearSweptSpheresFeaturesNV{linearSweptSpheres} -> linearSweptSpheres
          , enableFeature = \PhysicalDeviceRayTracingLinearSweptSpheresFeaturesNV{..} -> PhysicalDeviceRayTracingLinearSweptSpheresFeaturesNV{linearSweptSpheres = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_RAY_TRACING_LINEAR_SWEPT_SPHERES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "RayTracingClusterAccelerationStructureNV" -> (,) [] []
  "CooperativeVectorNV" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "cooperativeVector"
          , checkFeature = \PhysicalDeviceCooperativeVectorFeaturesNV{cooperativeVector} -> cooperativeVector
          , enableFeature = \PhysicalDeviceCooperativeVectorFeaturesNV{..} -> PhysicalDeviceCooperativeVectorFeaturesNV{cooperativeVector = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_COOPERATIVE_VECTOR_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "CooperativeVectorTrainingNV" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "cooperativeVectorTraining"
          , checkFeature = \PhysicalDeviceCooperativeVectorFeaturesNV{cooperativeVectorTraining} -> cooperativeVectorTraining
          , enableFeature = \PhysicalDeviceCooperativeVectorFeaturesNV{..} -> PhysicalDeviceCooperativeVectorFeaturesNV{cooperativeVectorTraining = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_COOPERATIVE_VECTOR_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "PushConstantBanksNV" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "pushConstantBank"
          , checkFeature = \PhysicalDevicePushConstantBankFeaturesNV{pushConstantBank} -> pushConstantBank
          , enableFeature = \_ -> PhysicalDevicePushConstantBankFeaturesNV{pushConstantBank = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = NV_PUSH_CONSTANT_BANK_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ShaderInvocationReorderEXT" ->
    (,)
      []
      [ RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_RAY_TRACING_INVOCATION_REORDER_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "TileShadingQCOM" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "tileShading"
          , checkFeature = \PhysicalDeviceTileShadingFeaturesQCOM{tileShading} -> tileShading
          , enableFeature = \PhysicalDeviceTileShadingFeaturesQCOM{..} -> PhysicalDeviceTileShadingFeaturesQCOM{tileShading = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = QCOM_TILE_SHADING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "SplitBarrierEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderSplitBarrier"
          , checkFeature = \PhysicalDeviceShaderSplitBarrierFeaturesEXT{shaderSplitBarrier} -> shaderSplitBarrier
          , enableFeature = \_ -> PhysicalDeviceShaderSplitBarrierFeaturesEXT{shaderSplitBarrier = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_SPLIT_BARRIER_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "MultipleWaitQueuesQCOM" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderMultipleWaitQueues"
          , checkFeature = \PhysicalDeviceShaderMultipleWaitQueuesFeaturesQCOM{shaderMultipleWaitQueues} -> shaderMultipleWaitQueues
          , enableFeature = \_ -> PhysicalDeviceShaderMultipleWaitQueuesFeaturesQCOM{shaderMultipleWaitQueues = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = QCOM_SHADER_MULTIPLE_WAIT_QUEUES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "TensorsARM" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderTensorAccess"
          , checkFeature = \PhysicalDeviceTensorFeaturesARM{shaderTensorAccess} -> shaderTensorAccess
          , enableFeature = \PhysicalDeviceTensorFeaturesARM{..} -> PhysicalDeviceTensorFeaturesARM{shaderTensorAccess = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = ARM_TENSORS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "StorageTensorArrayDynamicIndexingARM" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderStorageTensorArrayDynamicIndexing"
          , checkFeature = \PhysicalDeviceTensorFeaturesARM{shaderStorageTensorArrayDynamicIndexing} -> shaderStorageTensorArrayDynamicIndexing
          , enableFeature = \PhysicalDeviceTensorFeaturesARM{..} -> PhysicalDeviceTensorFeaturesARM{shaderStorageTensorArrayDynamicIndexing = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = ARM_TENSORS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "StorageTensorArrayNonUniformIndexingARM" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderStorageTensorArrayNonUniformIndexing"
          , checkFeature = \PhysicalDeviceTensorFeaturesARM{shaderStorageTensorArrayNonUniformIndexing} -> shaderStorageTensorArrayNonUniformIndexing
          , enableFeature = \PhysicalDeviceTensorFeaturesARM{..} -> PhysicalDeviceTensorFeaturesARM{shaderStorageTensorArrayNonUniformIndexing = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = ARM_TENSORS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "Float8EXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderFloat8"
          , checkFeature = \PhysicalDeviceShaderFloat8FeaturesEXT{shaderFloat8} -> shaderFloat8
          , enableFeature = \PhysicalDeviceShaderFloat8FeaturesEXT{..} -> PhysicalDeviceShaderFloat8FeaturesEXT{shaderFloat8 = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_FLOAT8_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "Float8CooperativeMatrixEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderFloat8CooperativeMatrix"
          , checkFeature = \PhysicalDeviceShaderFloat8FeaturesEXT{shaderFloat8CooperativeMatrix} -> shaderFloat8CooperativeMatrix
          , enableFeature = \PhysicalDeviceShaderFloat8FeaturesEXT{..} -> PhysicalDeviceShaderFloat8FeaturesEXT{shaderFloat8CooperativeMatrix = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_FLOAT8_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "GraphARM" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "dataGraph"
          , checkFeature = \PhysicalDeviceDataGraphFeaturesARM{dataGraph} -> dataGraph
          , enableFeature = \PhysicalDeviceDataGraphFeaturesARM{..} -> PhysicalDeviceDataGraphFeaturesARM{dataGraph = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = ARM_DATA_GRAPH_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "UntypedPointersKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderUntypedPointers"
          , checkFeature = \PhysicalDeviceShaderUntypedPointersFeaturesKHR{shaderUntypedPointers} -> shaderUntypedPointers
          , enableFeature = \_ -> PhysicalDeviceShaderUntypedPointersFeaturesKHR{shaderUntypedPointers = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_UNTYPED_POINTERS_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "FMAKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderFmaFloat16"
          , checkFeature = \PhysicalDeviceShaderFmaFeaturesKHR{shaderFmaFloat16} -> shaderFmaFloat16
          , enableFeature = \PhysicalDeviceShaderFmaFeaturesKHR{..} -> PhysicalDeviceShaderFmaFeaturesKHR{shaderFmaFloat16 = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_FMA_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "Shader64BitIndexingEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shader64BitIndexing"
          , checkFeature = \PhysicalDeviceShader64BitIndexingFeaturesEXT{shader64BitIndexing} -> shader64BitIndexing
          , enableFeature = \_ -> PhysicalDeviceShader64BitIndexingFeaturesEXT{shader64BitIndexing = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_64BIT_INDEXING_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "LongVectorEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "longVector"
          , checkFeature = \PhysicalDeviceShaderLongVectorFeaturesEXT{longVector} -> longVector
          , enableFeature = \_ -> PhysicalDeviceShaderLongVectorFeaturesEXT{longVector = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_LONG_VECTOR_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "DescriptorHeapEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "descriptorHeap"
          , checkFeature = \PhysicalDeviceDescriptorHeapFeaturesEXT{descriptorHeap} -> descriptorHeap
          , enableFeature = \PhysicalDeviceDescriptorHeapFeaturesEXT{..} -> PhysicalDeviceDescriptorHeapFeaturesEXT{descriptorHeap = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_DESCRIPTOR_HEAP_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "DotProductFloat16AccFloat32VALVE" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderMixedFloatDotProductFloat16AccFloat32"
          , checkFeature = \PhysicalDeviceShaderMixedFloatDotProductFeaturesVALVE{shaderMixedFloatDotProductFloat16AccFloat32} -> shaderMixedFloatDotProductFloat16AccFloat32
          , enableFeature = \PhysicalDeviceShaderMixedFloatDotProductFeaturesVALVE{..} -> PhysicalDeviceShaderMixedFloatDotProductFeaturesVALVE{shaderMixedFloatDotProductFloat16AccFloat32 = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = VALVE_SHADER_MIXED_FLOAT_DOT_PRODUCT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "DotProductFloat16AccFloat16VALVE" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderMixedFloatDotProductFloat16AccFloat16"
          , checkFeature = \PhysicalDeviceShaderMixedFloatDotProductFeaturesVALVE{shaderMixedFloatDotProductFloat16AccFloat16} -> shaderMixedFloatDotProductFloat16AccFloat16
          , enableFeature = \PhysicalDeviceShaderMixedFloatDotProductFeaturesVALVE{..} -> PhysicalDeviceShaderMixedFloatDotProductFeaturesVALVE{shaderMixedFloatDotProductFloat16AccFloat16 = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = VALVE_SHADER_MIXED_FLOAT_DOT_PRODUCT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "DotProductBFloat16AccVALVE" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderMixedFloatDotProductBFloat16Acc"
          , checkFeature = \PhysicalDeviceShaderMixedFloatDotProductFeaturesVALVE{shaderMixedFloatDotProductBFloat16Acc} -> shaderMixedFloatDotProductBFloat16Acc
          , enableFeature = \PhysicalDeviceShaderMixedFloatDotProductFeaturesVALVE{..} -> PhysicalDeviceShaderMixedFloatDotProductFeaturesVALVE{shaderMixedFloatDotProductBFloat16Acc = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = VALVE_SHADER_MIXED_FLOAT_DOT_PRODUCT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "DotProductFloat8AccFloat32VALVE" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderMixedFloatDotProductFloat8AccFloat32"
          , checkFeature = \PhysicalDeviceShaderMixedFloatDotProductFeaturesVALVE{shaderMixedFloatDotProductFloat8AccFloat32} -> shaderMixedFloatDotProductFloat8AccFloat32
          , enableFeature = \PhysicalDeviceShaderMixedFloatDotProductFeaturesVALVE{..} -> PhysicalDeviceShaderMixedFloatDotProductFeaturesVALVE{shaderMixedFloatDotProductFloat8AccFloat32 = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = VALVE_SHADER_MIXED_FLOAT_DOT_PRODUCT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "ConstantDataKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderConstantData"
          , checkFeature = \PhysicalDeviceShaderConstantDataFeaturesKHR{shaderConstantData} -> shaderConstantData
          , enableFeature = \_ -> PhysicalDeviceShaderConstantDataFeaturesKHR{shaderConstantData = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_CONSTANT_DATA_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "AbortKHR" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderAbort"
          , checkFeature = \PhysicalDeviceShaderAbortFeaturesKHR{shaderAbort} -> shaderAbort
          , enableFeature = \_ -> PhysicalDeviceShaderAbortFeaturesKHR{shaderAbort = True}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = KHR_SHADER_ABORT_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "Float4EXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderFloat4"
          , checkFeature = \PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT{shaderFloat4} -> shaderFloat4
          , enableFeature = \PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT{..} -> PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT{shaderFloat4 = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_OCP_MICROSCALING_TYPES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "Float6EXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderFloat6"
          , checkFeature = \PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT{shaderFloat6} -> shaderFloat6
          , enableFeature = \PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT{..} -> PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT{shaderFloat6 = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_OCP_MICROSCALING_TYPES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "Float8UnsignedE8M0EXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderFloat8UnsignedE8M0"
          , checkFeature = \PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT{shaderFloat8UnsignedE8M0} -> shaderFloat8UnsignedE8M0
          , enableFeature = \PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT{..} -> PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT{shaderFloat8UnsignedE8M0 = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_OCP_MICROSCALING_TYPES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "MXInt8EXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderMXInt8"
          , checkFeature = \PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT{shaderMXInt8} -> shaderMXInt8
          , enableFeature = \PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT{..} -> PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT{shaderMXInt8 = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_OCP_MICROSCALING_TYPES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "BitcastExtractEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "shaderFloat4"
          , checkFeature = \PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT{shaderFloat4} -> shaderFloat4
          , enableFeature = \PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT{..} -> PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT{shaderFloat4 = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_SHADER_OCP_MICROSCALING_TYPES_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "CooperativeMatrixReductionsEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "cooperativeMatrixReductions"
          , checkFeature = \PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT{cooperativeMatrixReductions} -> cooperativeMatrixReductions
          , enableFeature = \PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT{..} -> PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT{cooperativeMatrixReductions = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "CooperativeMatrixConversionsEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "cooperativeMatrixConversions"
          , checkFeature = \PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT{cooperativeMatrixConversions} -> cooperativeMatrixConversions
          , enableFeature = \PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT{..} -> PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT{cooperativeMatrixConversions = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "CooperativeMatrixPerElementOperationsEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "cooperativeMatrixPerElementOperations"
          , checkFeature = \PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT{cooperativeMatrixPerElementOperations} -> cooperativeMatrixPerElementOperations
          , enableFeature = \PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT{..} -> PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT{cooperativeMatrixPerElementOperations = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  "CooperativeMatrixGetCoordinateEXT" ->
    (,)
      []
      [ RequireDeviceFeature
          { featureName = "cooperativeMatrixGetCoordinate"
          , checkFeature = \PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT{cooperativeMatrixGetCoordinate} -> cooperativeMatrixGetCoordinate
          , enableFeature = \PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT{..} -> PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT{cooperativeMatrixGetCoordinate = True, ..}
          }
      , RequireDeviceExtension
          { deviceExtensionLayerName = Nothing
          , deviceExtensionName = EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_EXTENSION_NAME
          , deviceExtensionMinVersion = 0
          }
      ]
  _ -> ([], [])
