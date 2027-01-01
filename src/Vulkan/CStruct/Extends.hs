{-# language CPP #-}
-- No documentation found for Chapter "Extends"
module Vulkan.CStruct.Extends  ( BaseOutStructure(..)
                               , BaseInStructure(..)
                               , Extends
                               , PeekChain(..)
                               , PokeChain(..)
                               , Chain
                               , Extendss
                               , SomeStruct(..)
                               , extendSomeStruct
                               , withSomeStruct
                               , withSomeCStruct
                               , peekSomeCStruct
                               , pokeSomeCStruct
                               , forgetExtensions
                               , Extensible(..)
                               , SomeExtension(..)
                               , pattern (::&)
                               , pattern (:&)
                               ) where

import Data.Maybe (fromMaybe)
import Type.Reflection (typeRep)
import Foreign.Marshal.Alloc (allocaBytes)
import GHC.Base (join)
import GHC.IO (throwIO)
import GHC.Ptr (castPtr)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import Control.Monad.Trans.Class (lift)
import Control.Monad.Trans.Cont (evalContT)
import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (FromCStruct(..))
import Vulkan.CStruct (ToCStruct)
import Vulkan.CStruct (ToCStruct(..))
import Vulkan.Zero (Zero(..))
import Data.Proxy (Proxy(Proxy))
import Data.Typeable (Typeable)
import Foreign.Storable (Storable)
import Foreign.Storable (Storable(peek))
import Foreign.Storable (Storable(poke))
import qualified Foreign.Storable (Storable(..))
import GHC.Generics (Generic)
import GHC.IO.Exception (IOErrorType(..))
import GHC.IO.Exception (IOException(..))
import Foreign.Ptr (Ptr)
import GHC.TypeLits (ErrorMessage(..))
import GHC.TypeLits (TypeError)
import Data.Kind (Constraint)
import Data.Kind (Type)
import Control.Monad.Trans.Cont (ContT(..))
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_device_address_commands (AccelerationStructureCreateInfo2KHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_acceleration_structure (AccelerationStructureCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_acceleration_structure (AccelerationStructureGeometryKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_opacity_micromap (AccelerationStructureGeometryMicromapDataKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_acceleration_structure (AccelerationStructureGeometryTrianglesDataKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_opacity_micromap (AccelerationStructureTrianglesOpacityMicromapEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_opacity_micromap (AccelerationStructureTrianglesOpacityMicromapKHR)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_create_renderpass2 (AttachmentDescription2)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_separate_depth_stencil_layouts (AttachmentDescriptionStencilLayout)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_unified_image_layouts (AttachmentFeedbackLoopInfoEXT)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_create_renderpass2 (AttachmentReference2)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_separate_depth_stencil_layouts (AttachmentReferenceStencilLayout)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_device_groupAndVK_KHR_bind_memory2 (BindBufferMemoryDeviceGroupInfo)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_bind_memory2 (BindBufferMemoryInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance6 (BindDescriptorBufferEmbeddedSamplersInfoEXT)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_maintenance6 (BindDescriptorSetsInfo)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_device_groupAndVK_KHR_bind_memory2 (BindImageMemoryDeviceGroupInfo)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_bind_memory2 (BindImageMemoryInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_swapchain (BindImageMemorySwapchainInfoKHR)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_sampler_ycbcr_conversion (BindImagePlaneMemoryInfo)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_maintenance6 (BindMemoryStatus)
import {-# SOURCE #-} Vulkan.Core10.SparseResourceMemoryManagement (BindSparseInfo)
import {-# SOURCE #-} Vulkan.Core10.Buffer (BufferCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_buffer_device_address (BufferDeviceAddressCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Core10.CommandBufferBuilding (BufferMemoryBarrier)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_synchronization2 (BufferMemoryBarrier2)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_buffer_device_address (BufferOpaqueCaptureAddressCreateInfo)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_maintenance5 (BufferUsageFlags2CreateInfo)
import {-# SOURCE #-} Vulkan.Core10.BufferView (BufferViewCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_calibrated_timestamps (CalibratedTimestampInfoKHR)
import {-# SOURCE #-} Vulkan.Core10.CommandBuffer (CommandBufferBeginInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_conditional_rendering (CommandBufferInheritanceConditionalRenderingInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_descriptor_heap (CommandBufferInheritanceDescriptorHeapInfoEXT)
import {-# SOURCE #-} Vulkan.Core10.CommandBuffer (CommandBufferInheritanceInfo)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_dynamic_rendering (CommandBufferInheritanceRenderingInfo)
import {-# SOURCE #-} Vulkan.Core10.ComputePipeline (ComputePipelineCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_custom_resolve (CustomResolveCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_external_semaphore_win32 (D3D12FenceSubmitInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_debug_report (DebugReportCallbackCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_debug_utils (DebugUtilsMessengerCallbackDataEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_debug_utils (DebugUtilsMessengerCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_debug_utils (DebugUtilsObjectNameInfoEXT)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_synchronization2 (DependencyInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_depth_bias_control (DepthBiasInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_depth_bias_control (DepthBiasRepresentationInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_descriptor_buffer (DescriptorBufferBindingInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_descriptor_buffer (DescriptorBufferBindingPushDescriptorBufferHandleEXT)
import {-# SOURCE #-} Vulkan.Core10.DescriptorSet (DescriptorPoolCreateInfo)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_EXT_inline_uniform_block (DescriptorPoolInlineUniformBlockCreateInfo)
import {-# SOURCE #-} Vulkan.Core10.DescriptorSet (DescriptorSetAllocateInfo)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_EXT_descriptor_indexing (DescriptorSetLayoutBindingFlagsCreateInfo)
import {-# SOURCE #-} Vulkan.Core10.DescriptorSet (DescriptorSetLayoutCreateInfo)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_maintenance3 (DescriptorSetLayoutSupport)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_EXT_descriptor_indexing (DescriptorSetVariableDescriptorCountAllocateInfo)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_EXT_descriptor_indexing (DescriptorSetVariableDescriptorCountLayoutSupport)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_device_address_binding_report (DeviceAddressBindingCallbackDataEXT)
import {-# SOURCE #-} Vulkan.Core10.Device (DeviceCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_device_memory_report (DeviceDeviceMemoryReportCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_device_fault (DeviceFaultDebugInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_shader_abort (DeviceFaultShaderAbortMessageInfoKHR)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_device_group (DeviceGroupBindSparseInfo)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_device_group (DeviceGroupCommandBufferBeginInfo)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_device_group_creation (DeviceGroupDeviceCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_swapchain (DeviceGroupPresentInfoKHR)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_device_group (DeviceGroupRenderPassBeginInfo)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_device_group (DeviceGroupSubmitInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_swapchain (DeviceGroupSwapchainCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_pipeline_binary (DevicePipelineBinaryInternalCacheControlKHR)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_EXT_private_data (DevicePrivateDataCreateInfo)
import {-# SOURCE #-} Vulkan.Core10.Device (DeviceQueueCreateInfo)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_global_priority (DeviceQueueGlobalPriorityCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_display_swapchain (DisplayPresentInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_image_drm_format_modifier (DrmFormatModifierPropertiesList2EXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_image_drm_format_modifier (DrmFormatModifierPropertiesListEXT)
import {-# SOURCE #-} Vulkan.Core10.Event (EventCreateInfo)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_external_fence (ExportFenceCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_external_fence_win32 (ExportFenceWin32HandleInfoKHR)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_external_memory (ExportMemoryAllocateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_external_memory_win32 (ExportMemoryWin32HandleInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_metal_objects (ExportMetalBufferInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_metal_objects (ExportMetalCommandQueueInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_metal_objects (ExportMetalDeviceInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_metal_objects (ExportMetalIOSurfaceInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_metal_objects (ExportMetalObjectCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_metal_objects (ExportMetalObjectsInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_metal_objects (ExportMetalSharedEventInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_metal_objects (ExportMetalTextureInfoEXT)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_external_semaphore (ExportSemaphoreCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_external_semaphore_win32 (ExportSemaphoreWin32HandleInfoKHR)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_external_memory_capabilities (ExternalImageFormatProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_external_memory_acquire_unmodified (ExternalMemoryAcquireUnmodifiedEXT)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_external_memory (ExternalMemoryBufferCreateInfo)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_external_memory (ExternalMemoryImageCreateInfo)
import {-# SOURCE #-} Vulkan.Core10.Fence (FenceCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_filter_cubic (FilterCubicImageViewImageFormatPropertiesEXT)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2 (FormatProperties2)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_format_feature_flags2 (FormatProperties3)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_extended_flags (FormatProperties4KHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_fragment_shading_rate (FragmentShadingRateAttachmentInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_frame_boundary (FrameBoundaryEXT)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_imageless_framebuffer (FramebufferAttachmentImageInfo)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_imageless_framebuffer (FramebufferAttachmentsCreateInfo)
import {-# SOURCE #-} Vulkan.Core10.Pass (FramebufferCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_device_generated_commands (GeneratedCommandsInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_device_generated_commands (GeneratedCommandsMemoryRequirementsInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_device_generated_commands (GeneratedCommandsPipelineInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_device_generated_commands (GeneratedCommandsShaderInfoEXT)
import {-# SOURCE #-} Vulkan.Core10.GraphicsPipeline (GraphicsPipelineCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_graphics_pipeline_library (GraphicsPipelineLibraryCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_EXT_host_image_copy (HostImageCopyDevicePerformanceQuery)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_image_compression_control (ImageCompressionControlEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_image_compression_control (ImageCompressionPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_extended_flags (ImageCreateFlags2CreateInfoKHR)
import {-# SOURCE #-} Vulkan.Core10.Image (ImageCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_image_drm_format_modifier (ImageDrmFormatModifierExplicitCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_image_drm_format_modifier (ImageDrmFormatModifierListCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_image_format_list (ImageFormatListCreateInfo)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2 (ImageFormatProperties2)
import {-# SOURCE #-} Vulkan.Core10.CommandBufferBuilding (ImageMemoryBarrier)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_synchronization2 (ImageMemoryBarrier2)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_get_memory_requirements2 (ImageMemoryRequirementsInfo2)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_sampler_ycbcr_conversion (ImagePlaneMemoryRequirementsInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_extended_flags (ImageStencilUsage2CreateInfoKHR)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_EXT_separate_stencil_usage (ImageStencilUsageCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_swapchain (ImageSwapchainCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_image_tiling_control (ImageTilingControlCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_extended_flags (ImageUsageFlags2CreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_astc_decode_mode (ImageViewASTCDecodeModeEXT)
import {-# SOURCE #-} Vulkan.Core10.ImageView (ImageViewCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_image_view_min_lod (ImageViewMinLodCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_image_sliced_view_of_3d (ImageViewSlicedCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_extended_flags (ImageViewUsage2CreateInfoKHR)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_maintenance2 (ImageViewUsageCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_external_memory_fd (ImportMemoryFdInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_external_memory_host (ImportMemoryHostPointerInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_external_memory_metal (ImportMemoryMetalHandleInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_external_memory_win32 (ImportMemoryWin32HandleInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_metal_objects (ImportMetalBufferInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_metal_objects (ImportMetalIOSurfaceInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_metal_objects (ImportMetalSharedEventInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_metal_objects (ImportMetalTextureInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_device_generated_commands (IndirectCommandsLayoutCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Core10.DeviceInitialization (InstanceCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_layer_settings (LayerSettingsCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_device_group (MemoryAllocateFlagsInfo)
import {-# SOURCE #-} Vulkan.Core10.Memory (MemoryAllocateInfo)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_synchronization2 (MemoryBarrier2)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance8 (MemoryBarrierAccessFlags3KHR)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_dedicated_allocation (MemoryDedicatedAllocateInfo)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_dedicated_allocation (MemoryDedicatedRequirements)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_map_memory2 (MemoryMapInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_map_memory_placed (MemoryMapPlacedInfoEXT)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_buffer_device_address (MemoryOpaqueCaptureAddressAllocateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_memory_priority (MemoryPriorityAllocateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_device_address_commands (MemoryRangeBarriersInfoKHR)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_get_memory_requirements2 (MemoryRequirements2)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_multisampled_render_to_single_sampled (MultisampledRenderToSingleSampledInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_mutable_descriptor_type (MutableDescriptorTypeCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_descriptor_heap (OpaqueCaptureDataCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_descriptor_buffer (OpaqueCaptureDescriptorDataCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_performance_query (PerformanceQuerySubmitInfoKHR)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_16bit_storage (PhysicalDevice16BitStorageFeatures)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_4444_formats (PhysicalDevice4444FormatsFeaturesEXT)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_8bit_storage (PhysicalDevice8BitStorageFeatures)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_astc_decode_mode (PhysicalDeviceASTCDecodeFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_acceleration_structure (PhysicalDeviceAccelerationStructureFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_acceleration_structure (PhysicalDeviceAccelerationStructurePropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_device_address_binding_report (PhysicalDeviceAddressBindingReportFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_attachment_feedback_loop_dynamic_state (PhysicalDeviceAttachmentFeedbackLoopDynamicStateFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_attachment_feedback_loop_layout (PhysicalDeviceAttachmentFeedbackLoopLayoutFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_blend_operation_advanced (PhysicalDeviceBlendOperationAdvancedFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_blend_operation_advanced (PhysicalDeviceBlendOperationAdvancedPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_border_color_swizzle (PhysicalDeviceBorderColorSwizzleFeaturesEXT)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_buffer_device_address (PhysicalDeviceBufferDeviceAddressFeatures)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_buffer_device_address (PhysicalDeviceBufferDeviceAddressFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_color_write_enable (PhysicalDeviceColorWriteEnableFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_compute_shader_derivatives (PhysicalDeviceComputeShaderDerivativesFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_compute_shader_derivatives (PhysicalDeviceComputeShaderDerivativesPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_conditional_rendering (PhysicalDeviceConditionalRenderingFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_conservative_rasterization (PhysicalDeviceConservativeRasterizationPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_cooperative_matrix (PhysicalDeviceCooperativeMatrixFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_cooperative_matrix_maintenance1 (PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_cooperative_matrix (PhysicalDeviceCooperativeMatrixPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_copy_memory_indirect (PhysicalDeviceCopyMemoryIndirectFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_copy_memory_indirect (PhysicalDeviceCopyMemoryIndirectPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_custom_border_color (PhysicalDeviceCustomBorderColorFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_custom_border_color (PhysicalDeviceCustomBorderColorPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_custom_resolve (PhysicalDeviceCustomResolveFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_depth_bias_control (PhysicalDeviceDepthBiasControlFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_depth_clamp_control (PhysicalDeviceDepthClampControlFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_depth_clamp_zero_one (PhysicalDeviceDepthClampZeroOneFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_depth_clip_control (PhysicalDeviceDepthClipControlFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_depth_clip_enable (PhysicalDeviceDepthClipEnableFeaturesEXT)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_depth_stencil_resolve (PhysicalDeviceDepthStencilResolveProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_descriptor_buffer (PhysicalDeviceDescriptorBufferDensityMapPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_descriptor_buffer (PhysicalDeviceDescriptorBufferFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_descriptor_buffer (PhysicalDeviceDescriptorBufferPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_descriptor_heap (PhysicalDeviceDescriptorHeapFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_descriptor_heap (PhysicalDeviceDescriptorHeapPropertiesEXT)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_EXT_descriptor_indexing (PhysicalDeviceDescriptorIndexingFeatures)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_EXT_descriptor_indexing (PhysicalDeviceDescriptorIndexingProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_device_address_commands (PhysicalDeviceDeviceAddressCommandsFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_device_generated_commands (PhysicalDeviceDeviceGeneratedCommandsFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_device_generated_commands (PhysicalDeviceDeviceGeneratedCommandsPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_device_memory_report (PhysicalDeviceDeviceMemoryReportFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_discard_rectangles (PhysicalDeviceDiscardRectanglePropertiesEXT)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_driver_properties (PhysicalDeviceDriverProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_physical_device_drm (PhysicalDeviceDrmPropertiesEXT)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_dynamic_rendering (PhysicalDeviceDynamicRenderingFeatures)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_dynamic_rendering_local_read (PhysicalDeviceDynamicRenderingLocalReadFeatures)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_dynamic_rendering_unused_attachments (PhysicalDeviceDynamicRenderingUnusedAttachmentsFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_extended_dynamic_state2 (PhysicalDeviceExtendedDynamicState2FeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_extended_dynamic_state3 (PhysicalDeviceExtendedDynamicState3FeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_extended_dynamic_state3 (PhysicalDeviceExtendedDynamicState3PropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_extended_dynamic_state (PhysicalDeviceExtendedDynamicStateFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_extended_flags (PhysicalDeviceExtendedFlagsFeaturesKHR)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_external_memory_capabilities (PhysicalDeviceExternalBufferInfo)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_external_memory_capabilities (PhysicalDeviceExternalImageFormatInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_external_memory_host (PhysicalDeviceExternalMemoryHostPropertiesEXT)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_external_semaphore_capabilities (PhysicalDeviceExternalSemaphoreInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_device_fault (PhysicalDeviceFaultFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_device_fault (PhysicalDeviceFaultFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_device_fault (PhysicalDeviceFaultPropertiesKHR)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2 (PhysicalDeviceFeatures2)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_shader_float_controls (PhysicalDeviceFloatControlsProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_fragment_density_map2 (PhysicalDeviceFragmentDensityMap2FeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_fragment_density_map2 (PhysicalDeviceFragmentDensityMap2PropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_fragment_density_map (PhysicalDeviceFragmentDensityMapFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_fragment_density_map_offset (PhysicalDeviceFragmentDensityMapOffsetFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_fragment_density_map_offset (PhysicalDeviceFragmentDensityMapOffsetPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_fragment_density_map (PhysicalDeviceFragmentDensityMapPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_fragment_shader_barycentric (PhysicalDeviceFragmentShaderBarycentricFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_fragment_shader_barycentric (PhysicalDeviceFragmentShaderBarycentricPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_fragment_shader_interlock (PhysicalDeviceFragmentShaderInterlockFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_fragment_shading_rate (PhysicalDeviceFragmentShadingRateFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_fragment_shading_rate (PhysicalDeviceFragmentShadingRatePropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_frame_boundary (PhysicalDeviceFrameBoundaryFeaturesEXT)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_global_priority (PhysicalDeviceGlobalPriorityQueryFeatures)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_graphics_pipeline_library (PhysicalDeviceGraphicsPipelineLibraryFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_graphics_pipeline_library (PhysicalDeviceGraphicsPipelineLibraryPropertiesEXT)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_EXT_host_image_copy (PhysicalDeviceHostImageCopyFeatures)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_EXT_host_image_copy (PhysicalDeviceHostImageCopyProperties)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_EXT_host_query_reset (PhysicalDeviceHostQueryResetFeatures)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_external_memory_capabilities (PhysicalDeviceIDProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_image_2d_view_of_3d (PhysicalDeviceImage2DViewOf3DFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_image_compression_control (PhysicalDeviceImageCompressionControlFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_image_compression_control_swapchain (PhysicalDeviceImageCompressionControlSwapchainFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_image_drm_format_modifier (PhysicalDeviceImageDrmFormatModifierInfoEXT)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2 (PhysicalDeviceImageFormatInfo2)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_EXT_image_robustness (PhysicalDeviceImageRobustnessFeatures)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_image_sliced_view_of_3d (PhysicalDeviceImageSlicedViewOf3DFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_image_tiling_control (PhysicalDeviceImageTilingControlFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_filter_cubic (PhysicalDeviceImageViewImageFormatInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_image_view_min_lod (PhysicalDeviceImageViewMinLodFeaturesEXT)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_imageless_framebuffer (PhysicalDeviceImagelessFramebufferFeatures)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_index_type_uint8 (PhysicalDeviceIndexTypeUint8Features)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_EXT_inline_uniform_block (PhysicalDeviceInlineUniformBlockFeatures)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_EXT_inline_uniform_block (PhysicalDeviceInlineUniformBlockProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_internally_synchronized_queues (PhysicalDeviceInternallySynchronizedQueuesFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance7 (PhysicalDeviceLayeredApiPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance7 (PhysicalDeviceLayeredApiPropertiesListKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance7 (PhysicalDeviceLayeredApiVulkanPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_legacy_dithering (PhysicalDeviceLegacyDitheringFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_legacy_vertex_attributes (PhysicalDeviceLegacyVertexAttributesFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_legacy_vertex_attributes (PhysicalDeviceLegacyVertexAttributesPropertiesEXT)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_line_rasterization (PhysicalDeviceLineRasterizationFeatures)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_line_rasterization (PhysicalDeviceLineRasterizationProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance10 (PhysicalDeviceMaintenance10FeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance10 (PhysicalDeviceMaintenance10PropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance11 (PhysicalDeviceMaintenance11FeaturesKHR)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_maintenance3 (PhysicalDeviceMaintenance3Properties)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_maintenance4 (PhysicalDeviceMaintenance4Features)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_maintenance4 (PhysicalDeviceMaintenance4Properties)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_maintenance5 (PhysicalDeviceMaintenance5Features)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_maintenance5 (PhysicalDeviceMaintenance5Properties)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_maintenance6 (PhysicalDeviceMaintenance6Features)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_maintenance6 (PhysicalDeviceMaintenance6Properties)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance7 (PhysicalDeviceMaintenance7FeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance7 (PhysicalDeviceMaintenance7PropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance8 (PhysicalDeviceMaintenance8FeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance9 (PhysicalDeviceMaintenance9FeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance9 (PhysicalDeviceMaintenance9PropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_map_memory_placed (PhysicalDeviceMapMemoryPlacedFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_map_memory_placed (PhysicalDeviceMapMemoryPlacedPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_memory_budget (PhysicalDeviceMemoryBudgetPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_memory_decompression (PhysicalDeviceMemoryDecompressionFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_memory_decompression (PhysicalDeviceMemoryDecompressionPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_memory_priority (PhysicalDeviceMemoryPriorityFeaturesEXT)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2 (PhysicalDeviceMemoryProperties2)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_mesh_shader (PhysicalDeviceMeshShaderFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_mesh_shader (PhysicalDeviceMeshShaderPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_multi_draw (PhysicalDeviceMultiDrawFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_multi_draw (PhysicalDeviceMultiDrawPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_multisampled_render_to_single_sampled (PhysicalDeviceMultisampledRenderToSingleSampledFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_multisampled_render_to_swapchain (PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_multiview (PhysicalDeviceMultiviewFeatures)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_multiview (PhysicalDeviceMultiviewProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_mutable_descriptor_type (PhysicalDeviceMutableDescriptorTypeFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_nested_command_buffer (PhysicalDeviceNestedCommandBufferFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_nested_command_buffer (PhysicalDeviceNestedCommandBufferPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_non_seamless_cube_map (PhysicalDeviceNonSeamlessCubeMapFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_opacity_micromap (PhysicalDeviceOpacityMicromapFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_opacity_micromap (PhysicalDeviceOpacityMicromapFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_opacity_micromap (PhysicalDeviceOpacityMicromapPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_opacity_micromap (PhysicalDeviceOpacityMicromapPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_pci_bus_info (PhysicalDevicePCIBusInfoPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_pageable_device_local_memory (PhysicalDevicePageableDeviceLocalMemoryFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_performance_query (PhysicalDevicePerformanceQueryFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_performance_query (PhysicalDevicePerformanceQueryPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_pipeline_binary (PhysicalDevicePipelineBinaryFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_pipeline_binary (PhysicalDevicePipelineBinaryPropertiesKHR)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_EXT_pipeline_creation_cache_control (PhysicalDevicePipelineCreationCacheControlFeatures)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_pipeline_executable_properties (PhysicalDevicePipelineExecutablePropertiesFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_pipeline_library_group_handles (PhysicalDevicePipelineLibraryGroupHandlesFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_pipeline_properties (PhysicalDevicePipelinePropertiesFeaturesEXT)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_EXT_pipeline_protected_access (PhysicalDevicePipelineProtectedAccessFeatures)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_EXT_pipeline_robustness (PhysicalDevicePipelineRobustnessFeatures)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_EXT_pipeline_robustness (PhysicalDevicePipelineRobustnessProperties)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_maintenance2 (PhysicalDevicePointClippingProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_portability_subset (PhysicalDevicePortabilitySubsetFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_portability_subset (PhysicalDevicePortabilitySubsetPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_present_id2 (PhysicalDevicePresentId2FeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_present_id (PhysicalDevicePresentIdFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_present_mode_fifo_latest_ready (PhysicalDevicePresentModeFifoLatestReadyFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_present_timing (PhysicalDevicePresentTimingFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_present_wait2 (PhysicalDevicePresentWait2FeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_present_wait (PhysicalDevicePresentWaitFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_primitive_restart_index (PhysicalDevicePrimitiveRestartIndexFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_primitive_topology_list_restart (PhysicalDevicePrimitiveTopologyListRestartFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_primitives_generated_query (PhysicalDevicePrimitivesGeneratedQueryFeaturesEXT)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_EXT_private_data (PhysicalDevicePrivateDataFeatures)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2 (PhysicalDeviceProperties2)
import {-# SOURCE #-} Vulkan.Core11.Originally_Based_On_VK_KHR_protected_memory (PhysicalDeviceProtectedMemoryFeatures)
import {-# SOURCE #-} Vulkan.Core11.Originally_Based_On_VK_KHR_protected_memory (PhysicalDeviceProtectedMemoryProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_provoking_vertex (PhysicalDeviceProvokingVertexFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_provoking_vertex (PhysicalDeviceProvokingVertexPropertiesEXT)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_push_descriptor (PhysicalDevicePushDescriptorProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_rgba10x6_formats (PhysicalDeviceRGBA10X6FormatsFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_rasterization_order_attachment_access (PhysicalDeviceRasterizationOrderAttachmentAccessFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_ray_query (PhysicalDeviceRayQueryFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_ray_tracing_invocation_reorder (PhysicalDeviceRayTracingInvocationReorderFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_ray_tracing_invocation_reorder (PhysicalDeviceRayTracingInvocationReorderPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_ray_tracing_maintenance1 (PhysicalDeviceRayTracingMaintenance1FeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_ray_tracing_pipeline (PhysicalDeviceRayTracingPipelineFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_ray_tracing_pipeline (PhysicalDeviceRayTracingPipelinePropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_ray_tracing_position_fetch (PhysicalDeviceRayTracingPositionFetchFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_robustness2 (PhysicalDeviceRobustness2FeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_robustness2 (PhysicalDeviceRobustness2PropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_sample_locations (PhysicalDeviceSampleLocationsPropertiesEXT)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_EXT_sampler_filter_minmax (PhysicalDeviceSamplerFilterMinmaxProperties)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_sampler_ycbcr_conversion (PhysicalDeviceSamplerYcbcrConversionFeatures)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_EXT_scalar_block_layout (PhysicalDeviceScalarBlockLayoutFeatures)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_separate_depth_stencil_layouts (PhysicalDeviceSeparateDepthStencilLayoutsFeatures)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_64bit_indexing (PhysicalDeviceShader64BitIndexingFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_shader_abort (PhysicalDeviceShaderAbortFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_shader_abort (PhysicalDeviceShaderAbortPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_atomic_float2 (PhysicalDeviceShaderAtomicFloat2FeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_atomic_float (PhysicalDeviceShaderAtomicFloatFeaturesEXT)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_shader_atomic_int64 (PhysicalDeviceShaderAtomicInt64Features)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_shader_bfloat16 (PhysicalDeviceShaderBfloat16FeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_shader_clock (PhysicalDeviceShaderClockFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_shader_constant_data (PhysicalDeviceShaderConstantDataFeaturesKHR)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_EXT_shader_demote_to_helper_invocation (PhysicalDeviceShaderDemoteToHelperInvocationFeatures)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_shader_draw_parameters (PhysicalDeviceShaderDrawParametersFeatures)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_shader_expect_assume (PhysicalDeviceShaderExpectAssumeFeatures)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_shader_float16_int8 (PhysicalDeviceShaderFloat16Int8Features)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_float8 (PhysicalDeviceShaderFloat8FeaturesEXT)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_shader_float_controls2 (PhysicalDeviceShaderFloatControls2Features)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_shader_fma (PhysicalDeviceShaderFmaFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_image_atomic_int64 (PhysicalDeviceShaderImageAtomicInt64FeaturesEXT)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_shader_integer_dot_product (PhysicalDeviceShaderIntegerDotProductFeatures)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_shader_integer_dot_product (PhysicalDeviceShaderIntegerDotProductProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_long_vector (PhysicalDeviceShaderLongVectorFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_long_vector (PhysicalDeviceShaderLongVectorPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_shader_maximal_reconvergence (PhysicalDeviceShaderMaximalReconvergenceFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_module_identifier (PhysicalDeviceShaderModuleIdentifierFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_module_identifier (PhysicalDeviceShaderModuleIdentifierPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_ocp_microscaling_types (PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_object (PhysicalDeviceShaderObjectFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_object (PhysicalDeviceShaderObjectPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_shader_quad_control (PhysicalDeviceShaderQuadControlFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_shader_relaxed_extended_instruction (PhysicalDeviceShaderRelaxedExtendedInstructionFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_replicated_composites (PhysicalDeviceShaderReplicatedCompositesFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_split_barrier (PhysicalDeviceShaderSplitBarrierFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_split_barrier (PhysicalDeviceShaderSplitBarrierPropertiesEXT)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_shader_subgroup_extended_types (PhysicalDeviceShaderSubgroupExtendedTypesFeatures)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_subgroup_partitioned (PhysicalDeviceShaderSubgroupPartitionedFeaturesEXT)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_shader_subgroup_rotate (PhysicalDeviceShaderSubgroupRotateFeatures)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_shader_subgroup_uniform_control_flow (PhysicalDeviceShaderSubgroupUniformControlFlowFeaturesKHR)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_shader_terminate_invocation (PhysicalDeviceShaderTerminateInvocationFeatures)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_tile_image (PhysicalDeviceShaderTileImageFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_tile_image (PhysicalDeviceShaderTileImagePropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_uniform_buffer_unsized_array (PhysicalDeviceShaderUniformBufferUnsizedArrayFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_shader_untyped_pointers (PhysicalDeviceShaderUntypedPointersFeaturesKHR)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2 (PhysicalDeviceSparseImageFormatInfo2)
import {-# SOURCE #-} Vulkan.Core11.Originally_Based_On_VK_KHR_subgroup (PhysicalDeviceSubgroupProperties)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_EXT_subgroup_size_control (PhysicalDeviceSubgroupSizeControlFeatures)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_EXT_subgroup_size_control (PhysicalDeviceSubgroupSizeControlProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_subpass_merge_feedback (PhysicalDeviceSubpassMergeFeedbackFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_get_surface_capabilities2 (PhysicalDeviceSurfaceInfo2KHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_swapchain_maintenance1 (PhysicalDeviceSwapchainMaintenance1FeaturesKHR)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_synchronization2 (PhysicalDeviceSynchronization2Features)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_texel_buffer_alignment (PhysicalDeviceTexelBufferAlignmentFeaturesEXT)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_EXT_texel_buffer_alignment (PhysicalDeviceTexelBufferAlignmentProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_texture_compression_astc_3d (PhysicalDeviceTextureCompressionASTC3DFeaturesEXT)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_EXT_texture_compression_astc_hdr (PhysicalDeviceTextureCompressionASTCHDRFeatures)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_timeline_semaphore (PhysicalDeviceTimelineSemaphoreFeatures)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_timeline_semaphore (PhysicalDeviceTimelineSemaphoreProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_transform_feedback (PhysicalDeviceTransformFeedbackFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_transform_feedback (PhysicalDeviceTransformFeedbackPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_unified_image_layouts (PhysicalDeviceUnifiedImageLayoutsFeaturesKHR)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_uniform_buffer_standard_layout (PhysicalDeviceUniformBufferStandardLayoutFeatures)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_variable_pointers (PhysicalDeviceVariablePointersFeatures)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_vertex_attribute_divisor (PhysicalDeviceVertexAttributeDivisorFeatures)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_vertex_attribute_divisor (PhysicalDeviceVertexAttributeDivisorProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_vertex_attribute_divisor (PhysicalDeviceVertexAttributeDivisorPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_vertex_attribute_robustness (PhysicalDeviceVertexAttributeRobustnessFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_vertex_input_dynamic_state (PhysicalDeviceVertexInputDynamicStateFeaturesEXT)
import {-# SOURCE #-} Vulkan.Core12 (PhysicalDeviceVulkan11Features)
import {-# SOURCE #-} Vulkan.Core12 (PhysicalDeviceVulkan11Properties)
import {-# SOURCE #-} Vulkan.Core12 (PhysicalDeviceVulkan12Features)
import {-# SOURCE #-} Vulkan.Core12 (PhysicalDeviceVulkan12Properties)
import {-# SOURCE #-} Vulkan.Core13 (PhysicalDeviceVulkan13Features)
import {-# SOURCE #-} Vulkan.Core13 (PhysicalDeviceVulkan13Properties)
import {-# SOURCE #-} Vulkan.Core14 (PhysicalDeviceVulkan14Features)
import {-# SOURCE #-} Vulkan.Core14 (PhysicalDeviceVulkan14Properties)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_vulkan_memory_model (PhysicalDeviceVulkanMemoryModelFeatures)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_workgroup_memory_explicit_layout (PhysicalDeviceWorkgroupMemoryExplicitLayoutFeaturesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_ycbcr_2plane_444_formats (PhysicalDeviceYcbcr2Plane444FormatsFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_ycbcr_image_arrays (PhysicalDeviceYcbcrImageArraysFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_zero_initialize_device_memory (PhysicalDeviceZeroInitializeDeviceMemoryFeaturesEXT)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_zero_initialize_workgroup_memory (PhysicalDeviceZeroInitializeWorkgroupMemoryFeatures)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_pipeline_binary (PipelineBinaryInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_blend_operation_advanced (PipelineColorBlendAdvancedStateCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Core10.GraphicsPipeline (PipelineColorBlendStateCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_color_write_enable (PipelineColorWriteCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_maintenance5 (PipelineCreateFlags2CreateInfo)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_EXT_pipeline_creation_feedback (PipelineCreationFeedbackCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_discard_rectangles (PipelineDiscardRectangleStateCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_fragment_shading_rate (PipelineFragmentShadingRateStateCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Core10.PipelineLayout (PipelineLayoutCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_pipeline_library (PipelineLibraryCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Core10.GraphicsPipeline (PipelineMultisampleStateCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_conservative_rasterization (PipelineRasterizationConservativeStateCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_depth_clip_enable (PipelineRasterizationDepthClipStateCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_line_rasterization (PipelineRasterizationLineStateCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_provoking_vertex (PipelineRasterizationProvokingVertexStateCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Core10.GraphicsPipeline (PipelineRasterizationStateCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_transform_feedback (PipelineRasterizationStateStreamCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_dynamic_rendering (PipelineRenderingCreateInfo)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_EXT_pipeline_robustness (PipelineRobustnessCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_sample_locations (PipelineSampleLocationsStateCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Core10.ComputePipeline (PipelineShaderStageCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_module_identifier (PipelineShaderStageModuleIdentifierCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_EXT_subgroup_size_control (PipelineShaderStageRequiredSubgroupSizeCreateInfo)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_maintenance2 (PipelineTessellationDomainOriginStateCreateInfo)
import {-# SOURCE #-} Vulkan.Core10.GraphicsPipeline (PipelineTessellationStateCreateInfo)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_vertex_attribute_divisor (PipelineVertexInputDivisorStateCreateInfo)
import {-# SOURCE #-} Vulkan.Core10.GraphicsPipeline (PipelineVertexInputStateCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_depth_clamp_control (PipelineViewportDepthClampControlCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_depth_clip_control (PipelineViewportDepthClipControlCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Core10.GraphicsPipeline (PipelineViewportStateCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_present_id2 (PresentId2KHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_present_id (PresentIdKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_swapchain (PresentInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_incremental_present (PresentRegionsKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_present_timing (PresentTimingSurfaceCapabilitiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_present_timing (PresentTimingsInfoEXT)
import {-# SOURCE #-} Vulkan.Core11.Originally_Based_On_VK_KHR_protected_memory (ProtectedSubmitInfo)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_maintenance6 (PushConstantsInfo)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_maintenance6 (PushDescriptorSetInfo)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_maintenance6 (PushDescriptorSetWithTemplateInfo)
import {-# SOURCE #-} Vulkan.Core10.Query (QueryPoolCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_performance_query (QueryPoolPerformanceCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_global_priority (QueueFamilyGlobalPriorityProperties)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance11 (QueueFamilyOptimalImageTransferGranularityPropertiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance9 (QueueFamilyOwnershipTransferPropertiesKHR)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2 (QueueFamilyProperties2)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_ray_tracing_pipeline (RayTracingPipelineCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_imageless_framebuffer (RenderPassAttachmentBeginInfo)
import {-# SOURCE #-} Vulkan.Core10.CommandBufferBuilding (RenderPassBeginInfo)
import {-# SOURCE #-} Vulkan.Core10.Pass (RenderPassCreateInfo)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_create_renderpass2 (RenderPassCreateInfo2)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_subpass_merge_feedback (RenderPassCreationControlEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_subpass_merge_feedback (RenderPassCreationFeedbackCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_fragment_density_map (RenderPassFragmentDensityMapCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_fragment_density_map_offset (RenderPassFragmentDensityMapOffsetEndInfoEXT)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_maintenance2 (RenderPassInputAttachmentAspectCreateInfo)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_multiview (RenderPassMultiviewCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_sample_locations (RenderPassSampleLocationsBeginInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_subpass_merge_feedback (RenderPassSubpassFeedbackCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance10 (RenderingAttachmentFlagsInfoKHR)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_dynamic_rendering (RenderingAttachmentInfo)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_dynamic_rendering_local_read (RenderingAttachmentLocationInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance10 (RenderingEndInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_fragment_density_map (RenderingFragmentDensityMapAttachmentInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_fragment_shading_rate (RenderingFragmentShadingRateAttachmentInfoKHR)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_dynamic_rendering (RenderingInfo)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_dynamic_rendering_local_read (RenderingInputAttachmentIndexInfo)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_copy_commands2 (ResolveImageInfo2)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance10 (ResolveImageModeInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_descriptor_heap (ResourceDescriptorInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_sample_locations (SampleLocationsInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_border_color_swizzle (SamplerBorderColorComponentMappingCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Core10.Sampler (SamplerCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_custom_border_color (SamplerCustomBorderColorCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_descriptor_heap (SamplerCustomBorderColorIndexCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_EXT_sampler_filter_minmax (SamplerReductionModeCreateInfo)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_sampler_ycbcr_conversion (SamplerYcbcrConversionImageFormatProperties)
import {-# SOURCE #-} Vulkan.Core11.Promoted_From_VK_KHR_sampler_ycbcr_conversion (SamplerYcbcrConversionInfo)
import {-# SOURCE #-} Vulkan.Core10.QueueSemaphore (SemaphoreCreateInfo)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_timeline_semaphore (SemaphoreTypeCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_maintenance6 (SetDescriptorBufferOffsetsInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_shader_object (ShaderCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_descriptor_heap (ShaderDescriptorSetAndBindingMappingInfoEXT)
import {-# SOURCE #-} Vulkan.Core10.Shader (ShaderModuleCreateInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_validation_cache (ShaderModuleValidationCacheCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_extended_flags (SharedPresentSurfaceCapabilities2KHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_shared_presentable_image (SharedPresentSurfaceCapabilitiesKHR)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core10.Enums.StructureType (StructureType(..))
import {-# SOURCE #-} Vulkan.Core10.Queue (SubmitInfo)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_KHR_synchronization2 (SubmitInfo2)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_create_renderpass2 (SubpassDependency2)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_create_renderpass2 (SubpassDescription2)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_depth_stencil_resolve (SubpassDescriptionDepthStencilResolve)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_create_renderpass2 (SubpassEndInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_multisampled_render_to_single_sampled (SubpassResolvePerformanceQueryEXT)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_EXT_host_image_copy (SubresourceHostMemcpySize)
import {-# SOURCE #-} Vulkan.Core14.Promoted_From_VK_KHR_maintenance5 (SubresourceLayout2)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_descriptor_heap (SubsampledImageFormatPropertiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_get_surface_capabilities2 (SurfaceCapabilities2KHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_full_screen_exclusive (SurfaceCapabilitiesFullScreenExclusiveEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_present_id2 (SurfaceCapabilitiesPresentId2KHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_present_wait2 (SurfaceCapabilitiesPresentWait2KHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_get_surface_capabilities2 (SurfaceFormat2KHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_full_screen_exclusive (SurfaceFullScreenExclusiveInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_full_screen_exclusive (SurfaceFullScreenExclusiveWin32InfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_surface_maintenance1 (SurfacePresentModeCompatibilityKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_surface_maintenance1 (SurfacePresentModeKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_surface_maintenance1 (SurfacePresentScalingCapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_surface_protected_capabilities (SurfaceProtectedCapabilitiesKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_present_timing (SwapchainCalibratedTimestampInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_display_control (SwapchainCounterCreateInfoEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_swapchain (SwapchainCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_multisampled_render_to_swapchain (SwapchainFlagsSurfaceCapabilitiesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_swapchain_maintenance1 (SwapchainPresentFenceInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_swapchain_maintenance1 (SwapchainPresentModeInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_swapchain_maintenance1 (SwapchainPresentModesCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_swapchain_maintenance1 (SwapchainPresentScalingCreateInfoKHR)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_descriptor_heap (TensorViewCreateInfoARM)
import {-# SOURCE #-} Vulkan.Core12.Promoted_From_VK_KHR_timeline_semaphore (TimelineSemaphoreSubmitInfo)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_validation_features (ValidationFeaturesEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_EXT_validation_flags (ValidationFlagsEXT)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_win32_keyed_mutex (Win32KeyedMutexAcquireReleaseInfoKHR)
import {-# SOURCE #-} Vulkan.Core10.DescriptorSet (WriteDescriptorSet)
import {-# SOURCE #-} Vulkan.Extensions.VK_KHR_acceleration_structure (WriteDescriptorSetAccelerationStructureKHR)
import {-# SOURCE #-} Vulkan.Core13.Promoted_From_VK_EXT_inline_uniform_block (WriteDescriptorSetInlineUniformBlock)
-- | VkBaseOutStructure - Base structure for a read-only pointer chain
--
-- = Description
--
-- 'BaseOutStructure' can be used to facilitate iterating through a
-- structure pointer chain that returns data back to the application.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_VERSION_1_0 VK_VERSION_1_0>,
-- 'BaseOutStructure', 'Vulkan.Core10.Enums.StructureType.StructureType',
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#vkGetPhysicalDeviceQueueFamilyDataGraphEngineOperationPropertiesARM vkGetPhysicalDeviceQueueFamilyDataGraphEngineOperationPropertiesARM>,
-- 'Vulkan.Extensions.VK_EXT_pipeline_properties.getPipelinePropertiesEXT'
data BaseOutStructure = BaseOutStructure
  { -- | @sType@ is the structure type of the structure being iterated through.
    sType :: StructureType
  , -- | @pNext@ is @NULL@ or a pointer to the next structure in a structure
    -- chain.
    next :: Ptr BaseOutStructure
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (BaseOutStructure)
#endif
deriving instance Show BaseOutStructure

instance ToCStruct BaseOutStructure where
  withCStruct x f = allocaBytes 16 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p BaseOutStructure{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (sType)
    poke ((p `plusPtr` 8 :: Ptr (Ptr BaseOutStructure))) (next)
    f
  cStructSize = 16
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (zero)
    f

instance FromCStruct BaseOutStructure where
  peekCStruct p = do
    sType <- peek @StructureType ((p `plusPtr` 0 :: Ptr StructureType))
    pNext <- peek @(Ptr BaseOutStructure) ((p `plusPtr` 8 :: Ptr (Ptr BaseOutStructure)))
    pure $ BaseOutStructure
             sType pNext

instance Storable BaseOutStructure where
  sizeOf ~_ = 16
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero BaseOutStructure where
  zero = BaseOutStructure
           zero
           zero


-- | VkBaseInStructure - Base structure for a read-only pointer chain
--
-- = Description
--
-- 'BaseInStructure' can be used to facilitate iterating through a
-- read-only structure pointer chain.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_VERSION_1_0 VK_VERSION_1_0>,
-- 'BaseInStructure', 'Vulkan.Core10.Enums.StructureType.StructureType'
data BaseInStructure = BaseInStructure
  { -- | @sType@ is the structure type of the structure being iterated through.
    sType :: StructureType
  , -- | @pNext@ is @NULL@ or a pointer to the next structure in a structure
    -- chain.
    next :: Ptr BaseInStructure
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (BaseInStructure)
#endif
deriving instance Show BaseInStructure

instance ToCStruct BaseInStructure where
  withCStruct x f = allocaBytes 16 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p BaseInStructure{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (sType)
    poke ((p `plusPtr` 8 :: Ptr (Ptr BaseInStructure))) (next)
    f
  cStructSize = 16
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (zero)
    f

instance FromCStruct BaseInStructure where
  peekCStruct p = do
    sType <- peek @StructureType ((p `plusPtr` 0 :: Ptr StructureType))
    pNext <- peek @(Ptr BaseInStructure) ((p `plusPtr` 8 :: Ptr (Ptr BaseInStructure)))
    pure $ BaseInStructure
             sType pNext

instance Storable BaseInStructure where
  sizeOf ~_ = 16
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero BaseInStructure where
  zero = BaseInStructure
           zero
           zero


-- | The structs which can be put in the @pNext@ chain of another
class Extends (a :: [Type] -> Type) (b :: Type)

instance {-# OVERLAPPABLE #-} TypeError (ShowType a :<>: Text " is not extended by " :<>: ShowType b) => Extends a b

instance Extends AccelerationStructureCreateInfo2KHR OpaqueCaptureDescriptorDataCreateInfoEXT
instance Extends AccelerationStructureCreateInfoKHR OpaqueCaptureDescriptorDataCreateInfoEXT
instance Extends AccelerationStructureGeometryKHR AccelerationStructureGeometryMicromapDataKHR
instance Extends AccelerationStructureGeometryTrianglesDataKHR AccelerationStructureTrianglesOpacityMicromapKHR
instance Extends AccelerationStructureGeometryTrianglesDataKHR AccelerationStructureTrianglesOpacityMicromapEXT
instance Extends AttachmentDescription2 AttachmentDescriptionStencilLayout
instance Extends AttachmentReference2 AttachmentReferenceStencilLayout
instance Extends BindBufferMemoryInfo BindBufferMemoryDeviceGroupInfo
instance Extends BindBufferMemoryInfo BindMemoryStatus
instance Extends BindDescriptorBufferEmbeddedSamplersInfoEXT PipelineLayoutCreateInfo
instance Extends BindDescriptorSetsInfo PipelineLayoutCreateInfo
instance Extends BindImageMemoryInfo BindImageMemoryDeviceGroupInfo
instance Extends BindImageMemoryInfo BindImageMemorySwapchainInfoKHR
instance Extends BindImageMemoryInfo BindImagePlaneMemoryInfo
instance Extends BindImageMemoryInfo BindMemoryStatus
instance Extends BindSparseInfo DeviceGroupBindSparseInfo
instance Extends BindSparseInfo TimelineSemaphoreSubmitInfo
instance Extends BindSparseInfo FrameBoundaryEXT
instance Extends BufferCreateInfo BufferUsageFlags2CreateInfo
instance Extends BufferCreateInfo ExternalMemoryBufferCreateInfo
instance Extends BufferCreateInfo BufferOpaqueCaptureAddressCreateInfo
instance Extends BufferCreateInfo BufferDeviceAddressCreateInfoEXT
instance Extends BufferCreateInfo OpaqueCaptureDescriptorDataCreateInfoEXT
instance Extends BufferMemoryBarrier ExternalMemoryAcquireUnmodifiedEXT
instance Extends BufferMemoryBarrier2 MemoryBarrierAccessFlags3KHR
instance Extends BufferMemoryBarrier2 ExternalMemoryAcquireUnmodifiedEXT
instance Extends BufferViewCreateInfo BufferUsageFlags2CreateInfo
instance Extends BufferViewCreateInfo ExportMetalObjectCreateInfoEXT
instance Extends CalibratedTimestampInfoKHR SwapchainCalibratedTimestampInfoEXT
instance Extends CommandBufferBeginInfo DeviceGroupCommandBufferBeginInfo
instance Extends CommandBufferInheritanceInfo CommandBufferInheritanceConditionalRenderingInfoEXT
instance Extends CommandBufferInheritanceInfo CustomResolveCreateInfoEXT
instance Extends CommandBufferInheritanceInfo CommandBufferInheritanceRenderingInfo
instance Extends CommandBufferInheritanceInfo RenderingAttachmentLocationInfo
instance Extends CommandBufferInheritanceInfo RenderingInputAttachmentIndexInfo
instance Extends CommandBufferInheritanceInfo CommandBufferInheritanceDescriptorHeapInfoEXT
instance Extends ComputePipelineCreateInfo PipelineCreateFlags2CreateInfo
instance Extends ComputePipelineCreateInfo PipelineBinaryInfoKHR
instance Extends ComputePipelineCreateInfo ValidationFeaturesEXT
instance Extends ComputePipelineCreateInfo PipelineCreationFeedbackCreateInfo
instance Extends ComputePipelineCreateInfo PipelineRobustnessCreateInfo
instance Extends DebugUtilsMessengerCallbackDataEXT DeviceAddressBindingCallbackDataEXT
instance Extends DependencyInfo (MemoryRangeBarriersInfoKHR '[])
instance Extends DepthBiasInfoEXT DepthBiasRepresentationInfoEXT
instance Extends DescriptorBufferBindingInfoEXT BufferUsageFlags2CreateInfo
instance Extends DescriptorBufferBindingInfoEXT DescriptorBufferBindingPushDescriptorBufferHandleEXT
instance Extends DescriptorPoolCreateInfo DescriptorPoolInlineUniformBlockCreateInfo
instance Extends DescriptorPoolCreateInfo MutableDescriptorTypeCreateInfoEXT
instance Extends DescriptorSetAllocateInfo DescriptorSetVariableDescriptorCountAllocateInfo
instance Extends DescriptorSetLayoutCreateInfo DescriptorSetLayoutBindingFlagsCreateInfo
instance Extends DescriptorSetLayoutCreateInfo MutableDescriptorTypeCreateInfoEXT
instance Extends DescriptorSetLayoutSupport DescriptorSetVariableDescriptorCountLayoutSupport
instance Extends DeviceCreateInfo DevicePrivateDataCreateInfo
instance Extends DeviceCreateInfo PhysicalDevicePrivateDataFeatures
instance Extends DeviceCreateInfo (PhysicalDeviceFeatures2 '[])
instance Extends DeviceCreateInfo PhysicalDeviceVariablePointersFeatures
instance Extends DeviceCreateInfo PhysicalDeviceMultiviewFeatures
instance Extends DeviceCreateInfo DeviceGroupDeviceCreateInfo
instance Extends DeviceCreateInfo PhysicalDevicePresentIdFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDevicePresentId2FeaturesKHR
instance Extends DeviceCreateInfo PhysicalDevicePresentWaitFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDevicePresentWait2FeaturesKHR
instance Extends DeviceCreateInfo PhysicalDevicePresentTimingFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDevice16BitStorageFeatures
instance Extends DeviceCreateInfo PhysicalDeviceShaderSubgroupExtendedTypesFeatures
instance Extends DeviceCreateInfo PhysicalDeviceSamplerYcbcrConversionFeatures
instance Extends DeviceCreateInfo PhysicalDeviceProtectedMemoryFeatures
instance Extends DeviceCreateInfo PhysicalDeviceBlendOperationAdvancedFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceMultiDrawFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceInlineUniformBlockFeatures
instance Extends DeviceCreateInfo PhysicalDeviceMaintenance4Features
instance Extends DeviceCreateInfo PhysicalDeviceMaintenance5Features
instance Extends DeviceCreateInfo PhysicalDeviceMaintenance6Features
instance Extends DeviceCreateInfo PhysicalDeviceMaintenance7FeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceMaintenance8FeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceMaintenance9FeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceMaintenance11FeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceMaintenance10FeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceShaderDrawParametersFeatures
instance Extends DeviceCreateInfo PhysicalDeviceShaderFloat16Int8Features
instance Extends DeviceCreateInfo PhysicalDeviceHostQueryResetFeatures
instance Extends DeviceCreateInfo PhysicalDeviceGlobalPriorityQueryFeatures
instance Extends DeviceCreateInfo PhysicalDeviceDeviceMemoryReportFeaturesEXT
instance Extends DeviceCreateInfo DeviceDeviceMemoryReportCreateInfoEXT
instance Extends DeviceCreateInfo PhysicalDeviceDescriptorIndexingFeatures
instance Extends DeviceCreateInfo PhysicalDeviceTimelineSemaphoreFeatures
instance Extends DeviceCreateInfo PhysicalDevice8BitStorageFeatures
instance Extends DeviceCreateInfo PhysicalDeviceConditionalRenderingFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceVulkanMemoryModelFeatures
instance Extends DeviceCreateInfo PhysicalDeviceShaderAtomicInt64Features
instance Extends DeviceCreateInfo PhysicalDeviceShaderAtomicFloatFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceShaderAtomicFloat2FeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceVertexAttributeDivisorFeatures
instance Extends DeviceCreateInfo PhysicalDeviceASTCDecodeFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceTransformFeedbackFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceComputeShaderDerivativesFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceCopyMemoryIndirectFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceMemoryDecompressionFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceMeshShaderFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceAccelerationStructureFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceRayTracingPipelineFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceRayQueryFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceRayTracingMaintenance1FeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceFragmentDensityMapFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceFragmentDensityMap2FeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceFragmentDensityMapOffsetFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceScalarBlockLayoutFeatures
instance Extends DeviceCreateInfo PhysicalDeviceUniformBufferStandardLayoutFeatures
instance Extends DeviceCreateInfo PhysicalDeviceDepthClipEnableFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceMemoryPriorityFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDevicePageableDeviceLocalMemoryFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceBufferDeviceAddressFeatures
instance Extends DeviceCreateInfo PhysicalDeviceBufferDeviceAddressFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceImagelessFramebufferFeatures
instance Extends DeviceCreateInfo PhysicalDeviceTextureCompressionASTCHDRFeatures
instance Extends DeviceCreateInfo PhysicalDeviceYcbcrImageArraysFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDevicePerformanceQueryFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceShaderClockFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceIndexTypeUint8Features
instance Extends DeviceCreateInfo PhysicalDeviceFragmentShaderInterlockFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceSeparateDepthStencilLayoutsFeatures
instance Extends DeviceCreateInfo PhysicalDevicePrimitiveTopologyListRestartFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDevicePipelineExecutablePropertiesFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceShaderDemoteToHelperInvocationFeatures
instance Extends DeviceCreateInfo PhysicalDeviceTexelBufferAlignmentFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceSubgroupSizeControlFeatures
instance Extends DeviceCreateInfo PhysicalDeviceLineRasterizationFeatures
instance Extends DeviceCreateInfo PhysicalDevicePipelineCreationCacheControlFeatures
instance Extends DeviceCreateInfo PhysicalDeviceVulkan11Features
instance Extends DeviceCreateInfo PhysicalDeviceVulkan12Features
instance Extends DeviceCreateInfo PhysicalDeviceVulkan13Features
instance Extends DeviceCreateInfo PhysicalDeviceVulkan14Features
instance Extends DeviceCreateInfo PhysicalDeviceCustomBorderColorFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceBorderColorSwizzleFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceExtendedDynamicStateFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceExtendedDynamicState2FeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceExtendedDynamicState3FeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceExtendedFlagsFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceZeroInitializeWorkgroupMemoryFeatures
instance Extends DeviceCreateInfo PhysicalDeviceShaderSubgroupUniformControlFlowFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceRobustness2FeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceImageRobustnessFeatures
instance Extends DeviceCreateInfo PhysicalDeviceWorkgroupMemoryExplicitLayoutFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDevicePortabilitySubsetFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDevice4444FormatsFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceShaderImageAtomicInt64FeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceFragmentShadingRateFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceShaderTerminateInvocationFeatures
instance Extends DeviceCreateInfo PhysicalDeviceImage2DViewOf3DFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceImageSlicedViewOf3DFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceAttachmentFeedbackLoopDynamicStateFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceLegacyVertexAttributesFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceMutableDescriptorTypeFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceDepthClipControlFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceZeroInitializeDeviceMemoryFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceCustomResolveFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceDeviceGeneratedCommandsFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceDepthClampControlFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceVertexInputDynamicStateFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceShaderRelaxedExtendedInstructionFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceColorWriteEnableFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceSynchronization2Features
instance Extends DeviceCreateInfo PhysicalDeviceUnifiedImageLayoutsFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceHostImageCopyFeatures
instance Extends DeviceCreateInfo PhysicalDevicePrimitivesGeneratedQueryFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceLegacyDitheringFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceMultisampledRenderToSingleSampledFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDevicePipelineProtectedAccessFeatures
instance Extends DeviceCreateInfo PhysicalDeviceYcbcr2Plane444FormatsFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceProvokingVertexFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceDescriptorBufferFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceShaderIntegerDotProductFeatures
instance Extends DeviceCreateInfo PhysicalDeviceFragmentShaderBarycentricFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceShaderFmaFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceRGBA10X6FormatsFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceDynamicRenderingFeatures
instance Extends DeviceCreateInfo PhysicalDeviceImageViewMinLodFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceRasterizationOrderAttachmentAccessFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceGraphicsPipelineLibraryFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDevicePipelineBinaryFeaturesKHR
instance Extends DeviceCreateInfo DevicePipelineBinaryInternalCacheControlKHR
instance Extends DeviceCreateInfo PhysicalDeviceNestedCommandBufferFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceShaderModuleIdentifierFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceImageCompressionControlFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceImageCompressionControlSwapchainFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceSubpassMergeFeedbackFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceOpacityMicromapFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceOpacityMicromapFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDevicePipelinePropertiesFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceNonSeamlessCubeMapFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDevicePipelineRobustnessFeatures
instance Extends DeviceCreateInfo PhysicalDeviceAttachmentFeedbackLoopLayoutFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceAddressBindingReportFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceFaultFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceFaultFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDevicePipelineLibraryGroupHandlesFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceFrameBoundaryFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceDynamicRenderingUnusedAttachmentsFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceInternallySynchronizedQueuesFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceSwapchainMaintenance1FeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceDepthBiasControlFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceRayTracingInvocationReorderFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceRayTracingPositionFetchFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceShaderObjectFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceShaderTileImageFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceCooperativeMatrixFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceShaderMaximalReconvergenceFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceShaderSubgroupRotateFeatures
instance Extends DeviceCreateInfo PhysicalDeviceShaderExpectAssumeFeatures
instance Extends DeviceCreateInfo PhysicalDeviceShaderFloatControls2Features
instance Extends DeviceCreateInfo PhysicalDeviceDynamicRenderingLocalReadFeatures
instance Extends DeviceCreateInfo PhysicalDeviceShaderQuadControlFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceMapMemoryPlacedFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceShaderBfloat16FeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceShaderReplicatedCompositesFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDevicePresentModeFifoLatestReadyFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceVertexAttributeRobustnessFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceDepthClampZeroOneFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceShaderUniformBufferUnsizedArrayFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDevicePrimitiveRestartIndexFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceShaderFloat8FeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceShaderUntypedPointersFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceShader64BitIndexingFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceShaderLongVectorFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceTextureCompressionASTC3DFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceShaderSubgroupPartitionedFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceShaderSplitBarrierFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceDescriptorHeapFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceDeviceAddressCommandsFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceShaderConstantDataFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceShaderAbortFeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceImageTilingControlFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT
instance Extends DeviceCreateInfo PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT
instance Extends DeviceFaultDebugInfoKHR DeviceFaultShaderAbortMessageInfoKHR
instance Extends DeviceQueueCreateInfo DeviceQueueGlobalPriorityCreateInfo
instance Extends EventCreateInfo ExportMetalObjectCreateInfoEXT
instance Extends EventCreateInfo ImportMetalSharedEventInfoEXT
instance Extends ExportMetalObjectsInfoEXT ExportMetalDeviceInfoEXT
instance Extends ExportMetalObjectsInfoEXT ExportMetalCommandQueueInfoEXT
instance Extends ExportMetalObjectsInfoEXT ExportMetalBufferInfoEXT
instance Extends ExportMetalObjectsInfoEXT ExportMetalTextureInfoEXT
instance Extends ExportMetalObjectsInfoEXT ExportMetalIOSurfaceInfoEXT
instance Extends ExportMetalObjectsInfoEXT ExportMetalSharedEventInfoEXT
instance Extends FenceCreateInfo ExportFenceCreateInfo
instance Extends FenceCreateInfo ExportFenceWin32HandleInfoKHR
instance Extends FormatProperties2 DrmFormatModifierPropertiesListEXT
instance Extends FormatProperties2 SubpassResolvePerformanceQueryEXT
instance Extends FormatProperties2 FormatProperties3
instance Extends FormatProperties2 FormatProperties4KHR
instance Extends FormatProperties2 DrmFormatModifierPropertiesList2EXT
instance Extends FramebufferAttachmentImageInfo ImageCreateFlags2CreateInfoKHR
instance Extends FramebufferAttachmentImageInfo ImageUsageFlags2CreateInfoKHR
instance Extends FramebufferCreateInfo FramebufferAttachmentsCreateInfo
instance Extends GeneratedCommandsInfoEXT GeneratedCommandsPipelineInfoEXT
instance Extends GeneratedCommandsInfoEXT GeneratedCommandsShaderInfoEXT
instance Extends GeneratedCommandsMemoryRequirementsInfoEXT GeneratedCommandsPipelineInfoEXT
instance Extends GeneratedCommandsMemoryRequirementsInfoEXT GeneratedCommandsShaderInfoEXT
instance Extends GraphicsPipelineCreateInfo PipelineCreateFlags2CreateInfo
instance Extends GraphicsPipelineCreateInfo PipelineBinaryInfoKHR
instance Extends GraphicsPipelineCreateInfo ValidationFeaturesEXT
instance Extends GraphicsPipelineCreateInfo PipelineDiscardRectangleStateCreateInfoEXT
instance Extends GraphicsPipelineCreateInfo PipelineCreationFeedbackCreateInfo
instance Extends GraphicsPipelineCreateInfo PipelineLibraryCreateInfoKHR
instance Extends GraphicsPipelineCreateInfo PipelineFragmentShadingRateStateCreateInfoKHR
instance Extends GraphicsPipelineCreateInfo CustomResolveCreateInfoEXT
instance Extends GraphicsPipelineCreateInfo PipelineRenderingCreateInfo
instance Extends GraphicsPipelineCreateInfo GraphicsPipelineLibraryCreateInfoEXT
instance Extends GraphicsPipelineCreateInfo PipelineRobustnessCreateInfo
instance Extends GraphicsPipelineCreateInfo RenderingAttachmentLocationInfo
instance Extends GraphicsPipelineCreateInfo RenderingInputAttachmentIndexInfo
instance Extends ImageCreateInfo ImageCreateFlags2CreateInfoKHR
instance Extends ImageCreateInfo ImageUsageFlags2CreateInfoKHR
instance Extends ImageCreateInfo ExternalMemoryImageCreateInfo
instance Extends ImageCreateInfo ImageSwapchainCreateInfoKHR
instance Extends ImageCreateInfo ImageFormatListCreateInfo
instance Extends ImageCreateInfo ImageDrmFormatModifierListCreateInfoEXT
instance Extends ImageCreateInfo ImageDrmFormatModifierExplicitCreateInfoEXT
instance Extends ImageCreateInfo ImageStencilUsageCreateInfo
instance Extends ImageCreateInfo ImageStencilUsage2CreateInfoKHR
instance Extends ImageCreateInfo OpaqueCaptureDescriptorDataCreateInfoEXT
instance Extends ImageCreateInfo ImageCompressionControlEXT
instance Extends ImageCreateInfo ExportMetalObjectCreateInfoEXT
instance Extends ImageCreateInfo ImportMetalTextureInfoEXT
instance Extends ImageCreateInfo ImportMetalIOSurfaceInfoEXT
instance Extends ImageCreateInfo OpaqueCaptureDataCreateInfoEXT
instance Extends ImageCreateInfo ImageTilingControlCreateInfoEXT
instance Extends ImageFormatProperties2 ExternalImageFormatProperties
instance Extends ImageFormatProperties2 SamplerYcbcrConversionImageFormatProperties
instance Extends ImageFormatProperties2 FilterCubicImageViewImageFormatPropertiesEXT
instance Extends ImageFormatProperties2 HostImageCopyDevicePerformanceQuery
instance Extends ImageFormatProperties2 ImageCompressionPropertiesEXT
instance Extends ImageFormatProperties2 SubsampledImageFormatPropertiesEXT
instance Extends ImageMemoryBarrier SampleLocationsInfoEXT
instance Extends ImageMemoryBarrier ExternalMemoryAcquireUnmodifiedEXT
instance Extends ImageMemoryBarrier2 SampleLocationsInfoEXT
instance Extends ImageMemoryBarrier2 MemoryBarrierAccessFlags3KHR
instance Extends ImageMemoryBarrier2 ExternalMemoryAcquireUnmodifiedEXT
instance Extends ImageMemoryRequirementsInfo2 ImagePlaneMemoryRequirementsInfo
instance Extends ImageViewCreateInfo ImageViewUsageCreateInfo
instance Extends ImageViewCreateInfo ImageViewUsage2CreateInfoKHR
instance Extends ImageViewCreateInfo ImageViewSlicedCreateInfoEXT
instance Extends ImageViewCreateInfo SamplerYcbcrConversionInfo
instance Extends ImageViewCreateInfo ImageViewASTCDecodeModeEXT
instance Extends ImageViewCreateInfo OpaqueCaptureDescriptorDataCreateInfoEXT
instance Extends ImageViewCreateInfo ImageViewMinLodCreateInfoEXT
instance Extends ImageViewCreateInfo ExportMetalObjectCreateInfoEXT
instance Extends IndirectCommandsLayoutCreateInfoEXT PipelineLayoutCreateInfo
instance Extends InstanceCreateInfo DebugReportCallbackCreateInfoEXT
instance Extends InstanceCreateInfo ValidationFlagsEXT
instance Extends InstanceCreateInfo ValidationFeaturesEXT
instance Extends InstanceCreateInfo LayerSettingsCreateInfoEXT
instance Extends InstanceCreateInfo DebugUtilsMessengerCreateInfoEXT
instance Extends InstanceCreateInfo ExportMetalObjectCreateInfoEXT
instance Extends MemoryAllocateInfo ExportMemoryAllocateInfo
instance Extends MemoryAllocateInfo ImportMemoryWin32HandleInfoKHR
instance Extends MemoryAllocateInfo ExportMemoryWin32HandleInfoKHR
instance Extends MemoryAllocateInfo ImportMemoryFdInfoKHR
instance Extends MemoryAllocateInfo ImportMemoryMetalHandleInfoEXT
instance Extends MemoryAllocateInfo MemoryAllocateFlagsInfo
instance Extends MemoryAllocateInfo MemoryDedicatedAllocateInfo
instance Extends MemoryAllocateInfo ImportMemoryHostPointerInfoEXT
instance Extends MemoryAllocateInfo MemoryPriorityAllocateInfoEXT
instance Extends MemoryAllocateInfo MemoryOpaqueCaptureAddressAllocateInfo
instance Extends MemoryAllocateInfo ExportMetalObjectCreateInfoEXT
instance Extends MemoryAllocateInfo ImportMetalBufferInfoEXT
instance Extends MemoryMapInfo MemoryMapPlacedInfoEXT
instance Extends MemoryRangeBarriersInfoKHR MemoryBarrierAccessFlags3KHR
instance Extends MemoryRequirements2 MemoryDedicatedRequirements
instance Extends PhysicalDeviceExternalBufferInfo BufferUsageFlags2CreateInfo
instance Extends PhysicalDeviceExternalSemaphoreInfo SemaphoreTypeCreateInfo
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePrivateDataFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceVariablePointersFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceMultiviewFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePresentIdFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePresentId2FeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePresentWaitFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePresentWait2FeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePresentTimingFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDevice16BitStorageFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderSubgroupExtendedTypesFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceSamplerYcbcrConversionFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceProtectedMemoryFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceBlendOperationAdvancedFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceMultiDrawFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceInlineUniformBlockFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceMaintenance4Features
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceMaintenance5Features
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceMaintenance6Features
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceMaintenance7FeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceMaintenance8FeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceMaintenance9FeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceMaintenance11FeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceMaintenance10FeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderDrawParametersFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderFloat16Int8Features
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceHostQueryResetFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceGlobalPriorityQueryFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceDeviceMemoryReportFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceDescriptorIndexingFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceTimelineSemaphoreFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDevice8BitStorageFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceConditionalRenderingFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceVulkanMemoryModelFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderAtomicInt64Features
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderAtomicFloatFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderAtomicFloat2FeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceVertexAttributeDivisorFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceASTCDecodeFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceTransformFeedbackFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceComputeShaderDerivativesFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceCopyMemoryIndirectFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceMemoryDecompressionFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceMeshShaderFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceAccelerationStructureFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceRayTracingPipelineFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceRayQueryFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceRayTracingMaintenance1FeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceFragmentDensityMapFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceFragmentDensityMap2FeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceFragmentDensityMapOffsetFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceScalarBlockLayoutFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceUniformBufferStandardLayoutFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceDepthClipEnableFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceMemoryPriorityFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePageableDeviceLocalMemoryFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceBufferDeviceAddressFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceBufferDeviceAddressFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceImagelessFramebufferFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceTextureCompressionASTCHDRFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceYcbcrImageArraysFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePerformanceQueryFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderClockFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceIndexTypeUint8Features
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceFragmentShaderInterlockFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceSeparateDepthStencilLayoutsFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePrimitiveTopologyListRestartFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePipelineExecutablePropertiesFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderDemoteToHelperInvocationFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceTexelBufferAlignmentFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceSubgroupSizeControlFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceLineRasterizationFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePipelineCreationCacheControlFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceVulkan11Features
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceVulkan12Features
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceVulkan13Features
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceVulkan14Features
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceCustomBorderColorFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceBorderColorSwizzleFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceExtendedDynamicStateFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceExtendedDynamicState2FeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceExtendedDynamicState3FeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceExtendedFlagsFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceZeroInitializeWorkgroupMemoryFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderSubgroupUniformControlFlowFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceRobustness2FeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceImageRobustnessFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceWorkgroupMemoryExplicitLayoutFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePortabilitySubsetFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDevice4444FormatsFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderImageAtomicInt64FeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceFragmentShadingRateFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderTerminateInvocationFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceImage2DViewOf3DFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceImageSlicedViewOf3DFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceAttachmentFeedbackLoopDynamicStateFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceLegacyVertexAttributesFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceMutableDescriptorTypeFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceDepthClipControlFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceZeroInitializeDeviceMemoryFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceCustomResolveFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceDeviceGeneratedCommandsFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceDepthClampControlFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceVertexInputDynamicStateFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderRelaxedExtendedInstructionFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceColorWriteEnableFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceSynchronization2Features
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceUnifiedImageLayoutsFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceHostImageCopyFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePrimitivesGeneratedQueryFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceLegacyDitheringFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceMultisampledRenderToSingleSampledFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePipelineProtectedAccessFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceYcbcr2Plane444FormatsFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceProvokingVertexFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceDescriptorBufferFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderIntegerDotProductFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceFragmentShaderBarycentricFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderFmaFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceRGBA10X6FormatsFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceDynamicRenderingFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceImageViewMinLodFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceRasterizationOrderAttachmentAccessFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceGraphicsPipelineLibraryFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePipelineBinaryFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceNestedCommandBufferFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderModuleIdentifierFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceImageCompressionControlFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceImageCompressionControlSwapchainFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceSubpassMergeFeedbackFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceOpacityMicromapFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceOpacityMicromapFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePipelinePropertiesFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceNonSeamlessCubeMapFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePipelineRobustnessFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceAttachmentFeedbackLoopLayoutFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceAddressBindingReportFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceFaultFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceFaultFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePipelineLibraryGroupHandlesFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceFrameBoundaryFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceDynamicRenderingUnusedAttachmentsFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceInternallySynchronizedQueuesFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceSwapchainMaintenance1FeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceDepthBiasControlFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceRayTracingInvocationReorderFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceRayTracingPositionFetchFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderObjectFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderTileImageFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceCooperativeMatrixFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderMaximalReconvergenceFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderSubgroupRotateFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderExpectAssumeFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderFloatControls2Features
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceDynamicRenderingLocalReadFeatures
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderQuadControlFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceMapMemoryPlacedFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderBfloat16FeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderReplicatedCompositesFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePresentModeFifoLatestReadyFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceVertexAttributeRobustnessFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceDepthClampZeroOneFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderUniformBufferUnsizedArrayFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDevicePrimitiveRestartIndexFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderFloat8FeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderUntypedPointersFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShader64BitIndexingFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderLongVectorFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceTextureCompressionASTC3DFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderSubgroupPartitionedFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderSplitBarrierFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceDescriptorHeapFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceDeviceAddressCommandsFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderConstantDataFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderAbortFeaturesKHR
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceImageTilingControlFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT
instance Extends PhysicalDeviceFeatures2 PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT
instance Extends PhysicalDeviceImageFormatInfo2 ImageCreateFlags2CreateInfoKHR
instance Extends PhysicalDeviceImageFormatInfo2 ImageUsageFlags2CreateInfoKHR
instance Extends PhysicalDeviceImageFormatInfo2 PhysicalDeviceExternalImageFormatInfo
instance Extends PhysicalDeviceImageFormatInfo2 ImageFormatListCreateInfo
instance Extends PhysicalDeviceImageFormatInfo2 PhysicalDeviceImageDrmFormatModifierInfoEXT
instance Extends PhysicalDeviceImageFormatInfo2 ImageStencilUsageCreateInfo
instance Extends PhysicalDeviceImageFormatInfo2 ImageStencilUsage2CreateInfoKHR
instance Extends PhysicalDeviceImageFormatInfo2 PhysicalDeviceImageViewImageFormatInfoEXT
instance Extends PhysicalDeviceImageFormatInfo2 ImageCompressionControlEXT
instance Extends PhysicalDeviceLayeredApiPropertiesKHR PhysicalDeviceLayeredApiVulkanPropertiesKHR
instance Extends PhysicalDeviceMemoryProperties2 PhysicalDeviceMemoryBudgetPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceMultiDrawPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDevicePushDescriptorProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceDriverProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceIDProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceMultiviewProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceDiscardRectanglePropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceSubgroupProperties
instance Extends PhysicalDeviceProperties2 PhysicalDevicePointClippingProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceProtectedMemoryProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceSamplerFilterMinmaxProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceSampleLocationsPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceBlendOperationAdvancedPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceInlineUniformBlockProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceMaintenance3Properties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceMaintenance4Properties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceMaintenance5Properties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceMaintenance6Properties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceMaintenance7PropertiesKHR
instance Extends PhysicalDeviceProperties2 PhysicalDeviceLayeredApiPropertiesListKHR
instance Extends PhysicalDeviceProperties2 PhysicalDeviceMaintenance9PropertiesKHR
instance Extends PhysicalDeviceProperties2 PhysicalDeviceMaintenance10PropertiesKHR
instance Extends PhysicalDeviceProperties2 PhysicalDeviceFloatControlsProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceExternalMemoryHostPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceConservativeRasterizationPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceDescriptorIndexingProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceTimelineSemaphoreProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceVertexAttributeDivisorPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceVertexAttributeDivisorProperties
instance Extends PhysicalDeviceProperties2 PhysicalDevicePCIBusInfoPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceDepthStencilResolveProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceTransformFeedbackPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceComputeShaderDerivativesPropertiesKHR
instance Extends PhysicalDeviceProperties2 PhysicalDeviceCopyMemoryIndirectPropertiesKHR
instance Extends PhysicalDeviceProperties2 PhysicalDeviceMemoryDecompressionPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceMeshShaderPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceAccelerationStructurePropertiesKHR
instance Extends PhysicalDeviceProperties2 PhysicalDeviceRayTracingPipelinePropertiesKHR
instance Extends PhysicalDeviceProperties2 PhysicalDeviceFragmentDensityMapPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceFragmentDensityMap2PropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceFragmentDensityMapOffsetPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDevicePerformanceQueryPropertiesKHR
instance Extends PhysicalDeviceProperties2 PhysicalDeviceTexelBufferAlignmentProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceSubgroupSizeControlProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceLineRasterizationProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceVulkan11Properties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceVulkan12Properties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceVulkan13Properties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceVulkan14Properties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceCustomBorderColorPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceExtendedDynamicState3PropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceRobustness2PropertiesKHR
instance Extends PhysicalDeviceProperties2 PhysicalDevicePortabilitySubsetPropertiesKHR
instance Extends PhysicalDeviceProperties2 PhysicalDeviceFragmentShadingRatePropertiesKHR
instance Extends PhysicalDeviceProperties2 PhysicalDeviceLegacyVertexAttributesPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceDeviceGeneratedCommandsPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceHostImageCopyProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceProvokingVertexPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceDescriptorBufferPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceDescriptorBufferDensityMapPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceShaderIntegerDotProductProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceDrmPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceFragmentShaderBarycentricPropertiesKHR
instance Extends PhysicalDeviceProperties2 PhysicalDevicePipelineBinaryPropertiesKHR
instance Extends PhysicalDeviceProperties2 PhysicalDeviceGraphicsPipelineLibraryPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceNestedCommandBufferPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceShaderModuleIdentifierPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceOpacityMicromapPropertiesKHR
instance Extends PhysicalDeviceProperties2 PhysicalDeviceOpacityMicromapPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDevicePipelineRobustnessProperties
instance Extends PhysicalDeviceProperties2 PhysicalDeviceFaultPropertiesKHR
instance Extends PhysicalDeviceProperties2 PhysicalDeviceRayTracingInvocationReorderPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceShaderObjectPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceShaderTileImagePropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceCooperativeMatrixPropertiesKHR
instance Extends PhysicalDeviceProperties2 PhysicalDeviceMapMemoryPlacedPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceShaderLongVectorPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceShaderSplitBarrierPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceDescriptorHeapPropertiesEXT
instance Extends PhysicalDeviceProperties2 PhysicalDeviceShaderAbortPropertiesKHR
instance Extends PhysicalDeviceSparseImageFormatInfo2 ImageUsageFlags2CreateInfoKHR
instance Extends PhysicalDeviceSurfaceInfo2KHR SurfaceFullScreenExclusiveInfoEXT
instance Extends PhysicalDeviceSurfaceInfo2KHR SurfaceFullScreenExclusiveWin32InfoEXT
instance Extends PhysicalDeviceSurfaceInfo2KHR SurfacePresentModeKHR
instance Extends PipelineColorBlendStateCreateInfo PipelineColorBlendAdvancedStateCreateInfoEXT
instance Extends PipelineColorBlendStateCreateInfo PipelineColorWriteCreateInfoEXT
instance Extends PipelineMultisampleStateCreateInfo PipelineSampleLocationsStateCreateInfoEXT
instance Extends PipelineRasterizationStateCreateInfo PipelineRasterizationConservativeStateCreateInfoEXT
instance Extends PipelineRasterizationStateCreateInfo PipelineRasterizationStateStreamCreateInfoEXT
instance Extends PipelineRasterizationStateCreateInfo PipelineRasterizationDepthClipStateCreateInfoEXT
instance Extends PipelineRasterizationStateCreateInfo PipelineRasterizationLineStateCreateInfo
instance Extends PipelineRasterizationStateCreateInfo PipelineRasterizationProvokingVertexStateCreateInfoEXT
instance Extends PipelineRasterizationStateCreateInfo DepthBiasRepresentationInfoEXT
instance Extends PipelineShaderStageCreateInfo (ShaderModuleCreateInfo '[])
instance Extends PipelineShaderStageCreateInfo ValidationFeaturesEXT
instance Extends PipelineShaderStageCreateInfo ShaderModuleValidationCacheCreateInfoEXT
instance Extends PipelineShaderStageCreateInfo DebugUtilsObjectNameInfoEXT
instance Extends PipelineShaderStageCreateInfo PipelineShaderStageRequiredSubgroupSizeCreateInfo
instance Extends PipelineShaderStageCreateInfo PipelineShaderStageModuleIdentifierCreateInfoEXT
instance Extends PipelineShaderStageCreateInfo PipelineRobustnessCreateInfo
instance Extends PipelineShaderStageCreateInfo ShaderDescriptorSetAndBindingMappingInfoEXT
instance Extends PipelineTessellationStateCreateInfo PipelineTessellationDomainOriginStateCreateInfo
instance Extends PipelineVertexInputStateCreateInfo PipelineVertexInputDivisorStateCreateInfo
instance Extends PipelineViewportStateCreateInfo PipelineViewportDepthClipControlCreateInfoEXT
instance Extends PipelineViewportStateCreateInfo PipelineViewportDepthClampControlCreateInfoEXT
instance Extends PresentInfoKHR DisplayPresentInfoKHR
instance Extends PresentInfoKHR PresentRegionsKHR
instance Extends PresentInfoKHR DeviceGroupPresentInfoKHR
instance Extends PresentInfoKHR PresentIdKHR
instance Extends PresentInfoKHR PresentId2KHR
instance Extends PresentInfoKHR PresentTimingsInfoEXT
instance Extends PresentInfoKHR FrameBoundaryEXT
instance Extends PresentInfoKHR SwapchainPresentFenceInfoKHR
instance Extends PresentInfoKHR SwapchainPresentModeInfoKHR
instance Extends PushConstantsInfo PipelineLayoutCreateInfo
instance Extends PushDescriptorSetInfo PipelineLayoutCreateInfo
instance Extends PushDescriptorSetWithTemplateInfo PipelineLayoutCreateInfo
instance Extends QueryPoolCreateInfo QueryPoolPerformanceCreateInfoKHR
instance Extends QueueFamilyProperties2 QueueFamilyOwnershipTransferPropertiesKHR
instance Extends QueueFamilyProperties2 QueueFamilyOptimalImageTransferGranularityPropertiesKHR
instance Extends QueueFamilyProperties2 QueueFamilyGlobalPriorityProperties
instance Extends RayTracingPipelineCreateInfoKHR PipelineCreateFlags2CreateInfo
instance Extends RayTracingPipelineCreateInfoKHR PipelineBinaryInfoKHR
instance Extends RayTracingPipelineCreateInfoKHR ValidationFeaturesEXT
instance Extends RayTracingPipelineCreateInfoKHR PipelineCreationFeedbackCreateInfo
instance Extends RayTracingPipelineCreateInfoKHR PipelineRobustnessCreateInfo
instance Extends RenderPassBeginInfo DeviceGroupRenderPassBeginInfo
instance Extends RenderPassBeginInfo RenderPassSampleLocationsBeginInfoEXT
instance Extends RenderPassBeginInfo RenderPassAttachmentBeginInfo
instance Extends RenderPassCreateInfo RenderPassMultiviewCreateInfo
instance Extends RenderPassCreateInfo RenderPassInputAttachmentAspectCreateInfo
instance Extends RenderPassCreateInfo RenderPassFragmentDensityMapCreateInfoEXT
instance Extends RenderPassCreateInfo2 RenderPassFragmentDensityMapCreateInfoEXT
instance Extends RenderPassCreateInfo2 RenderPassCreationControlEXT
instance Extends RenderPassCreateInfo2 RenderPassCreationFeedbackCreateInfoEXT
instance Extends RenderingAttachmentInfo AttachmentFeedbackLoopInfoEXT
instance Extends RenderingAttachmentInfo RenderingAttachmentFlagsInfoKHR
instance Extends RenderingEndInfoKHR RenderPassFragmentDensityMapOffsetEndInfoEXT
instance Extends RenderingInfo DeviceGroupRenderPassBeginInfo
instance Extends RenderingInfo MultisampledRenderToSingleSampledInfoEXT
instance Extends RenderingInfo RenderingFragmentShadingRateAttachmentInfoKHR
instance Extends RenderingInfo RenderingFragmentDensityMapAttachmentInfoEXT
instance Extends ResolveImageInfo2 ResolveImageModeInfoKHR
instance Extends ResourceDescriptorInfoEXT DebugUtilsObjectNameInfoEXT
instance Extends SamplerCreateInfo SamplerYcbcrConversionInfo
instance Extends SamplerCreateInfo SamplerReductionModeCreateInfo
instance Extends SamplerCreateInfo DebugUtilsObjectNameInfoEXT
instance Extends SamplerCreateInfo SamplerCustomBorderColorCreateInfoEXT
instance Extends SamplerCreateInfo SamplerBorderColorComponentMappingCreateInfoEXT
instance Extends SamplerCreateInfo OpaqueCaptureDescriptorDataCreateInfoEXT
instance Extends SamplerCreateInfo SamplerCustomBorderColorIndexCreateInfoEXT
instance Extends SemaphoreCreateInfo ExportSemaphoreCreateInfo
instance Extends SemaphoreCreateInfo ExportSemaphoreWin32HandleInfoKHR
instance Extends SemaphoreCreateInfo SemaphoreTypeCreateInfo
instance Extends SemaphoreCreateInfo ExportMetalObjectCreateInfoEXT
instance Extends SemaphoreCreateInfo ImportMetalSharedEventInfoEXT
instance Extends SetDescriptorBufferOffsetsInfoEXT PipelineLayoutCreateInfo
instance Extends ShaderCreateInfoEXT ValidationFeaturesEXT
instance Extends ShaderCreateInfoEXT PipelineShaderStageRequiredSubgroupSizeCreateInfo
instance Extends ShaderCreateInfoEXT CustomResolveCreateInfoEXT
instance Extends ShaderCreateInfoEXT ShaderDescriptorSetAndBindingMappingInfoEXT
instance Extends ShaderModuleCreateInfo ValidationFeaturesEXT
instance Extends ShaderModuleCreateInfo ShaderModuleValidationCacheCreateInfoEXT
instance Extends SubmitInfo Win32KeyedMutexAcquireReleaseInfoKHR
instance Extends SubmitInfo D3D12FenceSubmitInfoKHR
instance Extends SubmitInfo DeviceGroupSubmitInfo
instance Extends SubmitInfo ProtectedSubmitInfo
instance Extends SubmitInfo TimelineSemaphoreSubmitInfo
instance Extends SubmitInfo PerformanceQuerySubmitInfoKHR
instance Extends SubmitInfo FrameBoundaryEXT
instance Extends SubmitInfo2 Win32KeyedMutexAcquireReleaseInfoKHR
instance Extends SubmitInfo2 PerformanceQuerySubmitInfoKHR
instance Extends SubmitInfo2 FrameBoundaryEXT
instance Extends SubpassDependency2 MemoryBarrier2
instance Extends SubpassDependency2 MemoryBarrierAccessFlags3KHR
instance Extends SubpassDescription2 SubpassDescriptionDepthStencilResolve
instance Extends SubpassDescription2 FragmentShadingRateAttachmentInfoKHR
instance Extends SubpassDescription2 MultisampledRenderToSingleSampledInfoEXT
instance Extends SubpassDescription2 RenderPassCreationControlEXT
instance Extends SubpassDescription2 RenderPassSubpassFeedbackCreateInfoEXT
instance Extends SubpassEndInfo RenderPassFragmentDensityMapOffsetEndInfoEXT
instance Extends SubresourceLayout2 SubresourceHostMemcpySize
instance Extends SubresourceLayout2 ImageCompressionPropertiesEXT
instance Extends SurfaceCapabilities2KHR ImageUsageFlags2CreateInfoKHR
instance Extends SurfaceCapabilities2KHR PresentTimingSurfaceCapabilitiesEXT
instance Extends SurfaceCapabilities2KHR SharedPresentSurfaceCapabilitiesKHR
instance Extends SurfaceCapabilities2KHR SwapchainFlagsSurfaceCapabilitiesEXT
instance Extends SurfaceCapabilities2KHR SharedPresentSurfaceCapabilities2KHR
instance Extends SurfaceCapabilities2KHR SurfaceProtectedCapabilitiesKHR
instance Extends SurfaceCapabilities2KHR SurfaceCapabilitiesFullScreenExclusiveEXT
instance Extends SurfaceCapabilities2KHR SurfaceCapabilitiesPresentId2KHR
instance Extends SurfaceCapabilities2KHR SurfaceCapabilitiesPresentWait2KHR
instance Extends SurfaceCapabilities2KHR SurfacePresentScalingCapabilitiesKHR
instance Extends SurfaceCapabilities2KHR SurfacePresentModeCompatibilityKHR
instance Extends SurfaceFormat2KHR ImageCompressionPropertiesEXT
instance Extends SwapchainCreateInfoKHR ImageUsageFlags2CreateInfoKHR
instance Extends SwapchainCreateInfoKHR SwapchainCounterCreateInfoEXT
instance Extends SwapchainCreateInfoKHR DeviceGroupSwapchainCreateInfoKHR
instance Extends SwapchainCreateInfoKHR ImageFormatListCreateInfo
instance Extends SwapchainCreateInfoKHR SurfaceFullScreenExclusiveInfoEXT
instance Extends SwapchainCreateInfoKHR SurfaceFullScreenExclusiveWin32InfoEXT
instance Extends SwapchainCreateInfoKHR ImageCompressionControlEXT
instance Extends SwapchainCreateInfoKHR SwapchainPresentModesCreateInfoKHR
instance Extends SwapchainCreateInfoKHR SwapchainPresentScalingCreateInfoKHR
instance Extends TensorViewCreateInfoARM OpaqueCaptureDescriptorDataCreateInfoEXT
instance Extends WriteDescriptorSet WriteDescriptorSetInlineUniformBlock
instance Extends WriteDescriptorSet WriteDescriptorSetAccelerationStructureKHR

data SomeStruct (a :: [Type] -> Type) where
  SomeStruct
    :: forall a es
     . (Extendss a es, PokeChain es, Show (Chain es))
    => a es
    -> SomeStruct a

deriving instance (forall es. Show (Chain es) => Show (a es)) => Show (SomeStruct a)

-- | The constraint is so on this instance to encourage type inference
instance Zero (a '[]) => Zero (SomeStruct a) where
  zero = SomeStruct (zero :: a '[])

-- | Forget which extensions a pointed-to struct has by casting the pointer
forgetExtensions :: Ptr (a es) -> Ptr (SomeStruct a)
forgetExtensions = castPtr

-- | Add an extension to the beginning of the struct chain
--
-- This can be used to optionally extend structs based on some condition (for
-- example, an extension or layer being available)
extendSomeStruct
  :: (Extensible a, Extends a e, ToCStruct e, Show e)
  => e
  -> SomeStruct a
  -> SomeStruct a
extendSomeStruct e (SomeStruct a) = SomeStruct (setNext a (e, getNext a))

-- | Consume a 'SomeStruct' value
withSomeStruct
  :: forall a b
   . SomeStruct a
  -> (forall es . (Extendss a es, PokeChain es, Show (Chain es)) => a es -> b)
  -> b
withSomeStruct (SomeStruct s) f = f s

-- | Write the C representation of some extended @a@ and use the pointer,
-- the pointer must not be returned from the continuation.
withSomeCStruct
  :: forall a b
   . (forall es . (Extendss a es, PokeChain es) => ToCStruct (a es))
  => SomeStruct a
  -> (forall es . (Extendss a es, PokeChain es) => Ptr (a es) -> IO b)
  -> IO b
withSomeCStruct s f = withSomeStruct s (`withCStruct` f)

-- | Given some memory for the head of the chain, allocate and poke the
-- tail and run an action.
pokeSomeCStruct
  :: (forall es . (Extendss a es, PokeChain es) => ToCStruct (a es))
  => Ptr (SomeStruct a)
  -- ^ Pointer to some memory at least the size of the head of the struct
  -- chain.
  -> SomeStruct a
  -- ^ The struct to poke
  -> IO b
  -- ^ Computation to run while the poked tail is valid
  -> IO b
pokeSomeCStruct p (SomeStruct s) = pokeCStruct (castPtr p) s

-- | Given a pointer to a struct with an unknown chain, peek the struct and
-- its chain.
peekSomeCStruct
  :: forall a
   . (Extensible a, forall es . (Extendss a es, PeekChain es) => FromCStruct (a es))
  => Ptr (SomeStruct a)
  -> IO (SomeStruct a)
peekSomeCStruct p = do
  head'  <- peekCStruct (castPtr @_ @(a '[]) p)
  pNext <- peek @(Ptr BaseOutStructure) (p `plusPtr` 8)
  peekSomeChain @a pNext $ \tail' -> SomeStruct (setNext head' tail')

peekSomeChain
  :: forall a b
   . (Extensible a)
  => Ptr BaseOutStructure
  -> (  forall es
      . (Extendss a es, PokeChain es, Show (Chain es))
     => Chain es
     -> b
     )
  -> IO b
peekSomeChain p c = if p == nullPtr
  then pure (c ())
  else do
    baseOut <- peek p
    join
      $ peekChainHead @a (case baseOut of BaseOutStructure{sType} -> sType)
                         (castPtr @BaseOutStructure @() p)
      $ \head' -> peekSomeChain @a (case baseOut of BaseOutStructure{next} -> next)
                                  (\tail' -> c (head', tail'))

peekChainHead
  :: forall a b
   . Extensible a
  => StructureType
  -> Ptr ()
  -> (forall e . (Extends a e, ToCStruct e, Show e) => e -> b)
  -> IO b
peekChainHead ty p c = case ty of
  STRUCTURE_TYPE_BUFFER_USAGE_FLAGS_2_CREATE_INFO -> go @BufferUsageFlags2CreateInfo
  STRUCTURE_TYPE_IMAGE_CREATE_FLAGS_2_CREATE_INFO_KHR -> go @ImageCreateFlags2CreateInfoKHR
  STRUCTURE_TYPE_IMAGE_USAGE_FLAGS_2_CREATE_INFO_KHR -> go @ImageUsageFlags2CreateInfoKHR
  STRUCTURE_TYPE_SHADER_MODULE_CREATE_INFO -> go @(ShaderModuleCreateInfo '[])
  STRUCTURE_TYPE_PIPELINE_CREATE_FLAGS_2_CREATE_INFO -> go @PipelineCreateFlags2CreateInfo
  STRUCTURE_TYPE_PIPELINE_BINARY_INFO_KHR -> go @PipelineBinaryInfoKHR
  STRUCTURE_TYPE_PIPELINE_LAYOUT_CREATE_INFO -> go @PipelineLayoutCreateInfo
  STRUCTURE_TYPE_DISPLAY_PRESENT_INFO_KHR -> go @DisplayPresentInfoKHR
  STRUCTURE_TYPE_DEBUG_REPORT_CALLBACK_CREATE_INFO_EXT -> go @DebugReportCallbackCreateInfoEXT
  STRUCTURE_TYPE_VALIDATION_FLAGS_EXT -> go @ValidationFlagsEXT
  STRUCTURE_TYPE_VALIDATION_FEATURES_EXT -> go @ValidationFeaturesEXT
  STRUCTURE_TYPE_LAYER_SETTINGS_CREATE_INFO_EXT -> go @LayerSettingsCreateInfoEXT
  STRUCTURE_TYPE_DEVICE_PRIVATE_DATA_CREATE_INFO -> go @DevicePrivateDataCreateInfo
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PRIVATE_DATA_FEATURES -> go @PhysicalDevicePrivateDataFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MULTI_DRAW_PROPERTIES_EXT -> go @PhysicalDeviceMultiDrawPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_FEATURES_2 -> go @(PhysicalDeviceFeatures2 '[])
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PUSH_DESCRIPTOR_PROPERTIES -> go @PhysicalDevicePushDescriptorProperties
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DRIVER_PROPERTIES -> go @PhysicalDeviceDriverProperties
  STRUCTURE_TYPE_PRESENT_REGIONS_KHR -> go @PresentRegionsKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_VARIABLE_POINTERS_FEATURES -> go @PhysicalDeviceVariablePointersFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_EXTERNAL_IMAGE_FORMAT_INFO -> go @PhysicalDeviceExternalImageFormatInfo
  STRUCTURE_TYPE_EXTERNAL_IMAGE_FORMAT_PROPERTIES -> go @ExternalImageFormatProperties
  STRUCTURE_TYPE_PHYSICAL_DEVICE_ID_PROPERTIES -> go @PhysicalDeviceIDProperties
  STRUCTURE_TYPE_EXTERNAL_MEMORY_IMAGE_CREATE_INFO -> go @ExternalMemoryImageCreateInfo
  STRUCTURE_TYPE_EXTERNAL_MEMORY_BUFFER_CREATE_INFO -> go @ExternalMemoryBufferCreateInfo
  STRUCTURE_TYPE_EXPORT_MEMORY_ALLOCATE_INFO -> go @ExportMemoryAllocateInfo
  STRUCTURE_TYPE_IMPORT_MEMORY_WIN32_HANDLE_INFO_KHR -> go @ImportMemoryWin32HandleInfoKHR
  STRUCTURE_TYPE_EXPORT_MEMORY_WIN32_HANDLE_INFO_KHR -> go @ExportMemoryWin32HandleInfoKHR
  STRUCTURE_TYPE_IMPORT_MEMORY_FD_INFO_KHR -> go @ImportMemoryFdInfoKHR
  STRUCTURE_TYPE_WIN32_KEYED_MUTEX_ACQUIRE_RELEASE_INFO_KHR -> go @Win32KeyedMutexAcquireReleaseInfoKHR
  STRUCTURE_TYPE_IMPORT_MEMORY_METAL_HANDLE_INFO_EXT -> go @ImportMemoryMetalHandleInfoEXT
  STRUCTURE_TYPE_EXPORT_SEMAPHORE_CREATE_INFO -> go @ExportSemaphoreCreateInfo
  STRUCTURE_TYPE_EXPORT_SEMAPHORE_WIN32_HANDLE_INFO_KHR -> go @ExportSemaphoreWin32HandleInfoKHR
  STRUCTURE_TYPE_D3D12_FENCE_SUBMIT_INFO_KHR -> go @D3D12FenceSubmitInfoKHR
  STRUCTURE_TYPE_EXPORT_FENCE_CREATE_INFO -> go @ExportFenceCreateInfo
  STRUCTURE_TYPE_EXPORT_FENCE_WIN32_HANDLE_INFO_KHR -> go @ExportFenceWin32HandleInfoKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MULTIVIEW_FEATURES -> go @PhysicalDeviceMultiviewFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MULTIVIEW_PROPERTIES -> go @PhysicalDeviceMultiviewProperties
  STRUCTURE_TYPE_RENDER_PASS_MULTIVIEW_CREATE_INFO -> go @RenderPassMultiviewCreateInfo
  STRUCTURE_TYPE_SWAPCHAIN_COUNTER_CREATE_INFO_EXT -> go @SwapchainCounterCreateInfoEXT
  STRUCTURE_TYPE_MEMORY_ALLOCATE_FLAGS_INFO -> go @MemoryAllocateFlagsInfo
  STRUCTURE_TYPE_BIND_BUFFER_MEMORY_DEVICE_GROUP_INFO -> go @BindBufferMemoryDeviceGroupInfo
  STRUCTURE_TYPE_BIND_IMAGE_MEMORY_DEVICE_GROUP_INFO -> go @BindImageMemoryDeviceGroupInfo
  STRUCTURE_TYPE_DEVICE_GROUP_RENDER_PASS_BEGIN_INFO -> go @DeviceGroupRenderPassBeginInfo
  STRUCTURE_TYPE_DEVICE_GROUP_COMMAND_BUFFER_BEGIN_INFO -> go @DeviceGroupCommandBufferBeginInfo
  STRUCTURE_TYPE_DEVICE_GROUP_SUBMIT_INFO -> go @DeviceGroupSubmitInfo
  STRUCTURE_TYPE_DEVICE_GROUP_BIND_SPARSE_INFO -> go @DeviceGroupBindSparseInfo
  STRUCTURE_TYPE_IMAGE_SWAPCHAIN_CREATE_INFO_KHR -> go @ImageSwapchainCreateInfoKHR
  STRUCTURE_TYPE_BIND_IMAGE_MEMORY_SWAPCHAIN_INFO_KHR -> go @BindImageMemorySwapchainInfoKHR
  STRUCTURE_TYPE_DEVICE_GROUP_PRESENT_INFO_KHR -> go @DeviceGroupPresentInfoKHR
  STRUCTURE_TYPE_DEVICE_GROUP_DEVICE_CREATE_INFO -> go @DeviceGroupDeviceCreateInfo
  STRUCTURE_TYPE_DEVICE_GROUP_SWAPCHAIN_CREATE_INFO_KHR -> go @DeviceGroupSwapchainCreateInfoKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PRESENT_ID_FEATURES_KHR -> go @PhysicalDevicePresentIdFeaturesKHR
  STRUCTURE_TYPE_PRESENT_ID_KHR -> go @PresentIdKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PRESENT_ID_2_FEATURES_KHR -> go @PhysicalDevicePresentId2FeaturesKHR
  STRUCTURE_TYPE_PRESENT_ID_2_KHR -> go @PresentId2KHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PRESENT_WAIT_FEATURES_KHR -> go @PhysicalDevicePresentWaitFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PRESENT_WAIT_2_FEATURES_KHR -> go @PhysicalDevicePresentWait2FeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PRESENT_TIMING_FEATURES_EXT -> go @PhysicalDevicePresentTimingFeaturesEXT
  STRUCTURE_TYPE_PRESENT_TIMING_SURFACE_CAPABILITIES_EXT -> go @PresentTimingSurfaceCapabilitiesEXT
  STRUCTURE_TYPE_PRESENT_TIMINGS_INFO_EXT -> go @PresentTimingsInfoEXT
  STRUCTURE_TYPE_SWAPCHAIN_CALIBRATED_TIMESTAMP_INFO_EXT -> go @SwapchainCalibratedTimestampInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DISCARD_RECTANGLE_PROPERTIES_EXT -> go @PhysicalDeviceDiscardRectanglePropertiesEXT
  STRUCTURE_TYPE_PIPELINE_DISCARD_RECTANGLE_STATE_CREATE_INFO_EXT -> go @PipelineDiscardRectangleStateCreateInfoEXT
  STRUCTURE_TYPE_RENDER_PASS_INPUT_ATTACHMENT_ASPECT_CREATE_INFO -> go @RenderPassInputAttachmentAspectCreateInfo
  STRUCTURE_TYPE_SHARED_PRESENT_SURFACE_CAPABILITIES_KHR -> go @SharedPresentSurfaceCapabilitiesKHR
  STRUCTURE_TYPE_SWAPCHAIN_FLAGS_SURFACE_CAPABILITIES_EXT -> go @SwapchainFlagsSurfaceCapabilitiesEXT
  STRUCTURE_TYPE_SHARED_PRESENT_SURFACE_CAPABILITIES_2_KHR -> go @SharedPresentSurfaceCapabilities2KHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_16BIT_STORAGE_FEATURES -> go @PhysicalDevice16BitStorageFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SUBGROUP_PROPERTIES -> go @PhysicalDeviceSubgroupProperties
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_SUBGROUP_EXTENDED_TYPES_FEATURES -> go @PhysicalDeviceShaderSubgroupExtendedTypesFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_POINT_CLIPPING_PROPERTIES -> go @PhysicalDevicePointClippingProperties
  STRUCTURE_TYPE_MEMORY_DEDICATED_REQUIREMENTS -> go @MemoryDedicatedRequirements
  STRUCTURE_TYPE_MEMORY_DEDICATED_ALLOCATE_INFO -> go @MemoryDedicatedAllocateInfo
  STRUCTURE_TYPE_IMAGE_VIEW_USAGE_CREATE_INFO -> go @ImageViewUsageCreateInfo
  STRUCTURE_TYPE_IMAGE_VIEW_USAGE_2_CREATE_INFO_KHR -> go @ImageViewUsage2CreateInfoKHR
  STRUCTURE_TYPE_IMAGE_VIEW_SLICED_CREATE_INFO_EXT -> go @ImageViewSlicedCreateInfoEXT
  STRUCTURE_TYPE_PIPELINE_TESSELLATION_DOMAIN_ORIGIN_STATE_CREATE_INFO -> go @PipelineTessellationDomainOriginStateCreateInfo
  STRUCTURE_TYPE_SAMPLER_YCBCR_CONVERSION_INFO -> go @SamplerYcbcrConversionInfo
  STRUCTURE_TYPE_BIND_IMAGE_PLANE_MEMORY_INFO -> go @BindImagePlaneMemoryInfo
  STRUCTURE_TYPE_IMAGE_PLANE_MEMORY_REQUIREMENTS_INFO -> go @ImagePlaneMemoryRequirementsInfo
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SAMPLER_YCBCR_CONVERSION_FEATURES -> go @PhysicalDeviceSamplerYcbcrConversionFeatures
  STRUCTURE_TYPE_SAMPLER_YCBCR_CONVERSION_IMAGE_FORMAT_PROPERTIES -> go @SamplerYcbcrConversionImageFormatProperties
  STRUCTURE_TYPE_PROTECTED_SUBMIT_INFO -> go @ProtectedSubmitInfo
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PROTECTED_MEMORY_FEATURES -> go @PhysicalDeviceProtectedMemoryFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PROTECTED_MEMORY_PROPERTIES -> go @PhysicalDeviceProtectedMemoryProperties
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SAMPLER_FILTER_MINMAX_PROPERTIES -> go @PhysicalDeviceSamplerFilterMinmaxProperties
  STRUCTURE_TYPE_SAMPLE_LOCATIONS_INFO_EXT -> go @SampleLocationsInfoEXT
  STRUCTURE_TYPE_RENDER_PASS_SAMPLE_LOCATIONS_BEGIN_INFO_EXT -> go @RenderPassSampleLocationsBeginInfoEXT
  STRUCTURE_TYPE_PIPELINE_SAMPLE_LOCATIONS_STATE_CREATE_INFO_EXT -> go @PipelineSampleLocationsStateCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SAMPLE_LOCATIONS_PROPERTIES_EXT -> go @PhysicalDeviceSampleLocationsPropertiesEXT
  STRUCTURE_TYPE_SAMPLER_REDUCTION_MODE_CREATE_INFO -> go @SamplerReductionModeCreateInfo
  STRUCTURE_TYPE_PHYSICAL_DEVICE_BLEND_OPERATION_ADVANCED_FEATURES_EXT -> go @PhysicalDeviceBlendOperationAdvancedFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MULTI_DRAW_FEATURES_EXT -> go @PhysicalDeviceMultiDrawFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_BLEND_OPERATION_ADVANCED_PROPERTIES_EXT -> go @PhysicalDeviceBlendOperationAdvancedPropertiesEXT
  STRUCTURE_TYPE_PIPELINE_COLOR_BLEND_ADVANCED_STATE_CREATE_INFO_EXT -> go @PipelineColorBlendAdvancedStateCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_INLINE_UNIFORM_BLOCK_FEATURES -> go @PhysicalDeviceInlineUniformBlockFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_INLINE_UNIFORM_BLOCK_PROPERTIES -> go @PhysicalDeviceInlineUniformBlockProperties
  STRUCTURE_TYPE_WRITE_DESCRIPTOR_SET_INLINE_UNIFORM_BLOCK -> go @WriteDescriptorSetInlineUniformBlock
  STRUCTURE_TYPE_DESCRIPTOR_POOL_INLINE_UNIFORM_BLOCK_CREATE_INFO -> go @DescriptorPoolInlineUniformBlockCreateInfo
  STRUCTURE_TYPE_IMAGE_FORMAT_LIST_CREATE_INFO -> go @ImageFormatListCreateInfo
  STRUCTURE_TYPE_SHADER_MODULE_VALIDATION_CACHE_CREATE_INFO_EXT -> go @ShaderModuleValidationCacheCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_3_PROPERTIES -> go @PhysicalDeviceMaintenance3Properties
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_4_FEATURES -> go @PhysicalDeviceMaintenance4Features
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_4_PROPERTIES -> go @PhysicalDeviceMaintenance4Properties
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_5_FEATURES -> go @PhysicalDeviceMaintenance5Features
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_5_PROPERTIES -> go @PhysicalDeviceMaintenance5Properties
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_6_FEATURES -> go @PhysicalDeviceMaintenance6Features
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_6_PROPERTIES -> go @PhysicalDeviceMaintenance6Properties
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_7_FEATURES_KHR -> go @PhysicalDeviceMaintenance7FeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_7_PROPERTIES_KHR -> go @PhysicalDeviceMaintenance7PropertiesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_LAYERED_API_PROPERTIES_LIST_KHR -> go @PhysicalDeviceLayeredApiPropertiesListKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_LAYERED_API_VULKAN_PROPERTIES_KHR -> go @PhysicalDeviceLayeredApiVulkanPropertiesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_8_FEATURES_KHR -> go @PhysicalDeviceMaintenance8FeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_9_FEATURES_KHR -> go @PhysicalDeviceMaintenance9FeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_9_PROPERTIES_KHR -> go @PhysicalDeviceMaintenance9PropertiesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_11_FEATURES_KHR -> go @PhysicalDeviceMaintenance11FeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_10_PROPERTIES_KHR -> go @PhysicalDeviceMaintenance10PropertiesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MAINTENANCE_10_FEATURES_KHR -> go @PhysicalDeviceMaintenance10FeaturesKHR
  STRUCTURE_TYPE_QUEUE_FAMILY_OWNERSHIP_TRANSFER_PROPERTIES_KHR -> go @QueueFamilyOwnershipTransferPropertiesKHR
  STRUCTURE_TYPE_QUEUE_FAMILY_OPTIMAL_IMAGE_TRANSFER_GRANULARITY_PROPERTIES_KHR -> go @QueueFamilyOptimalImageTransferGranularityPropertiesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_DRAW_PARAMETERS_FEATURES -> go @PhysicalDeviceShaderDrawParametersFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_FLOAT16_INT8_FEATURES -> go @PhysicalDeviceShaderFloat16Int8Features
  STRUCTURE_TYPE_PHYSICAL_DEVICE_FLOAT_CONTROLS_PROPERTIES -> go @PhysicalDeviceFloatControlsProperties
  STRUCTURE_TYPE_PHYSICAL_DEVICE_HOST_QUERY_RESET_FEATURES -> go @PhysicalDeviceHostQueryResetFeatures
  STRUCTURE_TYPE_DEVICE_QUEUE_GLOBAL_PRIORITY_CREATE_INFO -> go @DeviceQueueGlobalPriorityCreateInfo
  STRUCTURE_TYPE_PHYSICAL_DEVICE_GLOBAL_PRIORITY_QUERY_FEATURES -> go @PhysicalDeviceGlobalPriorityQueryFeatures
  STRUCTURE_TYPE_QUEUE_FAMILY_GLOBAL_PRIORITY_PROPERTIES -> go @QueueFamilyGlobalPriorityProperties
  STRUCTURE_TYPE_DEBUG_UTILS_OBJECT_NAME_INFO_EXT -> go @DebugUtilsObjectNameInfoEXT
  STRUCTURE_TYPE_DEBUG_UTILS_MESSENGER_CREATE_INFO_EXT -> go @DebugUtilsMessengerCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DEVICE_MEMORY_REPORT_FEATURES_EXT -> go @PhysicalDeviceDeviceMemoryReportFeaturesEXT
  STRUCTURE_TYPE_DEVICE_DEVICE_MEMORY_REPORT_CREATE_INFO_EXT -> go @DeviceDeviceMemoryReportCreateInfoEXT
  STRUCTURE_TYPE_IMPORT_MEMORY_HOST_POINTER_INFO_EXT -> go @ImportMemoryHostPointerInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_EXTERNAL_MEMORY_HOST_PROPERTIES_EXT -> go @PhysicalDeviceExternalMemoryHostPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_CONSERVATIVE_RASTERIZATION_PROPERTIES_EXT -> go @PhysicalDeviceConservativeRasterizationPropertiesEXT
  STRUCTURE_TYPE_PIPELINE_RASTERIZATION_CONSERVATIVE_STATE_CREATE_INFO_EXT -> go @PipelineRasterizationConservativeStateCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DESCRIPTOR_INDEXING_FEATURES -> go @PhysicalDeviceDescriptorIndexingFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DESCRIPTOR_INDEXING_PROPERTIES -> go @PhysicalDeviceDescriptorIndexingProperties
  STRUCTURE_TYPE_DESCRIPTOR_SET_LAYOUT_BINDING_FLAGS_CREATE_INFO -> go @DescriptorSetLayoutBindingFlagsCreateInfo
  STRUCTURE_TYPE_DESCRIPTOR_SET_VARIABLE_DESCRIPTOR_COUNT_ALLOCATE_INFO -> go @DescriptorSetVariableDescriptorCountAllocateInfo
  STRUCTURE_TYPE_DESCRIPTOR_SET_VARIABLE_DESCRIPTOR_COUNT_LAYOUT_SUPPORT -> go @DescriptorSetVariableDescriptorCountLayoutSupport
  STRUCTURE_TYPE_PHYSICAL_DEVICE_TIMELINE_SEMAPHORE_FEATURES -> go @PhysicalDeviceTimelineSemaphoreFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_TIMELINE_SEMAPHORE_PROPERTIES -> go @PhysicalDeviceTimelineSemaphoreProperties
  STRUCTURE_TYPE_SEMAPHORE_TYPE_CREATE_INFO -> go @SemaphoreTypeCreateInfo
  STRUCTURE_TYPE_TIMELINE_SEMAPHORE_SUBMIT_INFO -> go @TimelineSemaphoreSubmitInfo
  STRUCTURE_TYPE_PIPELINE_VERTEX_INPUT_DIVISOR_STATE_CREATE_INFO -> go @PipelineVertexInputDivisorStateCreateInfo
  STRUCTURE_TYPE_PHYSICAL_DEVICE_VERTEX_ATTRIBUTE_DIVISOR_PROPERTIES_EXT -> go @PhysicalDeviceVertexAttributeDivisorPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_VERTEX_ATTRIBUTE_DIVISOR_PROPERTIES -> go @PhysicalDeviceVertexAttributeDivisorProperties
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PCI_BUS_INFO_PROPERTIES_EXT -> go @PhysicalDevicePCIBusInfoPropertiesEXT
  STRUCTURE_TYPE_COMMAND_BUFFER_INHERITANCE_CONDITIONAL_RENDERING_INFO_EXT -> go @CommandBufferInheritanceConditionalRenderingInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_8BIT_STORAGE_FEATURES -> go @PhysicalDevice8BitStorageFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_CONDITIONAL_RENDERING_FEATURES_EXT -> go @PhysicalDeviceConditionalRenderingFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_MEMORY_MODEL_FEATURES -> go @PhysicalDeviceVulkanMemoryModelFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_ATOMIC_INT64_FEATURES -> go @PhysicalDeviceShaderAtomicInt64Features
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_ATOMIC_FLOAT_FEATURES_EXT -> go @PhysicalDeviceShaderAtomicFloatFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_ATOMIC_FLOAT_2_FEATURES_EXT -> go @PhysicalDeviceShaderAtomicFloat2FeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_VERTEX_ATTRIBUTE_DIVISOR_FEATURES -> go @PhysicalDeviceVertexAttributeDivisorFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DEPTH_STENCIL_RESOLVE_PROPERTIES -> go @PhysicalDeviceDepthStencilResolveProperties
  STRUCTURE_TYPE_SUBPASS_DESCRIPTION_DEPTH_STENCIL_RESOLVE -> go @SubpassDescriptionDepthStencilResolve
  STRUCTURE_TYPE_IMAGE_VIEW_ASTC_DECODE_MODE_EXT -> go @ImageViewASTCDecodeModeEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_ASTC_DECODE_FEATURES_EXT -> go @PhysicalDeviceASTCDecodeFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_TRANSFORM_FEEDBACK_FEATURES_EXT -> go @PhysicalDeviceTransformFeedbackFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_TRANSFORM_FEEDBACK_PROPERTIES_EXT -> go @PhysicalDeviceTransformFeedbackPropertiesEXT
  STRUCTURE_TYPE_PIPELINE_RASTERIZATION_STATE_STREAM_CREATE_INFO_EXT -> go @PipelineRasterizationStateStreamCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_COMPUTE_SHADER_DERIVATIVES_FEATURES_KHR -> go @PhysicalDeviceComputeShaderDerivativesFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_COMPUTE_SHADER_DERIVATIVES_PROPERTIES_KHR -> go @PhysicalDeviceComputeShaderDerivativesPropertiesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_COPY_MEMORY_INDIRECT_FEATURES_KHR -> go @PhysicalDeviceCopyMemoryIndirectFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_COPY_MEMORY_INDIRECT_PROPERTIES_KHR -> go @PhysicalDeviceCopyMemoryIndirectPropertiesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MEMORY_DECOMPRESSION_FEATURES_EXT -> go @PhysicalDeviceMemoryDecompressionFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MEMORY_DECOMPRESSION_PROPERTIES_EXT -> go @PhysicalDeviceMemoryDecompressionPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MESH_SHADER_FEATURES_EXT -> go @PhysicalDeviceMeshShaderFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MESH_SHADER_PROPERTIES_EXT -> go @PhysicalDeviceMeshShaderPropertiesEXT
  STRUCTURE_TYPE_WRITE_DESCRIPTOR_SET_ACCELERATION_STRUCTURE_KHR -> go @WriteDescriptorSetAccelerationStructureKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_ACCELERATION_STRUCTURE_FEATURES_KHR -> go @PhysicalDeviceAccelerationStructureFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_RAY_TRACING_PIPELINE_FEATURES_KHR -> go @PhysicalDeviceRayTracingPipelineFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_RAY_QUERY_FEATURES_KHR -> go @PhysicalDeviceRayQueryFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_ACCELERATION_STRUCTURE_PROPERTIES_KHR -> go @PhysicalDeviceAccelerationStructurePropertiesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_RAY_TRACING_PIPELINE_PROPERTIES_KHR -> go @PhysicalDeviceRayTracingPipelinePropertiesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_RAY_TRACING_MAINTENANCE_1_FEATURES_KHR -> go @PhysicalDeviceRayTracingMaintenance1FeaturesKHR
  STRUCTURE_TYPE_DRM_FORMAT_MODIFIER_PROPERTIES_LIST_EXT -> go @DrmFormatModifierPropertiesListEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_IMAGE_DRM_FORMAT_MODIFIER_INFO_EXT -> go @PhysicalDeviceImageDrmFormatModifierInfoEXT
  STRUCTURE_TYPE_IMAGE_DRM_FORMAT_MODIFIER_LIST_CREATE_INFO_EXT -> go @ImageDrmFormatModifierListCreateInfoEXT
  STRUCTURE_TYPE_IMAGE_DRM_FORMAT_MODIFIER_EXPLICIT_CREATE_INFO_EXT -> go @ImageDrmFormatModifierExplicitCreateInfoEXT
  STRUCTURE_TYPE_IMAGE_STENCIL_USAGE_CREATE_INFO -> go @ImageStencilUsageCreateInfo
  STRUCTURE_TYPE_IMAGE_STENCIL_USAGE_2_CREATE_INFO_KHR -> go @ImageStencilUsage2CreateInfoKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_FRAGMENT_DENSITY_MAP_FEATURES_EXT -> go @PhysicalDeviceFragmentDensityMapFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_FRAGMENT_DENSITY_MAP_2_FEATURES_EXT -> go @PhysicalDeviceFragmentDensityMap2FeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_FRAGMENT_DENSITY_MAP_OFFSET_FEATURES_EXT -> go @PhysicalDeviceFragmentDensityMapOffsetFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_FRAGMENT_DENSITY_MAP_PROPERTIES_EXT -> go @PhysicalDeviceFragmentDensityMapPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_FRAGMENT_DENSITY_MAP_2_PROPERTIES_EXT -> go @PhysicalDeviceFragmentDensityMap2PropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_FRAGMENT_DENSITY_MAP_OFFSET_PROPERTIES_EXT -> go @PhysicalDeviceFragmentDensityMapOffsetPropertiesEXT
  STRUCTURE_TYPE_RENDER_PASS_FRAGMENT_DENSITY_MAP_CREATE_INFO_EXT -> go @RenderPassFragmentDensityMapCreateInfoEXT
  STRUCTURE_TYPE_RENDER_PASS_FRAGMENT_DENSITY_MAP_OFFSET_END_INFO_EXT -> go @RenderPassFragmentDensityMapOffsetEndInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SCALAR_BLOCK_LAYOUT_FEATURES -> go @PhysicalDeviceScalarBlockLayoutFeatures
  STRUCTURE_TYPE_SURFACE_PROTECTED_CAPABILITIES_KHR -> go @SurfaceProtectedCapabilitiesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_UNIFORM_BUFFER_STANDARD_LAYOUT_FEATURES -> go @PhysicalDeviceUniformBufferStandardLayoutFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DEPTH_CLIP_ENABLE_FEATURES_EXT -> go @PhysicalDeviceDepthClipEnableFeaturesEXT
  STRUCTURE_TYPE_PIPELINE_RASTERIZATION_DEPTH_CLIP_STATE_CREATE_INFO_EXT -> go @PipelineRasterizationDepthClipStateCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MEMORY_BUDGET_PROPERTIES_EXT -> go @PhysicalDeviceMemoryBudgetPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MEMORY_PRIORITY_FEATURES_EXT -> go @PhysicalDeviceMemoryPriorityFeaturesEXT
  STRUCTURE_TYPE_MEMORY_PRIORITY_ALLOCATE_INFO_EXT -> go @MemoryPriorityAllocateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PAGEABLE_DEVICE_LOCAL_MEMORY_FEATURES_EXT -> go @PhysicalDevicePageableDeviceLocalMemoryFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_BUFFER_DEVICE_ADDRESS_FEATURES -> go @PhysicalDeviceBufferDeviceAddressFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_BUFFER_DEVICE_ADDRESS_FEATURES_EXT -> go @PhysicalDeviceBufferDeviceAddressFeaturesEXT
  STRUCTURE_TYPE_BUFFER_OPAQUE_CAPTURE_ADDRESS_CREATE_INFO -> go @BufferOpaqueCaptureAddressCreateInfo
  STRUCTURE_TYPE_BUFFER_DEVICE_ADDRESS_CREATE_INFO_EXT -> go @BufferDeviceAddressCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_IMAGE_VIEW_IMAGE_FORMAT_INFO_EXT -> go @PhysicalDeviceImageViewImageFormatInfoEXT
  STRUCTURE_TYPE_FILTER_CUBIC_IMAGE_VIEW_IMAGE_FORMAT_PROPERTIES_EXT -> go @FilterCubicImageViewImageFormatPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_IMAGELESS_FRAMEBUFFER_FEATURES -> go @PhysicalDeviceImagelessFramebufferFeatures
  STRUCTURE_TYPE_FRAMEBUFFER_ATTACHMENTS_CREATE_INFO -> go @FramebufferAttachmentsCreateInfo
  STRUCTURE_TYPE_RENDER_PASS_ATTACHMENT_BEGIN_INFO -> go @RenderPassAttachmentBeginInfo
  STRUCTURE_TYPE_PHYSICAL_DEVICE_TEXTURE_COMPRESSION_ASTC_HDR_FEATURES -> go @PhysicalDeviceTextureCompressionASTCHDRFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_YCBCR_IMAGE_ARRAYS_FEATURES_EXT -> go @PhysicalDeviceYcbcrImageArraysFeaturesEXT
  STRUCTURE_TYPE_PIPELINE_CREATION_FEEDBACK_CREATE_INFO -> go @PipelineCreationFeedbackCreateInfo
  STRUCTURE_TYPE_SURFACE_FULL_SCREEN_EXCLUSIVE_INFO_EXT -> go @SurfaceFullScreenExclusiveInfoEXT
  STRUCTURE_TYPE_SURFACE_FULL_SCREEN_EXCLUSIVE_WIN32_INFO_EXT -> go @SurfaceFullScreenExclusiveWin32InfoEXT
  STRUCTURE_TYPE_SURFACE_CAPABILITIES_FULL_SCREEN_EXCLUSIVE_EXT -> go @SurfaceCapabilitiesFullScreenExclusiveEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PERFORMANCE_QUERY_FEATURES_KHR -> go @PhysicalDevicePerformanceQueryFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PERFORMANCE_QUERY_PROPERTIES_KHR -> go @PhysicalDevicePerformanceQueryPropertiesKHR
  STRUCTURE_TYPE_QUERY_POOL_PERFORMANCE_CREATE_INFO_KHR -> go @QueryPoolPerformanceCreateInfoKHR
  STRUCTURE_TYPE_PERFORMANCE_QUERY_SUBMIT_INFO_KHR -> go @PerformanceQuerySubmitInfoKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_CLOCK_FEATURES_KHR -> go @PhysicalDeviceShaderClockFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_INDEX_TYPE_UINT8_FEATURES -> go @PhysicalDeviceIndexTypeUint8Features
  STRUCTURE_TYPE_PHYSICAL_DEVICE_FRAGMENT_SHADER_INTERLOCK_FEATURES_EXT -> go @PhysicalDeviceFragmentShaderInterlockFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SEPARATE_DEPTH_STENCIL_LAYOUTS_FEATURES -> go @PhysicalDeviceSeparateDepthStencilLayoutsFeatures
  STRUCTURE_TYPE_ATTACHMENT_REFERENCE_STENCIL_LAYOUT -> go @AttachmentReferenceStencilLayout
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PRIMITIVE_TOPOLOGY_LIST_RESTART_FEATURES_EXT -> go @PhysicalDevicePrimitiveTopologyListRestartFeaturesEXT
  STRUCTURE_TYPE_ATTACHMENT_DESCRIPTION_STENCIL_LAYOUT -> go @AttachmentDescriptionStencilLayout
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PIPELINE_EXECUTABLE_PROPERTIES_FEATURES_KHR -> go @PhysicalDevicePipelineExecutablePropertiesFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_DEMOTE_TO_HELPER_INVOCATION_FEATURES -> go @PhysicalDeviceShaderDemoteToHelperInvocationFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_TEXEL_BUFFER_ALIGNMENT_FEATURES_EXT -> go @PhysicalDeviceTexelBufferAlignmentFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_TEXEL_BUFFER_ALIGNMENT_PROPERTIES -> go @PhysicalDeviceTexelBufferAlignmentProperties
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SUBGROUP_SIZE_CONTROL_FEATURES -> go @PhysicalDeviceSubgroupSizeControlFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SUBGROUP_SIZE_CONTROL_PROPERTIES -> go @PhysicalDeviceSubgroupSizeControlProperties
  STRUCTURE_TYPE_PIPELINE_SHADER_STAGE_REQUIRED_SUBGROUP_SIZE_CREATE_INFO -> go @PipelineShaderStageRequiredSubgroupSizeCreateInfo
  STRUCTURE_TYPE_MEMORY_OPAQUE_CAPTURE_ADDRESS_ALLOCATE_INFO -> go @MemoryOpaqueCaptureAddressAllocateInfo
  STRUCTURE_TYPE_PHYSICAL_DEVICE_LINE_RASTERIZATION_FEATURES -> go @PhysicalDeviceLineRasterizationFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_LINE_RASTERIZATION_PROPERTIES -> go @PhysicalDeviceLineRasterizationProperties
  STRUCTURE_TYPE_PIPELINE_RASTERIZATION_LINE_STATE_CREATE_INFO -> go @PipelineRasterizationLineStateCreateInfo
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PIPELINE_CREATION_CACHE_CONTROL_FEATURES -> go @PhysicalDevicePipelineCreationCacheControlFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_1_FEATURES -> go @PhysicalDeviceVulkan11Features
  STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_1_PROPERTIES -> go @PhysicalDeviceVulkan11Properties
  STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_2_FEATURES -> go @PhysicalDeviceVulkan12Features
  STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_2_PROPERTIES -> go @PhysicalDeviceVulkan12Properties
  STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_3_FEATURES -> go @PhysicalDeviceVulkan13Features
  STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_3_PROPERTIES -> go @PhysicalDeviceVulkan13Properties
  STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_4_FEATURES -> go @PhysicalDeviceVulkan14Features
  STRUCTURE_TYPE_PHYSICAL_DEVICE_VULKAN_1_4_PROPERTIES -> go @PhysicalDeviceVulkan14Properties
  STRUCTURE_TYPE_SAMPLER_CUSTOM_BORDER_COLOR_CREATE_INFO_EXT -> throwIO $ IOError Nothing InvalidArgument "peekChainHead" ("struct type STRUCTURE_TYPE_SAMPLER_CUSTOM_BORDER_COLOR_CREATE_INFO_EXT contains an undiscriminated union (ClearColorValue) and can't be safely peeked") Nothing Nothing
  STRUCTURE_TYPE_PHYSICAL_DEVICE_CUSTOM_BORDER_COLOR_PROPERTIES_EXT -> go @PhysicalDeviceCustomBorderColorPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_CUSTOM_BORDER_COLOR_FEATURES_EXT -> go @PhysicalDeviceCustomBorderColorFeaturesEXT
  STRUCTURE_TYPE_SAMPLER_BORDER_COLOR_COMPONENT_MAPPING_CREATE_INFO_EXT -> go @SamplerBorderColorComponentMappingCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_BORDER_COLOR_SWIZZLE_FEATURES_EXT -> go @PhysicalDeviceBorderColorSwizzleFeaturesEXT
  STRUCTURE_TYPE_PIPELINE_LIBRARY_CREATE_INFO_KHR -> go @PipelineLibraryCreateInfoKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_EXTENDED_DYNAMIC_STATE_FEATURES_EXT -> go @PhysicalDeviceExtendedDynamicStateFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_EXTENDED_DYNAMIC_STATE_2_FEATURES_EXT -> go @PhysicalDeviceExtendedDynamicState2FeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_EXTENDED_DYNAMIC_STATE_3_FEATURES_EXT -> go @PhysicalDeviceExtendedDynamicState3FeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_EXTENDED_DYNAMIC_STATE_3_PROPERTIES_EXT -> go @PhysicalDeviceExtendedDynamicState3PropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_EXTENDED_FLAGS_FEATURES_KHR -> go @PhysicalDeviceExtendedFlagsFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_ZERO_INITIALIZE_WORKGROUP_MEMORY_FEATURES -> go @PhysicalDeviceZeroInitializeWorkgroupMemoryFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_SUBGROUP_UNIFORM_CONTROL_FLOW_FEATURES_KHR -> go @PhysicalDeviceShaderSubgroupUniformControlFlowFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_ROBUSTNESS_2_FEATURES_KHR -> go @PhysicalDeviceRobustness2FeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_ROBUSTNESS_2_PROPERTIES_KHR -> go @PhysicalDeviceRobustness2PropertiesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_IMAGE_ROBUSTNESS_FEATURES -> go @PhysicalDeviceImageRobustnessFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_WORKGROUP_MEMORY_EXPLICIT_LAYOUT_FEATURES_KHR -> go @PhysicalDeviceWorkgroupMemoryExplicitLayoutFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PORTABILITY_SUBSET_FEATURES_KHR -> go @PhysicalDevicePortabilitySubsetFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PORTABILITY_SUBSET_PROPERTIES_KHR -> go @PhysicalDevicePortabilitySubsetPropertiesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_4444_FORMATS_FEATURES_EXT -> go @PhysicalDevice4444FormatsFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_IMAGE_ATOMIC_INT64_FEATURES_EXT -> go @PhysicalDeviceShaderImageAtomicInt64FeaturesEXT
  STRUCTURE_TYPE_FRAGMENT_SHADING_RATE_ATTACHMENT_INFO_KHR -> go @FragmentShadingRateAttachmentInfoKHR
  STRUCTURE_TYPE_PIPELINE_FRAGMENT_SHADING_RATE_STATE_CREATE_INFO_KHR -> go @PipelineFragmentShadingRateStateCreateInfoKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_FRAGMENT_SHADING_RATE_FEATURES_KHR -> go @PhysicalDeviceFragmentShadingRateFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_FRAGMENT_SHADING_RATE_PROPERTIES_KHR -> go @PhysicalDeviceFragmentShadingRatePropertiesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_TERMINATE_INVOCATION_FEATURES -> go @PhysicalDeviceShaderTerminateInvocationFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_IMAGE_2D_VIEW_OF_3D_FEATURES_EXT -> go @PhysicalDeviceImage2DViewOf3DFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_IMAGE_SLICED_VIEW_OF_3D_FEATURES_EXT -> go @PhysicalDeviceImageSlicedViewOf3DFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_ATTACHMENT_FEEDBACK_LOOP_DYNAMIC_STATE_FEATURES_EXT -> go @PhysicalDeviceAttachmentFeedbackLoopDynamicStateFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_LEGACY_VERTEX_ATTRIBUTES_FEATURES_EXT -> go @PhysicalDeviceLegacyVertexAttributesFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_LEGACY_VERTEX_ATTRIBUTES_PROPERTIES_EXT -> go @PhysicalDeviceLegacyVertexAttributesPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MUTABLE_DESCRIPTOR_TYPE_FEATURES_EXT -> go @PhysicalDeviceMutableDescriptorTypeFeaturesEXT
  STRUCTURE_TYPE_MUTABLE_DESCRIPTOR_TYPE_CREATE_INFO_EXT -> go @MutableDescriptorTypeCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DEPTH_CLIP_CONTROL_FEATURES_EXT -> go @PhysicalDeviceDepthClipControlFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_ZERO_INITIALIZE_DEVICE_MEMORY_FEATURES_EXT -> go @PhysicalDeviceZeroInitializeDeviceMemoryFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_CUSTOM_RESOLVE_FEATURES_EXT -> go @PhysicalDeviceCustomResolveFeaturesEXT
  STRUCTURE_TYPE_CUSTOM_RESOLVE_CREATE_INFO_EXT -> go @CustomResolveCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DEVICE_GENERATED_COMMANDS_FEATURES_EXT -> go @PhysicalDeviceDeviceGeneratedCommandsFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DEVICE_GENERATED_COMMANDS_PROPERTIES_EXT -> go @PhysicalDeviceDeviceGeneratedCommandsPropertiesEXT
  STRUCTURE_TYPE_GENERATED_COMMANDS_PIPELINE_INFO_EXT -> go @GeneratedCommandsPipelineInfoEXT
  STRUCTURE_TYPE_GENERATED_COMMANDS_SHADER_INFO_EXT -> go @GeneratedCommandsShaderInfoEXT
  STRUCTURE_TYPE_PIPELINE_VIEWPORT_DEPTH_CLIP_CONTROL_CREATE_INFO_EXT -> go @PipelineViewportDepthClipControlCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DEPTH_CLAMP_CONTROL_FEATURES_EXT -> go @PhysicalDeviceDepthClampControlFeaturesEXT
  STRUCTURE_TYPE_PIPELINE_VIEWPORT_DEPTH_CLAMP_CONTROL_CREATE_INFO_EXT -> go @PipelineViewportDepthClampControlCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_VERTEX_INPUT_DYNAMIC_STATE_FEATURES_EXT -> go @PhysicalDeviceVertexInputDynamicStateFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_RELAXED_EXTENDED_INSTRUCTION_FEATURES_KHR -> go @PhysicalDeviceShaderRelaxedExtendedInstructionFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_COLOR_WRITE_ENABLE_FEATURES_EXT -> go @PhysicalDeviceColorWriteEnableFeaturesEXT
  STRUCTURE_TYPE_PIPELINE_COLOR_WRITE_CREATE_INFO_EXT -> go @PipelineColorWriteCreateInfoEXT
  STRUCTURE_TYPE_MEMORY_BARRIER_2 -> go @MemoryBarrier2
  STRUCTURE_TYPE_MEMORY_BARRIER_ACCESS_FLAGS_3_KHR -> go @MemoryBarrierAccessFlags3KHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SYNCHRONIZATION_2_FEATURES -> go @PhysicalDeviceSynchronization2Features
  STRUCTURE_TYPE_PHYSICAL_DEVICE_UNIFIED_IMAGE_LAYOUTS_FEATURES_KHR -> go @PhysicalDeviceUnifiedImageLayoutsFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_HOST_IMAGE_COPY_FEATURES -> go @PhysicalDeviceHostImageCopyFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_HOST_IMAGE_COPY_PROPERTIES -> go @PhysicalDeviceHostImageCopyProperties
  STRUCTURE_TYPE_SUBRESOURCE_HOST_MEMCPY_SIZE -> go @SubresourceHostMemcpySize
  STRUCTURE_TYPE_HOST_IMAGE_COPY_DEVICE_PERFORMANCE_QUERY -> go @HostImageCopyDevicePerformanceQuery
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PRIMITIVES_GENERATED_QUERY_FEATURES_EXT -> go @PhysicalDevicePrimitivesGeneratedQueryFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_LEGACY_DITHERING_FEATURES_EXT -> go @PhysicalDeviceLegacyDitheringFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MULTISAMPLED_RENDER_TO_SINGLE_SAMPLED_FEATURES_EXT -> go @PhysicalDeviceMultisampledRenderToSingleSampledFeaturesEXT
  STRUCTURE_TYPE_SURFACE_CAPABILITIES_PRESENT_ID_2_KHR -> go @SurfaceCapabilitiesPresentId2KHR
  STRUCTURE_TYPE_SURFACE_CAPABILITIES_PRESENT_WAIT_2_KHR -> go @SurfaceCapabilitiesPresentWait2KHR
  STRUCTURE_TYPE_SUBPASS_RESOLVE_PERFORMANCE_QUERY_EXT -> go @SubpassResolvePerformanceQueryEXT
  STRUCTURE_TYPE_MULTISAMPLED_RENDER_TO_SINGLE_SAMPLED_INFO_EXT -> go @MultisampledRenderToSingleSampledInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MULTISAMPLED_RENDER_TO_SWAPCHAIN_FEATURES_EXT -> go @PhysicalDeviceMultisampledRenderToSwapchainFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PIPELINE_PROTECTED_ACCESS_FEATURES -> go @PhysicalDevicePipelineProtectedAccessFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_YCBCR_2_PLANE_444_FORMATS_FEATURES_EXT -> go @PhysicalDeviceYcbcr2Plane444FormatsFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PROVOKING_VERTEX_FEATURES_EXT -> go @PhysicalDeviceProvokingVertexFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PROVOKING_VERTEX_PROPERTIES_EXT -> go @PhysicalDeviceProvokingVertexPropertiesEXT
  STRUCTURE_TYPE_PIPELINE_RASTERIZATION_PROVOKING_VERTEX_STATE_CREATE_INFO_EXT -> go @PipelineRasterizationProvokingVertexStateCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DESCRIPTOR_BUFFER_FEATURES_EXT -> go @PhysicalDeviceDescriptorBufferFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DESCRIPTOR_BUFFER_PROPERTIES_EXT -> go @PhysicalDeviceDescriptorBufferPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DESCRIPTOR_BUFFER_DENSITY_MAP_PROPERTIES_EXT -> go @PhysicalDeviceDescriptorBufferDensityMapPropertiesEXT
  STRUCTURE_TYPE_DESCRIPTOR_BUFFER_BINDING_PUSH_DESCRIPTOR_BUFFER_HANDLE_EXT -> go @DescriptorBufferBindingPushDescriptorBufferHandleEXT
  STRUCTURE_TYPE_OPAQUE_CAPTURE_DESCRIPTOR_DATA_CREATE_INFO_EXT -> go @OpaqueCaptureDescriptorDataCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_INTEGER_DOT_PRODUCT_FEATURES -> go @PhysicalDeviceShaderIntegerDotProductFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_INTEGER_DOT_PRODUCT_PROPERTIES -> go @PhysicalDeviceShaderIntegerDotProductProperties
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DRM_PROPERTIES_EXT -> go @PhysicalDeviceDrmPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_FRAGMENT_SHADER_BARYCENTRIC_FEATURES_KHR -> go @PhysicalDeviceFragmentShaderBarycentricFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_FRAGMENT_SHADER_BARYCENTRIC_PROPERTIES_KHR -> go @PhysicalDeviceFragmentShaderBarycentricPropertiesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_FMA_FEATURES_KHR -> go @PhysicalDeviceShaderFmaFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_RGBA10X6_FORMATS_FEATURES_EXT -> go @PhysicalDeviceRGBA10X6FormatsFeaturesEXT
  STRUCTURE_TYPE_FORMAT_PROPERTIES_3 -> go @FormatProperties3
  STRUCTURE_TYPE_FORMAT_PROPERTIES_4_KHR -> go @FormatProperties4KHR
  STRUCTURE_TYPE_DRM_FORMAT_MODIFIER_PROPERTIES_LIST_2_EXT -> go @DrmFormatModifierPropertiesList2EXT
  STRUCTURE_TYPE_PIPELINE_RENDERING_CREATE_INFO -> go @PipelineRenderingCreateInfo
  STRUCTURE_TYPE_RENDERING_FRAGMENT_SHADING_RATE_ATTACHMENT_INFO_KHR -> go @RenderingFragmentShadingRateAttachmentInfoKHR
  STRUCTURE_TYPE_RENDERING_FRAGMENT_DENSITY_MAP_ATTACHMENT_INFO_EXT -> go @RenderingFragmentDensityMapAttachmentInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DYNAMIC_RENDERING_FEATURES -> go @PhysicalDeviceDynamicRenderingFeatures
  STRUCTURE_TYPE_COMMAND_BUFFER_INHERITANCE_RENDERING_INFO -> go @CommandBufferInheritanceRenderingInfo
  STRUCTURE_TYPE_PHYSICAL_DEVICE_IMAGE_VIEW_MIN_LOD_FEATURES_EXT -> go @PhysicalDeviceImageViewMinLodFeaturesEXT
  STRUCTURE_TYPE_IMAGE_VIEW_MIN_LOD_CREATE_INFO_EXT -> go @ImageViewMinLodCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_RASTERIZATION_ORDER_ATTACHMENT_ACCESS_FEATURES_EXT -> go @PhysicalDeviceRasterizationOrderAttachmentAccessFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_GRAPHICS_PIPELINE_LIBRARY_FEATURES_EXT -> go @PhysicalDeviceGraphicsPipelineLibraryFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PIPELINE_BINARY_FEATURES_KHR -> go @PhysicalDevicePipelineBinaryFeaturesKHR
  STRUCTURE_TYPE_DEVICE_PIPELINE_BINARY_INTERNAL_CACHE_CONTROL_KHR -> go @DevicePipelineBinaryInternalCacheControlKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PIPELINE_BINARY_PROPERTIES_KHR -> go @PhysicalDevicePipelineBinaryPropertiesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_GRAPHICS_PIPELINE_LIBRARY_PROPERTIES_EXT -> go @PhysicalDeviceGraphicsPipelineLibraryPropertiesEXT
  STRUCTURE_TYPE_GRAPHICS_PIPELINE_LIBRARY_CREATE_INFO_EXT -> go @GraphicsPipelineLibraryCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_NESTED_COMMAND_BUFFER_FEATURES_EXT -> go @PhysicalDeviceNestedCommandBufferFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_NESTED_COMMAND_BUFFER_PROPERTIES_EXT -> go @PhysicalDeviceNestedCommandBufferPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_MODULE_IDENTIFIER_FEATURES_EXT -> go @PhysicalDeviceShaderModuleIdentifierFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_MODULE_IDENTIFIER_PROPERTIES_EXT -> go @PhysicalDeviceShaderModuleIdentifierPropertiesEXT
  STRUCTURE_TYPE_PIPELINE_SHADER_STAGE_MODULE_IDENTIFIER_CREATE_INFO_EXT -> go @PipelineShaderStageModuleIdentifierCreateInfoEXT
  STRUCTURE_TYPE_IMAGE_COMPRESSION_CONTROL_EXT -> go @ImageCompressionControlEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_IMAGE_COMPRESSION_CONTROL_FEATURES_EXT -> go @PhysicalDeviceImageCompressionControlFeaturesEXT
  STRUCTURE_TYPE_IMAGE_COMPRESSION_PROPERTIES_EXT -> go @ImageCompressionPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_IMAGE_COMPRESSION_CONTROL_SWAPCHAIN_FEATURES_EXT -> go @PhysicalDeviceImageCompressionControlSwapchainFeaturesEXT
  STRUCTURE_TYPE_RENDER_PASS_CREATION_CONTROL_EXT -> go @RenderPassCreationControlEXT
  STRUCTURE_TYPE_RENDER_PASS_CREATION_FEEDBACK_CREATE_INFO_EXT -> go @RenderPassCreationFeedbackCreateInfoEXT
  STRUCTURE_TYPE_RENDER_PASS_SUBPASS_FEEDBACK_CREATE_INFO_EXT -> go @RenderPassSubpassFeedbackCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SUBPASS_MERGE_FEEDBACK_FEATURES_EXT -> go @PhysicalDeviceSubpassMergeFeedbackFeaturesEXT
  STRUCTURE_TYPE_ACCELERATION_STRUCTURE_GEOMETRY_MICROMAP_DATA_KHR -> go @AccelerationStructureGeometryMicromapDataKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_OPACITY_MICROMAP_FEATURES_KHR -> go @PhysicalDeviceOpacityMicromapFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_OPACITY_MICROMAP_FEATURES_EXT -> go @PhysicalDeviceOpacityMicromapFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_OPACITY_MICROMAP_PROPERTIES_KHR -> go @PhysicalDeviceOpacityMicromapPropertiesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_OPACITY_MICROMAP_PROPERTIES_EXT -> go @PhysicalDeviceOpacityMicromapPropertiesEXT
  STRUCTURE_TYPE_ACCELERATION_STRUCTURE_TRIANGLES_OPACITY_MICROMAP_KHR -> go @AccelerationStructureTrianglesOpacityMicromapKHR
  STRUCTURE_TYPE_ACCELERATION_STRUCTURE_TRIANGLES_OPACITY_MICROMAP_EXT -> throwIO $ IOError Nothing InvalidArgument "peekChainHead" ("struct type STRUCTURE_TYPE_ACCELERATION_STRUCTURE_TRIANGLES_OPACITY_MICROMAP_EXT contains an undiscriminated union (DeviceOrHostAddressConstKHR) and can't be safely peeked") Nothing Nothing
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PIPELINE_PROPERTIES_FEATURES_EXT -> go @PhysicalDevicePipelinePropertiesFeaturesEXT
  STRUCTURE_TYPE_EXTERNAL_MEMORY_ACQUIRE_UNMODIFIED_EXT -> go @ExternalMemoryAcquireUnmodifiedEXT
  STRUCTURE_TYPE_EXPORT_METAL_OBJECT_CREATE_INFO_EXT -> go @ExportMetalObjectCreateInfoEXT
  STRUCTURE_TYPE_EXPORT_METAL_DEVICE_INFO_EXT -> go @ExportMetalDeviceInfoEXT
  STRUCTURE_TYPE_EXPORT_METAL_COMMAND_QUEUE_INFO_EXT -> go @ExportMetalCommandQueueInfoEXT
  STRUCTURE_TYPE_EXPORT_METAL_BUFFER_INFO_EXT -> go @ExportMetalBufferInfoEXT
  STRUCTURE_TYPE_IMPORT_METAL_BUFFER_INFO_EXT -> go @ImportMetalBufferInfoEXT
  STRUCTURE_TYPE_EXPORT_METAL_TEXTURE_INFO_EXT -> go @ExportMetalTextureInfoEXT
  STRUCTURE_TYPE_IMPORT_METAL_TEXTURE_INFO_EXT -> go @ImportMetalTextureInfoEXT
  STRUCTURE_TYPE_EXPORT_METAL_IO_SURFACE_INFO_EXT -> go @ExportMetalIOSurfaceInfoEXT
  STRUCTURE_TYPE_IMPORT_METAL_IO_SURFACE_INFO_EXT -> go @ImportMetalIOSurfaceInfoEXT
  STRUCTURE_TYPE_EXPORT_METAL_SHARED_EVENT_INFO_EXT -> go @ExportMetalSharedEventInfoEXT
  STRUCTURE_TYPE_IMPORT_METAL_SHARED_EVENT_INFO_EXT -> go @ImportMetalSharedEventInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_NON_SEAMLESS_CUBE_MAP_FEATURES_EXT -> go @PhysicalDeviceNonSeamlessCubeMapFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PIPELINE_ROBUSTNESS_FEATURES -> go @PhysicalDevicePipelineRobustnessFeatures
  STRUCTURE_TYPE_PIPELINE_ROBUSTNESS_CREATE_INFO -> go @PipelineRobustnessCreateInfo
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PIPELINE_ROBUSTNESS_PROPERTIES -> go @PhysicalDevicePipelineRobustnessProperties
  STRUCTURE_TYPE_PHYSICAL_DEVICE_ATTACHMENT_FEEDBACK_LOOP_LAYOUT_FEATURES_EXT -> go @PhysicalDeviceAttachmentFeedbackLoopLayoutFeaturesEXT
  STRUCTURE_TYPE_ATTACHMENT_FEEDBACK_LOOP_INFO_EXT -> go @AttachmentFeedbackLoopInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_ADDRESS_BINDING_REPORT_FEATURES_EXT -> go @PhysicalDeviceAddressBindingReportFeaturesEXT
  STRUCTURE_TYPE_RENDERING_ATTACHMENT_FLAGS_INFO_KHR -> go @RenderingAttachmentFlagsInfoKHR
  STRUCTURE_TYPE_RESOLVE_IMAGE_MODE_INFO_KHR -> go @ResolveImageModeInfoKHR
  STRUCTURE_TYPE_DEVICE_ADDRESS_BINDING_CALLBACK_DATA_EXT -> go @DeviceAddressBindingCallbackDataEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_FAULT_FEATURES_EXT -> go @PhysicalDeviceFaultFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_FAULT_FEATURES_KHR -> go @PhysicalDeviceFaultFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_FAULT_PROPERTIES_KHR -> go @PhysicalDeviceFaultPropertiesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PIPELINE_LIBRARY_GROUP_HANDLES_FEATURES_KHR -> go @PhysicalDevicePipelineLibraryGroupHandlesFeaturesKHR
  STRUCTURE_TYPE_DEPTH_BIAS_REPRESENTATION_INFO_EXT -> go @DepthBiasRepresentationInfoEXT
  STRUCTURE_TYPE_FRAME_BOUNDARY_EXT -> go @FrameBoundaryEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_FRAME_BOUNDARY_FEATURES_EXT -> go @PhysicalDeviceFrameBoundaryFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DYNAMIC_RENDERING_UNUSED_ATTACHMENTS_FEATURES_EXT -> go @PhysicalDeviceDynamicRenderingUnusedAttachmentsFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_INTERNALLY_SYNCHRONIZED_QUEUES_FEATURES_KHR -> go @PhysicalDeviceInternallySynchronizedQueuesFeaturesKHR
  STRUCTURE_TYPE_SURFACE_PRESENT_MODE_KHR -> go @SurfacePresentModeKHR
  STRUCTURE_TYPE_SURFACE_PRESENT_SCALING_CAPABILITIES_KHR -> go @SurfacePresentScalingCapabilitiesKHR
  STRUCTURE_TYPE_SURFACE_PRESENT_MODE_COMPATIBILITY_KHR -> go @SurfacePresentModeCompatibilityKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SWAPCHAIN_MAINTENANCE_1_FEATURES_KHR -> go @PhysicalDeviceSwapchainMaintenance1FeaturesKHR
  STRUCTURE_TYPE_SWAPCHAIN_PRESENT_FENCE_INFO_KHR -> go @SwapchainPresentFenceInfoKHR
  STRUCTURE_TYPE_SWAPCHAIN_PRESENT_MODES_CREATE_INFO_KHR -> go @SwapchainPresentModesCreateInfoKHR
  STRUCTURE_TYPE_SWAPCHAIN_PRESENT_MODE_INFO_KHR -> go @SwapchainPresentModeInfoKHR
  STRUCTURE_TYPE_SWAPCHAIN_PRESENT_SCALING_CREATE_INFO_KHR -> go @SwapchainPresentScalingCreateInfoKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DEPTH_BIAS_CONTROL_FEATURES_EXT -> go @PhysicalDeviceDepthBiasControlFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_RAY_TRACING_INVOCATION_REORDER_FEATURES_EXT -> go @PhysicalDeviceRayTracingInvocationReorderFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_RAY_TRACING_INVOCATION_REORDER_PROPERTIES_EXT -> go @PhysicalDeviceRayTracingInvocationReorderPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_RAY_TRACING_POSITION_FETCH_FEATURES_KHR -> go @PhysicalDeviceRayTracingPositionFetchFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_OBJECT_FEATURES_EXT -> go @PhysicalDeviceShaderObjectFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_OBJECT_PROPERTIES_EXT -> go @PhysicalDeviceShaderObjectPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_TILE_IMAGE_FEATURES_EXT -> go @PhysicalDeviceShaderTileImageFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_TILE_IMAGE_PROPERTIES_EXT -> go @PhysicalDeviceShaderTileImagePropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_FEATURES_KHR -> go @PhysicalDeviceCooperativeMatrixFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_PROPERTIES_KHR -> go @PhysicalDeviceCooperativeMatrixPropertiesKHR
  STRUCTURE_TYPE_BIND_MEMORY_STATUS -> go @BindMemoryStatus
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_MAXIMAL_RECONVERGENCE_FEATURES_KHR -> go @PhysicalDeviceShaderMaximalReconvergenceFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_SUBGROUP_ROTATE_FEATURES -> go @PhysicalDeviceShaderSubgroupRotateFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_EXPECT_ASSUME_FEATURES -> go @PhysicalDeviceShaderExpectAssumeFeatures
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_FLOAT_CONTROLS_2_FEATURES -> go @PhysicalDeviceShaderFloatControls2Features
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DYNAMIC_RENDERING_LOCAL_READ_FEATURES -> go @PhysicalDeviceDynamicRenderingLocalReadFeatures
  STRUCTURE_TYPE_RENDERING_ATTACHMENT_LOCATION_INFO -> go @RenderingAttachmentLocationInfo
  STRUCTURE_TYPE_RENDERING_INPUT_ATTACHMENT_INDEX_INFO -> go @RenderingInputAttachmentIndexInfo
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_QUAD_CONTROL_FEATURES_KHR -> go @PhysicalDeviceShaderQuadControlFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MAP_MEMORY_PLACED_FEATURES_EXT -> go @PhysicalDeviceMapMemoryPlacedFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_MAP_MEMORY_PLACED_PROPERTIES_EXT -> go @PhysicalDeviceMapMemoryPlacedPropertiesEXT
  STRUCTURE_TYPE_MEMORY_MAP_PLACED_INFO_EXT -> go @MemoryMapPlacedInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_BFLOAT16_FEATURES_KHR -> go @PhysicalDeviceShaderBfloat16FeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_REPLICATED_COMPOSITES_FEATURES_EXT -> go @PhysicalDeviceShaderReplicatedCompositesFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PRESENT_MODE_FIFO_LATEST_READY_FEATURES_KHR -> go @PhysicalDevicePresentModeFifoLatestReadyFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_VERTEX_ATTRIBUTE_ROBUSTNESS_FEATURES_EXT -> go @PhysicalDeviceVertexAttributeRobustnessFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DEPTH_CLAMP_ZERO_ONE_FEATURES_KHR -> go @PhysicalDeviceDepthClampZeroOneFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_UNIFORM_BUFFER_UNSIZED_ARRAY_FEATURES_EXT -> go @PhysicalDeviceShaderUniformBufferUnsizedArrayFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_PRIMITIVE_RESTART_INDEX_FEATURES_EXT -> go @PhysicalDevicePrimitiveRestartIndexFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_FLOAT8_FEATURES_EXT -> go @PhysicalDeviceShaderFloat8FeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_UNTYPED_POINTERS_FEATURES_KHR -> go @PhysicalDeviceShaderUntypedPointersFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_64_BIT_INDEXING_FEATURES_EXT -> go @PhysicalDeviceShader64BitIndexingFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_LONG_VECTOR_FEATURES_EXT -> go @PhysicalDeviceShaderLongVectorFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_LONG_VECTOR_PROPERTIES_EXT -> go @PhysicalDeviceShaderLongVectorPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_TEXTURE_COMPRESSION_ASTC_3D_FEATURES_EXT -> go @PhysicalDeviceTextureCompressionASTC3DFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_SUBGROUP_PARTITIONED_FEATURES_EXT -> go @PhysicalDeviceShaderSubgroupPartitionedFeaturesEXT
  STRUCTURE_TYPE_SHADER_DESCRIPTOR_SET_AND_BINDING_MAPPING_INFO_EXT -> throwIO $ IOError Nothing InvalidArgument "peekChainHead" ("struct type STRUCTURE_TYPE_SHADER_DESCRIPTOR_SET_AND_BINDING_MAPPING_INFO_EXT contains an undiscriminated union (DescriptorMappingSourceDataEXT) and can't be safely peeked") Nothing Nothing
  STRUCTURE_TYPE_SAMPLER_CUSTOM_BORDER_COLOR_INDEX_CREATE_INFO_EXT -> go @SamplerCustomBorderColorIndexCreateInfoEXT
  STRUCTURE_TYPE_OPAQUE_CAPTURE_DATA_CREATE_INFO_EXT -> go @OpaqueCaptureDataCreateInfoEXT
  STRUCTURE_TYPE_SUBSAMPLED_IMAGE_FORMAT_PROPERTIES_EXT -> go @SubsampledImageFormatPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_SPLIT_BARRIER_FEATURES_EXT -> go @PhysicalDeviceShaderSplitBarrierFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_SPLIT_BARRIER_PROPERTIES_EXT -> go @PhysicalDeviceShaderSplitBarrierPropertiesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DESCRIPTOR_HEAP_FEATURES_EXT -> go @PhysicalDeviceDescriptorHeapFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DESCRIPTOR_HEAP_PROPERTIES_EXT -> go @PhysicalDeviceDescriptorHeapPropertiesEXT
  STRUCTURE_TYPE_COMMAND_BUFFER_INHERITANCE_DESCRIPTOR_HEAP_INFO_EXT -> go @CommandBufferInheritanceDescriptorHeapInfoEXT
  STRUCTURE_TYPE_MEMORY_RANGE_BARRIERS_INFO_KHR -> go @(MemoryRangeBarriersInfoKHR '[])
  STRUCTURE_TYPE_PHYSICAL_DEVICE_DEVICE_ADDRESS_COMMANDS_FEATURES_KHR -> go @PhysicalDeviceDeviceAddressCommandsFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_CONSTANT_DATA_FEATURES_KHR -> go @PhysicalDeviceShaderConstantDataFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_ABORT_FEATURES_KHR -> go @PhysicalDeviceShaderAbortFeaturesKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_ABORT_PROPERTIES_KHR -> go @PhysicalDeviceShaderAbortPropertiesKHR
  STRUCTURE_TYPE_DEVICE_FAULT_SHADER_ABORT_MESSAGE_INFO_KHR -> go @DeviceFaultShaderAbortMessageInfoKHR
  STRUCTURE_TYPE_PHYSICAL_DEVICE_IMAGE_TILING_CONTROL_FEATURES_EXT -> go @PhysicalDeviceImageTilingControlFeaturesEXT
  STRUCTURE_TYPE_IMAGE_TILING_CONTROL_CREATE_INFO_EXT -> go @ImageTilingControlCreateInfoEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_SHADER_OCP_MICROSCALING_TYPES_FEATURES_EXT -> go @PhysicalDeviceShaderOCPMicroscalingTypesFeaturesEXT
  STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_MAINTENANCE_1_FEATURES_EXT -> go @PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT
  t -> case extensionType @a t of
    Just (SomeExtension (_ :: Proxy e)) -> go @e
    Nothing -> throwIO $ IOError Nothing InvalidArgument "peekChainHead" ("Unrecognized struct type: " <> show t) Nothing Nothing
 where
  go :: forall e . (Typeable e, FromCStruct e, ToCStruct e, Show e) => IO b
  go =
    let r = extends @a @e Proxy $ do
          head' <- peekCStruct @e (castPtr p)
          pure $ c head'
    in  fromMaybe
          (throwIO $ IOError
            Nothing
            InvalidArgument
            "peekChainHead"
            (  "Illegal struct extension of "
            <> extensibleTypeName @a
            <> " with "
            <> show ty
            )
            Nothing
            Nothing
          )
          r

class Extensible (a :: [Type] -> Type) where
  extensibleTypeName :: String
  -- ^ For error reporting an invalid extension
  getNext :: a es -> Chain es
  setNext :: a ds -> Chain es -> a es
  extends :: forall e b proxy. Typeable e => proxy e -> (Extends a e => b) -> Maybe b
  extensionType :: StructureType -> Maybe SomeExtension
  -- ^ Extensions packaged outside of @vulkan@, which peeking a chain
  -- wouldn't know about otherwise
  extensionType _ = Nothing

data SomeExtension where
  SomeExtension
    :: forall e . (Typeable e, FromCStruct e, ToCStruct e, Show e) => Proxy e -> SomeExtension

type family Chain (xs :: [Type]) = (r :: Type) | r -> xs where
  Chain '[]    = ()
  Chain (x:xs) = (x, Chain xs)

-- | A pattern synonym to separate the head of a struct chain from the
-- tail, use in conjunction with ':&' to extract several members.
--
-- @
-- Head{..} ::& () <- returningNoTail a b c
-- -- Equivalent to
-- Head{..} <- returningNoTail @'[] a b c
-- @
--
-- @
-- Head{..} ::& Foo{..} :& Bar{..} :& () <- returningWithTail a b c
-- @
--
-- @
-- myFun (Head{..} :&& Foo{..} :& ())
-- @
pattern (::&) :: Extensible a => a es' -> Chain es -> a es
pattern a ::& es <- (\a -> (a, getNext a) -> (a, es))
  where a ::& es = setNext a es
infix 6 ::&
{-# complete (::&) #-}

-- | View the head and tail of a 'Chain', see '::&'
--
-- Equivalent to @(,)@
pattern (:&) :: e -> Chain es -> Chain (e:es)
pattern e :& es = (e, es)
infixr 7 :&
{-# complete (:&) #-}

type family Extendss (p :: [Type] -> Type) (xs :: [Type]) :: Constraint where
  Extendss p '[]      = ()
  Extendss p (x : xs) = (Extends p x, Extendss p xs)

class PokeChain es where
  withChain :: Chain es -> (Ptr (Chain es) -> IO a) -> IO a
  withZeroChain :: (Ptr (Chain es) -> IO a) -> IO a

instance PokeChain '[] where
  withChain () f = f nullPtr
  withZeroChain f = f nullPtr

instance (ToCStruct e, PokeChain es) => PokeChain (e:es) where
  withChain (e, es) f = evalContT $ do
    t <- ContT $ withChain es
    h <- ContT $ withCStruct e
    lift $ linkChain h t
    lift $ f (castPtr h)
  withZeroChain f = evalContT $ do
    t <- ContT $ withZeroChain @es
    h <- ContT $ withZeroCStruct @e
    lift $ linkChain h t
    lift $ f (castPtr h)

class PeekChain es where
  peekChain :: Ptr (Chain es) -> IO (Chain es)

instance PeekChain '[] where
  peekChain _ = pure ()

instance (FromCStruct e, PeekChain es) => PeekChain (e:es) where
  peekChain p = do
    h <- peekCStruct @e (castPtr p)
    tPtr <- peek (p `plusPtr` 8)
    t <- peekChain tPtr
    pure (h, t)

linkChain :: Ptr a -> Ptr b -> IO ()
linkChain head' tail' = poke (head' `plusPtr` 8) tail'

