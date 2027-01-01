{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_encode_av1 - device extension
--
-- = VK_KHR_video_encode_av1
--
-- [__Name String__]
--     @VK_KHR_video_encode_av1@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     514
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_queue VK_KHR_video_encode_queue>
--
-- [__Contact__]
--
--     -   Daniel Rakos
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_encode_av1] @aqnuep%0A*Here describe the issue or question you have about the VK_KHR_video_encode_av1 extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_encode_av1.adoc VK_KHR_video_encode_av1>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2024-09-23
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Ahmed Abdelkhalek, AMD
--
--     -   Benjamin Cheng, AMD
--
--     -   Ho Hin Lau, AMD
--
--     -   Lynne Iribarren, Independent
--
--     -   David Airlie, Red Hat, Inc.
--
--     -   Ping Liu, Intel
--
--     -   Srinath Kumarapuram, NVIDIA
--
--     -   Vassili Nikolaev, NVIDIA
--
--     -   Tony Zlatinski, NVIDIA
--
--     -   Konda Raju, NVIDIA
--
--     -   Charlie Turner, Igalia
--
--     -   Daniel Almeida, Collabora
--
--     -   Nicolas Dufresne, Collabora
--
--     -   Daniel Rakos, RasterGrid
--
-- == Description
--
-- This extension builds upon the @VK_KHR_video_encode_queue@ extension by
-- adding support for encoding elementary video stream sequences compliant
-- with the AV1 video compression standard.
--
-- == New Structures
--
-- -   'VideoEncodeAV1FrameSizeKHR'
--
-- -   'VideoEncodeAV1QIndexKHR'
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceVideoEncodeAV1FeaturesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR':
--
--     -   'VideoEncodeAV1GopRemainingFrameInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoEncodeAV1CapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR',
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR':
--
--     -   'VideoEncodeAV1RateControlInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR':
--
--     -   'VideoEncodeAV1PictureInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeQualityLevelPropertiesKHR':
--
--     -   'VideoEncodeAV1QualityLevelPropertiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlLayerInfoKHR':
--
--     -   'VideoEncodeAV1RateControlLayerInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR',
--     'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'VideoEncodeAV1ProfileInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR':
--
--     -   'VideoEncodeAV1DpbSlotInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR':
--
--     -   'VideoEncodeAV1SessionCreateInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR':
--
--     -   'VideoEncodeAV1SessionParametersCreateInfoKHR'
--
-- == New Enums
--
-- -   'VideoEncodeAV1CapabilityFlagBitsKHR'
--
-- -   'VideoEncodeAV1PredictionModeKHR'
--
-- -   'VideoEncodeAV1RateControlFlagBitsKHR'
--
-- -   'VideoEncodeAV1RateControlGroupKHR'
--
-- -   'VideoEncodeAV1StdFlagBitsKHR'
--
-- -   'VideoEncodeAV1SuperblockSizeFlagBitsKHR'
--
-- == New Bitmasks
--
-- -   'VideoEncodeAV1CapabilityFlagsKHR'
--
-- -   'VideoEncodeAV1RateControlFlagsKHR'
--
-- -   'VideoEncodeAV1StdFlagsKHR'
--
-- -   'VideoEncodeAV1SuperblockSizeFlagsKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_ENCODE_AV1_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_ENCODE_AV1_SPEC_VERSION'
--
-- -   'Vulkan.Core10.APIConstants.MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_AV1_FEATURES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_DPB_SLOT_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_GOP_REMAINING_FRAME_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_PICTURE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_PROFILE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_QUALITY_LEVEL_PROPERTIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_RATE_CONTROL_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_RATE_CONTROL_LAYER_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_SESSION_CREATE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodecOperationFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2024-09-23 (Daniel Rakos)
--
--     -   Internal revisions
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_encode_av1 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_encode_av1  ( VideoEncodeAV1CapabilitiesKHR(..)
                                                  , VideoEncodeAV1QualityLevelPropertiesKHR(..)
                                                  , PhysicalDeviceVideoEncodeAV1FeaturesKHR(..)
                                                  , VideoEncodeAV1SessionCreateInfoKHR(..)
                                                  , VideoEncodeAV1SessionParametersCreateInfoKHR(..)
                                                  , VideoEncodeAV1DpbSlotInfoKHR(..)
                                                  , VideoEncodeAV1PictureInfoKHR(..)
                                                  , VideoEncodeAV1ProfileInfoKHR(..)
                                                  , VideoEncodeAV1RateControlInfoKHR(..)
                                                  , VideoEncodeAV1QIndexKHR(..)
                                                  , VideoEncodeAV1FrameSizeKHR(..)
                                                  , VideoEncodeAV1GopRemainingFrameInfoKHR(..)
                                                  , VideoEncodeAV1RateControlLayerInfoKHR(..)
                                                  , VideoEncodeAV1CapabilityFlagsKHR
                                                  , VideoEncodeAV1CapabilityFlagBitsKHR( VIDEO_ENCODE_AV1_CAPABILITY_PER_RATE_CONTROL_GROUP_MIN_MAX_Q_INDEX_BIT_KHR
                                                                                       , VIDEO_ENCODE_AV1_CAPABILITY_GENERATE_OBU_EXTENSION_HEADER_BIT_KHR
                                                                                       , VIDEO_ENCODE_AV1_CAPABILITY_PRIMARY_REFERENCE_CDF_ONLY_BIT_KHR
                                                                                       , VIDEO_ENCODE_AV1_CAPABILITY_FRAME_SIZE_OVERRIDE_BIT_KHR
                                                                                       , VIDEO_ENCODE_AV1_CAPABILITY_MOTION_VECTOR_SCALING_BIT_KHR
                                                                                       , VIDEO_ENCODE_AV1_CAPABILITY_COMPOUND_PREDICTION_INTRA_REFRESH_BIT_KHR
                                                                                       , ..
                                                                                       )
                                                  , VideoEncodeAV1StdFlagsKHR
                                                  , VideoEncodeAV1StdFlagBitsKHR( VIDEO_ENCODE_AV1_STD_UNIFORM_TILE_SPACING_FLAG_SET_BIT_KHR
                                                                                , VIDEO_ENCODE_AV1_STD_SKIP_MODE_PRESENT_UNSET_BIT_KHR
                                                                                , VIDEO_ENCODE_AV1_STD_PRIMARY_REF_FRAME_BIT_KHR
                                                                                , VIDEO_ENCODE_AV1_STD_DELTA_Q_BIT_KHR
                                                                                , ..
                                                                                )
                                                  , VideoEncodeAV1RateControlFlagsKHR
                                                  , VideoEncodeAV1RateControlFlagBitsKHR( VIDEO_ENCODE_AV1_RATE_CONTROL_REGULAR_GOP_BIT_KHR
                                                                                        , VIDEO_ENCODE_AV1_RATE_CONTROL_TEMPORAL_LAYER_PATTERN_DYADIC_BIT_KHR
                                                                                        , VIDEO_ENCODE_AV1_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR
                                                                                        , VIDEO_ENCODE_AV1_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR
                                                                                        , ..
                                                                                        )
                                                  , VideoEncodeAV1SuperblockSizeFlagsKHR
                                                  , VideoEncodeAV1SuperblockSizeFlagBitsKHR( VIDEO_ENCODE_AV1_SUPERBLOCK_SIZE_64_BIT_KHR
                                                                                           , VIDEO_ENCODE_AV1_SUPERBLOCK_SIZE_128_BIT_KHR
                                                                                           , ..
                                                                                           )
                                                  , VideoEncodeAV1PredictionModeKHR( VIDEO_ENCODE_AV1_PREDICTION_MODE_INTRA_ONLY_KHR
                                                                                   , VIDEO_ENCODE_AV1_PREDICTION_MODE_SINGLE_REFERENCE_KHR
                                                                                   , VIDEO_ENCODE_AV1_PREDICTION_MODE_UNIDIRECTIONAL_COMPOUND_KHR
                                                                                   , VIDEO_ENCODE_AV1_PREDICTION_MODE_BIDIRECTIONAL_COMPOUND_KHR
                                                                                   , ..
                                                                                   )
                                                  , VideoEncodeAV1RateControlGroupKHR( VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_INTRA_KHR
                                                                                     , VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_PREDICTIVE_KHR
                                                                                     , VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_BIPREDICTIVE_KHR
                                                                                     , ..
                                                                                     )
                                                  , KHR_VIDEO_ENCODE_AV1_SPEC_VERSION
                                                  , pattern KHR_VIDEO_ENCODE_AV1_SPEC_VERSION
                                                  , KHR_VIDEO_ENCODE_AV1_EXTENSION_NAME
                                                  , pattern KHR_VIDEO_ENCODE_AV1_EXTENSION_NAME
                                                  , StdVideoAV1ColorConfigFlags(..)
                                                  , StdVideoAV1ColorConfig(..)
                                                  , StdVideoAV1TimingInfoFlags(..)
                                                  , StdVideoAV1TimingInfo(..)
                                                  , StdVideoAV1SequenceHeaderFlags(..)
                                                  , StdVideoAV1SequenceHeader(..)
                                                  , StdVideoAV1LoopFilterFlags(..)
                                                  , StdVideoAV1LoopFilter(..)
                                                  , StdVideoAV1QuantizationFlags(..)
                                                  , StdVideoAV1Quantization(..)
                                                  , StdVideoAV1Segmentation(..)
                                                  , StdVideoAV1TileInfoFlags(..)
                                                  , StdVideoAV1TileInfo(..)
                                                  , StdVideoAV1CDEF(..)
                                                  , StdVideoAV1LoopRestoration(..)
                                                  , StdVideoAV1GlobalMotion(..)
                                                  , StdVideoEncodeAV1ExtensionHeader(..)
                                                  , StdVideoEncodeAV1DecoderModelInfo(..)
                                                  , StdVideoEncodeAV1OperatingPointInfoFlags(..)
                                                  , StdVideoEncodeAV1OperatingPointInfo(..)
                                                  , StdVideoEncodeAV1PictureInfoFlags(..)
                                                  , StdVideoEncodeAV1PictureInfo(..)
                                                  , StdVideoEncodeAV1ReferenceInfoFlags(..)
                                                  , StdVideoEncodeAV1ReferenceInfo(..)
                                                  , VideoCodecOperationFlagBitsKHR(..)
                                                  , VideoCodecOperationFlagsKHR
                                                  , StdVideoAV1Profile(..)
                                                  , StdVideoAV1Level(..)
                                                  , StdVideoAV1FrameType(..)
                                                  , StdVideoAV1InterpolationFilter(..)
                                                  , StdVideoAV1TxMode(..)
                                                  , StdVideoAV1FrameRestorationType(..)
                                                  , StdVideoAV1ColorPrimaries(..)
                                                  , StdVideoAV1TransferCharacteristics(..)
                                                  , StdVideoAV1MatrixCoefficients(..)
                                                  , StdVideoAV1ChromaSamplePosition(..)
                                                  , MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR
                                                  , pattern MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR
                                                  , STD_VIDEO_AV1_NUM_REF_FRAMES
                                                  , pattern STD_VIDEO_AV1_NUM_REF_FRAMES
                                                  , STD_VIDEO_AV1_REFS_PER_FRAME
                                                  , pattern STD_VIDEO_AV1_REFS_PER_FRAME
                                                  , STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME
                                                  , pattern STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME
                                                  , STD_VIDEO_AV1_MAX_SEGMENTS
                                                  , pattern STD_VIDEO_AV1_MAX_SEGMENTS
                                                  , STD_VIDEO_AV1_SEG_LVL_MAX
                                                  , pattern STD_VIDEO_AV1_SEG_LVL_MAX
                                                  , STD_VIDEO_AV1_MAX_LOOP_FILTER_STRENGTHS
                                                  , pattern STD_VIDEO_AV1_MAX_LOOP_FILTER_STRENGTHS
                                                  , STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS
                                                  , pattern STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS
                                                  , STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS
                                                  , pattern STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS
                                                  , STD_VIDEO_AV1_MAX_NUM_PLANES
                                                  , pattern STD_VIDEO_AV1_MAX_NUM_PLANES
                                                  , STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS
                                                  , pattern STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS
                                                  ) where

import Data.Bits (Bits)
import Data.Bits (FiniteBits)
import Vulkan.CStruct.Utils (FixedArray)
import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import Control.Monad (unless)
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Utils (fillBytes)
import Foreign.Marshal.Utils (maybePeek)
import GHC.IO (throwIO)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import GHC.Show (showString)
import GHC.Show (showsPrec)
import Numeric (showHex)
import Control.Monad.Trans.Class (lift)
import Control.Monad.Trans.Cont (evalContT)
import Data.Vector (generateM)
import qualified Data.Vector (imapM_)
import qualified Data.Vector (length)
import qualified Data.Vector (null)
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
import GHC.IO.Exception (IOErrorType(..))
import GHC.IO.Exception (IOException(..))
import Data.Int (Int32)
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
import Vulkan.CStruct.Utils (lowerArrayPtr)
import Vulkan.Core10.FundamentalTypes (Bool32)
import Vulkan.Core10.Device (DeviceCreateInfo)
import Vulkan.CStruct.Extends (Extends)
import Vulkan.Core10.FundamentalTypes (Extent2D)
import Vulkan.Core10.FundamentalTypes (Flags)
import Vulkan.Core10.APIConstants (MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR)
import Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2 (PhysicalDeviceFeatures2)
import Vulkan.Core10.Query (QueryPoolCreateInfo)
import Vulkan.Video.AV1 (StdVideoAV1Level)
import Vulkan.Video.AV1 (StdVideoAV1Profile)
import Vulkan.Video.AV1 (StdVideoAV1SequenceHeader)
import Vulkan.Video.AV1Encode (StdVideoEncodeAV1DecoderModelInfo)
import Vulkan.Video.AV1Encode (StdVideoEncodeAV1OperatingPointInfo)
import Vulkan.Video.AV1Encode (StdVideoEncodeAV1PictureInfo)
import Vulkan.Video.AV1Encode (StdVideoEncodeAV1ReferenceInfo)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core10.APIConstants (pattern MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_AV1_FEATURES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_DPB_SLOT_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_GOP_REMAINING_FRAME_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_PICTURE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_PROFILE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_QUALITY_LEVEL_PROPERTIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_RATE_CONTROL_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_RATE_CONTROL_LAYER_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_SESSION_CREATE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_ENCODE_AV1_SESSION_PARAMETERS_CREATE_INFO_KHR))
import Vulkan.Video.AV1 (STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_MAX_LOOP_FILTER_STRENGTHS)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_MAX_NUM_PLANES)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_MAX_SEGMENTS)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_NUM_REF_FRAMES)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_REFS_PER_FRAME)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_SEG_LVL_MAX)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME)
import Vulkan.Video.AV1 (StdVideoAV1CDEF(..))
import Vulkan.Video.AV1 (StdVideoAV1ChromaSamplePosition(..))
import Vulkan.Video.AV1 (StdVideoAV1ColorConfig(..))
import Vulkan.Video.AV1 (StdVideoAV1ColorConfigFlags(..))
import Vulkan.Video.AV1 (StdVideoAV1ColorPrimaries(..))
import Vulkan.Video.AV1 (StdVideoAV1FrameRestorationType(..))
import Vulkan.Video.AV1 (StdVideoAV1FrameType(..))
import Vulkan.Video.AV1 (StdVideoAV1GlobalMotion(..))
import Vulkan.Video.AV1 (StdVideoAV1InterpolationFilter(..))
import Vulkan.Video.AV1 (StdVideoAV1Level(..))
import Vulkan.Video.AV1 (StdVideoAV1LoopFilter(..))
import Vulkan.Video.AV1 (StdVideoAV1LoopFilterFlags(..))
import Vulkan.Video.AV1 (StdVideoAV1LoopRestoration(..))
import Vulkan.Video.AV1 (StdVideoAV1MatrixCoefficients(..))
import Vulkan.Video.AV1 (StdVideoAV1Profile(..))
import Vulkan.Video.AV1 (StdVideoAV1Quantization(..))
import Vulkan.Video.AV1 (StdVideoAV1QuantizationFlags(..))
import Vulkan.Video.AV1 (StdVideoAV1Segmentation(..))
import Vulkan.Video.AV1 (StdVideoAV1SequenceHeader(..))
import Vulkan.Video.AV1 (StdVideoAV1SequenceHeaderFlags(..))
import Vulkan.Video.AV1 (StdVideoAV1TileInfo(..))
import Vulkan.Video.AV1 (StdVideoAV1TileInfoFlags(..))
import Vulkan.Video.AV1 (StdVideoAV1TimingInfo(..))
import Vulkan.Video.AV1 (StdVideoAV1TimingInfoFlags(..))
import Vulkan.Video.AV1 (StdVideoAV1TransferCharacteristics(..))
import Vulkan.Video.AV1 (StdVideoAV1TxMode(..))
import Vulkan.Video.AV1Encode (StdVideoEncodeAV1DecoderModelInfo(..))
import Vulkan.Video.AV1Encode (StdVideoEncodeAV1ExtensionHeader(..))
import Vulkan.Video.AV1Encode (StdVideoEncodeAV1OperatingPointInfo(..))
import Vulkan.Video.AV1Encode (StdVideoEncodeAV1OperatingPointInfoFlags(..))
import Vulkan.Video.AV1Encode (StdVideoEncodeAV1PictureInfo(..))
import Vulkan.Video.AV1Encode (StdVideoEncodeAV1PictureInfoFlags(..))
import Vulkan.Video.AV1Encode (StdVideoEncodeAV1ReferenceInfo(..))
import Vulkan.Video.AV1Encode (StdVideoEncodeAV1ReferenceInfoFlags(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodecOperationFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodecOperationFlagsKHR)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_MAX_LOOP_FILTER_STRENGTHS)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_MAX_NUM_PLANES)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_MAX_SEGMENTS)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_NUM_REF_FRAMES)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_REFS_PER_FRAME)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_SEG_LVL_MAX)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME)
-- | VkVideoEncodeAV1CapabilitiesKHR - Structure describing AV1 encode
-- capabilities
--
-- = Description
--
-- @singleReferenceNameMask@, @unidirectionalCompoundReferenceNameMask@,
-- and @bidirectionalCompoundReferenceNameMask@ are encoded such that when
-- bit index i is set, it indicates support for the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-reference-names AV1 reference name>
-- 'Vulkan.Video.AV1.STD_VIDEO_AV1_REFERENCE_NAME_LAST_FRAME' + i.
--
-- These masks indicate which elements of the @referenceNameSlotIndices@
-- member of 'VideoEncodeAV1PictureInfoKHR' are supported to be used by the
-- implementation. It is important to note that both the bits of these
-- masks and the elements of @referenceNameSlotIndices@ are indexed such
-- that the first value specifies the support bit and DPB slot index,
-- respectively, for the AV1 reference name
-- 'Vulkan.Video.AV1.STD_VIDEO_AV1_REFERENCE_NAME_LAST_FRAME' (i.e. there
-- is no bit or element for
-- 'Vulkan.Video.AV1.STD_VIDEO_AV1_REFERENCE_NAME_INTRA_FRAME').
--
-- @codedPictureAlignment@ provides information about implementation
-- limitations to encode arbitrary resolutions. In particular, some
-- implementations /may/ not be able to generate bitstreams aligned to the
-- requirements of the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>
-- (8x8). In such cases, the implementation /may/
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-resolution-override override the width and height of the bitstream>,
-- in order to produce a bitstream compliant to the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
-- If such an override occurs, the encoded resolution of the coded picture
-- is enlargened, with the texel values used for the texel coordinates
-- outside of the bounds of the @codedExtent@ of the encode input picture
-- resource being first governed by the rules regarding the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-input-picture-granularity encode input picture granularity>.
-- Any texel values outside of the region described by the encode input
-- picture granularity are implementation-defined. Implementations /should/
-- use well-defined values to minimize impact on the produced encoded
-- content.
--
-- This capability does not impose additional application requirements.
-- However, these overrides change the effective resolution of the
-- bitstream and add padding pixels. Applications sensitive to such
-- overrides /can/ use this capability and the corresponding
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-resolution-override override behavior>
-- to compute the cropping needed to reproduce the original input of the
-- encoding and transmit it in a side channel (i.e. by using cropping
-- fields available in a container). Additionally, applications /can/
-- explicitly consider this alignment in their coded extent, to avoid
-- implementation-defined texel values being included in the encoded
-- content.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.FundamentalTypes.Extent2D',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeAV1CapabilityFlagsKHR', 'VideoEncodeAV1StdFlagsKHR',
-- 'VideoEncodeAV1SuperblockSizeFlagsKHR'
data VideoEncodeAV1CapabilitiesKHR = VideoEncodeAV1CapabilitiesKHR
  { -- | @flags@ is a bitmask of 'VideoEncodeAV1CapabilityFlagBitsKHR' indicating
    -- supported AV1 encoding capabilities.
    flags :: VideoEncodeAV1CapabilityFlagsKHR
  , -- | @maxLevel@ is a 'Vulkan.Video.AV1.StdVideoAV1Level' value indicating the
    -- maximum AV1 level supported by the profile, as defined in section A.3 of
    -- the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
    maxLevel :: StdVideoAV1Level
  , -- | @codedPictureAlignment@ indicates the alignment at which the
    -- implementation will code pictures. This capability does not impose any
    -- valid usage constraints on the application. However, depending on the
    -- @codedExtent@ of the encode input picture resource, this capability
    -- /may/ result in a change of the resolution of the encoded picture, as
    -- described in more detail below.
    codedPictureAlignment :: Extent2D
  , -- | @maxTiles@ indicates the maximum number of AV1 tile columns and rows the
    -- implementation supports.
    maxTiles :: Extent2D
  , -- | @minTileSize@ indicates the minimum extent of individual AV1 tiles the
    -- implementation supports.
    minTileSize :: Extent2D
  , -- | @maxTileSize@ indicates the maximum extent of individual AV1 tiles the
    -- implementation supports.
    maxTileSize :: Extent2D
  , -- | @superblockSizes@ is a bitmask of
    -- 'VideoEncodeAV1SuperblockSizeFlagBitsKHR' values indicating the
    -- supported AV1 superblock sizes.
    superblockSizes :: VideoEncodeAV1SuperblockSizeFlagsKHR
  , -- | @maxSingleReferenceCount@ indicates the maximum number of reference
    -- pictures the implementation supports when using
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes single reference prediction mode>.
    maxSingleReferenceCount :: Word32
  , -- | @singleReferenceNameMask@ is a bitmask of supported
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-reference-names AV1 reference names>
    -- when using
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes single reference prediction mode>.
    singleReferenceNameMask :: Word32
  , -- | @maxUnidirectionalCompoundReferenceCount@ indicates the maximum number
    -- of reference pictures the implementation supports when using
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes unidirectional compound prediction mode>.
    maxUnidirectionalCompoundReferenceCount :: Word32
  , -- | @maxUnidirectionalCompoundGroup1ReferenceCount@ indicates the maximum
    -- number of reference pictures the implementation supports when using
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes unidirectional compound prediction mode>
    -- from reference frame group 1, as defined in section 6.10.24 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
    maxUnidirectionalCompoundGroup1ReferenceCount :: Word32
  , -- | @unidirectionalCompoundReferenceNameMask@ is a bitmask of supported
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-reference-names AV1 reference names>
    -- when using
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes unidirectional compound prediction mode>.
    unidirectionalCompoundReferenceNameMask :: Word32
  , -- | @maxBidirectionalCompoundReferenceCount@ indicates the maximum number of
    -- reference pictures the implementation supports when using
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes bidirectional compound prediction mode>.
    maxBidirectionalCompoundReferenceCount :: Word32
  , -- | @maxBidirectionalCompoundGroup1ReferenceCount@ indicates the maximum
    -- number of reference pictures the implementation supports when using
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes bidirectional compound prediction mode>
    -- from reference frame group 1, as defined in section 6.10.24 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
    maxBidirectionalCompoundGroup1ReferenceCount :: Word32
  , -- | @maxBidirectionalCompoundGroup2ReferenceCount@ indicates the maximum
    -- number of reference pictures the implementation supports when using
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes bidirectional compound prediction mode>
    -- from reference frame group 2, as defined in section 6.10.24 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
    maxBidirectionalCompoundGroup2ReferenceCount :: Word32
  , -- | @bidirectionalCompoundReferenceNameMask@ is a bitmask of supported
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-reference-names AV1 reference names>
    -- when using
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes bidirectional compound prediction mode>.
    bidirectionalCompoundReferenceNameMask :: Word32
  , -- | @maxTemporalLayerCount@ indicates the maximum number of AV1 temporal
    -- layers supported by the implementation.
    maxTemporalLayerCount :: Word32
  , -- | @maxSpatialLayerCount@ indicates the maximum number of AV1 spatial
    -- layers supported by the implementation.
    maxSpatialLayerCount :: Word32
  , -- | @maxOperatingPoints@ indicates the maximum number of AV1 operating
    -- points supported by the implementation.
    maxOperatingPoints :: Word32
  , -- | @minQIndex@ indicates the minimum quantizer index value supported.
    minQIndex :: Word32
  , -- | @maxQIndex@ indicates the maximum quantizer index value supported.
    maxQIndex :: Word32
  , -- | @prefersGopRemainingFrames@ indicates that the implementation’s rate
    -- control algorithm prefers the application to specify the number of
    -- frames in each
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-rate-control-group AV1 rate control group>
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-gop-remaining-frames remaining>
    -- in the current
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-gop group of pictures>
    -- when beginning a
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-coding-scope video coding scope>.
    prefersGopRemainingFrames :: Bool
  , -- | @requiresGopRemainingFrames@ indicates that the implementation’s rate
    -- control algorithm requires the application to specify the number of
    -- frames in each
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-rate-control-group AV1 rate control group>
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-gop-remaining-frames remaining>
    -- in the current
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-gop group of pictures>
    -- when beginning a
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-coding-scope video coding scope>.
    requiresGopRemainingFrames :: Bool
  , -- | @stdSyntaxFlags@ is a bitmask of 'VideoEncodeAV1StdFlagBitsKHR'
    -- indicating capabilities related to AV1 syntax elements.
    stdSyntaxFlags :: VideoEncodeAV1StdFlagsKHR
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeAV1CapabilitiesKHR)
#endif
deriving instance Show VideoEncodeAV1CapabilitiesKHR

instance ToCStruct VideoEncodeAV1CapabilitiesKHR where
  withCStruct x f = allocaBytes 128 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeAV1CapabilitiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeAV1CapabilityFlagsKHR)) (flags)
    poke ((p `plusPtr` 20 :: Ptr StdVideoAV1Level)) (maxLevel)
    poke ((p `plusPtr` 24 :: Ptr Extent2D)) (codedPictureAlignment)
    poke ((p `plusPtr` 32 :: Ptr Extent2D)) (maxTiles)
    poke ((p `plusPtr` 40 :: Ptr Extent2D)) (minTileSize)
    poke ((p `plusPtr` 48 :: Ptr Extent2D)) (maxTileSize)
    poke ((p `plusPtr` 56 :: Ptr VideoEncodeAV1SuperblockSizeFlagsKHR)) (superblockSizes)
    poke ((p `plusPtr` 60 :: Ptr Word32)) (maxSingleReferenceCount)
    poke ((p `plusPtr` 64 :: Ptr Word32)) (singleReferenceNameMask)
    poke ((p `plusPtr` 68 :: Ptr Word32)) (maxUnidirectionalCompoundReferenceCount)
    poke ((p `plusPtr` 72 :: Ptr Word32)) (maxUnidirectionalCompoundGroup1ReferenceCount)
    poke ((p `plusPtr` 76 :: Ptr Word32)) (unidirectionalCompoundReferenceNameMask)
    poke ((p `plusPtr` 80 :: Ptr Word32)) (maxBidirectionalCompoundReferenceCount)
    poke ((p `plusPtr` 84 :: Ptr Word32)) (maxBidirectionalCompoundGroup1ReferenceCount)
    poke ((p `plusPtr` 88 :: Ptr Word32)) (maxBidirectionalCompoundGroup2ReferenceCount)
    poke ((p `plusPtr` 92 :: Ptr Word32)) (bidirectionalCompoundReferenceNameMask)
    poke ((p `plusPtr` 96 :: Ptr Word32)) (maxTemporalLayerCount)
    poke ((p `plusPtr` 100 :: Ptr Word32)) (maxSpatialLayerCount)
    poke ((p `plusPtr` 104 :: Ptr Word32)) (maxOperatingPoints)
    poke ((p `plusPtr` 108 :: Ptr Word32)) (minQIndex)
    poke ((p `plusPtr` 112 :: Ptr Word32)) (maxQIndex)
    poke ((p `plusPtr` 116 :: Ptr Bool32)) (boolToBool32 (prefersGopRemainingFrames))
    poke ((p `plusPtr` 120 :: Ptr Bool32)) (boolToBool32 (requiresGopRemainingFrames))
    poke ((p `plusPtr` 124 :: Ptr VideoEncodeAV1StdFlagsKHR)) (stdSyntaxFlags)
    f
  cStructSize = 128
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeAV1CapabilityFlagsKHR)) (zero)
    poke ((p `plusPtr` 20 :: Ptr StdVideoAV1Level)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Extent2D)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Extent2D)) (zero)
    poke ((p `plusPtr` 40 :: Ptr Extent2D)) (zero)
    poke ((p `plusPtr` 48 :: Ptr Extent2D)) (zero)
    poke ((p `plusPtr` 56 :: Ptr VideoEncodeAV1SuperblockSizeFlagsKHR)) (zero)
    poke ((p `plusPtr` 60 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 64 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 68 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 72 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 76 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 80 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 84 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 88 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 92 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 96 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 100 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 104 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 108 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 112 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 116 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 120 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 124 :: Ptr VideoEncodeAV1StdFlagsKHR)) (zero)
    f

instance FromCStruct VideoEncodeAV1CapabilitiesKHR where
  peekCStruct p = do
    flags <- peek @VideoEncodeAV1CapabilityFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeAV1CapabilityFlagsKHR))
    maxLevel <- peek @StdVideoAV1Level ((p `plusPtr` 20 :: Ptr StdVideoAV1Level))
    codedPictureAlignment <- peekCStruct @Extent2D ((p `plusPtr` 24 :: Ptr Extent2D))
    maxTiles <- peekCStruct @Extent2D ((p `plusPtr` 32 :: Ptr Extent2D))
    minTileSize <- peekCStruct @Extent2D ((p `plusPtr` 40 :: Ptr Extent2D))
    maxTileSize <- peekCStruct @Extent2D ((p `plusPtr` 48 :: Ptr Extent2D))
    superblockSizes <- peek @VideoEncodeAV1SuperblockSizeFlagsKHR ((p `plusPtr` 56 :: Ptr VideoEncodeAV1SuperblockSizeFlagsKHR))
    maxSingleReferenceCount <- peek @Word32 ((p `plusPtr` 60 :: Ptr Word32))
    singleReferenceNameMask <- peek @Word32 ((p `plusPtr` 64 :: Ptr Word32))
    maxUnidirectionalCompoundReferenceCount <- peek @Word32 ((p `plusPtr` 68 :: Ptr Word32))
    maxUnidirectionalCompoundGroup1ReferenceCount <- peek @Word32 ((p `plusPtr` 72 :: Ptr Word32))
    unidirectionalCompoundReferenceNameMask <- peek @Word32 ((p `plusPtr` 76 :: Ptr Word32))
    maxBidirectionalCompoundReferenceCount <- peek @Word32 ((p `plusPtr` 80 :: Ptr Word32))
    maxBidirectionalCompoundGroup1ReferenceCount <- peek @Word32 ((p `plusPtr` 84 :: Ptr Word32))
    maxBidirectionalCompoundGroup2ReferenceCount <- peek @Word32 ((p `plusPtr` 88 :: Ptr Word32))
    bidirectionalCompoundReferenceNameMask <- peek @Word32 ((p `plusPtr` 92 :: Ptr Word32))
    maxTemporalLayerCount <- peek @Word32 ((p `plusPtr` 96 :: Ptr Word32))
    maxSpatialLayerCount <- peek @Word32 ((p `plusPtr` 100 :: Ptr Word32))
    maxOperatingPoints <- peek @Word32 ((p `plusPtr` 104 :: Ptr Word32))
    minQIndex <- peek @Word32 ((p `plusPtr` 108 :: Ptr Word32))
    maxQIndex <- peek @Word32 ((p `plusPtr` 112 :: Ptr Word32))
    prefersGopRemainingFrames <- peek @Bool32 ((p `plusPtr` 116 :: Ptr Bool32))
    requiresGopRemainingFrames <- peek @Bool32 ((p `plusPtr` 120 :: Ptr Bool32))
    stdSyntaxFlags <- peek @VideoEncodeAV1StdFlagsKHR ((p `plusPtr` 124 :: Ptr VideoEncodeAV1StdFlagsKHR))
    pure $ VideoEncodeAV1CapabilitiesKHR
             flags
             maxLevel
             codedPictureAlignment
             maxTiles
             minTileSize
             maxTileSize
             superblockSizes
             maxSingleReferenceCount
             singleReferenceNameMask
             maxUnidirectionalCompoundReferenceCount
             maxUnidirectionalCompoundGroup1ReferenceCount
             unidirectionalCompoundReferenceNameMask
             maxBidirectionalCompoundReferenceCount
             maxBidirectionalCompoundGroup1ReferenceCount
             maxBidirectionalCompoundGroup2ReferenceCount
             bidirectionalCompoundReferenceNameMask
             maxTemporalLayerCount
             maxSpatialLayerCount
             maxOperatingPoints
             minQIndex
             maxQIndex
             (bool32ToBool prefersGopRemainingFrames)
             (bool32ToBool requiresGopRemainingFrames)
             stdSyntaxFlags

instance Storable VideoEncodeAV1CapabilitiesKHR where
  sizeOf ~_ = 128
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeAV1CapabilitiesKHR where
  zero = VideoEncodeAV1CapabilitiesKHR
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero


-- | VkVideoEncodeAV1QualityLevelPropertiesKHR - Structure describing the AV1
-- encode quality level properties
--
-- = Description
--
-- @preferredSingleReferenceNameMask@,
-- @preferredUnidirectionalCompoundReferenceNameMask@, and
-- @preferredBidirectionalCompoundReferenceNameMask@ are encoded such that
-- when bit index i is set, it indicates preference for using the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-reference-names AV1 reference name>
-- 'Vulkan.Video.AV1.STD_VIDEO_AV1_REFERENCE_NAME_LAST_FRAME' + i.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeQualityLevelPropertiesKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeAV1QIndexKHR', 'VideoEncodeAV1RateControlFlagsKHR'
data VideoEncodeAV1QualityLevelPropertiesKHR = VideoEncodeAV1QualityLevelPropertiesKHR
  { -- | @preferredRateControlFlags@ is a bitmask of
    -- 'VideoEncodeAV1RateControlFlagBitsKHR' values indicating the preferred
    -- flags to use for 'VideoEncodeAV1RateControlInfoKHR'::@flags@.
    preferredRateControlFlags :: VideoEncodeAV1RateControlFlagsKHR
  , -- | @preferredGopFrameCount@ indicates the preferred value to use for
    -- 'VideoEncodeAV1RateControlInfoKHR'::@gopFrameCount@.
    preferredGopFrameCount :: Word32
  , -- | @preferredKeyFramePeriod@ indicates the preferred value to use for
    -- 'VideoEncodeAV1RateControlInfoKHR'::@keyFramePeriod@.
    preferredKeyFramePeriod :: Word32
  , -- | @preferredConsecutiveBipredictiveFrameCount@ indicates the preferred
    -- value to use for
    -- 'VideoEncodeAV1RateControlInfoKHR'::@consecutiveBipredictiveFrameCount@.
    preferredConsecutiveBipredictiveFrameCount :: Word32
  , -- | @preferredTemporalLayerCount@ indicates the preferred value to use for
    -- 'VideoEncodeAV1RateControlInfoKHR'::@temporalLayerCount@.
    preferredTemporalLayerCount :: Word32
  , -- | @preferredConstantQIndex@ indicates the preferred value to use for
    -- 'VideoEncodeAV1PictureInfoKHR'::@constantQIndex@ when using
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
    -- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR'.
    preferredConstantQIndex :: VideoEncodeAV1QIndexKHR
  , -- | @preferredMaxSingleReferenceCount@ indicates the preferred maximum
    -- number of reference pictures to use with
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes single reference prediction mode>.
    preferredMaxSingleReferenceCount :: Word32
  , -- | @preferredSingleReferenceNameMask@ is a bitmask of preferred
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-reference-names AV1 reference names>
    -- when using
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes single reference prediction mode>.
    preferredSingleReferenceNameMask :: Word32
  , -- | @preferredMaxUnidirectionalCompoundReferenceCount@ indicates the
    -- preferred maximum number of reference pictures to use with
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes unidirectional compound prediction mode>.
    preferredMaxUnidirectionalCompoundReferenceCount :: Word32
  , -- | @preferredMaxUnidirectionalCompoundGroup1ReferenceCount@ indicates the
    -- preferred maximum number of reference pictures to use with
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes unidirectional compound prediction mode>
    -- from reference frame group 1, as defined in section 6.10.24 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
    preferredMaxUnidirectionalCompoundGroup1ReferenceCount :: Word32
  , -- | @preferredUnidirectionalCompoundReferenceNameMask@ is a bitmask of
    -- preferred
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-reference-names AV1 reference names>
    -- when using
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes unidirectional compound prediction mode>.
    preferredUnidirectionalCompoundReferenceNameMask :: Word32
  , -- | @preferredMaxBidirectionalCompoundReferenceCount@ indicates the
    -- preferred maximum number of reference pictures to use with
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes bidirectional compound prediction mode>.
    preferredMaxBidirectionalCompoundReferenceCount :: Word32
  , -- | @preferredMaxBidirectionalCompoundGroup1ReferenceCount@ indicates the
    -- preferred maximum number of reference pictures to use with
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes bidirectional compound prediction mode>
    -- from reference frame group 1, as defined in section 6.10.24 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
    preferredMaxBidirectionalCompoundGroup1ReferenceCount :: Word32
  , -- | @preferredMaxBidirectionalCompoundGroup2ReferenceCount@ indicates the
    -- preferred maximum number of reference pictures to use with
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes bidirectional compound prediction mode>
    -- from reference frame group 2, as defined in section 6.10.24 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
    preferredMaxBidirectionalCompoundGroup2ReferenceCount :: Word32
  , -- | @preferredBidirectionalCompoundReferenceNameMask@ is a bitmask of
    -- preferred
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-reference-names AV1 reference names>
    -- when using
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes bidirectional compound prediction mode>.
    preferredBidirectionalCompoundReferenceNameMask :: Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeAV1QualityLevelPropertiesKHR)
#endif
deriving instance Show VideoEncodeAV1QualityLevelPropertiesKHR

instance ToCStruct VideoEncodeAV1QualityLevelPropertiesKHR where
  withCStruct x f = allocaBytes 88 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeAV1QualityLevelPropertiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_QUALITY_LEVEL_PROPERTIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeAV1RateControlFlagsKHR)) (preferredRateControlFlags)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (preferredGopFrameCount)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (preferredKeyFramePeriod)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (preferredConsecutiveBipredictiveFrameCount)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (preferredTemporalLayerCount)
    poke ((p `plusPtr` 36 :: Ptr VideoEncodeAV1QIndexKHR)) (preferredConstantQIndex)
    poke ((p `plusPtr` 48 :: Ptr Word32)) (preferredMaxSingleReferenceCount)
    poke ((p `plusPtr` 52 :: Ptr Word32)) (preferredSingleReferenceNameMask)
    poke ((p `plusPtr` 56 :: Ptr Word32)) (preferredMaxUnidirectionalCompoundReferenceCount)
    poke ((p `plusPtr` 60 :: Ptr Word32)) (preferredMaxUnidirectionalCompoundGroup1ReferenceCount)
    poke ((p `plusPtr` 64 :: Ptr Word32)) (preferredUnidirectionalCompoundReferenceNameMask)
    poke ((p `plusPtr` 68 :: Ptr Word32)) (preferredMaxBidirectionalCompoundReferenceCount)
    poke ((p `plusPtr` 72 :: Ptr Word32)) (preferredMaxBidirectionalCompoundGroup1ReferenceCount)
    poke ((p `plusPtr` 76 :: Ptr Word32)) (preferredMaxBidirectionalCompoundGroup2ReferenceCount)
    poke ((p `plusPtr` 80 :: Ptr Word32)) (preferredBidirectionalCompoundReferenceNameMask)
    f
  cStructSize = 88
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_QUALITY_LEVEL_PROPERTIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeAV1RateControlFlagsKHR)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 36 :: Ptr VideoEncodeAV1QIndexKHR)) (zero)
    poke ((p `plusPtr` 48 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 52 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 56 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 60 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 64 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 68 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 72 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 76 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 80 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeAV1QualityLevelPropertiesKHR where
  peekCStruct p = do
    preferredRateControlFlags <- peek @VideoEncodeAV1RateControlFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeAV1RateControlFlagsKHR))
    preferredGopFrameCount <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    preferredKeyFramePeriod <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    preferredConsecutiveBipredictiveFrameCount <- peek @Word32 ((p `plusPtr` 28 :: Ptr Word32))
    preferredTemporalLayerCount <- peek @Word32 ((p `plusPtr` 32 :: Ptr Word32))
    preferredConstantQIndex <- peekCStruct @VideoEncodeAV1QIndexKHR ((p `plusPtr` 36 :: Ptr VideoEncodeAV1QIndexKHR))
    preferredMaxSingleReferenceCount <- peek @Word32 ((p `plusPtr` 48 :: Ptr Word32))
    preferredSingleReferenceNameMask <- peek @Word32 ((p `plusPtr` 52 :: Ptr Word32))
    preferredMaxUnidirectionalCompoundReferenceCount <- peek @Word32 ((p `plusPtr` 56 :: Ptr Word32))
    preferredMaxUnidirectionalCompoundGroup1ReferenceCount <- peek @Word32 ((p `plusPtr` 60 :: Ptr Word32))
    preferredUnidirectionalCompoundReferenceNameMask <- peek @Word32 ((p `plusPtr` 64 :: Ptr Word32))
    preferredMaxBidirectionalCompoundReferenceCount <- peek @Word32 ((p `plusPtr` 68 :: Ptr Word32))
    preferredMaxBidirectionalCompoundGroup1ReferenceCount <- peek @Word32 ((p `plusPtr` 72 :: Ptr Word32))
    preferredMaxBidirectionalCompoundGroup2ReferenceCount <- peek @Word32 ((p `plusPtr` 76 :: Ptr Word32))
    preferredBidirectionalCompoundReferenceNameMask <- peek @Word32 ((p `plusPtr` 80 :: Ptr Word32))
    pure $ VideoEncodeAV1QualityLevelPropertiesKHR
             preferredRateControlFlags
             preferredGopFrameCount
             preferredKeyFramePeriod
             preferredConsecutiveBipredictiveFrameCount
             preferredTemporalLayerCount
             preferredConstantQIndex
             preferredMaxSingleReferenceCount
             preferredSingleReferenceNameMask
             preferredMaxUnidirectionalCompoundReferenceCount
             preferredMaxUnidirectionalCompoundGroup1ReferenceCount
             preferredUnidirectionalCompoundReferenceNameMask
             preferredMaxBidirectionalCompoundReferenceCount
             preferredMaxBidirectionalCompoundGroup1ReferenceCount
             preferredMaxBidirectionalCompoundGroup2ReferenceCount
             preferredBidirectionalCompoundReferenceNameMask

instance Storable VideoEncodeAV1QualityLevelPropertiesKHR where
  sizeOf ~_ = 88
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeAV1QualityLevelPropertiesKHR where
  zero = VideoEncodeAV1QualityLevelPropertiesKHR
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero


-- | VkPhysicalDeviceVideoEncodeAV1FeaturesKHR - Structure describing the
-- video encode AV1 features that can be supported by an implementation
--
-- = Members
--
-- This structure describes the following features:
--
-- = Description
--
-- If the 'PhysicalDeviceVideoEncodeAV1FeaturesKHR' structure is included
-- in the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFeatures2',
-- it is filled in to indicate whether each corresponding feature is
-- supported. If the application wishes to use a
-- 'Vulkan.Core10.Handles.Device' with any features described by
-- 'PhysicalDeviceVideoEncodeAV1FeaturesKHR', it /must/ add an instance of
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data PhysicalDeviceVideoEncodeAV1FeaturesKHR = PhysicalDeviceVideoEncodeAV1FeaturesKHR
  { -- | #features-videoEncodeAV1# @videoEncodeAV1@ indicates that the
    -- implementation supports
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1 AV1 encode operations>.
    videoEncodeAV1 :: Bool }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceVideoEncodeAV1FeaturesKHR)
#endif
deriving instance Show PhysicalDeviceVideoEncodeAV1FeaturesKHR

instance Extends PhysicalDeviceFeatures2 PhysicalDeviceVideoEncodeAV1FeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceVideoEncodeAV1FeaturesKHR

instance ToCStruct PhysicalDeviceVideoEncodeAV1FeaturesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceVideoEncodeAV1FeaturesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_AV1_FEATURES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (videoEncodeAV1))
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_ENCODE_AV1_FEATURES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct PhysicalDeviceVideoEncodeAV1FeaturesKHR where
  peekCStruct p = do
    videoEncodeAV1 <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    pure $ PhysicalDeviceVideoEncodeAV1FeaturesKHR
             (bool32ToBool videoEncodeAV1)

instance Storable PhysicalDeviceVideoEncodeAV1FeaturesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDeviceVideoEncodeAV1FeaturesKHR where
  zero = PhysicalDeviceVideoEncodeAV1FeaturesKHR
           zero


-- | VkVideoEncodeAV1SessionCreateInfoKHR - Structure specifies AV1 encode
-- session parameters
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionCreateInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeAV1SessionCreateInfoKHR = VideoEncodeAV1SessionCreateInfoKHR
  { -- | @useMaxLevel@ indicates whether the value of @maxLevel@ should be used
    -- by the implementation. When it is set to
    -- 'Vulkan.Core10.FundamentalTypes.FALSE', the implementation ignores the
    -- value of @maxLevel@ and uses the value of
    -- 'VideoEncodeAV1CapabilitiesKHR'::@maxLevel@, as reported by
    -- 'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
    -- for the video profile.
    useMaxLevel :: Bool
  , -- | @maxLevel@ is a 'Vulkan.Video.AV1.StdVideoAV1Level' value specifying the
    -- upper bound on the AV1 level for the video bitstreams produced by the
    -- created video session.
    maxLevel :: StdVideoAV1Level
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeAV1SessionCreateInfoKHR)
#endif
deriving instance Show VideoEncodeAV1SessionCreateInfoKHR

instance ToCStruct VideoEncodeAV1SessionCreateInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeAV1SessionCreateInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_SESSION_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (useMaxLevel))
    poke ((p `plusPtr` 20 :: Ptr StdVideoAV1Level)) (maxLevel)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_SESSION_CREATE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 20 :: Ptr StdVideoAV1Level)) (zero)
    f

instance FromCStruct VideoEncodeAV1SessionCreateInfoKHR where
  peekCStruct p = do
    useMaxLevel <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    maxLevel <- peek @StdVideoAV1Level ((p `plusPtr` 20 :: Ptr StdVideoAV1Level))
    pure $ VideoEncodeAV1SessionCreateInfoKHR
             (bool32ToBool useMaxLevel) maxLevel

instance Storable VideoEncodeAV1SessionCreateInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeAV1SessionCreateInfoKHR where
  zero = VideoEncodeAV1SessionCreateInfoKHR
           zero
           zero


-- | VkVideoEncodeAV1SessionParametersCreateInfoKHR - Structure specifies AV1
-- encoder parameter set information
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeAV1SessionParametersCreateInfoKHR-pStdSequenceHeader-10288#
--     @pStdSequenceHeader->flags.film_grain_params_present@ /must/ be zero
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeAV1SessionParametersCreateInfoKHR-sType-sType#
--     @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeAV1SessionParametersCreateInfoKHR-pStdSequenceHeader-parameter#
--     @pStdSequenceHeader@ /must/ be a valid pointer to a valid
--     'Vulkan.Video.AV1.StdVideoAV1SequenceHeader' value
--
-- -   #VUID-VkVideoEncodeAV1SessionParametersCreateInfoKHR-pStdDecoderModelInfo-parameter#
--     If @pStdDecoderModelInfo@ is not @NULL@, @pStdDecoderModelInfo@
--     /must/ be a valid pointer to a valid
--     'Vulkan.Video.AV1Encode.StdVideoEncodeAV1DecoderModelInfo' value
--
-- -   #VUID-VkVideoEncodeAV1SessionParametersCreateInfoKHR-pStdOperatingPoints-parameter#
--     If @stdOperatingPointCount@ is not @0@, and @pStdOperatingPoints@ is
--     not @NULL@, @pStdOperatingPoints@ /must/ be a valid pointer to an
--     array of @stdOperatingPointCount@
--     'Vulkan.Video.AV1Encode.StdVideoEncodeAV1OperatingPointInfo' values
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeAV1SessionParametersCreateInfoKHR = VideoEncodeAV1SessionParametersCreateInfoKHR
  { -- | @pStdSequenceHeader@ is a pointer to a
    -- 'Vulkan.Video.AV1.StdVideoAV1SequenceHeader' structure describing
    -- parameters of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-sequence-header AV1 sequence header>
    -- entry to store in the created object.
    stdSequenceHeader :: StdVideoAV1SequenceHeader
  , -- | @pStdDecoderModelInfo@ is @NULL@ or a pointer to a
    -- 'Vulkan.Video.AV1Encode.StdVideoEncodeAV1DecoderModelInfo' structure
    -- specifying the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-decoder-model-info AV1 decoder model information>
    -- to store in the created object.
    stdDecoderModelInfo :: Maybe StdVideoEncodeAV1DecoderModelInfo
  , -- | @stdOperatingPointCount@ is the number of elements in the
    -- @pStdOperatingPoints@ array.
    stdOperatingPointCount :: Word32
  , -- | @pStdOperatingPoints@ is @NULL@ or a pointer to an array of
    -- @stdOperatingPointCount@ number of
    -- 'Vulkan.Video.AV1Encode.StdVideoEncodeAV1OperatingPointInfo' structures
    -- specifying the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-operating-points AV1 operating point information>
    -- to store in the created object. Each element i specifies the parameter
    -- values corresponding to element i of the syntax elements defined in
    -- section 6.4 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
    stdOperatingPoints :: Vector StdVideoEncodeAV1OperatingPointInfo
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeAV1SessionParametersCreateInfoKHR)
#endif
deriving instance Show VideoEncodeAV1SessionParametersCreateInfoKHR

instance ToCStruct VideoEncodeAV1SessionParametersCreateInfoKHR where
  withCStruct x f = allocaBytes 48 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeAV1SessionParametersCreateInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_SESSION_PARAMETERS_CREATE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdSequenceHeader'' <- ContT $ withCStruct (stdSequenceHeader)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoAV1SequenceHeader))) pStdSequenceHeader''
    pStdDecoderModelInfo'' <- case (stdDecoderModelInfo) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoEncodeAV1DecoderModelInfo))) pStdDecoderModelInfo''
    let pStdOperatingPointsLength = Data.Vector.length $ (stdOperatingPoints)
    stdOperatingPointCount'' <- lift $ if (stdOperatingPointCount) == 0
      then pure $ fromIntegral pStdOperatingPointsLength
      else do
        unless (fromIntegral pStdOperatingPointsLength == (stdOperatingPointCount) || pStdOperatingPointsLength == 0) $
          throwIO $ IOError Nothing InvalidArgument "" "pStdOperatingPoints must be empty or have 'stdOperatingPointCount' elements" Nothing Nothing
        pure (stdOperatingPointCount)
    lift $ poke ((p `plusPtr` 32 :: Ptr Word32)) (stdOperatingPointCount'')
    pStdOperatingPoints'' <- if Data.Vector.null (stdOperatingPoints)
      then pure nullPtr
      else do
        pPStdOperatingPoints <- ContT $ allocaBytes @StdVideoEncodeAV1OperatingPointInfo (((Data.Vector.length (stdOperatingPoints))) * 20)
        lift $ Data.Vector.imapM_ (\i e -> poke (pPStdOperatingPoints `plusPtr` (20 * (i)) :: Ptr StdVideoEncodeAV1OperatingPointInfo) (e)) ((stdOperatingPoints))
        pure $ pPStdOperatingPoints
    lift $ poke ((p `plusPtr` 40 :: Ptr (Ptr StdVideoEncodeAV1OperatingPointInfo))) pStdOperatingPoints''
    lift $ f
  cStructSize = 48
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_SESSION_PARAMETERS_CREATE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdSequenceHeader'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoAV1SequenceHeader))) pStdSequenceHeader''
    lift $ f

instance FromCStruct VideoEncodeAV1SessionParametersCreateInfoKHR where
  peekCStruct p = do
    pStdSequenceHeader <- peekCStruct @StdVideoAV1SequenceHeader =<< peek ((p `plusPtr` 16 :: Ptr (Ptr StdVideoAV1SequenceHeader)))
    pStdDecoderModelInfo <- peek @(Ptr StdVideoEncodeAV1DecoderModelInfo) ((p `plusPtr` 24 :: Ptr (Ptr StdVideoEncodeAV1DecoderModelInfo)))
    pStdDecoderModelInfo' <- maybePeek (\j -> peekCStruct @StdVideoEncodeAV1DecoderModelInfo (j)) pStdDecoderModelInfo
    stdOperatingPointCount <- peek @Word32 ((p `plusPtr` 32 :: Ptr Word32))
    pStdOperatingPoints <- peek @(Ptr StdVideoEncodeAV1OperatingPointInfo) ((p `plusPtr` 40 :: Ptr (Ptr StdVideoEncodeAV1OperatingPointInfo)))
    let pStdOperatingPointsLength = if pStdOperatingPoints == nullPtr then 0 else (fromIntegral stdOperatingPointCount)
    pStdOperatingPoints' <- generateM pStdOperatingPointsLength (\i -> peekCStruct @StdVideoEncodeAV1OperatingPointInfo ((pStdOperatingPoints `advancePtrBytes` (20 * (i)) :: Ptr StdVideoEncodeAV1OperatingPointInfo)))
    pure $ VideoEncodeAV1SessionParametersCreateInfoKHR
             pStdSequenceHeader
             pStdDecoderModelInfo'
             stdOperatingPointCount
             pStdOperatingPoints'

instance Zero VideoEncodeAV1SessionParametersCreateInfoKHR where
  zero = VideoEncodeAV1SessionParametersCreateInfoKHR
           zero
           Nothing
           zero
           mempty


-- | VkVideoEncodeAV1DpbSlotInfoKHR - Structure specifies AV1 encode DPB
-- picture information
--
-- = Description
--
-- This structure is specified in the @pNext@ chain of
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pSetupReferenceSlot@,
-- if not @NULL@, and the @pNext@ chain of the elements of
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pReferenceSlots@
-- to specify the codec-specific reference picture information for an
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1 AV1 encode operation>.
--
-- [Active Reference Picture Information]
--     When this structure is specified in the @pNext@ chain of the
--     elements of
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pReferenceSlots@,
--     one element is added to the list of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-active-reference-picture-info active reference pictures>
--     used by the video encode operation for each element of
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pReferenceSlots@
--     as follows:
--
--     -   The image subregion used is determined according to the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-picture-data-access AV1 Encode Picture Data Access>
--         section.
--
--     -   The reference picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--         index specified in the @slotIndex@ member of the corresponding
--         element of
--         'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pReferenceSlots@.
--
--     -   The reference picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-reference-info AV1 reference information>
--         provided in @pStdReferenceInfo@.
--
-- [Reconstructed Picture Information]
--     When this structure is specified in the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pSetupReferenceSlot@,
--     the information related to the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-reconstructed-picture-info reconstructed picture>
--     is defined as follows:
--
--     -   The image subregion used is determined according to the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-picture-data-access AV1 Encode Picture Data Access>
--         section.
--
--     -   If
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-ref-pic-setup reference picture setup>
--         is requested, then the reconstructed picture is used to
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states activate>
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--         with the index specified in
--         'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'::@pSetupReferenceSlot->slotIndex@.
--
--     -   The reconstructed picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-reference-info AV1 reference information>
--         provided in @pStdReferenceInfo@.
--
-- [Std Reference Information]
--     The members of the
--     'Vulkan.Video.AV1Encode.StdVideoEncodeAV1ReferenceInfo' structure
--     pointed to by @pStdReferenceInfo@ are interpreted as follows:
--
--     -   @flags.reserved@ and @reserved1@ are used only for padding
--         purposes and are otherwise ignored;
--
--     -   @flags.disable_frame_end_update_cdf@ is interpreted as defined
--         in section 6.8.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--     -   @flags.segmentation_enabled@ is interpreted as defined in
--         section 6.8.13 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--     -   @RefFrameId@ is interpreted as the element of the @RefFrameId@
--         array defined in section 6.8.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>
--         corresponding to the reference frame;
--
--     -   @frame_type@ is interpreted as defined in section 6.8.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--     -   @OrderHint@ is interpreted as defined in section 6.8.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--     -   @pExtensionHeader@ is @NULL@ or a pointer to a
--         'Vulkan.Video.AV1Encode.StdVideoEncodeAV1ExtensionHeader'
--         structure whose @temporal_id@ and @spatial_id@ members specify
--         the temporal and spatial layer ID of the reference frame,
--         respectively.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeAV1DpbSlotInfoKHR = VideoEncodeAV1DpbSlotInfoKHR
  { -- | @pStdReferenceInfo@ is a pointer to a
    -- 'Vulkan.Video.AV1Encode.StdVideoEncodeAV1ReferenceInfo' structure
    -- specifying
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-reference-info AV1 reference information>.
    --
    -- #VUID-VkVideoEncodeAV1DpbSlotInfoKHR-pStdReferenceInfo-parameter#
    -- @pStdReferenceInfo@ /must/ be a valid pointer to a valid
    -- 'Vulkan.Video.AV1Encode.StdVideoEncodeAV1ReferenceInfo' value
    stdReferenceInfo :: StdVideoEncodeAV1ReferenceInfo }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeAV1DpbSlotInfoKHR)
#endif
deriving instance Show VideoEncodeAV1DpbSlotInfoKHR

instance ToCStruct VideoEncodeAV1DpbSlotInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeAV1DpbSlotInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_DPB_SLOT_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdReferenceInfo'' <- ContT $ withCStruct (stdReferenceInfo)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoEncodeAV1ReferenceInfo))) pStdReferenceInfo''
    lift $ f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_DPB_SLOT_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdReferenceInfo'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoEncodeAV1ReferenceInfo))) pStdReferenceInfo''
    lift $ f

instance FromCStruct VideoEncodeAV1DpbSlotInfoKHR where
  peekCStruct p = do
    pStdReferenceInfo <- peekCStruct @StdVideoEncodeAV1ReferenceInfo =<< peek ((p `plusPtr` 16 :: Ptr (Ptr StdVideoEncodeAV1ReferenceInfo)))
    pure $ VideoEncodeAV1DpbSlotInfoKHR
             pStdReferenceInfo

instance Zero VideoEncodeAV1DpbSlotInfoKHR where
  zero = VideoEncodeAV1DpbSlotInfoKHR
           zero


-- | VkVideoEncodeAV1PictureInfoKHR - Structure specifies AV1 encode frame
-- parameters
--
-- = Description
--
-- This structure is specified in the @pNext@ chain of the
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'
-- structure passed to
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.cmdEncodeVideoKHR' to
-- specify the codec-specific picture information for an
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1 AV1 encode operation>.
--
-- [Encode Input Picture Information]
--     When this structure is specified in the @pNext@ chain of the
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'
--     structure passed to
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.cmdEncodeVideoKHR', the
--     information related to the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-input-picture-info encode input picture>
--     is defined as follows:
--
--     -   The image subregion used is determined according to the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-picture-data-access AV1 Encode Picture Data Access>
--         section.
--
--     -   The encode input picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-picture-info AV1 picture information>
--         provided in @pStdPictureInfo@.
--
-- [Std Picture Information]
--     The members of the
--     'Vulkan.Video.AV1Encode.StdVideoEncodeAV1PictureInfo' structure
--     pointed to by @pStdPictureInfo@ are interpreted as follows:
--
--     -   @flags.reserved@ and @reserved1@ are used only for padding
--         purposes and are otherwise ignored;
--
--     -   @pSegmentation@ /must/ be @NULL@
--
--         AV1 segmentation is currently not supported in video encode
--         operations. Accordingly, the application needs to set
--         @flags.segmentation_enabled@ to @0@ and @pSegmentation@ to
--         @NULL@.
--
--     -   @pTileInfo@ is @NULL@ or a pointer to a
--         'Vulkan.Video.AV1.StdVideoAV1TileInfo' structure specifying
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-tile-params AV1 tile parameters>;
--
--     -   the 'Vulkan.Video.AV1.StdVideoAV1Quantization' structure pointed
--         to by @pQuantization@ is interpreted as follows:
--
--         -   @flags.reserved@ is used only for padding purposes and is
--             otherwise ignored;
--
--         -   all other members of
--             'Vulkan.Video.AV1.StdVideoAV1Quantization' are interpreted
--             as defined in section 6.8.11 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--     -   the 'Vulkan.Video.AV1.StdVideoAV1LoopFilter' structure pointed
--         to by @pLoopFilter@ is interpreted as follows:
--
--         -   @flags.reserved@ is used only for padding purposes and is
--             otherwise ignored;
--
--         -   @update_ref_delta@ is a bitmask where bit index i is
--             interpreted as the value of @update_ref_delta@ corresponding
--             to element i of @loop_filter_ref_deltas@ as defined in
--             section 6.8.10 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--         -   @update_mode_delta@ is a bitmask where bit index i is
--             interpreted as the value of @update_mode_delta@
--             corresponding to element i of @loop_filter_mode_deltas@ as
--             defined in section 6.8.10 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--         -   all other members of
--             'Vulkan.Video.AV1.StdVideoAV1LoopFilter' are interpreted as
--             defined in section 6.8.10 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--     -   if @flags.enable_cdef@ is set in the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-active-sequence-header active sequence header>,
--         then the members of the 'Vulkan.Video.AV1.StdVideoAV1CDEF'
--         structure pointed to by @pCDEF@ are interpreted as follows:
--
--         -   @cdef_y_sec_strength@ and @cdef_uv_sec_strength@ are the
--             bitstream values of the corresponding syntax elements
--             defined in section 5.9.19 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--         -   all other members of 'Vulkan.Video.AV1.StdVideoAV1CDEF' are
--             interpreted as defined in section 6.10.14 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--     -   if @flags.UsesLr@ is set in the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-active-sequence-header active sequence header>,
--         then the 'Vulkan.Video.AV1.StdVideoAV1LoopRestoration' structure
--         pointed to by @pLoopRestoration@ is interpreted as follows:
--
--         -   @LoopRestorationSize@[@plane@] is interpreted as
--             log2(@size@) - 5, where @size@ is the value of
--             @LoopRestorationSize@[@plane@] as defined in section 6.10.15
--             of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--         -   all other members of
--             'Vulkan.Video.AV1.StdVideoAV1LoopRestoration' are defined as
--             in section 6.10.15 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--     -   the members of the 'Vulkan.Video.AV1.StdVideoAV1GlobalMotion'
--         structure pointed to by @pGlobalMotion@ are interpreted as
--         defined in section 7.10 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--     -   @pExtensionHeader@ is @NULL@ or a pointer to a
--         'Vulkan.Video.AV1Encode.StdVideoEncodeAV1ExtensionHeader'
--         structure whose @temporal_id@ and @spatial_id@ members specify
--         the temporal and spatial layer ID of the reference frame,
--         respectively (these IDs are encoded into the OBU extension
--         header if
--         'VideoEncodeAV1PictureInfoKHR'::@generateObuExtensionHeader@ is
--         set to 'Vulkan.Core10.FundamentalTypes.TRUE' for the encode
--         operation);
--
--     -   if @flags.buffer_removal_time_present_flag@ is set, then
--         @pBufferRemovalTimes@ is a pointer to an array of N number of
--         unsigned integer values specifying the elements of the
--         @buffer_removal_time@ array, as defined in section 6.8.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>,
--         where N is the number of operating points specified for the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-active-sequence-header active sequence header>
--         through
--         'VideoEncodeAV1SessionParametersCreateInfoKHR'::@stdOperatingPointCount@;
--
--     -   all other members are interpreted as defined in section 6.8 of
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
--
-- Reference picture setup is controlled by the value of
-- 'Vulkan.Video.AV1Encode.StdVideoEncodeAV1PictureInfo'::@refresh_frame_flags@.
-- If it is not zero and a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-reconstructed-picture-info reconstructed picture>
-- is specified, then the latter is used as the target of picture
-- reconstruction to
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states activate>
-- the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
-- specified in @pEncodeInfo->pSetupReferenceSlot->slotIndex@. If
-- 'Vulkan.Video.AV1Encode.StdVideoEncodeAV1PictureInfo'::@refresh_frame_flags@
-- is zero, but a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-reconstructed-picture-info reconstructed picture>
-- is specified, then the corresponding picture reference associated with
-- the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
-- is invalidated, as described in the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states DPB Slot States>
-- section.
--
-- [Std Tile Parameters]
--     Specifying AV1 tile parameters is optional. If
--     'Vulkan.Video.AV1Encode.StdVideoEncodeAV1PictureInfo'::@pTileInfo@
--     is @NULL@, then the implementation determines the values of AV1 tile
--     parameters defined in section 6.8.14 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>
--     in an implementation-dependent manner. If
--     'Vulkan.Video.AV1Encode.StdVideoEncodeAV1PictureInfo'::@pTileInfo@
--     is not @NULL@, then the members of the
--     'Vulkan.Video.AV1.StdVideoAV1TileInfo' structure pointed to by
--     'Vulkan.Video.AV1Encode.StdVideoEncodeAV1PictureInfo'::@pTileInfo@
--     are interpreted as follows:
--
--     -   @flags.reserved@ and @reserved1@ are used only for padding
--         purposes and are otherwise ignored;
--
--     -   @TileCols@ and @TileRows@ specify the number of tile columns and
--         tile rows as defined in section 6.8.14 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--     -   @tile_size_bytes_minus_1@ is ignored, as its value, as defined
--         in section 6.8.14 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>,
--         is determined as the result of the encoding process;
--
--     -   @pMiColStarts@ and @pMiRowStarts@ are ignored, as the elements
--         of the @MiColStarts@ and @MiRowStarts@ arrays defined in section
--         6.8.14 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>
--         are determined by the implementation based on the tile widths
--         and heights determined by the implementation or specified
--         through the @pWidthInSbsMinus1@ and @pHeightInSbsMinus1@ arrays,
--         respectively;
--
--     -   @pWidthInSbsMinus1@ is @NULL@ or a pointer to an array of
--         @TileCols@ number of unsigned integers that corresponds to
--         @width_in_sbs_minus_1@ defined in section 6.8.14 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--     -   @pHeightInSbsMinus1@ is @NULL@ or is a pointer to an array of
--         @TileRows@ number of unsigned integers that corresponds to
--         @height_in_sbs_minus_1@ defined in section 6.8.14 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--     -   all other members of 'Vulkan.Video.AV1.StdVideoAV1TileInfo' are
--         interpreted as defined in section 6.8.14 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
--
-- If @flags.uniform_tile_spacing_flag@ is set, then @pWidthInSbsMinus1@
-- and @pHeightInSbsMinus1@ are ignored.
--
-- If @flags.uniform_tile_spacing_flag@ is not set and @pWidthInSbsMinus1@
-- is @NULL@, then the width of individual tile columns is determined in an
-- implementation-dependent manner.
--
-- If @flags.uniform_tile_spacing_flag@ is not set and @pHeightInSbsMinus1@
-- is @NULL@, then the height of individual tile rows is determined in an
-- implementation-dependent manner.
--
-- In general, implementations are expected to respect the
-- application-specified AV1 tile parameters. However, as implementations
-- may have restrictions on the combination of tile column and row counts,
-- and tile widths and heights with respect to the extent of the encoded
-- frame beyond the restrictions specified in the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>
-- and this specification (through video profile capabilities), certain
-- parameter combinations may require the implementation to
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-overrides override>
-- them in order to conform to such implementation-specific limitations.
--
-- [Active Parameter Sets]
--     The /active sequence header/ is the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-sequence-header AV1 sequence header>
--     stored in the bound video session parameters object.
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeAV1PictureInfoKHR-flags-10289# If
--     'VideoEncodeAV1CapabilitiesKHR'::@flags@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile, does not include
--     'VIDEO_ENCODE_AV1_CAPABILITY_PRIMARY_REFERENCE_CDF_ONLY_BIT_KHR',
--     then @primaryReferenceCdfOnly@ /must/ be
--     'Vulkan.Core10.FundamentalTypes.FALSE'
--
-- -   #VUID-VkVideoEncodeAV1PictureInfoKHR-primaryReferenceCdfOnly-10290#
--     If @primaryReferenceCdfOnly@ is set to
--     'Vulkan.Core10.FundamentalTypes.TRUE', then
--     @pStdPictureInfo->primary_ref_frame@ /must/ be less than
--     'Vulkan.Core10.APIConstants.MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR'
--
-- -   #VUID-VkVideoEncodeAV1PictureInfoKHR-pStdPictureInfo-10291# If
--     @pStdPictureInfo->primary_ref_frame@ is less than
--     'Vulkan.Core10.APIConstants.MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR',
--     then
--     @referenceNameSlotIndices@[@pStdPictureInfo->primary_ref_frame@]
--     /must/ not be negative
--
-- -   #VUID-VkVideoEncodeAV1PictureInfoKHR-flags-10292# If
--     'VideoEncodeAV1CapabilitiesKHR'::@flags@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile, does not include
--     'VIDEO_ENCODE_AV1_CAPABILITY_GENERATE_OBU_EXTENSION_HEADER_BIT_KHR',
--     then @generateObuExtensionHeader@ /must/ be
--     'Vulkan.Core10.FundamentalTypes.FALSE'
--
-- -   #VUID-VkVideoEncodeAV1PictureInfoKHR-generateObuExtensionHeader-10293#
--     If @generateObuExtensionHeader@ is set to
--     'Vulkan.Core10.FundamentalTypes.TRUE', then
--     @pStdPictureInfo->pExtensionHeader@ /must/ not be @NULL@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeAV1PictureInfoKHR-sType-sType# @sType@ /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_PICTURE_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeAV1PictureInfoKHR-predictionMode-parameter#
--     @predictionMode@ /must/ be a valid 'VideoEncodeAV1PredictionModeKHR'
--     value
--
-- -   #VUID-VkVideoEncodeAV1PictureInfoKHR-rateControlGroup-parameter#
--     @rateControlGroup@ /must/ be a valid
--     'VideoEncodeAV1RateControlGroupKHR' value
--
-- -   #VUID-VkVideoEncodeAV1PictureInfoKHR-pStdPictureInfo-parameter#
--     @pStdPictureInfo@ /must/ be a valid pointer to a valid
--     'Vulkan.Video.AV1Encode.StdVideoEncodeAV1PictureInfo' value
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeAV1PredictionModeKHR', 'VideoEncodeAV1RateControlGroupKHR'
data VideoEncodeAV1PictureInfoKHR = VideoEncodeAV1PictureInfoKHR
  { -- | @predictionMode@ specifies the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes AV1 prediction mode>
    -- to use for the encoded frame.
    predictionMode :: VideoEncodeAV1PredictionModeKHR
  , -- | @rateControlGroup@ specifies the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-rate-control-group AV1 rate control group>
    -- to use for the encoded frame when the current
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
    -- is not
    -- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR'.
    -- Otherwise it is ignored.
    rateControlGroup :: VideoEncodeAV1RateControlGroupKHR
  , -- | @constantQIndex@ is the quantizer index to use for the encoded frame if
    -- the current
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control-modes rate control mode>
    -- configured for the video session is
    -- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR'.
    constantQIndex :: Word32
  , -- | @pStdPictureInfo@ is a pointer to a
    -- 'Vulkan.Video.AV1Encode.StdVideoEncodeAV1PictureInfo' structure
    -- specifying
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-picture-info AV1 picture information>.
    stdPictureInfo :: StdVideoEncodeAV1PictureInfo
  , -- | @referenceNameSlotIndices@ is an array of seven
    -- ('Vulkan.Core10.APIConstants.MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR',
    -- which is equal to the Video Std definition
    -- 'Vulkan.Video.AV1.STD_VIDEO_AV1_REFS_PER_FRAME') signed integer values
    -- specifying the index of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
    -- or a negative integer value for each
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-reference-names AV1 reference name>
    -- used for inter coding. In particular, the DPB slot index for the AV1
    -- reference name @frame@ is specified in
    -- @referenceNameSlotIndices@[@frame@ -
    -- 'Vulkan.Video.AV1.STD_VIDEO_AV1_REFERENCE_NAME_LAST_FRAME'].
    referenceNameSlotIndices :: Vector Int32
  , -- | @primaryReferenceCdfOnly@ controls whether the primary reference frame
    -- indicated by the value of @pStdPictureInfo->primary_ref_frame@ is used
    -- only for CDF data reference, as defined in sections 6.8.2 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
    -- If set to 'Vulkan.Core10.FundamentalTypes.TRUE', then the primary
    -- reference frame’s picture data will not be used for sample prediction.
    primaryReferenceCdfOnly :: Bool
  , -- | @generateObuExtensionHeader@ controls whether OBU extension headers are
    -- generated into the target bitstream, as defined in sections 5.3.1,
    -- 5.3.2, and 5.3.3 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
    generateObuExtensionHeader :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeAV1PictureInfoKHR)
#endif
deriving instance Show VideoEncodeAV1PictureInfoKHR

instance ToCStruct VideoEncodeAV1PictureInfoKHR where
  withCStruct x f = allocaBytes 80 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeAV1PictureInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_PICTURE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr VideoEncodeAV1PredictionModeKHR)) (predictionMode)
    lift $ poke ((p `plusPtr` 20 :: Ptr VideoEncodeAV1RateControlGroupKHR)) (rateControlGroup)
    lift $ poke ((p `plusPtr` 24 :: Ptr Word32)) (constantQIndex)
    pStdPictureInfo'' <- ContT $ withCStruct (stdPictureInfo)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr StdVideoEncodeAV1PictureInfo))) pStdPictureInfo''
    let pReferenceNameSlotIndices = (p `plusPtr` 40 :: Ptr (FixedArray MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR Int32))
    lift $ fillBytes pReferenceNameSlotIndices 0 28
    lift $ unless ((Data.Vector.length $ (referenceNameSlotIndices)) <= MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR) $
      throwIO $ IOError Nothing InvalidArgument "" "referenceNameSlotIndices is too long, a maximum of MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR elements are allowed" Nothing Nothing
    lift $ Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pReferenceNameSlotIndices) `plusPtr` (4 * (i)) :: Ptr Int32) (e)) (referenceNameSlotIndices)
    lift $ poke ((p `plusPtr` 68 :: Ptr Bool32)) (boolToBool32 (primaryReferenceCdfOnly))
    lift $ poke ((p `plusPtr` 72 :: Ptr Bool32)) (boolToBool32 (generateObuExtensionHeader))
    lift $ f
  cStructSize = 80
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_PICTURE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    lift $ poke ((p `plusPtr` 16 :: Ptr VideoEncodeAV1PredictionModeKHR)) (zero)
    lift $ poke ((p `plusPtr` 20 :: Ptr VideoEncodeAV1RateControlGroupKHR)) (zero)
    lift $ poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    pStdPictureInfo'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr StdVideoEncodeAV1PictureInfo))) pStdPictureInfo''
    lift $ poke ((p `plusPtr` 68 :: Ptr Bool32)) (boolToBool32 (zero))
    lift $ poke ((p `plusPtr` 72 :: Ptr Bool32)) (boolToBool32 (zero))
    lift $ f

instance FromCStruct VideoEncodeAV1PictureInfoKHR where
  peekCStruct p = do
    predictionMode <- peek @VideoEncodeAV1PredictionModeKHR ((p `plusPtr` 16 :: Ptr VideoEncodeAV1PredictionModeKHR))
    rateControlGroup <- peek @VideoEncodeAV1RateControlGroupKHR ((p `plusPtr` 20 :: Ptr VideoEncodeAV1RateControlGroupKHR))
    constantQIndex <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    pStdPictureInfo <- peekCStruct @StdVideoEncodeAV1PictureInfo =<< peek ((p `plusPtr` 32 :: Ptr (Ptr StdVideoEncodeAV1PictureInfo)))
    referenceNameSlotIndices <- generateM (MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR) (\i -> peek @Int32 (((lowerArrayPtr @Int32 ((p `plusPtr` 40 :: Ptr (FixedArray MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR Int32)))) `advancePtrBytes` (4 * (i)) :: Ptr Int32)))
    primaryReferenceCdfOnly <- peek @Bool32 ((p `plusPtr` 68 :: Ptr Bool32))
    generateObuExtensionHeader <- peek @Bool32 ((p `plusPtr` 72 :: Ptr Bool32))
    pure $ VideoEncodeAV1PictureInfoKHR
             predictionMode
             rateControlGroup
             constantQIndex
             pStdPictureInfo
             referenceNameSlotIndices
             (bool32ToBool primaryReferenceCdfOnly)
             (bool32ToBool generateObuExtensionHeader)

instance Zero VideoEncodeAV1PictureInfoKHR where
  zero = VideoEncodeAV1PictureInfoKHR
           zero
           zero
           zero
           zero
           mempty
           zero
           zero


-- | VkVideoEncodeAV1ProfileInfoKHR - Structure specifying AV1
-- encode-specific video profile parameters
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structures>]
--
--     -   'Vulkan.Core10.Query.QueryPoolCreateInfo'
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeAV1ProfileInfoKHR = VideoEncodeAV1ProfileInfoKHR
  { -- | @stdProfile@ is a 'Vulkan.Video.AV1.StdVideoAV1Profile' value specifying
    -- the AV1 codec profile, as defined in section A.2 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
    stdProfile :: StdVideoAV1Profile }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeAV1ProfileInfoKHR)
#endif
deriving instance Show VideoEncodeAV1ProfileInfoKHR

instance Extends QueryPoolCreateInfo VideoEncodeAV1ProfileInfoKHR

instance ToCStruct VideoEncodeAV1ProfileInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeAV1ProfileInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_PROFILE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoAV1Profile)) (stdProfile)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_PROFILE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoAV1Profile)) (zero)
    f

instance FromCStruct VideoEncodeAV1ProfileInfoKHR where
  peekCStruct p = do
    stdProfile <- peek @StdVideoAV1Profile ((p `plusPtr` 16 :: Ptr StdVideoAV1Profile))
    pure $ VideoEncodeAV1ProfileInfoKHR
             stdProfile

instance Storable VideoEncodeAV1ProfileInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeAV1ProfileInfoKHR where
  zero = VideoEncodeAV1ProfileInfoKHR
           zero


-- | VkVideoEncodeAV1RateControlInfoKHR - Structure describing AV1 stream
-- rate control parameters
--
-- = Description
--
-- When an instance of this structure is included in the @pNext@ chain of
-- the 'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR'
-- structure passed to the
-- 'Vulkan.Extensions.VK_KHR_video_queue.cmdControlVideoCodingKHR' command,
-- and
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR'::@flags@
-- includes
-- 'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_BIT_KHR',
-- the parameters in this structure are used as guidance for the
-- implementation’s rate control algorithm (see
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-coding-control Video Coding Control>).
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeAV1RateControlInfoKHR-flags-10294# If @flags@
--     contains
--     'VIDEO_ENCODE_AV1_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR' or
--     'VIDEO_ENCODE_AV1_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR',
--     then it /must/ also contain
--     'VIDEO_ENCODE_AV1_RATE_CONTROL_REGULAR_GOP_BIT_KHR'
--
-- -   #VUID-VkVideoEncodeAV1RateControlInfoKHR-flags-10295# If @flags@
--     contains
--     'VIDEO_ENCODE_AV1_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR', then
--     it /must/ not also contain
--     'VIDEO_ENCODE_AV1_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR'
--
-- -   #VUID-VkVideoEncodeAV1RateControlInfoKHR-flags-10296# If @flags@
--     contains 'VIDEO_ENCODE_AV1_RATE_CONTROL_REGULAR_GOP_BIT_KHR', then
--     @gopFrameCount@ /must/ be greater than @0@
--
-- -   #VUID-VkVideoEncodeAV1RateControlInfoKHR-keyFramePeriod-10297# If
--     @keyFramePeriod@ is not @0@, then it /must/ be greater than or equal
--     to @gopFrameCount@
--
-- -   #VUID-VkVideoEncodeAV1RateControlInfoKHR-consecutiveBipredictiveFrameCount-10298#
--     If @consecutiveBipredictiveFrameCount@ is not @0@, then it /must/ be
--     less than @gopFrameCount@
--
-- -   #VUID-VkVideoEncodeAV1RateControlInfoKHR-temporalLayerCount-10299#
--     @temporalLayerCount@ /must/ be less than or equal to
--     'VideoEncodeAV1CapabilitiesKHR'::@maxTemporalLayerCount@, as
--     returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeAV1RateControlInfoKHR-sType-sType# @sType@ /must/
--     be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_RATE_CONTROL_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeAV1RateControlInfoKHR-flags-parameter# If @flags@
--     is not @0@, @flags@ /must/ be a valid combination of
--     'VideoEncodeAV1RateControlFlagBitsKHR' values
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structures>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR'
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeAV1RateControlFlagsKHR'
data VideoEncodeAV1RateControlInfoKHR = VideoEncodeAV1RateControlInfoKHR
  { -- | @flags@ is a bitmask of 'VideoEncodeAV1RateControlFlagBitsKHR'
    -- specifying AV1 rate control flags.
    flags :: VideoEncodeAV1RateControlFlagsKHR
  , -- | @gopFrameCount@ is the number of frames within a
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-gop group of pictures (GOP)>
    -- intended to be used by the application. If it is set to 0, the rate
    -- control algorithm /may/ assume an implementation-dependent GOP length.
    -- If it is set to @UINT32_MAX@, the GOP length is treated as infinite.
    gopFrameCount :: Word32
  , -- | @keyFramePeriod@ is the interval, in terms of number of frames, between
    -- two frames with the AV1 frame type
    -- 'Vulkan.Video.AV1.STD_VIDEO_AV1_FRAME_TYPE_KEY' (see
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-key-frame-period key frame period>).
    -- If it is set to 0, the rate control algorithm /may/ assume an
    -- implementation-dependent key frame period. If it is set to @UINT32_MAX@,
    -- the key frame period is treated as infinite.
    keyFramePeriod :: Word32
  , -- | @consecutiveBipredictiveFrameCount@ is the number of consecutive frames
    -- encoded with 'VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_BIPREDICTIVE_KHR'
    -- between frames encoded with other
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-rate-control-group rate control groups>
    -- within the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-gop GOP>.
    consecutiveBipredictiveFrameCount :: Word32
  , -- | @temporalLayerCount@ specifies the number of AV1 temporal layers that
    -- the application intends to use.
    temporalLayerCount :: Word32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeAV1RateControlInfoKHR)
#endif
deriving instance Show VideoEncodeAV1RateControlInfoKHR

instance ToCStruct VideoEncodeAV1RateControlInfoKHR where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeAV1RateControlInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_RATE_CONTROL_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr VideoEncodeAV1RateControlFlagsKHR)) (flags)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (gopFrameCount)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (keyFramePeriod)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (consecutiveBipredictiveFrameCount)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (temporalLayerCount)
    f
  cStructSize = 40
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_RATE_CONTROL_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeAV1RateControlInfoKHR where
  peekCStruct p = do
    flags <- peek @VideoEncodeAV1RateControlFlagsKHR ((p `plusPtr` 16 :: Ptr VideoEncodeAV1RateControlFlagsKHR))
    gopFrameCount <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    keyFramePeriod <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    consecutiveBipredictiveFrameCount <- peek @Word32 ((p `plusPtr` 28 :: Ptr Word32))
    temporalLayerCount <- peek @Word32 ((p `plusPtr` 32 :: Ptr Word32))
    pure $ VideoEncodeAV1RateControlInfoKHR
             flags
             gopFrameCount
             keyFramePeriod
             consecutiveBipredictiveFrameCount
             temporalLayerCount

instance Storable VideoEncodeAV1RateControlInfoKHR where
  sizeOf ~_ = 40
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeAV1RateControlInfoKHR where
  zero = VideoEncodeAV1RateControlInfoKHR
           zero
           zero
           zero
           zero
           zero


-- | VkVideoEncodeAV1QIndexKHR - Structure describing AV1 quantizer index
-- values per prediction mode
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'VideoEncodeAV1QualityLevelPropertiesKHR',
-- 'VideoEncodeAV1RateControlLayerInfoKHR'
data VideoEncodeAV1QIndexKHR = VideoEncodeAV1QIndexKHR
  { -- | @intraQIndex@ is the quantizer index to be used for frames encoded with
    -- 'VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_INTRA_KHR'.
    intraQIndex :: Word32
  , -- | @predictiveQIndex@ is the quantizer index to be used for frames encoded
    -- with 'VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_PREDICTIVE_KHR'.
    predictiveQIndex :: Word32
  , -- | @bipredictiveQIndex@ is the quantizer index to be used for frames
    -- encoded with 'VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_BIPREDICTIVE_KHR'.
    bipredictiveQIndex :: Word32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeAV1QIndexKHR)
#endif
deriving instance Show VideoEncodeAV1QIndexKHR

instance ToCStruct VideoEncodeAV1QIndexKHR where
  withCStruct x f = allocaBytes 12 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeAV1QIndexKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (intraQIndex)
    poke ((p `plusPtr` 4 :: Ptr Word32)) (predictiveQIndex)
    poke ((p `plusPtr` 8 :: Ptr Word32)) (bipredictiveQIndex)
    f
  cStructSize = 12
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeAV1QIndexKHR where
  peekCStruct p = do
    intraQIndex <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    predictiveQIndex <- peek @Word32 ((p `plusPtr` 4 :: Ptr Word32))
    bipredictiveQIndex <- peek @Word32 ((p `plusPtr` 8 :: Ptr Word32))
    pure $ VideoEncodeAV1QIndexKHR
             intraQIndex predictiveQIndex bipredictiveQIndex

instance Storable VideoEncodeAV1QIndexKHR where
  sizeOf ~_ = 12
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeAV1QIndexKHR where
  zero = VideoEncodeAV1QIndexKHR
           zero
           zero
           zero


-- | VkVideoEncodeAV1FrameSizeKHR - Structure describing frame size values
-- per AV1 prediction mode
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'VideoEncodeAV1RateControlLayerInfoKHR'
data VideoEncodeAV1FrameSizeKHR = VideoEncodeAV1FrameSizeKHR
  { -- | @intraFrameSize@ is the size in bytes to be used for frames encoded with
    -- 'VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_INTRA_KHR'.
    intraFrameSize :: Word32
  , -- | @predictiveFrameSize@ is the size in bytes to be used for frames encoded
    -- with 'VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_PREDICTIVE_KHR'.
    predictiveFrameSize :: Word32
  , -- | @bipredictiveFrameSize@ is the size in bytes to be used for frames
    -- encoded with 'VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_BIPREDICTIVE_KHR'.
    bipredictiveFrameSize :: Word32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeAV1FrameSizeKHR)
#endif
deriving instance Show VideoEncodeAV1FrameSizeKHR

instance ToCStruct VideoEncodeAV1FrameSizeKHR where
  withCStruct x f = allocaBytes 12 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeAV1FrameSizeKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (intraFrameSize)
    poke ((p `plusPtr` 4 :: Ptr Word32)) (predictiveFrameSize)
    poke ((p `plusPtr` 8 :: Ptr Word32)) (bipredictiveFrameSize)
    f
  cStructSize = 12
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeAV1FrameSizeKHR where
  peekCStruct p = do
    intraFrameSize <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    predictiveFrameSize <- peek @Word32 ((p `plusPtr` 4 :: Ptr Word32))
    bipredictiveFrameSize <- peek @Word32 ((p `plusPtr` 8 :: Ptr Word32))
    pure $ VideoEncodeAV1FrameSizeKHR
             intraFrameSize predictiveFrameSize bipredictiveFrameSize

instance Storable VideoEncodeAV1FrameSizeKHR where
  sizeOf ~_ = 12
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeAV1FrameSizeKHR where
  zero = VideoEncodeAV1FrameSizeKHR
           zero
           zero
           zero


-- | VkVideoEncodeAV1GopRemainingFrameInfoKHR - Structure specifying AV1
-- encode rate control GOP remaining frame counts
--
-- = Description
--
-- Setting @useGopRemainingFrames@ to 'Vulkan.Core10.FundamentalTypes.TRUE'
-- and including this structure in the @pNext@ chain of
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR' is only
-- mandatory if the
-- 'VideoEncodeAV1CapabilitiesKHR'::@requiresGopRemainingFrames@ reported
-- for the used
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#video-profiles video profile>
-- is 'Vulkan.Core10.FundamentalTypes.TRUE'. However, implementations /may/
-- use these remaining frame counts, when specified, even when it is not
-- required. In particular, when the application does not use a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-regular-gop regular GOP structure>,
-- these values /may/ provide additional guidance for the implementation’s
-- rate control algorithm.
--
-- The 'VideoEncodeAV1CapabilitiesKHR'::@prefersGopRemainingFrames@
-- capability is also used to indicate that the implementation’s rate
-- control algorithm /may/ operate more accurately if the application
-- specifies the remaining frame counts using this structure.
--
-- As with other rate control guidance values, if the effective order and
-- number of frames encoded by the application are not in line with the
-- remaining frame counts specified in this structure at any given point,
-- then the behavior of the implementation’s rate control algorithm /may/
-- deviate from the one expected by the application.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoBeginCodingInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoEncodeAV1GopRemainingFrameInfoKHR = VideoEncodeAV1GopRemainingFrameInfoKHR
  { -- | @useGopRemainingFrames@ indicates whether the implementation’s rate
    -- control algorithm /should/ use the values specified in
    -- @gopRemainingIntra@, @gopRemainingPredictive@, and
    -- @gopRemainingBipredictive@. If @useGopRemainingFrames@ is
    -- 'Vulkan.Core10.FundamentalTypes.FALSE', then the values of
    -- @gopRemainingIntra@, @gopRemainingPredictive@, and
    -- @gopRemainingBipredictive@ are ignored.
    useGopRemainingFrames :: Bool
  , -- | @gopRemainingIntra@ specifies the number of frames encoded with
    -- 'VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_INTRA_KHR' the implementation’s
    -- rate control algorithm /should/ assume to be remaining in the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-gop GOP>
    -- prior to executing the next video encode operation.
    gopRemainingIntra :: Word32
  , -- | @gopRemainingPredictive@ specifies the number of frames encoded with
    -- 'VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_PREDICTIVE_KHR' the
    -- implementation’s rate control algorithm /should/ assume to be remaining
    -- in the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-gop GOP>
    -- prior to executing the next video encode operation.
    gopRemainingPredictive :: Word32
  , -- | @gopRemainingBipredictive@ specifies the number of frames encoded with
    -- 'VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_BIPREDICTIVE_KHR' the
    -- implementation’s rate control algorithm /should/ assume to be remaining
    -- in the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-gop GOP>
    -- prior to executing the next video encode operation.
    gopRemainingBipredictive :: Word32
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeAV1GopRemainingFrameInfoKHR)
#endif
deriving instance Show VideoEncodeAV1GopRemainingFrameInfoKHR

instance ToCStruct VideoEncodeAV1GopRemainingFrameInfoKHR where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeAV1GopRemainingFrameInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_GOP_REMAINING_FRAME_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (useGopRemainingFrames))
    poke ((p `plusPtr` 20 :: Ptr Word32)) (gopRemainingIntra)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (gopRemainingPredictive)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (gopRemainingBipredictive)
    f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_GOP_REMAINING_FRAME_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 20 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 24 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 28 :: Ptr Word32)) (zero)
    f

instance FromCStruct VideoEncodeAV1GopRemainingFrameInfoKHR where
  peekCStruct p = do
    useGopRemainingFrames <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    gopRemainingIntra <- peek @Word32 ((p `plusPtr` 20 :: Ptr Word32))
    gopRemainingPredictive <- peek @Word32 ((p `plusPtr` 24 :: Ptr Word32))
    gopRemainingBipredictive <- peek @Word32 ((p `plusPtr` 28 :: Ptr Word32))
    pure $ VideoEncodeAV1GopRemainingFrameInfoKHR
             (bool32ToBool useGopRemainingFrames)
             gopRemainingIntra
             gopRemainingPredictive
             gopRemainingBipredictive

instance Storable VideoEncodeAV1GopRemainingFrameInfoKHR where
  sizeOf ~_ = 32
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeAV1GopRemainingFrameInfoKHR where
  zero = VideoEncodeAV1GopRemainingFrameInfoKHR
           zero
           zero
           zero
           zero


-- | VkVideoEncodeAV1RateControlLayerInfoKHR - Structure describing AV1
-- per-layer rate control parameters
--
-- = Description
--
-- When used, the values in @minQIndex@ and @maxQIndex@ guarantee that the
-- effective quantizer index values used by the implementation will respect
-- those lower and upper bounds, respectively. However, limiting the range
-- of quantizer index values that the implementation is able to use will
-- also limit the capabilities of the implementation’s rate control
-- algorithm to comply to other constraints. In particular, the
-- implementation /may/ not be able to comply to the following:
--
-- -   The average and\/or peak
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-bitrate bitrate>
--     values to be used for the encoded bitstream specified in the
--     @averageBitrate@ and @maxBitrate@ members of the
--     'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlLayerInfoKHR'
--     structure.
--
-- -   The upper bounds on the encoded frame size, for each
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-rate-control-group rate control group>,
--     specified in the @maxFrameSize@ member of
--     'VideoEncodeAV1RateControlLayerInfoKHR'.
--
-- In general, applications need to configure rate control parameters
-- appropriately in order to be able to get the desired rate control
-- behavior, as described in the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-rate-control Video Encode Rate Control>
-- section.
--
-- When an instance of this structure is included in the @pNext@ chain of a
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlLayerInfoKHR'
-- structure specified in one of the elements of the @pLayers@ array member
-- of the
-- 'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlInfoKHR'
-- structure passed to the
-- 'Vulkan.Extensions.VK_KHR_video_queue.cmdControlVideoCodingKHR' command,
-- 'Vulkan.Extensions.VK_KHR_video_queue.VideoCodingControlInfoKHR'::@flags@
-- includes
-- 'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_BIT_KHR',
-- and the bound video session was created with the video codec operation
-- 'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_ENCODE_AV1_BIT_KHR',
-- it specifies the AV1-specific rate control parameters of the rate
-- control layer corresponding to that element of @pLayers@.
--
-- == Valid Usage
--
-- -   #VUID-VkVideoEncodeAV1RateControlLayerInfoKHR-useMinQIndex-10300# If
--     @useMinQIndex@ is 'Vulkan.Core10.FundamentalTypes.TRUE', then the
--     @intraQIndex@, @predictiveQIndex@, and @bipredictiveQIndex@ members
--     of @minQIndex@ /must/ all be between
--     'VideoEncodeAV1CapabilitiesKHR'::@minQIndex@ and
--     'VideoEncodeAV1CapabilitiesKHR'::@maxQIndex@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile
--
-- -   #VUID-VkVideoEncodeAV1RateControlLayerInfoKHR-useMinQIndex-10301# If
--     @useMinQIndex@ is 'Vulkan.Core10.FundamentalTypes.TRUE' and
--     'VideoEncodeAV1CapabilitiesKHR'::@flags@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile, does not include
--     'VIDEO_ENCODE_AV1_CAPABILITY_PER_RATE_CONTROL_GROUP_MIN_MAX_Q_INDEX_BIT_KHR',
--     then the @intraQIndex@, @predictiveQIndex@, and @bipredictiveQIndex@
--     members of @minQIndex@ /must/ all specify the same value
--
-- -   #VUID-VkVideoEncodeAV1RateControlLayerInfoKHR-useMaxQIndex-10302# If
--     @useMaxQIndex@ is 'Vulkan.Core10.FundamentalTypes.TRUE', then the
--     @intraQIndex@, @predictiveQIndex@, and @bipredictiveQIndex@ members
--     of @maxQIndex@ /must/ all be between
--     'VideoEncodeAV1CapabilitiesKHR'::@minQIndex@ and
--     'VideoEncodeAV1CapabilitiesKHR'::@maxQIndex@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile
--
-- -   #VUID-VkVideoEncodeAV1RateControlLayerInfoKHR-useMaxQIndex-10303# If
--     @useMaxQIndex@ is 'Vulkan.Core10.FundamentalTypes.TRUE' and
--     'VideoEncodeAV1CapabilitiesKHR'::@flags@, as returned by
--     'Vulkan.Extensions.VK_KHR_video_queue.getPhysicalDeviceVideoCapabilitiesKHR'
--     for the used video profile, does not include
--     'VIDEO_ENCODE_AV1_CAPABILITY_PER_RATE_CONTROL_GROUP_MIN_MAX_Q_INDEX_BIT_KHR',
--     then the @intraQIndex@, @predictiveQIndex@, and @bipredictiveQIndex@
--     members of @maxQIndex@ /must/ all specify the same value
--
-- -   #VUID-VkVideoEncodeAV1RateControlLayerInfoKHR-useMinQIndex-10304# If
--     @useMinQIndex@ and @useMaxQIndex@ are both
--     'Vulkan.Core10.FundamentalTypes.TRUE', then the @intraQIndex@,
--     @predictiveQIndex@, and @bipredictiveQIndex@ members of @minQIndex@
--     /must/ all be less than or equal to the respective members of
--     @maxQIndex@
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkVideoEncodeAV1RateControlLayerInfoKHR-sType-sType# @sType@
--     /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_ENCODE_AV1_RATE_CONTROL_LAYER_INFO_KHR'
--
-- -   #VUID-VkVideoEncodeAV1RateControlLayerInfoKHR-minQIndex-parameter#
--     @minQIndex@ /must/ be a valid 'VideoEncodeAV1QIndexKHR' structure
--
-- -   #VUID-VkVideoEncodeAV1RateControlLayerInfoKHR-maxQIndex-parameter#
--     @maxQIndex@ /must/ be a valid 'VideoEncodeAV1QIndexKHR' structure
--
-- -   #VUID-VkVideoEncodeAV1RateControlLayerInfoKHR-maxFrameSize-parameter#
--     @maxFrameSize@ /must/ be a valid 'VideoEncodeAV1FrameSizeKHR'
--     structure
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_encode_queue.VideoEncodeRateControlLayerInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType',
-- 'VideoEncodeAV1FrameSizeKHR', 'VideoEncodeAV1QIndexKHR'
data VideoEncodeAV1RateControlLayerInfoKHR = VideoEncodeAV1RateControlLayerInfoKHR
  { -- | @useMinQIndex@ indicates whether the quantizer index values determined
    -- by rate control will be clamped to the lower bounds on the quantizer
    -- index values specified in @minQIndex@.
    useMinQIndex :: Bool
  , -- | @minQIndex@ specifies the lower bounds on the quantizer index values,
    -- for each
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-rate-control-group rate control group>,
    -- that the implementation’s rate control algorithm will use when
    -- @useMinQIndex@ is set to 'Vulkan.Core10.FundamentalTypes.TRUE'.
    minQIndex :: VideoEncodeAV1QIndexKHR
  , -- | @useMaxQIndex@ indicates whether the quantizer index values determined
    -- by rate control will be clamped to the upper bounds on the quantizer
    -- index values specified in @maxQIndex@.
    useMaxQIndex :: Bool
  , -- | @maxQIndex@ specifies the upper bounds on the quantizer index values,
    -- for each
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-rate-control-group rate control group>,
    -- that the implementation’s rate control algorithm will use when
    -- @useMaxQIndex@ is set to 'Vulkan.Core10.FundamentalTypes.TRUE'.
    maxQIndex :: VideoEncodeAV1QIndexKHR
  , -- | @useMaxFrameSize@ indicates whether the implementation’s rate control
    -- algorithm /should/ use the values specified in @maxFrameSize@ as the
    -- upper bounds on the encoded frame size for each
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-rate-control-group rate control group>.
    useMaxFrameSize :: Bool
  , -- | @maxFrameSize@ specifies the upper bounds on the encoded frame size, for
    -- each
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-rate-control-group rate control group>,
    -- when @useMaxFrameSize@ is set to 'Vulkan.Core10.FundamentalTypes.TRUE'.
    maxFrameSize :: VideoEncodeAV1FrameSizeKHR
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoEncodeAV1RateControlLayerInfoKHR)
#endif
deriving instance Show VideoEncodeAV1RateControlLayerInfoKHR

instance ToCStruct VideoEncodeAV1RateControlLayerInfoKHR where
  withCStruct x f = allocaBytes 64 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoEncodeAV1RateControlLayerInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_RATE_CONTROL_LAYER_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (useMinQIndex))
    poke ((p `plusPtr` 20 :: Ptr VideoEncodeAV1QIndexKHR)) (minQIndex)
    poke ((p `plusPtr` 32 :: Ptr Bool32)) (boolToBool32 (useMaxQIndex))
    poke ((p `plusPtr` 36 :: Ptr VideoEncodeAV1QIndexKHR)) (maxQIndex)
    poke ((p `plusPtr` 48 :: Ptr Bool32)) (boolToBool32 (useMaxFrameSize))
    poke ((p `plusPtr` 52 :: Ptr VideoEncodeAV1FrameSizeKHR)) (maxFrameSize)
    f
  cStructSize = 64
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_ENCODE_AV1_RATE_CONTROL_LAYER_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 20 :: Ptr VideoEncodeAV1QIndexKHR)) (zero)
    poke ((p `plusPtr` 32 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 36 :: Ptr VideoEncodeAV1QIndexKHR)) (zero)
    poke ((p `plusPtr` 48 :: Ptr Bool32)) (boolToBool32 (zero))
    poke ((p `plusPtr` 52 :: Ptr VideoEncodeAV1FrameSizeKHR)) (zero)
    f

instance FromCStruct VideoEncodeAV1RateControlLayerInfoKHR where
  peekCStruct p = do
    useMinQIndex <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    minQIndex <- peekCStruct @VideoEncodeAV1QIndexKHR ((p `plusPtr` 20 :: Ptr VideoEncodeAV1QIndexKHR))
    useMaxQIndex <- peek @Bool32 ((p `plusPtr` 32 :: Ptr Bool32))
    maxQIndex <- peekCStruct @VideoEncodeAV1QIndexKHR ((p `plusPtr` 36 :: Ptr VideoEncodeAV1QIndexKHR))
    useMaxFrameSize <- peek @Bool32 ((p `plusPtr` 48 :: Ptr Bool32))
    maxFrameSize <- peekCStruct @VideoEncodeAV1FrameSizeKHR ((p `plusPtr` 52 :: Ptr VideoEncodeAV1FrameSizeKHR))
    pure $ VideoEncodeAV1RateControlLayerInfoKHR
             (bool32ToBool useMinQIndex)
             minQIndex
             (bool32ToBool useMaxQIndex)
             maxQIndex
             (bool32ToBool useMaxFrameSize)
             maxFrameSize

instance Storable VideoEncodeAV1RateControlLayerInfoKHR where
  sizeOf ~_ = 64
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoEncodeAV1RateControlLayerInfoKHR where
  zero = VideoEncodeAV1RateControlLayerInfoKHR
           zero
           zero
           zero
           zero
           zero
           zero


type VideoEncodeAV1CapabilityFlagsKHR = VideoEncodeAV1CapabilityFlagBitsKHR

-- | VkVideoEncodeAV1CapabilityFlagBitsKHR - AV1 encode capability flags
--
-- = Description
--
-- -   'VIDEO_ENCODE_AV1_CAPABILITY_PER_RATE_CONTROL_GROUP_MIN_MAX_Q_INDEX_BIT_KHR'
--     specifies support for specifying different quantizer index values in
--     the members of 'VideoEncodeAV1QIndexKHR'.
--
-- -   'VIDEO_ENCODE_AV1_CAPABILITY_GENERATE_OBU_EXTENSION_HEADER_BIT_KHR'
--     specifies support for generating OBU extension headers, as defined
--     in section 5.3.3 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
--
-- -   'VIDEO_ENCODE_AV1_CAPABILITY_PRIMARY_REFERENCE_CDF_ONLY_BIT_KHR'
--     specifies support for using the primary reference frame indicated by
--     the value of
--     'Vulkan.Video.AV1Encode.StdVideoEncodeAV1PictureInfo'::@primary_ref_frame@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-picture-info AV1 picture information>
--     only for CDF data reference, as defined in section 6.8.2 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
--
-- -   'VIDEO_ENCODE_AV1_CAPABILITY_FRAME_SIZE_OVERRIDE_BIT_KHR' specifies
--     support for encoding a picture with a frame size different from the
--     maximum frame size defined in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-active-sequence-header active AV1 sequence header>.
--     If this capability is not supported, then @frame_size_override_flag@
--     /must/ not be set in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-picture-info AV1 picture information>
--     of the encoded frame and the coded extent of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-input-picture encode input picture>
--     /must/ match the maximum coded extent allowed by the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-active-sequence-header active AV1 sequence header>,
--     i.e. (@max_frame_width_minus_1@ + 1, @max_frame_height_minus_1@ +
--     1).
--
-- -   'VIDEO_ENCODE_AV1_CAPABILITY_MOTION_VECTOR_SCALING_BIT_KHR'
--     specifies support for motion vector scaling, as defined in section
--     7.11.3.3 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
--     If this capability is not supported, then the coded extent of all
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#active-reference-pictures active reference pictures>
--     /must/ match the coded extent of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-input-picture encode input picture>.
--     This capability /may/ only be supported by a video profile when
--     'VIDEO_ENCODE_AV1_CAPABILITY_FRAME_SIZE_OVERRIDE_BIT_KHR' is also
--     supported.
--
-- -   'VIDEO_ENCODE_AV1_CAPABILITY_COMPOUND_PREDICTION_INTRA_REFRESH_BIT_KHR'
--     specifies support for encoding frames using
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-prediction-modes unidirectional or bidirectional compound prediction mode>
--     with
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-intra-refresh intra refresh>
--     enabled.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'VideoEncodeAV1CapabilityFlagsKHR'
newtype VideoEncodeAV1CapabilityFlagBitsKHR = VideoEncodeAV1CapabilityFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeAV1CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_AV1_CAPABILITY_PER_RATE_CONTROL_GROUP_MIN_MAX_Q_INDEX_BIT_KHR"
pattern VIDEO_ENCODE_AV1_CAPABILITY_PER_RATE_CONTROL_GROUP_MIN_MAX_Q_INDEX_BIT_KHR = VideoEncodeAV1CapabilityFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeAV1CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_AV1_CAPABILITY_GENERATE_OBU_EXTENSION_HEADER_BIT_KHR"
pattern VIDEO_ENCODE_AV1_CAPABILITY_GENERATE_OBU_EXTENSION_HEADER_BIT_KHR = VideoEncodeAV1CapabilityFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeAV1CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_AV1_CAPABILITY_PRIMARY_REFERENCE_CDF_ONLY_BIT_KHR"
pattern VIDEO_ENCODE_AV1_CAPABILITY_PRIMARY_REFERENCE_CDF_ONLY_BIT_KHR = VideoEncodeAV1CapabilityFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoEncodeAV1CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_AV1_CAPABILITY_FRAME_SIZE_OVERRIDE_BIT_KHR"
pattern VIDEO_ENCODE_AV1_CAPABILITY_FRAME_SIZE_OVERRIDE_BIT_KHR = VideoEncodeAV1CapabilityFlagBitsKHR 0x00000008

-- No documentation found for Nested "VkVideoEncodeAV1CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_AV1_CAPABILITY_MOTION_VECTOR_SCALING_BIT_KHR"
pattern VIDEO_ENCODE_AV1_CAPABILITY_MOTION_VECTOR_SCALING_BIT_KHR = VideoEncodeAV1CapabilityFlagBitsKHR 0x00000010

-- No documentation found for Nested "VkVideoEncodeAV1CapabilityFlagBitsKHR" "VK_VIDEO_ENCODE_AV1_CAPABILITY_COMPOUND_PREDICTION_INTRA_REFRESH_BIT_KHR"
pattern VIDEO_ENCODE_AV1_CAPABILITY_COMPOUND_PREDICTION_INTRA_REFRESH_BIT_KHR = VideoEncodeAV1CapabilityFlagBitsKHR 0x00000020

conNameVideoEncodeAV1CapabilityFlagBitsKHR :: String
conNameVideoEncodeAV1CapabilityFlagBitsKHR = "VideoEncodeAV1CapabilityFlagBitsKHR"

enumPrefixVideoEncodeAV1CapabilityFlagBitsKHR :: String
enumPrefixVideoEncodeAV1CapabilityFlagBitsKHR = "VIDEO_ENCODE_AV1_CAPABILITY_"

showTableVideoEncodeAV1CapabilityFlagBitsKHR :: [(VideoEncodeAV1CapabilityFlagBitsKHR, String)]
showTableVideoEncodeAV1CapabilityFlagBitsKHR =
  [
    ( VIDEO_ENCODE_AV1_CAPABILITY_PER_RATE_CONTROL_GROUP_MIN_MAX_Q_INDEX_BIT_KHR
    , "PER_RATE_CONTROL_GROUP_MIN_MAX_Q_INDEX_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_AV1_CAPABILITY_GENERATE_OBU_EXTENSION_HEADER_BIT_KHR
    , "GENERATE_OBU_EXTENSION_HEADER_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_AV1_CAPABILITY_PRIMARY_REFERENCE_CDF_ONLY_BIT_KHR
    , "PRIMARY_REFERENCE_CDF_ONLY_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_AV1_CAPABILITY_FRAME_SIZE_OVERRIDE_BIT_KHR
    , "FRAME_SIZE_OVERRIDE_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_AV1_CAPABILITY_MOTION_VECTOR_SCALING_BIT_KHR
    , "MOTION_VECTOR_SCALING_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_AV1_CAPABILITY_COMPOUND_PREDICTION_INTRA_REFRESH_BIT_KHR
    , "COMPOUND_PREDICTION_INTRA_REFRESH_BIT_KHR"
    )
  ]

instance Show VideoEncodeAV1CapabilityFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeAV1CapabilityFlagBitsKHR
      showTableVideoEncodeAV1CapabilityFlagBitsKHR
      conNameVideoEncodeAV1CapabilityFlagBitsKHR
      (\(VideoEncodeAV1CapabilityFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeAV1CapabilityFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeAV1CapabilityFlagBitsKHR
      showTableVideoEncodeAV1CapabilityFlagBitsKHR
      conNameVideoEncodeAV1CapabilityFlagBitsKHR
      VideoEncodeAV1CapabilityFlagBitsKHR

type VideoEncodeAV1StdFlagsKHR = VideoEncodeAV1StdFlagBitsKHR

-- | VkVideoEncodeAV1StdFlagBitsKHR - Video encode AV1 syntax capability
-- flags
--
-- = Description
--
-- -   'VIDEO_ENCODE_AV1_STD_UNIFORM_TILE_SPACING_FLAG_SET_BIT_KHR'
--     specifies whether the implementation supports using the
--     application-provided value for
--     'Vulkan.Video.AV1.StdVideoAV1TileInfoFlags'::@uniform_tile_spacing_flag@
--     in the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-tile-params AV1 tile parameters>
--     when that value is @1@, regardless of the coded extent of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-input-picture encode input picture>
--     and the number of tile columns and rows requested in the @TileCols@
--     and @TileRows@ members of 'Vulkan.Video.AV1.StdVideoAV1TileInfo'.
--
-- -   'VIDEO_ENCODE_AV1_STD_SKIP_MODE_PRESENT_UNSET_BIT_KHR' specifies
--     whether the implementation supports using the application-provided
--     value for
--     'Vulkan.Video.AV1Encode.StdVideoEncodeAV1PictureInfoFlags'::@skip_mode_present@
--     when that value is @0@.
--
-- -   'VIDEO_ENCODE_AV1_STD_PRIMARY_REF_FRAME_BIT_KHR' specifies whether
--     the implementation supports using the application-provided value for
--     'Vulkan.Video.AV1Encode.StdVideoEncodeAV1PictureInfo'::@primary_ref_frame@.
--
-- -   'VIDEO_ENCODE_AV1_STD_DELTA_Q_BIT_KHR' specifies whether the
--     implementation supports using the application-provided values for
--     the @DeltaQYDc@, @DeltaQUDc@, @DeltaQUAc@, @DeltaQVDc@, and
--     @DeltaQVAc@ members of 'Vulkan.Video.AV1.StdVideoAV1Quantization'.
--
-- These capability flags provide information to the application about
-- specific AV1 syntax element values that the implementation supports
-- without having to
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-overrides override>
-- them and do not otherwise restrict the values that the application /can/
-- specify for any of the mentioned AV1 syntax elements.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'VideoEncodeAV1StdFlagsKHR'
newtype VideoEncodeAV1StdFlagBitsKHR = VideoEncodeAV1StdFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeAV1StdFlagBitsKHR" "VK_VIDEO_ENCODE_AV1_STD_UNIFORM_TILE_SPACING_FLAG_SET_BIT_KHR"
pattern VIDEO_ENCODE_AV1_STD_UNIFORM_TILE_SPACING_FLAG_SET_BIT_KHR = VideoEncodeAV1StdFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeAV1StdFlagBitsKHR" "VK_VIDEO_ENCODE_AV1_STD_SKIP_MODE_PRESENT_UNSET_BIT_KHR"
pattern VIDEO_ENCODE_AV1_STD_SKIP_MODE_PRESENT_UNSET_BIT_KHR = VideoEncodeAV1StdFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeAV1StdFlagBitsKHR" "VK_VIDEO_ENCODE_AV1_STD_PRIMARY_REF_FRAME_BIT_KHR"
pattern VIDEO_ENCODE_AV1_STD_PRIMARY_REF_FRAME_BIT_KHR = VideoEncodeAV1StdFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoEncodeAV1StdFlagBitsKHR" "VK_VIDEO_ENCODE_AV1_STD_DELTA_Q_BIT_KHR"
pattern VIDEO_ENCODE_AV1_STD_DELTA_Q_BIT_KHR = VideoEncodeAV1StdFlagBitsKHR 0x00000008

conNameVideoEncodeAV1StdFlagBitsKHR :: String
conNameVideoEncodeAV1StdFlagBitsKHR = "VideoEncodeAV1StdFlagBitsKHR"

enumPrefixVideoEncodeAV1StdFlagBitsKHR :: String
enumPrefixVideoEncodeAV1StdFlagBitsKHR = "VIDEO_ENCODE_AV1_STD_"

showTableVideoEncodeAV1StdFlagBitsKHR :: [(VideoEncodeAV1StdFlagBitsKHR, String)]
showTableVideoEncodeAV1StdFlagBitsKHR =
  [
    ( VIDEO_ENCODE_AV1_STD_UNIFORM_TILE_SPACING_FLAG_SET_BIT_KHR
    , "UNIFORM_TILE_SPACING_FLAG_SET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_AV1_STD_SKIP_MODE_PRESENT_UNSET_BIT_KHR
    , "SKIP_MODE_PRESENT_UNSET_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_AV1_STD_PRIMARY_REF_FRAME_BIT_KHR
    , "PRIMARY_REF_FRAME_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_AV1_STD_DELTA_Q_BIT_KHR
    , "DELTA_Q_BIT_KHR"
    )
  ]

instance Show VideoEncodeAV1StdFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeAV1StdFlagBitsKHR
      showTableVideoEncodeAV1StdFlagBitsKHR
      conNameVideoEncodeAV1StdFlagBitsKHR
      (\(VideoEncodeAV1StdFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeAV1StdFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeAV1StdFlagBitsKHR
      showTableVideoEncodeAV1StdFlagBitsKHR
      conNameVideoEncodeAV1StdFlagBitsKHR
      VideoEncodeAV1StdFlagBitsKHR

type VideoEncodeAV1RateControlFlagsKHR = VideoEncodeAV1RateControlFlagBitsKHR

-- | VkVideoEncodeAV1RateControlFlagBitsKHR - AV1 encode rate control bits
--
-- = Description
--
-- -   'VIDEO_ENCODE_AV1_RATE_CONTROL_REGULAR_GOP_BIT_KHR' specifies that
--     the application intends to use a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-regular-gop regular GOP structure>
--     according to the parameters specified in the @gopFrameCount@ and
--     @keyFramePeriod@ members of the 'VideoEncodeAV1RateControlInfoKHR'
--     structure.
--
-- -   'VIDEO_ENCODE_AV1_RATE_CONTROL_TEMPORAL_LAYER_PATTERN_DYADIC_BIT_KHR'
--     specifies that the application intends to follow a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-layer-pattern-dyadic dyadic temporal layer pattern>.
--
-- -   'VIDEO_ENCODE_AV1_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR'
--     specifies that the application intends to follow a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-ref-pattern-flat flat reference pattern>
--     in the GOP.
--
-- -   'VIDEO_ENCODE_AV1_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR'
--     specifies that the application intends to follow a
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-ref-pattern-dyadic dyadic reference pattern>
--     in the GOP.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'VideoEncodeAV1RateControlFlagsKHR'
newtype VideoEncodeAV1RateControlFlagBitsKHR = VideoEncodeAV1RateControlFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeAV1RateControlFlagBitsKHR" "VK_VIDEO_ENCODE_AV1_RATE_CONTROL_REGULAR_GOP_BIT_KHR"
pattern VIDEO_ENCODE_AV1_RATE_CONTROL_REGULAR_GOP_BIT_KHR = VideoEncodeAV1RateControlFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeAV1RateControlFlagBitsKHR" "VK_VIDEO_ENCODE_AV1_RATE_CONTROL_TEMPORAL_LAYER_PATTERN_DYADIC_BIT_KHR"
pattern VIDEO_ENCODE_AV1_RATE_CONTROL_TEMPORAL_LAYER_PATTERN_DYADIC_BIT_KHR = VideoEncodeAV1RateControlFlagBitsKHR 0x00000002

-- No documentation found for Nested "VkVideoEncodeAV1RateControlFlagBitsKHR" "VK_VIDEO_ENCODE_AV1_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR"
pattern VIDEO_ENCODE_AV1_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR = VideoEncodeAV1RateControlFlagBitsKHR 0x00000004

-- No documentation found for Nested "VkVideoEncodeAV1RateControlFlagBitsKHR" "VK_VIDEO_ENCODE_AV1_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR"
pattern VIDEO_ENCODE_AV1_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR = VideoEncodeAV1RateControlFlagBitsKHR 0x00000008

conNameVideoEncodeAV1RateControlFlagBitsKHR :: String
conNameVideoEncodeAV1RateControlFlagBitsKHR = "VideoEncodeAV1RateControlFlagBitsKHR"

enumPrefixVideoEncodeAV1RateControlFlagBitsKHR :: String
enumPrefixVideoEncodeAV1RateControlFlagBitsKHR = "VIDEO_ENCODE_AV1_RATE_CONTROL_"

showTableVideoEncodeAV1RateControlFlagBitsKHR :: [(VideoEncodeAV1RateControlFlagBitsKHR, String)]
showTableVideoEncodeAV1RateControlFlagBitsKHR =
  [
    ( VIDEO_ENCODE_AV1_RATE_CONTROL_REGULAR_GOP_BIT_KHR
    , "REGULAR_GOP_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_AV1_RATE_CONTROL_TEMPORAL_LAYER_PATTERN_DYADIC_BIT_KHR
    , "TEMPORAL_LAYER_PATTERN_DYADIC_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_AV1_RATE_CONTROL_REFERENCE_PATTERN_FLAT_BIT_KHR
    , "REFERENCE_PATTERN_FLAT_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_AV1_RATE_CONTROL_REFERENCE_PATTERN_DYADIC_BIT_KHR
    , "REFERENCE_PATTERN_DYADIC_BIT_KHR"
    )
  ]

instance Show VideoEncodeAV1RateControlFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeAV1RateControlFlagBitsKHR
      showTableVideoEncodeAV1RateControlFlagBitsKHR
      conNameVideoEncodeAV1RateControlFlagBitsKHR
      (\(VideoEncodeAV1RateControlFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeAV1RateControlFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeAV1RateControlFlagBitsKHR
      showTableVideoEncodeAV1RateControlFlagBitsKHR
      conNameVideoEncodeAV1RateControlFlagBitsKHR
      VideoEncodeAV1RateControlFlagBitsKHR

type VideoEncodeAV1SuperblockSizeFlagsKHR = VideoEncodeAV1SuperblockSizeFlagBitsKHR

-- | VkVideoEncodeAV1SuperblockSizeFlagBitsKHR - Supported superblock sizes
-- for AV1 video encode
--
-- = Description
--
-- -   'VIDEO_ENCODE_AV1_SUPERBLOCK_SIZE_64_BIT_KHR' specifies that a
--     superblock size of 64x64 is supported.
--
-- -   'VIDEO_ENCODE_AV1_SUPERBLOCK_SIZE_128_BIT_KHR' specifies that a
--     superblock size of 128x128 is supported.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'VideoEncodeAV1SuperblockSizeFlagsKHR'
newtype VideoEncodeAV1SuperblockSizeFlagBitsKHR = VideoEncodeAV1SuperblockSizeFlagBitsKHR Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

-- No documentation found for Nested "VkVideoEncodeAV1SuperblockSizeFlagBitsKHR" "VK_VIDEO_ENCODE_AV1_SUPERBLOCK_SIZE_64_BIT_KHR"
pattern VIDEO_ENCODE_AV1_SUPERBLOCK_SIZE_64_BIT_KHR = VideoEncodeAV1SuperblockSizeFlagBitsKHR 0x00000001

-- No documentation found for Nested "VkVideoEncodeAV1SuperblockSizeFlagBitsKHR" "VK_VIDEO_ENCODE_AV1_SUPERBLOCK_SIZE_128_BIT_KHR"
pattern VIDEO_ENCODE_AV1_SUPERBLOCK_SIZE_128_BIT_KHR = VideoEncodeAV1SuperblockSizeFlagBitsKHR 0x00000002

conNameVideoEncodeAV1SuperblockSizeFlagBitsKHR :: String
conNameVideoEncodeAV1SuperblockSizeFlagBitsKHR = "VideoEncodeAV1SuperblockSizeFlagBitsKHR"

enumPrefixVideoEncodeAV1SuperblockSizeFlagBitsKHR :: String
enumPrefixVideoEncodeAV1SuperblockSizeFlagBitsKHR = "VIDEO_ENCODE_AV1_SUPERBLOCK_SIZE_"

showTableVideoEncodeAV1SuperblockSizeFlagBitsKHR :: [(VideoEncodeAV1SuperblockSizeFlagBitsKHR, String)]
showTableVideoEncodeAV1SuperblockSizeFlagBitsKHR =
  [
    ( VIDEO_ENCODE_AV1_SUPERBLOCK_SIZE_64_BIT_KHR
    , "64_BIT_KHR"
    )
  ,
    ( VIDEO_ENCODE_AV1_SUPERBLOCK_SIZE_128_BIT_KHR
    , "128_BIT_KHR"
    )
  ]

instance Show VideoEncodeAV1SuperblockSizeFlagBitsKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeAV1SuperblockSizeFlagBitsKHR
      showTableVideoEncodeAV1SuperblockSizeFlagBitsKHR
      conNameVideoEncodeAV1SuperblockSizeFlagBitsKHR
      (\(VideoEncodeAV1SuperblockSizeFlagBitsKHR x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read VideoEncodeAV1SuperblockSizeFlagBitsKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeAV1SuperblockSizeFlagBitsKHR
      showTableVideoEncodeAV1SuperblockSizeFlagBitsKHR
      conNameVideoEncodeAV1SuperblockSizeFlagBitsKHR
      VideoEncodeAV1SuperblockSizeFlagBitsKHR

-- | VkVideoEncodeAV1PredictionModeKHR - AV1 encode prediction mode
--
-- = Description
--
-- -   'VIDEO_ENCODE_AV1_PREDICTION_MODE_INTRA_ONLY_KHR' specifies the use
--     of /intra-only prediction mode/, used when encoding AV1 frames of
--     type 'Vulkan.Video.AV1.STD_VIDEO_AV1_FRAME_TYPE_KEY' or
--     'Vulkan.Video.AV1.STD_VIDEO_AV1_FRAME_TYPE_INTRA_ONLY'.
--
-- -   'VIDEO_ENCODE_AV1_PREDICTION_MODE_SINGLE_REFERENCE_KHR' specifies
--     the use of /single reference prediction mode/, used when encoding
--     AV1 frames of type 'Vulkan.Video.AV1.STD_VIDEO_AV1_FRAME_TYPE_INTER'
--     or 'Vulkan.Video.AV1.STD_VIDEO_AV1_FRAME_TYPE_SWITCH' with
--     @reference_select@, as defined in section 6.8.23 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>,
--     equal to 0. When using this prediction mode, the application /must/
--     specify a reference picture for at least one
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-reference-names AV1 reference name>
--     in 'VideoEncodeAV1PictureInfoKHR'::@referenceNameSlotIndices@ that
--     is supported by the implementation, as reported in
--     'VideoEncodeAV1CapabilitiesKHR'::@singleReferenceNameMask@.
--
-- -   'VIDEO_ENCODE_AV1_PREDICTION_MODE_UNIDIRECTIONAL_COMPOUND_KHR'
--     specifies the use of /unidirectional compound prediction mode/, used
--     when encoding AV1 frames of type
--     'Vulkan.Video.AV1.STD_VIDEO_AV1_FRAME_TYPE_INTER' or
--     'Vulkan.Video.AV1.STD_VIDEO_AV1_FRAME_TYPE_SWITCH' with
--     @reference_select@, as defined in section 6.8.23 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>,
--     equal to 1, and both
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-reference-names reference names>
--     used for prediction are from the same reference frame group, as
--     defined in section 6.10.24 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
--     When using this prediction mode, the application /must/ specify a
--     reference picture for at least two
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-reference-names AV1 reference names>
--     in 'VideoEncodeAV1PictureInfoKHR'::@referenceNameSlotIndices@ that
--     is supported by the implementation, as reported in
--     'VideoEncodeAV1CapabilitiesKHR'::@unidirectionalCompoundReferenceNameMask@,
--     where those two reference names are one of the allowed pairs of
--     reference names, as defined in section 5.11.25 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>,
--     listed below:
--
--     -   @LAST_FRAME@ and @LAST2_FRAME@,
--
--     -   @LAST_FRAME@ and @LAST3_FRAME@,
--
--     -   @LAST_FRAME@ and @GOLDEN_FRAME@, or
--
--     -   @BWDREF_FRAME@ and @ALTREF_FRAME@.
--
-- -   'VIDEO_ENCODE_AV1_PREDICTION_MODE_BIDIRECTIONAL_COMPOUND_KHR'
--     specifies the use of /bidirectional compound prediction mode/, used
--     when encoding AV1 frames of type
--     'Vulkan.Video.AV1.STD_VIDEO_AV1_FRAME_TYPE_INTER' or
--     'Vulkan.Video.AV1.STD_VIDEO_AV1_FRAME_TYPE_SWITCH' with
--     @reference_select@, as defined in section 6.8.23 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>,
--     equal to 1, and the two
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-reference-names reference names>
--     used for prediction are from different reference frame groups, as
--     defined in section 6.10.24 of the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
--     When using this prediction mode, the application /must/ specify a
--     reference picture for at least one
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#encode-av1-reference-names AV1 reference name>
--     from each reference frame group in
--     'VideoEncodeAV1PictureInfoKHR'::@referenceNameSlotIndices@ that is
--     supported by the implementation, as reported in
--     'VideoEncodeAV1CapabilitiesKHR'::@bidirectionalCompoundReferenceNameMask@.
--
-- The effective prediction mode used to encode individual AV1 mode info
-- blocks /may/ use simpler prediction modes than the one set by the
-- application for the frame, as allowed by the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>,
-- in particular:
--
-- -   Frames encoded with single reference prediction mode /may/ contain
--     mode info blocks encoded with intra-only prediction mode.
--
-- -   Frames encoded with unidirectional compound prediction mode /may/
--     contain mode info blocks encoded with intra-only or single reference
--     prediction mode.
--
-- -   Frames encoded with bidirectional compound prediction mode /may/
--     contain mode info blocks encoded with intra-only, single reference,
--     or unidirectional compound prediction mode.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'VideoEncodeAV1PictureInfoKHR'
newtype VideoEncodeAV1PredictionModeKHR = VideoEncodeAV1PredictionModeKHR Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "VkVideoEncodeAV1PredictionModeKHR" "VK_VIDEO_ENCODE_AV1_PREDICTION_MODE_INTRA_ONLY_KHR"
pattern VIDEO_ENCODE_AV1_PREDICTION_MODE_INTRA_ONLY_KHR = VideoEncodeAV1PredictionModeKHR 0

-- No documentation found for Nested "VkVideoEncodeAV1PredictionModeKHR" "VK_VIDEO_ENCODE_AV1_PREDICTION_MODE_SINGLE_REFERENCE_KHR"
pattern VIDEO_ENCODE_AV1_PREDICTION_MODE_SINGLE_REFERENCE_KHR = VideoEncodeAV1PredictionModeKHR 1

-- No documentation found for Nested "VkVideoEncodeAV1PredictionModeKHR" "VK_VIDEO_ENCODE_AV1_PREDICTION_MODE_UNIDIRECTIONAL_COMPOUND_KHR"
pattern VIDEO_ENCODE_AV1_PREDICTION_MODE_UNIDIRECTIONAL_COMPOUND_KHR = VideoEncodeAV1PredictionModeKHR 2

-- No documentation found for Nested "VkVideoEncodeAV1PredictionModeKHR" "VK_VIDEO_ENCODE_AV1_PREDICTION_MODE_BIDIRECTIONAL_COMPOUND_KHR"
pattern VIDEO_ENCODE_AV1_PREDICTION_MODE_BIDIRECTIONAL_COMPOUND_KHR = VideoEncodeAV1PredictionModeKHR 3

{-# COMPLETE
  VIDEO_ENCODE_AV1_PREDICTION_MODE_INTRA_ONLY_KHR
  , VIDEO_ENCODE_AV1_PREDICTION_MODE_SINGLE_REFERENCE_KHR
  , VIDEO_ENCODE_AV1_PREDICTION_MODE_UNIDIRECTIONAL_COMPOUND_KHR
  , VIDEO_ENCODE_AV1_PREDICTION_MODE_BIDIRECTIONAL_COMPOUND_KHR ::
    VideoEncodeAV1PredictionModeKHR
  #-}

conNameVideoEncodeAV1PredictionModeKHR :: String
conNameVideoEncodeAV1PredictionModeKHR = "VideoEncodeAV1PredictionModeKHR"

enumPrefixVideoEncodeAV1PredictionModeKHR :: String
enumPrefixVideoEncodeAV1PredictionModeKHR = "VIDEO_ENCODE_AV1_PREDICTION_MODE_"

showTableVideoEncodeAV1PredictionModeKHR :: [(VideoEncodeAV1PredictionModeKHR, String)]
showTableVideoEncodeAV1PredictionModeKHR =
  [
    ( VIDEO_ENCODE_AV1_PREDICTION_MODE_INTRA_ONLY_KHR
    , "INTRA_ONLY_KHR"
    )
  ,
    ( VIDEO_ENCODE_AV1_PREDICTION_MODE_SINGLE_REFERENCE_KHR
    , "SINGLE_REFERENCE_KHR"
    )
  ,
    ( VIDEO_ENCODE_AV1_PREDICTION_MODE_UNIDIRECTIONAL_COMPOUND_KHR
    , "UNIDIRECTIONAL_COMPOUND_KHR"
    )
  ,
    ( VIDEO_ENCODE_AV1_PREDICTION_MODE_BIDIRECTIONAL_COMPOUND_KHR
    , "BIDIRECTIONAL_COMPOUND_KHR"
    )
  ]

instance Show VideoEncodeAV1PredictionModeKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeAV1PredictionModeKHR
      showTableVideoEncodeAV1PredictionModeKHR
      conNameVideoEncodeAV1PredictionModeKHR
      (\(VideoEncodeAV1PredictionModeKHR x) -> x)
      (showsPrec 11)

instance Read VideoEncodeAV1PredictionModeKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeAV1PredictionModeKHR
      showTableVideoEncodeAV1PredictionModeKHR
      conNameVideoEncodeAV1PredictionModeKHR
      VideoEncodeAV1PredictionModeKHR

-- | VkVideoEncodeAV1RateControlGroupKHR - AV1 encode rate control group
--
-- = Description
--
-- -   'VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_INTRA_KHR' /should/ be
--     specified when encoding AV1 frames that use intra-only prediction
--     (e.g. when encoding AV1 frames of type
--     'Vulkan.Video.AV1.STD_VIDEO_AV1_FRAME_TYPE_KEY' or
--     'Vulkan.Video.AV1.STD_VIDEO_AV1_FRAME_TYPE_INTRA_ONLY').
--
-- -   'VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_PREDICTIVE_KHR' /should/ be
--     specified when encoding AV1 frames that only have forward references
--     in display order.
--
-- -   'VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_BIPREDICTIVE_KHR' /should/ be
--     specified when encoding AV1 frames that have backward references in
--     display order.
--
-- While the application can specify any rate control group for any frame,
-- regardless of the frame type, prediction mode, or prediction direction,
-- specifying a rate control group that does not reflect the prediction
-- direction used by the encoded frame may result in unexpected behavior of
-- the implementation’s rate control algorithm.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_encode_av1 VK_KHR_video_encode_av1>,
-- 'VideoEncodeAV1PictureInfoKHR'
newtype VideoEncodeAV1RateControlGroupKHR = VideoEncodeAV1RateControlGroupKHR Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "VkVideoEncodeAV1RateControlGroupKHR" "VK_VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_INTRA_KHR"
pattern VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_INTRA_KHR = VideoEncodeAV1RateControlGroupKHR 0

-- No documentation found for Nested "VkVideoEncodeAV1RateControlGroupKHR" "VK_VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_PREDICTIVE_KHR"
pattern VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_PREDICTIVE_KHR = VideoEncodeAV1RateControlGroupKHR 1

-- No documentation found for Nested "VkVideoEncodeAV1RateControlGroupKHR" "VK_VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_BIPREDICTIVE_KHR"
pattern VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_BIPREDICTIVE_KHR = VideoEncodeAV1RateControlGroupKHR 2

{-# COMPLETE
  VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_INTRA_KHR
  , VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_PREDICTIVE_KHR
  , VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_BIPREDICTIVE_KHR ::
    VideoEncodeAV1RateControlGroupKHR
  #-}

conNameVideoEncodeAV1RateControlGroupKHR :: String
conNameVideoEncodeAV1RateControlGroupKHR = "VideoEncodeAV1RateControlGroupKHR"

enumPrefixVideoEncodeAV1RateControlGroupKHR :: String
enumPrefixVideoEncodeAV1RateControlGroupKHR = "VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_"

showTableVideoEncodeAV1RateControlGroupKHR :: [(VideoEncodeAV1RateControlGroupKHR, String)]
showTableVideoEncodeAV1RateControlGroupKHR =
  [
    ( VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_INTRA_KHR
    , "INTRA_KHR"
    )
  ,
    ( VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_PREDICTIVE_KHR
    , "PREDICTIVE_KHR"
    )
  ,
    ( VIDEO_ENCODE_AV1_RATE_CONTROL_GROUP_BIPREDICTIVE_KHR
    , "BIPREDICTIVE_KHR"
    )
  ]

instance Show VideoEncodeAV1RateControlGroupKHR where
  showsPrec =
    enumShowsPrec
      enumPrefixVideoEncodeAV1RateControlGroupKHR
      showTableVideoEncodeAV1RateControlGroupKHR
      conNameVideoEncodeAV1RateControlGroupKHR
      (\(VideoEncodeAV1RateControlGroupKHR x) -> x)
      (showsPrec 11)

instance Read VideoEncodeAV1RateControlGroupKHR where
  readPrec =
    enumReadPrec
      enumPrefixVideoEncodeAV1RateControlGroupKHR
      showTableVideoEncodeAV1RateControlGroupKHR
      conNameVideoEncodeAV1RateControlGroupKHR
      VideoEncodeAV1RateControlGroupKHR

type KHR_VIDEO_ENCODE_AV1_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_KHR_VIDEO_ENCODE_AV1_SPEC_VERSION"
pattern KHR_VIDEO_ENCODE_AV1_SPEC_VERSION :: forall a . Integral a => a
pattern KHR_VIDEO_ENCODE_AV1_SPEC_VERSION = 1


type KHR_VIDEO_ENCODE_AV1_EXTENSION_NAME = "VK_KHR_video_encode_av1"

-- No documentation found for TopLevel "VK_KHR_VIDEO_ENCODE_AV1_EXTENSION_NAME"
pattern KHR_VIDEO_ENCODE_AV1_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern KHR_VIDEO_ENCODE_AV1_EXTENSION_NAME = "VK_KHR_video_encode_av1"

