{-# language CPP #-}
-- | = Name
--
-- VK_NV_low_latency - device extension
--
-- = VK_NV_low_latency
--
-- [__Name String__]
--     @VK_NV_low_latency@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     311
--
-- [__Revision__]
--     2
--
-- [__Ratification Status__]
--     Not ratified
--
-- [__Extension and Version Dependencies__]
--     None
--
-- [__Deprecation State__]
--
--     -   /Deprecated/ by
--         <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_low_latency2 VK_NV_low_latency2>
--         extension
--
-- [__Contact__]
--
--     -   Charles Hansen
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_NV_low_latency] @cshansen%0A*Here describe the issue or question you have about the VK_NV_low_latency extension* >
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2026-06-26
--
-- [__Contributors__]
--
--     -   Charles Hansen, NVIDIA
--
--     -   Will Campbell, NVIDIA
--
-- == Description
--
-- This extension adds the 'QueryLowLatencySupportNV' structure, a
-- structure used to query support for NVIDIA Reflex.
--
-- Revision 2 adds entry points exposing the legacy NVIDIA Reflex
-- implementation. These are only intended for use by compatibility layers,
-- applications /should/ not call these methods directly.
--
-- There is currently no specification language written for this extension.
-- The links to APIs defined by the extension are to stubs that only
-- include generated content such as API declarations and implicit valid
-- usage statements.
--
-- == New Commands
--
-- -   'getLatencyTimingsLegacyNV'
--
-- -   'getSleepStatusLegacyNV'
--
-- -   'latencySleepLegacyNV'
--
-- -   'queueNotifyOutOfBandLegacyNV'
--
-- -   'setLatencyMarkerLegacyNV'
--
-- -   'setLatencySleepModeLegacyNV'
--
-- -   'shutdownLatencyDeviceLegacyNV'
--
-- == New Structures
--
-- -   Extending 'Vulkan.Core10.QueueSemaphore.SemaphoreCreateInfo':
--
--     -   'QueryLowLatencySupportNV'
--
-- == New Enum Constants
--
-- -   'NV_LOW_LATENCY_EXTENSION_NAME'
--
-- -   'NV_LOW_LATENCY_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_QUERY_LOW_LATENCY_SUPPORT_NV'
--
-- == Stub API References
--
-- This is an undocumented legacy function and is superseded by the
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_low_latency2 VK_NV_low_latency2>
-- extension.
--
-- > // Provided by VK_NV_low_latency
-- > void vkSetLatencySleepModeLegacyNV(
-- >     VkDevice                                    device,
-- >     VkBool32                                    lowLatencyMode,
-- >     VkBool32                                    lowLatencyBoost,
-- >     uint32_t                                    minimumIntervalUs);
--
-- === Valid Usage (Implicit)
--
-- -   #VUID-vkSetLatencySleepModeLegacyNV-device-parameter# @device@
--     /must/ be a valid 'Vulkan.Core10.Handles.Device' handle
--
-- This is an undocumented legacy function and is superseded by the
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_low_latency2 VK_NV_low_latency2>
-- extension.
--
-- > // Provided by VK_NV_low_latency
-- > void vkLatencySleepLegacyNV(
-- >     VkDevice                                    device,
-- >     VkSemaphore                                 signalSemaphore,
-- >     uint64_t                                    value);
--
-- === Valid Usage (Implicit)
--
-- -   #VUID-vkLatencySleepLegacyNV-device-parameter# @device@ /must/ be a
--     valid 'Vulkan.Core10.Handles.Device' handle
--
-- -   #VUID-vkLatencySleepLegacyNV-signalSemaphore-parameter#
--     'Vulkan.Core12.Promoted_From_VK_KHR_timeline_semaphore.signalSemaphore'
--     /must/ be a valid 'Vulkan.Core10.Handles.Semaphore' handle
--
-- -   #VUID-vkLatencySleepLegacyNV-signalSemaphore-parent#
--     'Vulkan.Core12.Promoted_From_VK_KHR_timeline_semaphore.signalSemaphore'
--     /must/ have been created, allocated, or retrieved from @device@
--
-- This is an undocumented legacy function and is superseded by the
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_low_latency2 VK_NV_low_latency2>
-- extension.
--
-- > // Provided by VK_NV_low_latency
-- > void vkSetLatencyMarkerLegacyNV(
-- >     VkDevice                                    device,
-- >     uint64_t                                    frameID,
-- >     uint32_t                                    marker);
--
-- === Valid Usage (Implicit)
--
-- -   #VUID-vkSetLatencyMarkerLegacyNV-device-parameter# @device@ /must/
--     be a valid 'Vulkan.Core10.Handles.Device' handle
--
-- This is an undocumented legacy function and is superseded by the
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_low_latency2 VK_NV_low_latency2>
-- extension.
--
-- > // Provided by VK_NV_low_latency
-- > void vkGetLatencyTimingsLegacyNV(
-- >     VkDevice                                    device,
-- >     void*                                       pTimings);
--
-- === Valid Usage (Implicit)
--
-- -   #VUID-vkGetLatencyTimingsLegacyNV-device-parameter# @device@ /must/
--     be a valid 'Vulkan.Core10.Handles.Device' handle
--
-- -   #VUID-vkGetLatencyTimingsLegacyNV-pTimings-parameter# @pTimings@
--     /must/ be a pointer value
--
-- This is an undocumented legacy function and is superseded by the
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_low_latency2 VK_NV_low_latency2>
-- extension.
--
-- > // Provided by VK_NV_low_latency
-- > void vkQueueNotifyOutOfBandLegacyNV(
-- >     VkQueue                                     queue,
-- >     uint32_t                                    queueType);
--
-- === Valid Usage (Implicit)
--
-- -   #VUID-vkQueueNotifyOutOfBandLegacyNV-queue-parameter# @queue@ /must/
--     be a valid 'Vulkan.Core10.Handles.Queue' handle
--
-- === Command Properties
--
-- \'
--
-- +----------------------------------------------------------------------------------------------------------------------------+------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------------------------------------------------------------------------------------------------------------------------------+
-- | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkCommandBufferLevel Command Buffer Levels> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#vkCmdBeginRenderPass Render Pass Scope> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#vkCmdBeginVideoCodingKHR Video Coding Scope> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkQueueFlagBits Supported Queue Types> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-queueoperation-command-types Command Type> |
-- +============================================================================================================================+========================================================================================================================+=============================================================================================================================+=======================================================================================================================+========================================================================================================================================+
-- | -                                                                                                                          | -                                                                                                                      | -                                                                                                                           | Any                                                                                                                   | -                                                                                                                                      |
-- +----------------------------------------------------------------------------------------------------------------------------+------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------------------------------------------------------------------------------------------------------------------------------+
--
-- This is an undocumented legacy function and is superseded by the
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_low_latency2 VK_NV_low_latency2>
-- extension.
--
-- > // Provided by VK_NV_low_latency
-- > void vkGetSleepStatusLegacyNV(
-- >     VkDevice                                    device,
-- >     VkBool32*                                   pLowLatencyMode);
--
-- === Valid Usage (Implicit)
--
-- -   #VUID-vkGetSleepStatusLegacyNV-device-parameter# @device@ /must/ be
--     a valid 'Vulkan.Core10.Handles.Device' handle
--
-- -   #VUID-vkGetSleepStatusLegacyNV-pLowLatencyMode-parameter#
--     @pLowLatencyMode@ /must/ be a valid pointer to a
--     'Vulkan.Core10.FundamentalTypes.Bool32' value
--
-- This is an undocumented legacy function and is superseded by the
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_low_latency2 VK_NV_low_latency2>
-- extension.
--
-- > // Provided by VK_NV_low_latency
-- > void vkShutdownLatencyDeviceLegacyNV(
-- >     VkDevice                                    device);
--
-- === Valid Usage (Implicit)
--
-- -   #VUID-vkShutdownLatencyDeviceLegacyNV-device-parameter# @device@
--     /must/ be a valid 'Vulkan.Core10.Handles.Device' handle
--
-- == Issues
--
-- 1) Why does 'QueryLowLatencySupportNV' have output parameters in an
-- input chain?
--
-- __RESOLVED__: We are stuck with this for legacy reasons - we are aware
-- this is bad behavior and this should not be used as a precedent for
-- future extensions.
--
-- == Version History
--
-- -   Revision 1, 2023-02-10 (Charles Hansen)
--
--     -   Internal revisions
--
-- -   Revision 2, 2026-06-26 (Will Campbell)
--
--     -   Added LegacyNV entry points
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_NV_low_latency Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_NV_low_latency  ( setLatencySleepModeLegacyNV
                                            , latencySleepLegacyNV
                                            , setLatencyMarkerLegacyNV
                                            , getLatencyTimingsLegacyNV
                                            , queueNotifyOutOfBandLegacyNV
                                            , getSleepStatusLegacyNV
                                            , shutdownLatencyDeviceLegacyNV
                                            , QueryLowLatencySupportNV(..)
                                            , NV_LOW_LATENCY_SPEC_VERSION
                                            , pattern NV_LOW_LATENCY_SPEC_VERSION
                                            , NV_LOW_LATENCY_EXTENSION_NAME
                                            , pattern NV_LOW_LATENCY_EXTENSION_NAME
                                            ) where

import Vulkan.Internal.Utils (traceAroundEvent)
import Control.Exception.Base (bracket)
import Control.Monad (unless)
import Control.Monad.IO.Class (liftIO)
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Alloc (callocBytes)
import Foreign.Marshal.Alloc (free)
import GHC.IO (throwIO)
import GHC.Ptr (nullFunPtr)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import Control.Monad.Trans.Class (lift)
import Control.Monad.Trans.Cont (evalContT)
import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (FromCStruct(..))
import Vulkan.CStruct (ToCStruct)
import Vulkan.CStruct (ToCStruct(..))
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
import Data.Word (Word32)
import Data.Word (Word64)
import Data.Kind (Type)
import Control.Monad.Trans.Cont (ContT(..))
import Vulkan.Core10.FundamentalTypes (bool32ToBool)
import Vulkan.Core10.FundamentalTypes (boolToBool32)
import Vulkan.NamedType ((:::))
import Vulkan.Core10.FundamentalTypes (Bool32)
import Vulkan.Core10.FundamentalTypes (Bool32(..))
import Vulkan.Core10.Handles (Device)
import Vulkan.Core10.Handles (Device(..))
import Vulkan.Core10.Handles (Device(Device))
import Vulkan.Dynamic (DeviceCmds(pVkGetLatencyTimingsLegacyNV))
import Vulkan.Dynamic (DeviceCmds(pVkGetSleepStatusLegacyNV))
import Vulkan.Dynamic (DeviceCmds(pVkLatencySleepLegacyNV))
import Vulkan.Dynamic (DeviceCmds(pVkQueueNotifyOutOfBandLegacyNV))
import Vulkan.Dynamic (DeviceCmds(pVkSetLatencyMarkerLegacyNV))
import Vulkan.Dynamic (DeviceCmds(pVkSetLatencySleepModeLegacyNV))
import Vulkan.Dynamic (DeviceCmds(pVkShutdownLatencyDeviceLegacyNV))
import Vulkan.Core10.Handles (Device_T)
import Vulkan.Core10.Handles (Queue)
import Vulkan.Core10.Handles (Queue(..))
import Vulkan.Core10.Handles (Queue(Queue))
import Vulkan.Core10.Handles (Queue_T)
import Vulkan.Core10.Handles (Semaphore)
import Vulkan.Core10.Handles (Semaphore(..))
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_QUERY_LOW_LATENCY_SUPPORT_NV))
foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkSetLatencySleepModeLegacyNV
  :: FunPtr (Ptr Device_T -> Bool32 -> Bool32 -> Word32 -> IO ()) -> Ptr Device_T -> Bool32 -> Bool32 -> Word32 -> IO ()

-- | vkSetLatencySleepModeLegacyNV - Stub description of
-- vkSetLatencySleepModeLegacyNV
--
-- == Valid Usage (Implicit)
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_low_latency VK_NV_low_latency>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32', 'Vulkan.Core10.Handles.Device'
setLatencySleepModeLegacyNV :: forall io
                             . (MonadIO io)
                            => -- | #VUID-vkSetLatencySleepModeLegacyNV-device-parameter# @device@ /must/ be
                               -- a valid 'Vulkan.Core10.Handles.Device' handle
                               Device
                            -> -- No documentation found for Nested "vkSetLatencySleepModeLegacyNV" "lowLatencyMode"
                               ("lowLatencyMode" ::: Bool)
                            -> -- No documentation found for Nested "vkSetLatencySleepModeLegacyNV" "lowLatencyBoost"
                               ("lowLatencyBoost" ::: Bool)
                            -> -- No documentation found for Nested "vkSetLatencySleepModeLegacyNV" "minimumIntervalUs"
                               ("minimumIntervalUs" ::: Word32)
                            -> io ()
setLatencySleepModeLegacyNV device
                              lowLatencyMode
                              lowLatencyBoost
                              minimumIntervalUs = liftIO $ do
  let vkSetLatencySleepModeLegacyNVPtr = pVkSetLatencySleepModeLegacyNV (case device of Device{deviceCmds} -> deviceCmds)
  unless (vkSetLatencySleepModeLegacyNVPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkSetLatencySleepModeLegacyNV is null" Nothing Nothing
  let vkSetLatencySleepModeLegacyNV' = mkVkSetLatencySleepModeLegacyNV vkSetLatencySleepModeLegacyNVPtr
  traceAroundEvent "vkSetLatencySleepModeLegacyNV" (vkSetLatencySleepModeLegacyNV'
                                                      (deviceHandle (device))
                                                      (boolToBool32 (lowLatencyMode))
                                                      (boolToBool32 (lowLatencyBoost))
                                                      (minimumIntervalUs))
  pure $ ()


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkLatencySleepLegacyNV
  :: FunPtr (Ptr Device_T -> Semaphore -> Word64 -> IO ()) -> Ptr Device_T -> Semaphore -> Word64 -> IO ()

-- | vkLatencySleepLegacyNV - Stub description of vkLatencySleepLegacyNV
--
-- == Valid Usage (Implicit)
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_low_latency VK_NV_low_latency>,
-- 'Vulkan.Core10.Handles.Device', 'Vulkan.Core10.Handles.Semaphore'
latencySleepLegacyNV :: forall io
                      . (MonadIO io)
                     => -- | #VUID-vkLatencySleepLegacyNV-device-parameter# @device@ /must/ be a
                        -- valid 'Vulkan.Core10.Handles.Device' handle
                        Device
                     -> -- | #VUID-vkLatencySleepLegacyNV-signalSemaphore-parameter#
                        -- 'Vulkan.Core12.Promoted_From_VK_KHR_timeline_semaphore.signalSemaphore'
                        -- /must/ be a valid 'Vulkan.Core10.Handles.Semaphore' handle
                        --
                        -- #VUID-vkLatencySleepLegacyNV-signalSemaphore-parent#
                        -- 'Vulkan.Core12.Promoted_From_VK_KHR_timeline_semaphore.signalSemaphore'
                        -- /must/ have been created, allocated, or retrieved from @device@
                        ("signalSemaphore" ::: Semaphore)
                     -> -- No documentation found for Nested "vkLatencySleepLegacyNV" "value"
                        ("value" ::: Word64)
                     -> io ()
latencySleepLegacyNV device signalSemaphore value = liftIO $ do
  let vkLatencySleepLegacyNVPtr = pVkLatencySleepLegacyNV (case device of Device{deviceCmds} -> deviceCmds)
  unless (vkLatencySleepLegacyNVPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkLatencySleepLegacyNV is null" Nothing Nothing
  let vkLatencySleepLegacyNV' = mkVkLatencySleepLegacyNV vkLatencySleepLegacyNVPtr
  traceAroundEvent "vkLatencySleepLegacyNV" (vkLatencySleepLegacyNV'
                                               (deviceHandle (device))
                                               (signalSemaphore)
                                               (value))
  pure $ ()


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkSetLatencyMarkerLegacyNV
  :: FunPtr (Ptr Device_T -> Word64 -> Word32 -> IO ()) -> Ptr Device_T -> Word64 -> Word32 -> IO ()

-- | vkSetLatencyMarkerLegacyNV - Stub description of
-- vkSetLatencyMarkerLegacyNV
--
-- == Valid Usage (Implicit)
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_low_latency VK_NV_low_latency>,
-- 'Vulkan.Core10.Handles.Device'
setLatencyMarkerLegacyNV :: forall io
                          . (MonadIO io)
                         => -- | #VUID-vkSetLatencyMarkerLegacyNV-device-parameter# @device@ /must/ be a
                            -- valid 'Vulkan.Core10.Handles.Device' handle
                            Device
                         -> -- No documentation found for Nested "vkSetLatencyMarkerLegacyNV" "frameID"
                            ("frameID" ::: Word64)
                         -> -- No documentation found for Nested "vkSetLatencyMarkerLegacyNV" "marker"
                            ("marker" ::: Word32)
                         -> io ()
setLatencyMarkerLegacyNV device frameID marker = liftIO $ do
  let vkSetLatencyMarkerLegacyNVPtr = pVkSetLatencyMarkerLegacyNV (case device of Device{deviceCmds} -> deviceCmds)
  unless (vkSetLatencyMarkerLegacyNVPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkSetLatencyMarkerLegacyNV is null" Nothing Nothing
  let vkSetLatencyMarkerLegacyNV' = mkVkSetLatencyMarkerLegacyNV vkSetLatencyMarkerLegacyNVPtr
  traceAroundEvent "vkSetLatencyMarkerLegacyNV" (vkSetLatencyMarkerLegacyNV'
                                                   (deviceHandle (device))
                                                   (frameID)
                                                   (marker))
  pure $ ()


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkGetLatencyTimingsLegacyNV
  :: FunPtr (Ptr Device_T -> Ptr () -> IO ()) -> Ptr Device_T -> Ptr () -> IO ()

-- | vkGetLatencyTimingsLegacyNV - Stub description of
-- vkGetLatencyTimingsLegacyNV
--
-- == Valid Usage (Implicit)
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_low_latency VK_NV_low_latency>,
-- 'Vulkan.Core10.Handles.Device'
getLatencyTimingsLegacyNV :: forall io
                           . (MonadIO io)
                          => -- | #VUID-vkGetLatencyTimingsLegacyNV-device-parameter# @device@ /must/ be a
                             -- valid 'Vulkan.Core10.Handles.Device' handle
                             Device
                          -> -- | #VUID-vkGetLatencyTimingsLegacyNV-pTimings-parameter# @pTimings@ /must/
                             -- be a pointer value
                             ("timings" ::: Ptr ())
                          -> io ()
getLatencyTimingsLegacyNV device timings = liftIO $ do
  let vkGetLatencyTimingsLegacyNVPtr = pVkGetLatencyTimingsLegacyNV (case device of Device{deviceCmds} -> deviceCmds)
  unless (vkGetLatencyTimingsLegacyNVPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkGetLatencyTimingsLegacyNV is null" Nothing Nothing
  let vkGetLatencyTimingsLegacyNV' = mkVkGetLatencyTimingsLegacyNV vkGetLatencyTimingsLegacyNVPtr
  traceAroundEvent "vkGetLatencyTimingsLegacyNV" (vkGetLatencyTimingsLegacyNV'
                                                    (deviceHandle (device))
                                                    (timings))
  pure $ ()


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkQueueNotifyOutOfBandLegacyNV
  :: FunPtr (Ptr Queue_T -> Word32 -> IO ()) -> Ptr Queue_T -> Word32 -> IO ()

-- | vkQueueNotifyOutOfBandLegacyNV - Stub description of
-- vkQueueNotifyOutOfBandLegacyNV
--
-- == Command Properties
--
-- \'
--
-- +----------------------------------------------------------------------------------------------------------------------------+------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------------------------------------------------------------------------------------------------------------------------------+
-- | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkCommandBufferLevel Command Buffer Levels> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#vkCmdBeginRenderPass Render Pass Scope> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#vkCmdBeginVideoCodingKHR Video Coding Scope> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkQueueFlagBits Supported Queue Types> | <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-queueoperation-command-types Command Type> |
-- +============================================================================================================================+========================================================================================================================+=============================================================================================================================+=======================================================================================================================+========================================================================================================================================+
-- | -                                                                                                                          | -                                                                                                                      | -                                                                                                                           | Any                                                                                                                   | -                                                                                                                                      |
-- +----------------------------------------------------------------------------------------------------------------------------+------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------------+-----------------------------------------------------------------------------------------------------------------------+----------------------------------------------------------------------------------------------------------------------------------------+
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_low_latency VK_NV_low_latency>,
-- 'Vulkan.Core10.Handles.Queue'
queueNotifyOutOfBandLegacyNV :: forall io
                              . (MonadIO io)
                             => -- | #VUID-vkQueueNotifyOutOfBandLegacyNV-queue-parameter# @queue@ /must/ be
                                -- a valid 'Vulkan.Core10.Handles.Queue' handle
                                Queue
                             -> -- No documentation found for Nested "vkQueueNotifyOutOfBandLegacyNV" "queueType"
                                ("queueType" ::: Word32)
                             -> io ()
queueNotifyOutOfBandLegacyNV queue queueType = liftIO $ do
  let vkQueueNotifyOutOfBandLegacyNVPtr = pVkQueueNotifyOutOfBandLegacyNV (case queue of Queue{deviceCmds} -> deviceCmds)
  unless (vkQueueNotifyOutOfBandLegacyNVPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkQueueNotifyOutOfBandLegacyNV is null" Nothing Nothing
  let vkQueueNotifyOutOfBandLegacyNV' = mkVkQueueNotifyOutOfBandLegacyNV vkQueueNotifyOutOfBandLegacyNVPtr
  traceAroundEvent "vkQueueNotifyOutOfBandLegacyNV" (vkQueueNotifyOutOfBandLegacyNV'
                                                       (queueHandle (queue))
                                                       (queueType))
  pure $ ()


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkGetSleepStatusLegacyNV
  :: FunPtr (Ptr Device_T -> Ptr Bool32 -> IO ()) -> Ptr Device_T -> Ptr Bool32 -> IO ()

-- | vkGetSleepStatusLegacyNV - Stub description of vkGetSleepStatusLegacyNV
--
-- == Valid Usage (Implicit)
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_low_latency VK_NV_low_latency>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32', 'Vulkan.Core10.Handles.Device'
getSleepStatusLegacyNV :: forall io
                        . (MonadIO io)
                       => -- | #VUID-vkGetSleepStatusLegacyNV-device-parameter# @device@ /must/ be a
                          -- valid 'Vulkan.Core10.Handles.Device' handle
                          Device
                       -> io (("lowLatencyMode" ::: Bool))
getSleepStatusLegacyNV device = liftIO . evalContT $ do
  let vkGetSleepStatusLegacyNVPtr = pVkGetSleepStatusLegacyNV (case device of Device{deviceCmds} -> deviceCmds)
  lift $ unless (vkGetSleepStatusLegacyNVPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkGetSleepStatusLegacyNV is null" Nothing Nothing
  let vkGetSleepStatusLegacyNV' = mkVkGetSleepStatusLegacyNV vkGetSleepStatusLegacyNVPtr
  pPLowLatencyMode <- ContT $ bracket (callocBytes @Bool32 4) free
  lift $ traceAroundEvent "vkGetSleepStatusLegacyNV" (vkGetSleepStatusLegacyNV'
                                                        (deviceHandle (device))
                                                        (pPLowLatencyMode))
  pLowLatencyMode <- lift $ peek @Bool32 pPLowLatencyMode
  pure $ ((bool32ToBool pLowLatencyMode))


foreign import ccall
#if !defined(SAFE_FOREIGN_CALLS)
  unsafe
#endif
  "dynamic" mkVkShutdownLatencyDeviceLegacyNV
  :: FunPtr (Ptr Device_T -> IO ()) -> Ptr Device_T -> IO ()

-- | vkShutdownLatencyDeviceLegacyNV - Stub description of
-- vkShutdownLatencyDeviceLegacyNV
--
-- == Valid Usage (Implicit)
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_low_latency VK_NV_low_latency>,
-- 'Vulkan.Core10.Handles.Device'
shutdownLatencyDeviceLegacyNV :: forall io
                               . (MonadIO io)
                              => -- | #VUID-vkShutdownLatencyDeviceLegacyNV-device-parameter# @device@ /must/
                                 -- be a valid 'Vulkan.Core10.Handles.Device' handle
                                 Device
                              -> io ()
shutdownLatencyDeviceLegacyNV device = liftIO $ do
  let vkShutdownLatencyDeviceLegacyNVPtr = pVkShutdownLatencyDeviceLegacyNV (case device of Device{deviceCmds} -> deviceCmds)
  unless (vkShutdownLatencyDeviceLegacyNVPtr /= nullFunPtr) $
    throwIO $ IOError Nothing InvalidArgument "" "The function pointer for vkShutdownLatencyDeviceLegacyNV is null" Nothing Nothing
  let vkShutdownLatencyDeviceLegacyNV' = mkVkShutdownLatencyDeviceLegacyNV vkShutdownLatencyDeviceLegacyNVPtr
  traceAroundEvent "vkShutdownLatencyDeviceLegacyNV" (vkShutdownLatencyDeviceLegacyNV'
                                                        (deviceHandle (device)))
  pure $ ()


-- | VkQueryLowLatencySupportNV - Structure used for NVIDIA Reflex Support
--
-- = Members
--
-- This structure describes the following feature:
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Core10.QueueSemaphore.SemaphoreCreateInfo'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_NV_low_latency VK_NV_low_latency>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data QueryLowLatencySupportNV = QueryLowLatencySupportNV
  { -- | @pQueriedLowLatencyData@ is used for NVIDIA Reflex Support.
    --
    -- #VUID-VkQueryLowLatencySupportNV-pQueriedLowLatencyData-parameter#
    -- @pQueriedLowLatencyData@ /must/ be a pointer value
    queriedLowLatencyData :: Ptr () }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (QueryLowLatencySupportNV)
#endif
deriving instance Show QueryLowLatencySupportNV

instance ToCStruct QueryLowLatencySupportNV where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p QueryLowLatencySupportNV{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_QUERY_LOW_LATENCY_SUPPORT_NV)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr (Ptr ()))) (queriedLowLatencyData)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_QUERY_LOW_LATENCY_SUPPORT_NV)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr (Ptr ()))) (zero)
    f

instance FromCStruct QueryLowLatencySupportNV where
  peekCStruct p = do
    pQueriedLowLatencyData <- peek @(Ptr ()) ((p `plusPtr` 16 :: Ptr (Ptr ())))
    pure $ QueryLowLatencySupportNV
             pQueriedLowLatencyData

instance Storable QueryLowLatencySupportNV where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero QueryLowLatencySupportNV where
  zero = QueryLowLatencySupportNV
           zero


type NV_LOW_LATENCY_SPEC_VERSION = 2

-- No documentation found for TopLevel "VK_NV_LOW_LATENCY_SPEC_VERSION"
pattern NV_LOW_LATENCY_SPEC_VERSION :: forall a . Integral a => a
pattern NV_LOW_LATENCY_SPEC_VERSION = 2


type NV_LOW_LATENCY_EXTENSION_NAME = "VK_NV_low_latency"

-- No documentation found for TopLevel "VK_NV_LOW_LATENCY_EXTENSION_NAME"
pattern NV_LOW_LATENCY_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern NV_LOW_LATENCY_EXTENSION_NAME = "VK_NV_low_latency"

