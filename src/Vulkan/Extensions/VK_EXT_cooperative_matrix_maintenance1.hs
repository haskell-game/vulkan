{-# language CPP #-}
-- | = Name
--
-- VK_EXT_cooperative_matrix_maintenance1 - device extension
--
-- = VK_EXT_cooperative_matrix_maintenance1
--
-- [__Name String__]
--     @VK_EXT_cooperative_matrix_maintenance1@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     660
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_cooperative_matrix VK_KHR_cooperative_matrix>
--
-- [__SPIR-V Dependencies__]
--
--     -   <https://htmlpreview.github.io/?https://github.com/KhronosGroup/SPIRV-Registry/blob/master/extensions/EXT/SPV_EXT_cooperative_matrix_maintenance1.html SPV_EXT_cooperative_matrix_maintenance1>
--
-- [__Contact__]
--
--     -   Jeff Bolz
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_EXT_cooperative_matrix_maintenance1] @jeffbolznv%0A*Here describe the issue or question you have about the VK_EXT_cooperative_matrix_maintenance1 extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_EXT_cooperative_matrix_maintenance1.adoc VK_EXT_cooperative_matrix_maintenance1>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2026-06-05
--
-- [__Interactions and External Dependencies__]
--
--     -   This extension provides API support for
--         <https://github.com/KhronosGroup/GLSL/blob/main/extensions/ext/GLSL_EXT_cooperative_matrix_maintenance1.txt GLSL_EXT_cooperative_matrix_maintenance1>
--
-- [__Contributors__]
--
--     -   Jeff Bolz, NVIDIA
--
--     -   Karthik Vaidyanathan, NVIDIA
--
--     -   Matthew Netsch, Qualcomm Technologies, Inc
--
--     -   Mariusz Merecki, Intel
--
--     -   Kévin Petit, Arm Ltd.
--
-- == Description
--
-- This extension adds several new features building on the cooperative
-- matrix types added in VK_KHR_cooperative_matrix. The goal is to add and
-- accelerate features beyond just simple GEMM kernels, including adding
-- support for type\/use conversions, reductions, per-element operations,
-- and conversion of an element index to a matrix coordinate.
--
-- The new functionality is defined by the
-- <https://htmlpreview.github.io/?https://github.com/KhronosGroup/SPIRV-Registry/blob/master/extensions/EXT/SPV_EXT_cooperative_matrix_maintenance1.html SPV_EXT_cooperative_matrix_maintenance1>
-- SPIR-V extension and can be used with the
-- <https://github.com/KhronosGroup/GLSL/blob/main/extensions/ext/GLSL_EXT_cooperative_matrix_maintenance1.txt GLSL_EXT_cooperative_matrix_maintenance1>
-- GLSL extension.
--
-- This extension also provides a new command to query the properties of
-- cooperative matrices, which can be easily extended by other extensions
-- in the future. The new query also includes inputs for the desired
-- subgroup size and (when used together with extensions that support
-- workgroup scope cooperative matrices, such as VK_NV_cooperative_matrix2)
-- the number of invocations in the local workgroup, allowing
-- implementations to expose properties that are optimal or compatible only
-- with specific subgroup sizes or local workgroup sizes.
--
-- == New Commands
--
-- -   'getPhysicalDeviceCooperativeMatrixProperties2EXT'
--
-- == New Structures
--
-- -   'CooperativeMatrixProperties2EXT'
--
-- -   'PhysicalDeviceCooperativeMatrixInfo2EXT'
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT'
--
-- == New Enums
--
-- -   'CooperativeMatrixFlagBitsEXT'
--
-- == New Bitmasks
--
-- -   'CooperativeMatrixFlagsEXT'
--
-- == New Enum Constants
--
-- -   'EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_EXTENSION_NAME'
--
-- -   'EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_SPEC_VERSION'
--
-- -   Extending 'CooperativeMatrixFlagBitsEXT':
--
--     -   'COOPERATIVE_MATRIX_SATURATING_ACCUMULATION_BIT_EXT'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_COOPERATIVE_MATRIX_PROPERTIES_2_EXT'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_INFO_2_EXT'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_MAINTENANCE_1_FEATURES_EXT'
--
-- == New SPIR-V Capabilities
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#spirvenv-capabilities-table-CooperativeMatrixReductionsEXT CooperativeMatrixReductionsEXT>
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#spirvenv-capabilities-table-CooperativeMatrixConversionsEXT CooperativeMatrixConversionsEXT>
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#spirvenv-capabilities-table-CooperativeMatrixPerElementOperationsEXT CooperativeMatrixPerElementOperationsEXT>
--
-- -   <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#spirvenv-capabilities-table-CooperativeMatrixGetCoordinateEXT CooperativeMatrixGetCoordinateEXT>
--
-- == Version History
--
-- -   Revision 1, 2025-10-14 (Jeff Bolz)
--
--     -   Initial revision
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_EXT_cooperative_matrix_maintenance1 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_EXT_cooperative_matrix_maintenance1  ( getPhysicalDeviceCooperativeMatrixProperties2EXT
                                                                 , PhysicalDeviceCooperativeMatrixInfo2EXT(..)
                                                                 , CooperativeMatrixProperties2EXT(..)
                                                                 , PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT(..)
                                                                 , CooperativeMatrixFlagsEXT
                                                                 , CooperativeMatrixFlagBitsEXT( COOPERATIVE_MATRIX_SATURATING_ACCUMULATION_BIT_EXT
                                                                                               , ..
                                                                                               )
                                                                 , EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_SPEC_VERSION
                                                                 , pattern EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_SPEC_VERSION
                                                                 , EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_EXTENSION_NAME
                                                                 , pattern EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_EXTENSION_NAME
                                                                 , ScopeKHR(..)
                                                                 , ComponentTypeKHR(..)
                                                                 ) where

import Data.Bits (Bits)
import Data.Bits (FiniteBits)
import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import Vulkan.Internal.Utils (traceAroundEvent)
import Control.Exception.Base (bracket)
import Control.Monad (unless)
import Control.Monad.IO.Class (liftIO)
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Alloc (callocBytes)
import Foreign.Marshal.Alloc (free)
import GHC.Base (when)
import GHC.IO (throwIO)
import GHC.Ptr (nullFunPtr)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import GHC.Show (showString)
import Numeric (showHex)
import Control.Monad.Trans.Class (lift)
import Control.Monad.Trans.Cont (evalContT)
import Data.Vector (generateM)
import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (FromCStruct(..))
import Vulkan.CStruct (ToCStruct)
import Vulkan.CStruct (ToCStruct(..))
import Vulkan.Zero (Zero)
import Vulkan.Zero (Zero(..))
import Control.Monad.IO.Class (MonadIO)
import Data.String (IsString)
import Data.Typeable (Typeable)
import Foreign.Storable (Storable)
import Foreign.Storable (Storable(peek))
import Foreign.Storable (Storable(poke))
import qualified Foreign.Storable (Storable(..))
import GHC.Generics (Generic)
import GHC.IO.Exception (IOErrorType(..))
import GHC.IO.Exception (IOException(..))
import Foreign.Ptr (FunPtr)
import Foreign.Ptr (Ptr)
import GHC.Read (Read(readPrec))
import GHC.Show (Show(showsPrec))
import Data.Word (Word32)
import Data.Kind (Type)
import Control.Monad.Trans.Cont (ContT(..))
import Data.Vector (Vector)
import Vulkan.CStruct.Utils (advancePtrBytes)
import Vulkan.Core10.FundamentalTypes (bool32ToBool)
import Vulkan.Core10.FundamentalTypes (boolToBool32)
import Vulkan.NamedType ((:::))
import Vulkan.Core10.FundamentalTypes (Bool32)
import Vulkan.Extensions.VK_KHR_cooperative_matrix (ComponentTypeKHR)
import Vulkan.Core10.FundamentalTypes (Flags)
import Vulkan.Dynamic (InstanceCmds(pVkGetPhysicalDeviceCooperativeMatrixProperties2EXT))
import Vulkan.Core10.Handles (PhysicalDevice)
import Vulkan.Core10.Handles (PhysicalDevice(..))
import Vulkan.Core10.Handles (PhysicalDevice(PhysicalDevice))
import Vulkan.Core10.Handles (PhysicalDevice_T)
import Vulkan.Core10.Enums.Result (Result)
import Vulkan.Core10.Enums.Result (Result(..))
import Vulkan.Extensions.VK_KHR_cooperative_matrix (ScopeKHR)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Exception (VulkanException(..))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_COOPERATIVE_MATRIX_PROPERTIES_2_EXT))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_INFO_2_EXT))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_MAINTENANCE_1_FEATURES_EXT))
import Vulkan.Core10.Enums.Result (Result(SUCCESS))
import Vulkan.Extensions.VK_KHR_cooperative_matrix (ComponentTypeKHR(..))
import Vulkan.Extensions.VK_KHR_cooperative_matrix (ScopeKHR(..))
foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkGetPhysicalDeviceCooperativeMatrixProperties2EXT
  :: FunPtr (Ptr PhysicalDevice_T -> Ptr PhysicalDeviceCooperativeMatrixInfo2EXT -> Ptr Word32 -> Ptr CooperativeMatrixProperties2EXT -> IO Result) -> Ptr PhysicalDevice_T -> Ptr PhysicalDeviceCooperativeMatrixInfo2EXT -> Ptr Word32 -> Ptr CooperativeMatrixProperties2EXT -> IO Result

-- | vkGetPhysicalDeviceCooperativeMatrixProperties2EXT - Returns properties
-- describing what cooperative matrix types are supported
--
-- = Description
--
-- If @pProperties@ is @NULL@, then the number of cooperative matrix
-- properties available is returned in @pPropertyCount@. Otherwise,
-- @pPropertyCount@ /must/ point to a variable set by the application to
-- the number of elements in the @pProperties@ array, and on return the
-- variable is overwritten with the number of structures actually written
-- to @pProperties@. If @pPropertyCount@ is less than the number of
-- cooperative matrix properties available, at most @pPropertyCount@
-- structures will be written, and 'Vulkan.Core10.Enums.Result.INCOMPLETE'
-- will be returned instead of 'Vulkan.Core10.Enums.Result.SUCCESS', to
-- indicate that not all the available cooperative matrix properties were
-- returned.
--
-- The implementation /must/ not return @pPropertyCount@ equal to @0@ for
-- the following parameters, when
-- 'PhysicalDeviceCooperativeMatrixInfo2EXT'::@flags@ does not contain
-- 'COOPERATIVE_MATRIX_SATURATING_ACCUMULATION_BIT_EXT':
--
-- -   @scope@ equals
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.SCOPE_SUBGROUP_KHR' and
--     @subgroupSize@ is @0@
--
-- -   @scope@ equals
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.SCOPE_SUBGROUP_KHR' and
--     @subgroupSize@ is equal to
--     'Vulkan.Core11.Originally_Based_On_VK_KHR_subgroup.PhysicalDeviceSubgroupProperties'::@subgroupSize@
--
-- -   if the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-cooperativeMatrixWorkgroupScope VkPhysicalDeviceCooperativeMatrix2FeaturesNV::cooperativeMatrixWorkgroupScope>
--     feature is supported: @scope@ equals
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.SCOPE_WORKGROUP_KHR',
--     @invocations@ is any power of two between
--     'Vulkan.Core11.Originally_Based_On_VK_KHR_subgroup.PhysicalDeviceSubgroupProperties'::@subgroupSize@
--     and
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-cooperativeMatrixWorkgroupScopeMaxWorkgroupSize cooperativeMatrixWorkgroupScopeMaxWorkgroupSize>
--     inclusive, and @subgroupSize@ is either @0@ or equal to
--     'Vulkan.Core11.Originally_Based_On_VK_KHR_subgroup.PhysicalDeviceSubgroupProperties'::@subgroupSize@
--
-- For each of the above required parameters, at least one property /must/
-- be returned for each of the following combinations of component types:
--
-- -   @AType@ and @BType@ are
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.COMPONENT_TYPE_FLOAT16_KHR',
--     @CType@ and @ResultType@ are either both
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.COMPONENT_TYPE_FLOAT16_KHR'
--     or both
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.COMPONENT_TYPE_FLOAT32_KHR'
--
-- -   @AType@ and @BType@ are
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.COMPONENT_TYPE_UINT8_KHR',
--     @CType@ and @ResultType@ are either both
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.COMPONENT_TYPE_UINT32_KHR'
--     or both
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.COMPONENT_TYPE_SINT32_KHR'
--
-- -   @AType@ and @BType@ are
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.COMPONENT_TYPE_SINT8_KHR',
--     @CType@ and @ResultType@ are
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.COMPONENT_TYPE_SINT32_KHR'
--
-- == Valid Usage
--
-- -   #VUID-vkGetPhysicalDeviceCooperativeMatrixProperties2EXT-cooperativeMatrixProperties2-13371#
--     The
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-cooperativeMatrixProperties2EXT cooperativeMatrixProperties2>
--     feature /must/ be supported by @physicalDevice@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-vkGetPhysicalDeviceCooperativeMatrixProperties2EXT-physicalDevice-parameter#
--     @physicalDevice@ /must/ be a valid
--     'Vulkan.Core10.Handles.PhysicalDevice' handle
--
-- -   #VUID-vkGetPhysicalDeviceCooperativeMatrixProperties2EXT-pCooperativeMatrixInfo-parameter#
--     @pCooperativeMatrixInfo@ /must/ be a valid pointer to a valid
--     'PhysicalDeviceCooperativeMatrixInfo2EXT' structure
--
-- -   #VUID-vkGetPhysicalDeviceCooperativeMatrixProperties2EXT-pPropertyCount-parameter#
--     @pPropertyCount@ /must/ be a valid pointer to a @uint32_t@ value
--
-- -   #VUID-vkGetPhysicalDeviceCooperativeMatrixProperties2EXT-pProperties-parameter#
--     If the value referenced by @pPropertyCount@ is not @0@, and
--     @pProperties@ is not @NULL@, @pProperties@ /must/ be a valid pointer
--     to an array of @pPropertyCount@ 'CooperativeMatrixProperties2EXT'
--     structures
--
-- == Return Codes
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-successcodes Success>]
--
--     -   'Vulkan.Core10.Enums.Result.INCOMPLETE'
--
--     -   'Vulkan.Core10.Enums.Result.SUCCESS'
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-errorcodes Failure>]
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_DEVICE_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_OUT_OF_HOST_MEMORY'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_UNKNOWN'
--
--     -   'Vulkan.Core10.Enums.Result.ERROR_VALIDATION_FAILED'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_cooperative_matrix_maintenance1 VK_EXT_cooperative_matrix_maintenance1>,
-- 'CooperativeMatrixProperties2EXT',
-- 'Vulkan.Core10.Handles.PhysicalDevice',
-- 'PhysicalDeviceCooperativeMatrixInfo2EXT'
getPhysicalDeviceCooperativeMatrixProperties2EXT :: forall io
                                                  . (MonadIO io)
                                                 => -- | @physicalDevice@ is the physical device.
                                                    PhysicalDevice
                                                 -> -- | @pCooperativeMatrixInfo@ is a pointer to a
                                                    -- 'PhysicalDeviceCooperativeMatrixInfo2EXT' structure describing which
                                                    -- cooperative matrix properties to query.
                                                    PhysicalDeviceCooperativeMatrixInfo2EXT
                                                 -> io (Result, ("properties" ::: Vector CooperativeMatrixProperties2EXT))
getPhysicalDeviceCooperativeMatrixProperties2EXT physicalDevice
                                                   cooperativeMatrixInfo = liftIO . evalContT $ do
  let vkGetPhysicalDeviceCooperativeMatrixProperties2EXTPtr = pVkGetPhysicalDeviceCooperativeMatrixProperties2EXT (case physicalDevice of PhysicalDevice{instanceCmds} -> instanceCmds)
  lift $ unless (vkGetPhysicalDeviceCooperativeMatrixProperties2EXTPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkGetPhysicalDeviceCooperativeMatrixProperties2EXT is null" Nothing Nothing
  let vkGetPhysicalDeviceCooperativeMatrixProperties2EXT' = mkVkGetPhysicalDeviceCooperativeMatrixProperties2EXT vkGetPhysicalDeviceCooperativeMatrixProperties2EXTPtr
  let physicalDevice' = physicalDeviceHandle (physicalDevice)
  pCooperativeMatrixInfo <- ContT $ withCStruct (cooperativeMatrixInfo)
  pPPropertyCount <- ContT $ bracket (callocBytes @Word32 4) free
  r <- lift $ traceAroundEvent "vkGetPhysicalDeviceCooperativeMatrixProperties2EXT" (vkGetPhysicalDeviceCooperativeMatrixProperties2EXT'
                                                                                       physicalDevice'
                                                                                       pCooperativeMatrixInfo
                                                                                       (pPPropertyCount)
                                                                                       (nullPtr))
  lift $ when (r < SUCCESS) (throwIO (VulkanException r))
  pPropertyCount <- lift $ peek @Word32 pPPropertyCount
  pPProperties <- ContT $ bracket (callocBytes @CooperativeMatrixProperties2EXT ((fromIntegral (pPropertyCount)) * 48)) free
  _ <- traverse (\i -> ContT $ pokeZeroCStruct (pPProperties `advancePtrBytes` (i * 48) :: Ptr CooperativeMatrixProperties2EXT) . ($ ())) [0..(fromIntegral (pPropertyCount)) - 1]
  r' <- lift $ traceAroundEvent "vkGetPhysicalDeviceCooperativeMatrixProperties2EXT" (vkGetPhysicalDeviceCooperativeMatrixProperties2EXT'
                                                                                        physicalDevice'
                                                                                        pCooperativeMatrixInfo
                                                                                        (pPPropertyCount)
                                                                                        ((pPProperties)))
  lift $ when (r' < SUCCESS) (throwIO (VulkanException r'))
  pPropertyCount' <- lift $ peek @Word32 pPPropertyCount
  pProperties' <- lift $ generateM (fromIntegral (pPropertyCount')) (\i -> peekCStruct @CooperativeMatrixProperties2EXT (((pPProperties) `advancePtrBytes` (48 * (i)) :: Ptr CooperativeMatrixProperties2EXT)))
  pure $ ((r'), pProperties')


-- | VkPhysicalDeviceCooperativeMatrixInfo2EXT - Structure specifying
-- cooperative matrix properties info
--
-- = Description
--
-- If @subgroupSize@ is equal to @0@, then the properties returned will be
-- valid for use with shaders that execute with a varying subgroup size,
-- and the returned properties are not guaranteed to be valid for any
-- specific effective subgroup size.
--
-- If @scope@ is
-- 'Vulkan.Extensions.VK_KHR_cooperative_matrix.SCOPE_WORKGROUP_KHR',
-- @invocations@ specifies the number of invocations in the local
-- workgroup, otherwise the properties returned will be valid for all
-- supported local workgroup sizes.
--
-- If @scope@ is
-- 'Vulkan.Extensions.VK_KHR_cooperative_matrix.SCOPE_WORKGROUP_KHR' scope,
-- the retrieved properties will only be valid for shaders in which
-- @invocations@ is a multiple of the shader’s effective subgroup size.
--
-- The intended usage of @subgroupSize@ is:
--
-- -   If the matrix will be used with a pipeline that enables
--     'Vulkan.Core10.Enums.PipelineShaderStageCreateFlagBits.PIPELINE_SHADER_STAGE_CREATE_ALLOW_VARYING_SUBGROUP_SIZE_BIT'
--     or a shader that enables
--     'Vulkan.Extensions.VK_EXT_shader_object.SHADER_CREATE_ALLOW_VARYING_SUBGROUP_SIZE_BIT_EXT',
--     or a SPIR-V module version 1.6 or later with no required subgroup
--     size specified, the application should query the properties with
--     @subgroupSize@ equal to @0@, since the effective subgroup size is
--     not known at pipeline creation time.
--
-- -   If the matrix will be used with a shader whose subgroup size is
--     forced via
--     'Vulkan.Core13.Promoted_From_VK_EXT_subgroup_size_control.PipelineShaderStageRequiredSubgroupSizeCreateInfo',
--     or
--     'Vulkan.Extensions.VK_EXT_shader_object.ShaderRequiredSubgroupSizeCreateInfoEXT'
--     for shader objects, the application should query with @subgroupSize@
--     equal to the required value.
--
-- -   Otherwise (the SPIR-V module version is less than 1.6, and the
--     shader neither requests a specific subgroup size nor allows it to
--     vary), the effective subgroup size is
--     'Vulkan.Core11.Originally_Based_On_VK_KHR_subgroup.PhysicalDeviceSubgroupProperties'::@subgroupSize@,
--     and the application should query with that value.
--
-- == Valid Usage
--
-- -   #VUID-VkPhysicalDeviceCooperativeMatrixInfo2EXT-scope-13372# @scope@
--     /must/ equal
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.SCOPE_SUBGROUP_KHR' or
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.SCOPE_WORKGROUP_KHR'
--
-- -   #VUID-VkPhysicalDeviceCooperativeMatrixInfo2EXT-cooperativeMatrixWorkgroupScope-13373#
--     If the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-cooperativeMatrixWorkgroupScope VkPhysicalDeviceCooperativeMatrix2FeaturesNV::cooperativeMatrixWorkgroupScope>
--     feature is not supported, @scope@ /must/ not equal
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.SCOPE_WORKGROUP_KHR'
--
-- -   #VUID-VkPhysicalDeviceCooperativeMatrixInfo2EXT-subgroupSize-13374#
--     If @subgroupSize@ does not equal @0@, @subgroupSize@ /must/ be a
--     power of two
--
-- -   #VUID-VkPhysicalDeviceCooperativeMatrixInfo2EXT-scope-13375# If
--     @scope@ is
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.SCOPE_SUBGROUP_KHR',
--     @subgroupSize@ does not equal @0@, and the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-subgroupSizeControl subgroupSizeControl>
--     feature is supported, @subgroupSize@ /must/ be greater or equal to
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-minSubgroupSize minSubgroupSize>
--
-- -   #VUID-VkPhysicalDeviceCooperativeMatrixInfo2EXT-scope-13376# If
--     @scope@ is
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.SCOPE_SUBGROUP_KHR' and
--     the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-subgroupSizeControl subgroupSizeControl>
--     feature is supported, @subgroupSize@ /must/ be less than or equal to
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-maxSubgroupSize maxSubgroupSize>
--
-- -   #VUID-VkPhysicalDeviceCooperativeMatrixInfo2EXT-scope-13377# If
--     @scope@ is
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.SCOPE_SUBGROUP_KHR',
--     the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-subgroupSizeControl subgroupSizeControl>
--     feature is not supported, and @subgroupSize@ does not equal @0@,
--     @subgroupSize@ /must/ be equal to
--     'Vulkan.Core11.Originally_Based_On_VK_KHR_subgroup.PhysicalDeviceSubgroupProperties'::@subgroupSize@
--
-- -   #VUID-VkPhysicalDeviceCooperativeMatrixInfo2EXT-invocations-13378#
--     If scope is
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.SCOPE_WORKGROUP_KHR',
--     @invocations@ /must/ be a power of two
--
-- -   #VUID-VkPhysicalDeviceCooperativeMatrixInfo2EXT-subgroupSize-13379#
--     If scope is
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.SCOPE_WORKGROUP_KHR',
--     and @subgroupSize@ does not equal @0@, @invocations@ /must/ be a
--     multiple of @subgroupSize@
--
-- -   #VUID-VkPhysicalDeviceCooperativeMatrixInfo2EXT-scope-13380# If
--     @scope@ is
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.SCOPE_WORKGROUP_KHR',
--     @invocations@ /must/ be less than or equal to
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#limits-cooperativeMatrixWorkgroupScopeMaxWorkgroupSize cooperativeMatrixWorkgroupScopeMaxWorkgroupSize>
--
-- -   #VUID-VkPhysicalDeviceCooperativeMatrixInfo2EXT-invocations-13381#
--     If scope is not
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.SCOPE_WORKGROUP_KHR',
--     @invocations@ /must/ be equal @0@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkPhysicalDeviceCooperativeMatrixInfo2EXT-sType-sType# @sType@
--     /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_INFO_2_EXT'
--
-- -   #VUID-VkPhysicalDeviceCooperativeMatrixInfo2EXT-pNext-pNext# @pNext@
--     /must/ be @NULL@
--
-- -   #VUID-VkPhysicalDeviceCooperativeMatrixInfo2EXT-scope-parameter#
--     @scope@ /must/ be a valid
--     'Vulkan.Extensions.VK_KHR_cooperative_matrix.ScopeKHR' value
--
-- -   #VUID-VkPhysicalDeviceCooperativeMatrixInfo2EXT-flags-parameter# If
--     @flags@ is not @0@, @flags@ /must/ be a valid combination of
--     'CooperativeMatrixFlagBitsEXT' values
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_cooperative_matrix_maintenance1 VK_EXT_cooperative_matrix_maintenance1>,
-- 'CooperativeMatrixFlagsEXT',
-- 'Vulkan.Extensions.VK_KHR_cooperative_matrix.ScopeKHR',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'getPhysicalDeviceCooperativeMatrixProperties2EXT'
data PhysicalDeviceCooperativeMatrixInfo2EXT = PhysicalDeviceCooperativeMatrixInfo2EXT
  { -- | @scope@ is the scope of the matrices, of type
    -- 'Vulkan.Extensions.VK_KHR_cooperative_matrix.ScopeKHR'.
    scope :: ScopeKHR
  , -- | @invocations@ is the number of invocations within the local workgroup.
    -- @invocations@ is ignored unless @scope@ is
    -- 'Vulkan.Extensions.VK_KHR_cooperative_matrix.SCOPE_WORKGROUP_KHR'.
    invocations :: Word32
  , -- | @subgroupSize@ is the size of the subgroup.
    subgroupSize :: Word32
  , -- | @flags@ is a bitmask of 'CooperativeMatrixFlagBitsEXT' selecting which
    -- class of matrix properties are being queried.
    flags :: CooperativeMatrixFlagsEXT
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceCooperativeMatrixInfo2EXT)
#endif
deriving instance Show PhysicalDeviceCooperativeMatrixInfo2EXT

instance ToCStruct PhysicalDeviceCooperativeMatrixInfo2EXT where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceCooperativeMatrixInfo2EXT{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_INFO_2_EXT)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr ScopeKHR)) (scope)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (invocations)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (subgroupSize)
    poke ((p `plusPtr` 28 :: Ptr CooperativeMatrixFlagsEXT)) (flags)
    f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_INFO_2_EXT)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr ScopeKHR)) (zero)
    f

instance FromCStruct PhysicalDeviceCooperativeMatrixInfo2EXT where
  peekCStruct p = do
    scope <- peek @ScopeKHR ((p `plusPtr` 16 :: Ptr ScopeKHR))
    invocations <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    subgroupSize <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    flags <- peek @CooperativeMatrixFlagsEXT ((p `plusPtr` 28 :: Ptr CooperativeMatrixFlagsEXT))
    pure $ PhysicalDeviceCooperativeMatrixInfo2EXT
             scope invocations subgroupSize flags

instance Storable PhysicalDeviceCooperativeMatrixInfo2EXT where
  sizeOf ~_ = 32
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDeviceCooperativeMatrixInfo2EXT where
  zero = PhysicalDeviceCooperativeMatrixInfo2EXT
           zero
           zero
           zero
           zero


-- | VkCooperativeMatrixProperties2EXT - Structure specifying cooperative
-- matrix properties
--
-- = Description
--
-- If some types are preferred over other types (e.g. for performance),
-- they /should/ appear earlier in the list enumerated by
-- 'getPhysicalDeviceCooperativeMatrixProperties2EXT'.
--
-- At least one entry in the list /must/ have power of two values for all
-- of @MGranularity@, @KGranularity@, and @NGranularity@.
--
-- == Valid Usage (Implicit)
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_cooperative_matrix_maintenance1 VK_EXT_cooperative_matrix_maintenance1>,
-- 'Vulkan.Extensions.VK_KHR_cooperative_matrix.ComponentTypeKHR',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'getPhysicalDeviceCooperativeMatrixProperties2EXT'
data CooperativeMatrixProperties2EXT = CooperativeMatrixProperties2EXT
  { -- | @MGranularity@ is the granularity of the number of rows in matrices @A@,
    -- @C@, and 'Vulkan.Core10.Enums.Result.Result'. The rows /must/ be an
    -- integer multiple of this value.
    mGranularity :: Word32
  , -- | @NGranularity@ is the granularity of columns in matrices @B@, @C@,
    -- 'Vulkan.Core10.Enums.Result.Result'. The columns /must/ be an integer
    -- multiple of this value.
    nGranularity :: Word32
  , -- | @KGranularity@ is the granularity of columns in matrix @A@ and rows in
    -- matrix @B@. The columns\/rows /must/ be an integer multiple of this
    -- value.
    kGranularity :: Word32
  , -- | @AType@ is the component type of matrix @A@, of type
    -- 'Vulkan.Extensions.VK_KHR_cooperative_matrix.ComponentTypeKHR'.
    aType :: ComponentTypeKHR
  , -- | @BType@ is the component type of matrix @B@, of type
    -- 'Vulkan.Extensions.VK_KHR_cooperative_matrix.ComponentTypeKHR'.
    bType :: ComponentTypeKHR
  , -- | @CType@ is the component type of matrix @C@, of type
    -- 'Vulkan.Extensions.VK_KHR_cooperative_matrix.ComponentTypeKHR'.
    cType :: ComponentTypeKHR
  , -- | @ResultType@ is the component type of matrix
    -- 'Vulkan.Core10.Enums.Result.Result', of type
    -- 'Vulkan.Extensions.VK_KHR_cooperative_matrix.ComponentTypeKHR'.
    resultType :: ComponentTypeKHR
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (CooperativeMatrixProperties2EXT)
#endif
deriving instance Show CooperativeMatrixProperties2EXT

instance ToCStruct CooperativeMatrixProperties2EXT where
  withCStruct x f = allocaBytes 48 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p CooperativeMatrixProperties2EXT{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_COOPERATIVE_MATRIX_PROPERTIES_2_EXT)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (mGranularity)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (nGranularity)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (kGranularity)
    poke ((p `plusPtr` 28 :: Ptr ComponentTypeKHR)) (aType)
    poke ((p `plusPtr` 32 :: Ptr ComponentTypeKHR)) (bType)
    poke ((p `plusPtr` 36 :: Ptr ComponentTypeKHR)) (cType)
    poke ((p `plusPtr` 40 :: Ptr ComponentTypeKHR)) (resultType)
    f
  cStructSize = 48
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_COOPERATIVE_MATRIX_PROPERTIES_2_EXT)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 28 :: Ptr ComponentTypeKHR)) (zero)
    poke ((p `plusPtr` 32 :: Ptr ComponentTypeKHR)) (zero)
    poke ((p `plusPtr` 36 :: Ptr ComponentTypeKHR)) (zero)
    poke ((p `plusPtr` 40 :: Ptr ComponentTypeKHR)) (zero)
    f

instance FromCStruct CooperativeMatrixProperties2EXT where
  peekCStruct p = do
    mGranularity <- peek @Word32 ((p `plusPtr` 16 :: Ptr Word32))
    nGranularity <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    kGranularity <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    aType <- peek @ComponentTypeKHR ((p `plusPtr` 28 :: Ptr ComponentTypeKHR))
    bType <- peek @ComponentTypeKHR ((p `plusPtr` 32 :: Ptr ComponentTypeKHR))
    cType <- peek @ComponentTypeKHR ((p `plusPtr` 36 :: Ptr ComponentTypeKHR))
    resultType <- peek @ComponentTypeKHR ((p `plusPtr` 40 :: Ptr ComponentTypeKHR))
    pure $ CooperativeMatrixProperties2EXT
             mGranularity nGranularity kGranularity aType bType cType resultType

instance Storable CooperativeMatrixProperties2EXT where
  sizeOf ~_ = 48
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero CooperativeMatrixProperties2EXT where
  zero = CooperativeMatrixProperties2EXT
           zero
           zero
           zero
           zero
           zero
           zero
           zero


-- | VkPhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT - Structure
-- describing cooperative matrix features that can be supported by an
-- implementation
--
-- = Members
--
-- This structure describes the following features:
--
-- = Description
--
-- If the 'PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT'
-- structure is included in the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFeatures2',
-- it is filled in to indicate whether each corresponding feature is
-- supported. If the application wishes to use a
-- 'Vulkan.Core10.Handles.Device' with any features described by
-- 'PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT', it /must/ add
-- an instance of the structure, with the desired feature members set to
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_cooperative_matrix_maintenance1 VK_EXT_cooperative_matrix_maintenance1>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT = PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT
  { -- | #features-cooperativeMatrixProperties2EXT#
    -- @cooperativeMatrixProperties2@ indicates that the implementation
    -- supports the 'getPhysicalDeviceCooperativeMatrixProperties2EXT' command.
    cooperativeMatrixProperties2 :: Bool
  , -- | #features-cooperativeMatrixReductionsEXT# @cooperativeMatrixReductions@
    -- indicates that the implementation supports the
    -- @CooperativeMatrixReductionsEXT@ SPIR-V capability. This allows
    -- performing (row, column, 2x2, or all element) reductions on matrices.
    cooperativeMatrixReductions :: Bool
  , -- | #features-cooperativeMatrixConversionsEXT#
    -- @cooperativeMatrixConversions@ indicates that the implementation
    -- supports the @CooperativeMatrixConversionsEXT@ SPIR-V capability. This
    -- allows converting accumulator matrices to A or B matrices.
    cooperativeMatrixConversions :: Bool
  , -- | #features-cooperativeMatrixPerElementOperationsEXT#
    -- @cooperativeMatrixPerElementOperations@ indicates that the
    -- implementation supports the @CooperativeMatrixPerElementOperationsEXT@
    -- SPIR-V capability. This allows performing element-wise operations on
    -- matrix elements using a callback function.
    cooperativeMatrixPerElementOperations :: Bool
  , -- | #features-cooperativeMatrixGetCoordinateEXT#
    -- @cooperativeMatrixGetCoordinate@ indicates that the implementation
    -- supports the @CooperativeMatrixGetCoordinateEXT@ SPIR-V capability. This
    -- allows querying locations for a matrix element.
    cooperativeMatrixGetCoordinate :: Bool
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT)
#endif
deriving instance Show PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT

instance ToCStruct PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_MAINTENANCE_1_FEATURES_EXT)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (cooperativeMatrixProperties2))
    poke ((p `plusPtr` 20 :: Ptr Bool32)) (boolToBool32 (cooperativeMatrixReductions))
    poke ((p `plusPtr` 24 :: Ptr Bool32)) (boolToBool32 (cooperativeMatrixConversions))
    poke ((p `plusPtr` 28 :: Ptr Bool32)) (boolToBool32 (cooperativeMatrixPerElementOperations))
    poke ((p `plusPtr` 32 :: Ptr Bool32)) (boolToBool32 (cooperativeMatrixGetCoordinate))
    f
  cStructSize = 40
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_COOPERATIVE_MATRIX_MAINTENANCE_1_FEATURES_EXT)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 20 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 24 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 28 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 32 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT where
  peekCStruct p = do
    cooperativeMatrixProperties2 <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    cooperativeMatrixReductions <- peek @Bool32 ((p `plusPtr` 20 :: Ptr Bool32))
    cooperativeMatrixConversions <- peek @Bool32 ((p `plusPtr` 24 :: Ptr Bool32))
    cooperativeMatrixPerElementOperations <- peek @Bool32 ((p `plusPtr` 28 :: Ptr Bool32))
    cooperativeMatrixGetCoordinate <- peek @Bool32 ((p `plusPtr` 32 :: Ptr Bool32))
    pure $ PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT
             (bool32ToBool cooperativeMatrixProperties2)
             (bool32ToBool cooperativeMatrixReductions)
             (bool32ToBool cooperativeMatrixConversions)
             (bool32ToBool cooperativeMatrixPerElementOperations)
             (bool32ToBool cooperativeMatrixGetCoordinate)

instance Storable PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT where
  sizeOf ~_ = 40
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT where
  zero = PhysicalDeviceCooperativeMatrixMaintenance1FeaturesEXT
           zero
           zero
           zero
           zero
           zero


type CooperativeMatrixFlagsEXT = CooperativeMatrixFlagBitsEXT

-- | VkCooperativeMatrixFlagBitsEXT - Bitmask specifying which class of
-- cooperative matrix properties to query
--
-- = Description
--
-- -   'COOPERATIVE_MATRIX_SATURATING_ACCUMULATION_BIT_EXT' specifies that
--     the query returns properties for which the shader /must/ use the
--     @SaturatingAccumulation@ operand on @OpCooperativeMatrixMulAddKHR@.
--     If this bit is not set, the query returns properties for which the
--     shader /must/ not use the @SaturatingAccumulation@ operand on
--     @OpCooperativeMatrixMulAddKHR@.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_cooperative_matrix_maintenance1 VK_EXT_cooperative_matrix_maintenance1>,
-- 'CooperativeMatrixFlagsEXT'
newtype CooperativeMatrixFlagBitsEXT = CooperativeMatrixFlagBitsEXT Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkCooperativeMatrixFlagBitsEXT" "VK_COOPERATIVE_MATRIX_SATURATING_ACCUMULATION_BIT_EXT"
pattern COOPERATIVE_MATRIX_SATURATING_ACCUMULATION_BIT_EXT = CooperativeMatrixFlagBitsEXT 0x00000001

conNameCooperativeMatrixFlagBitsEXT :: String
conNameCooperativeMatrixFlagBitsEXT = "CooperativeMatrixFlagBitsEXT"

enumPrefixCooperativeMatrixFlagBitsEXT :: String
enumPrefixCooperativeMatrixFlagBitsEXT = "COOPERATIVE_MATRIX_SATURATING_ACCUMULATION_BIT_EXT"

showTableCooperativeMatrixFlagBitsEXT :: [(CooperativeMatrixFlagBitsEXT, String)]
showTableCooperativeMatrixFlagBitsEXT =
  [
    ( COOPERATIVE_MATRIX_SATURATING_ACCUMULATION_BIT_EXT
    , ""
    )
  ]

instance Show CooperativeMatrixFlagBitsEXT where
  showsPrec =
    enumShowsPrec
      enumPrefixCooperativeMatrixFlagBitsEXT
      showTableCooperativeMatrixFlagBitsEXT
      conNameCooperativeMatrixFlagBitsEXT
      (\(CooperativeMatrixFlagBitsEXT x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read CooperativeMatrixFlagBitsEXT where
  readPrec =
    enumReadPrec
      enumPrefixCooperativeMatrixFlagBitsEXT
      showTableCooperativeMatrixFlagBitsEXT
      conNameCooperativeMatrixFlagBitsEXT
      CooperativeMatrixFlagBitsEXT

type EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_SPEC_VERSION"
pattern EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_SPEC_VERSION :: forall a . Integral a => a
pattern EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_SPEC_VERSION = 1


type EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_EXTENSION_NAME = "VK_EXT_cooperative_matrix_maintenance1"

-- No documentation found for TopLevel "VK_EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_EXTENSION_NAME"
pattern EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern EXT_COOPERATIVE_MATRIX_MAINTENANCE_1_EXTENSION_NAME = "VK_EXT_cooperative_matrix_maintenance1"

