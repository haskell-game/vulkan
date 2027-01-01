{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_decode_av1 - device extension
--
-- = VK_KHR_video_decode_av1
--
-- [__Name String__]
--     @VK_KHR_video_decode_av1@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     513
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_queue VK_KHR_video_decode_queue>
--
-- [__Contact__]
--
--     -   Daniel Rakos
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_decode_av1] @aqnuep%0A*Here describe the issue or question you have about the VK_KHR_video_decode_av1 extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_decode_av1.adoc VK_KHR_video_decode_av1>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2024-01-02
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
-- This extension builds upon the @VK_KHR_video_decode_queue@ extension by
-- adding support for decoding elementary video stream sequences compliant
-- with the AV1 video compression standard.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoDecodeAV1CapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR':
--
--     -   'VideoDecodeAV1PictureInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR',
--     'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'VideoDecodeAV1ProfileInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR':
--
--     -   'VideoDecodeAV1DpbSlotInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR':
--
--     -   'VideoDecodeAV1SessionParametersCreateInfoKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_DECODE_AV1_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_DECODE_AV1_SPEC_VERSION'
--
-- -   'Vulkan.Core10.APIConstants.MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_AV1_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_AV1_DPB_SLOT_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_AV1_PICTURE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_AV1_PROFILE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_AV1_SESSION_PARAMETERS_CREATE_INFO_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodecOperationFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_AV1_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2024-01-02 (Daniel Rakos)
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
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_decode_av1 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_decode_av1  ( VideoDecodeAV1ProfileInfoKHR(..)
                                                  , VideoDecodeAV1CapabilitiesKHR(..)
                                                  , VideoDecodeAV1SessionParametersCreateInfoKHR(..)
                                                  , VideoDecodeAV1PictureInfoKHR(..)
                                                  , VideoDecodeAV1DpbSlotInfoKHR(..)
                                                  , KHR_VIDEO_DECODE_AV1_SPEC_VERSION
                                                  , pattern KHR_VIDEO_DECODE_AV1_SPEC_VERSION
                                                  , KHR_VIDEO_DECODE_AV1_EXTENSION_NAME
                                                  , pattern KHR_VIDEO_DECODE_AV1_EXTENSION_NAME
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
                                                  , StdVideoAV1FilmGrainFlags(..)
                                                  , StdVideoAV1FilmGrain(..)
                                                  , StdVideoDecodeAV1PictureInfoFlags(..)
                                                  , StdVideoDecodeAV1PictureInfo(..)
                                                  , StdVideoDecodeAV1ReferenceInfoFlags(..)
                                                  , StdVideoDecodeAV1ReferenceInfo(..)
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
                                                  , STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME
                                                  , pattern STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME
                                                  , STD_VIDEO_AV1_MAX_SEGMENTS
                                                  , pattern STD_VIDEO_AV1_MAX_SEGMENTS
                                                  , STD_VIDEO_AV1_SEG_LVL_MAX
                                                  , pattern STD_VIDEO_AV1_SEG_LVL_MAX
                                                  , STD_VIDEO_AV1_SKIP_MODE_FRAMES
                                                  , pattern STD_VIDEO_AV1_SKIP_MODE_FRAMES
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
                                                  , STD_VIDEO_AV1_MAX_NUM_Y_POINTS
                                                  , pattern STD_VIDEO_AV1_MAX_NUM_Y_POINTS
                                                  , STD_VIDEO_AV1_MAX_NUM_CB_POINTS
                                                  , pattern STD_VIDEO_AV1_MAX_NUM_CB_POINTS
                                                  , STD_VIDEO_AV1_MAX_NUM_CR_POINTS
                                                  , pattern STD_VIDEO_AV1_MAX_NUM_CR_POINTS
                                                  , STD_VIDEO_AV1_MAX_NUM_POS_LUMA
                                                  , pattern STD_VIDEO_AV1_MAX_NUM_POS_LUMA
                                                  , STD_VIDEO_AV1_MAX_NUM_POS_CHROMA
                                                  , pattern STD_VIDEO_AV1_MAX_NUM_POS_CHROMA
                                                  ) where

import Vulkan.CStruct.Utils (FixedArray)
import Control.Monad (unless)
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Utils (fillBytes)
import GHC.IO (throwIO)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import Control.Monad.Trans.Class (lift)
import Control.Monad.Trans.Cont (evalContT)
import Data.Vector (generateM)
import qualified Data.Vector (imapM_)
import qualified Data.Vector (length)
import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (FromCStruct(..))
import Vulkan.CStruct (ToCStruct)
import Vulkan.CStruct (ToCStruct(..))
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
import Data.Word (Word32)
import Data.Kind (Type)
import Control.Monad.Trans.Cont (ContT(..))
import Data.Vector (Vector)
import Vulkan.CStruct.Utils (advancePtrBytes)
import Vulkan.Core10.FundamentalTypes (bool32ToBool)
import Vulkan.Core10.FundamentalTypes (boolToBool32)
import Vulkan.CStruct.Utils (lowerArrayPtr)
import Vulkan.Core10.FundamentalTypes (Bool32)
import Vulkan.CStruct.Extends (Extends)
import Vulkan.Core10.APIConstants (MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR)
import Vulkan.Core10.Query (QueryPoolCreateInfo)
import Vulkan.Video.AV1 (StdVideoAV1Level)
import Vulkan.Video.AV1 (StdVideoAV1Profile)
import Vulkan.Video.AV1 (StdVideoAV1SequenceHeader)
import Vulkan.Video.AV1Decode (StdVideoDecodeAV1PictureInfo)
import Vulkan.Video.AV1Decode (StdVideoDecodeAV1ReferenceInfo)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core10.APIConstants (pattern MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_AV1_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_AV1_DPB_SLOT_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_AV1_PICTURE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_AV1_PROFILE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_AV1_SESSION_PARAMETERS_CREATE_INFO_KHR))
import Vulkan.Video.AV1 (STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_MAX_LOOP_FILTER_STRENGTHS)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_MAX_NUM_CB_POINTS)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_MAX_NUM_CR_POINTS)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_MAX_NUM_PLANES)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_MAX_NUM_POS_CHROMA)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_MAX_NUM_POS_LUMA)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_MAX_NUM_Y_POINTS)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_MAX_SEGMENTS)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_NUM_REF_FRAMES)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_SEG_LVL_MAX)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_SKIP_MODE_FRAMES)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME)
import Vulkan.Video.AV1 (StdVideoAV1CDEF(..))
import Vulkan.Video.AV1 (StdVideoAV1ChromaSamplePosition(..))
import Vulkan.Video.AV1 (StdVideoAV1ColorConfig(..))
import Vulkan.Video.AV1 (StdVideoAV1ColorConfigFlags(..))
import Vulkan.Video.AV1 (StdVideoAV1ColorPrimaries(..))
import Vulkan.Video.AV1 (StdVideoAV1FilmGrain(..))
import Vulkan.Video.AV1 (StdVideoAV1FilmGrainFlags(..))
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
import Vulkan.Video.AV1Decode (StdVideoDecodeAV1PictureInfo(..))
import Vulkan.Video.AV1Decode (StdVideoDecodeAV1PictureInfoFlags(..))
import Vulkan.Video.AV1Decode (StdVideoDecodeAV1ReferenceInfo(..))
import Vulkan.Video.AV1Decode (StdVideoDecodeAV1ReferenceInfoFlags(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodecOperationFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodecOperationFlagsKHR)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_MAX_LOOP_FILTER_STRENGTHS)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_MAX_NUM_CB_POINTS)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_MAX_NUM_CR_POINTS)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_MAX_NUM_PLANES)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_MAX_NUM_POS_CHROMA)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_MAX_NUM_POS_LUMA)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_MAX_NUM_Y_POINTS)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_MAX_SEGMENTS)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_NUM_REF_FRAMES)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_SEG_LVL_MAX)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_SKIP_MODE_FRAMES)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME)
-- | VkVideoDecodeAV1ProfileInfoKHR - Structure specifying AV1 decode profile
--
-- = Description
--
-- Enabling @filmGrainSupport@ /may/ increase the memory requirements of
-- video sessions and\/or video picture resources on some implementations.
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_av1 VK_KHR_video_decode_av1>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeAV1ProfileInfoKHR = VideoDecodeAV1ProfileInfoKHR
  { -- | @stdProfile@ is a 'Vulkan.Video.AV1.StdVideoAV1Profile' value specifying
    -- the AV1 codec profile, as defined in section A.2 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
    stdProfile :: StdVideoAV1Profile
  , -- | #decode-av1-film-grain-support# @filmGrainSupport@ specifies whether AV1
    -- film grain, as defined in section 7.8.3 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>,
    -- /can/ be used with the video profile. When this member is
    -- 'Vulkan.Core10.FundamentalTypes.TRUE', video session objects created
    -- against the video profile will be able to decode pictures that have
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-film-grain film grain>
    -- enabled.
    filmGrainSupport :: Bool
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeAV1ProfileInfoKHR)
#endif
deriving instance Show VideoDecodeAV1ProfileInfoKHR

instance Extends QueryPoolCreateInfo VideoDecodeAV1ProfileInfoKHR

instance ToCStruct VideoDecodeAV1ProfileInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeAV1ProfileInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_AV1_PROFILE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoAV1Profile)) (stdProfile)
    poke ((p `plusPtr` 20 :: Ptr Bool32)) (boolToBool32 (filmGrainSupport))
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_AV1_PROFILE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoAV1Profile)) (zero)
    poke ((p `plusPtr` 20 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct VideoDecodeAV1ProfileInfoKHR where
  peekCStruct p = do
    stdProfile <- peek @StdVideoAV1Profile ((p `plusPtr` 16 :: Ptr StdVideoAV1Profile))
    filmGrainSupport <- peek @Bool32 ((p `plusPtr` 20 :: Ptr Bool32))
    pure $ VideoDecodeAV1ProfileInfoKHR
             stdProfile (bool32ToBool filmGrainSupport)

instance Storable VideoDecodeAV1ProfileInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoDecodeAV1ProfileInfoKHR where
  zero = VideoDecodeAV1ProfileInfoKHR
           zero
           zero


-- | VkVideoDecodeAV1CapabilitiesKHR - Structure describing AV1 decode
-- capabilities
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_av1 VK_KHR_video_decode_av1>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeAV1CapabilitiesKHR = VideoDecodeAV1CapabilitiesKHR
  { -- | @maxLevel@ is a 'Vulkan.Video.AV1.StdVideoAV1Level' value specifying the
    -- maximum AV1 level supported by the profile, as defined in section A.3 of
    -- the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
    maxLevel :: StdVideoAV1Level }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeAV1CapabilitiesKHR)
#endif
deriving instance Show VideoDecodeAV1CapabilitiesKHR

instance ToCStruct VideoDecodeAV1CapabilitiesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeAV1CapabilitiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_AV1_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoAV1Level)) (maxLevel)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_AV1_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoAV1Level)) (zero)
    f

instance FromCStruct VideoDecodeAV1CapabilitiesKHR where
  peekCStruct p = do
    maxLevel <- peek @StdVideoAV1Level ((p `plusPtr` 16 :: Ptr StdVideoAV1Level))
    pure $ VideoDecodeAV1CapabilitiesKHR
             maxLevel

instance Storable VideoDecodeAV1CapabilitiesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoDecodeAV1CapabilitiesKHR where
  zero = VideoDecodeAV1CapabilitiesKHR
           zero


-- | VkVideoDecodeAV1SessionParametersCreateInfoKHR - Structure specifies AV1
-- decoder parameter set information
--
-- = Description
--
-- As AV1 video session parameters objects will only ever contain a single
-- AV1 sequence header, this has to be specified at object creation time
-- and such video session parameters objects cannot be updated using the
-- 'Vulkan.Extensions.VK_KHR_video_queue.updateVideoSessionParametersKHR'
-- command. When a new AV1 sequence header is decoded from the input video
-- bitstream the application needs to create a new video session parameters
-- object to store it.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoSessionParametersCreateInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_av1 VK_KHR_video_decode_av1>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeAV1SessionParametersCreateInfoKHR = VideoDecodeAV1SessionParametersCreateInfoKHR
  { -- | @pStdSequenceHeader@ is a pointer to a
    -- 'Vulkan.Video.AV1.StdVideoAV1SequenceHeader' structure describing the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-sequence-header AV1 sequence header>
    -- entry to store in the created object.
    --
    -- #VUID-VkVideoDecodeAV1SessionParametersCreateInfoKHR-pStdSequenceHeader-parameter#
    -- @pStdSequenceHeader@ /must/ be a valid pointer to a valid
    -- 'Vulkan.Video.AV1.StdVideoAV1SequenceHeader' value
    stdSequenceHeader :: StdVideoAV1SequenceHeader }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeAV1SessionParametersCreateInfoKHR)
#endif
deriving instance Show VideoDecodeAV1SessionParametersCreateInfoKHR

instance ToCStruct VideoDecodeAV1SessionParametersCreateInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeAV1SessionParametersCreateInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_AV1_SESSION_PARAMETERS_CREATE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdSequenceHeader'' <- ContT $ withCStruct (stdSequenceHeader)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoAV1SequenceHeader))) pStdSequenceHeader''
    lift $ f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_AV1_SESSION_PARAMETERS_CREATE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdSequenceHeader'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoAV1SequenceHeader))) pStdSequenceHeader''
    lift $ f

instance FromCStruct VideoDecodeAV1SessionParametersCreateInfoKHR where
  peekCStruct p = do
    pStdSequenceHeader <- peekCStruct @StdVideoAV1SequenceHeader =<< peek ((p `plusPtr` 16 :: Ptr (Ptr StdVideoAV1SequenceHeader)))
    pure $ VideoDecodeAV1SessionParametersCreateInfoKHR
             pStdSequenceHeader

instance Zero VideoDecodeAV1SessionParametersCreateInfoKHR where
  zero = VideoDecodeAV1SessionParametersCreateInfoKHR
           zero


-- | VkVideoDecodeAV1PictureInfoKHR - Structure specifies AV1 picture
-- information when decoding a frame
--
-- = Description
--
-- This structure is specified in the @pNext@ chain of the
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'
-- structure passed to
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.cmdDecodeVideoKHR' to
-- specify the codec-specific picture information for an
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1 AV1 decode operation>.
--
-- [Decode Output Picture Information]
--     When this structure is specified in the @pNext@ chain of the
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'
--     structure passed to
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.cmdDecodeVideoKHR', the
--     information related to the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-output-picture-info decode output picture>
--     is defined as follows:
--
--     -   The image subregion used is determined according to the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-picture-data-access AV1 Decode Picture Data Access>
--         section.
--
--     -   The decode output picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-picture-info AV1 picture information>
--         provided in @pStdPictureInfo@.
--
-- [Std Picture Information]
--     The members of the
--     'Vulkan.Video.AV1Decode.StdVideoDecodeAV1PictureInfo' structure
--     pointed to by @pStdPictureInfo@ are interpreted as follows:
--
--     -   @flags.reserved@, @reserved1@, and @reserved2@ are used only for
--         padding purposes and are otherwise ignored;
--
--     -   #decode-av1-film-grain# @flags.apply_grain@ indicates that film
--         grain is enabled for the decoded picture, as defined in section
--         6.8.20 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--     -   @OrderHint@, @OrderHints@, and @expectedFrameId@ are interpreted
--         as defined in section 6.8.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--     -   the 'Vulkan.Video.AV1.StdVideoAV1TileInfo' structure pointed to
--         by @pTileInfo@ is interpreted as follows:
--
--         -   @flags.reserved@ and @reserved1@ are used only for padding
--             purposes and are otherwise ignored;
--
--         -   @pMiColStarts@ is a pointer to an array of @TileCols@ number
--             of unsigned integers that corresponds to @MiColStarts@
--             defined in section 6.8.14 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--         -   @pMiRowStarts@ is a pointer to an array of @TileRows@ number
--             of unsigned integers that corresponds to @MiRowStarts@
--             defined in section 6.8.14 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--             Historically some applications incorrectly specified the
--             values in @pMiColStarts@ and @pMiRowStarts@ in terms of
--             superblocks instead of mode info blocks, therefore it is
--             recommended for implementations to ignore the values
--             specified in @pMiColStarts@ and @pMiRowStarts@. Instead, the
--             values should be calculated based on
--             @flags.uniform_tile_spacing_flag@, @pWidthInSbsMinus1@,
--             @pHeightInSbsMinus1@, the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-sequence-header sequence header>
--             parameter @flags.use_128x128_superblock@, and the coded
--             extent of the decoded picture.
--
--         -   @pWidthInSbsMinus1@ is a pointer to an array of @TileCols@
--             number of unsigned integers that corresponds to
--             @width_in_sbs_minus_1@ defined in section 6.8.14 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--         -   @pHeightInSbsMinus1@ is a pointer to an array of @TileRows@
--             number of unsigned integers that corresponds to
--             @height_in_sbs_minus_1@ defined in section 6.8.14 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--         -   all other members of 'Vulkan.Video.AV1.StdVideoAV1TileInfo'
--             are interpreted as defined in section 6.8.14 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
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
--     -   if @flags.segmentation_enabled@ is set, then the
--         'Vulkan.Video.AV1.StdVideoAV1Segmentation' structure pointed to
--         by @pSegmentation@ is interpreted as follows:
--
--         -   the elements of @FeatureEnabled@ are bitmasks where bit
--             index j of element i corresponds to @FeatureEnabled[i][j]@
--             as defined in section 5.9.14 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--         -   @FeatureData@ is interpreted as defined in section 5.9.14 of
--             the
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
--             If the syntax elements corresponding to
--             @loop_filter_ref_deltas@ and @loop_filter_mode_deltas@ are
--             not present or otherwise defined according to section 5.9.11
--             of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>,
--             the application should specify the previous values, as
--             defined in section 6.8.10 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
--
--     -   if @flags.enable_cdef@ is set in the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-active-sequence-header active sequence header>,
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
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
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
--     -   if @flags.film_grain_params_present@ is set in the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-active-sequence-header active sequence header>,
--         then the 'Vulkan.Video.AV1.StdVideoAV1FilmGrain' structure
--         pointed to by @pFilmGrain@ is interpreted as follows:
--
--         -   @flags.reserved@ is used only for padding purposes and is
--             otherwise ignored;
--
--         -   all other members of 'Vulkan.Video.AV1.StdVideoAV1FilmGrain'
--             are interpreted as defined in section 6.8.20 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--     -   all other members are interpreted as defined in section 6.8 of
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
--
-- When
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-film-grain film grain is enabled>
-- for the decoded frame, the @flags.update_grain@ and
-- @film_grain_params_ref_idx@ values specified in
-- 'Vulkan.Video.AV1.StdVideoAV1FilmGrain' are ignored by AV1 decode
-- operations and the @load_grain_params@ function, as defined in section
-- 6.8.20 of the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>,
-- is not executed. Instead, the application is responsible for specifying
-- the effective film grain parameters for the frame in
-- 'Vulkan.Video.AV1.StdVideoAV1FilmGrain'.
--
-- When
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-film-grain film grain is enabled>
-- for the decoded frame, the application is required to specify a
-- different decode output picture resource in
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@dstPictureResource@
-- compared to the reconstructed picture specified in
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pSetupReferenceSlot->pPictureResource@
-- even if the implementation does not report support for
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_DISTINCT_BIT_KHR'
-- in
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeCapabilitiesKHR'::@flags@
-- for the video decode profile.
--
-- Reference picture setup is controlled by the value of
-- 'Vulkan.Video.AV1Decode.StdVideoDecodeAV1PictureInfo'::@refresh_frame_flags@.
-- If it is not zero and a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-reconstructed-picture-info reconstructed picture>
-- is specified, then the latter is used as the target of picture
-- reconstruction to
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states activate>
-- the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
-- specified in @pDecodeInfo->pSetupReferenceSlot->slotIndex@. If
-- 'Vulkan.Video.AV1Decode.StdVideoDecodeAV1PictureInfo'::@refresh_frame_flags@
-- is zero, but a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-reconstructed-picture-info reconstructed picture>
-- is specified, then the corresponding picture reference associated with
-- the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
-- is invalidated, as described in the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states DPB Slot States>
-- section.
--
-- [Active Parameter Sets]
--     The /active sequence header/ is the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-sequence-header AV1 sequence header>
--     stored in the bound video session parameters object , unless the
--     bound video session was created with
--     'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_SESSION_CREATE_INLINE_SESSION_PARAMETERS_BIT_KHR'
--     and the active sequence header is specified
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-inline-parameter-sets inline>.
--     .
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_av1 VK_KHR_video_decode_av1>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeAV1PictureInfoKHR = VideoDecodeAV1PictureInfoKHR
  { -- | @pStdPictureInfo@ is a pointer to a
    -- 'Vulkan.Video.AV1Decode.StdVideoDecodeAV1PictureInfo' structure
    -- specifying
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-picture-info AV1 picture information>.
    --
    -- #VUID-VkVideoDecodeAV1PictureInfoKHR-pStdPictureInfo-parameter#
    -- @pStdPictureInfo@ /must/ be a valid pointer to a valid
    -- 'Vulkan.Video.AV1Decode.StdVideoDecodeAV1PictureInfo' value
    stdPictureInfo :: StdVideoDecodeAV1PictureInfo
  , -- | @referenceNameSlotIndices@ is an array of seven
    -- ('Vulkan.Core10.APIConstants.MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR',
    -- which is equal to the Video Std definition
    -- 'Vulkan.Video.AV1.STD_VIDEO_AV1_REFS_PER_FRAME') signed integer values
    -- specifying the index of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
    -- or a negative integer value for each
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-reference-names AV1 reference name>
    -- used for inter coding. In particular, the DPB slot index for the AV1
    -- reference name @frame@ is specified in
    -- @referenceNameSlotIndices@[@frame@ -
    -- 'Vulkan.Video.AV1.STD_VIDEO_AV1_REFERENCE_NAME_LAST_FRAME'].
    referenceNameSlotIndices :: Vector Int32
  , -- | @frameHeaderOffset@ is the byte offset of the AV1 frame header OBU, as
    -- defined in section 5.9 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>,
    -- within the video bitstream buffer range specified in
    -- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'.
    frameHeaderOffset :: Word32
  , -- | @pTileOffsets@ is a pointer to an array of @tileCount@ integers
    -- specifying the byte offset of the tiles of the picture within the video
    -- bitstream buffer range specified in
    -- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'.
    --
    -- #VUID-VkVideoDecodeAV1PictureInfoKHR-pTileOffsets-parameter#
    -- @pTileOffsets@ /must/ be a valid pointer to an array of @tileCount@
    -- @uint32_t@ values
    tileOffsets :: Vector Word32
  , -- | @pTileSizes@ is a pointer to an array of @tileCount@ integers specifying
    -- the byte size of the tiles of the picture within the video bitstream
    -- buffer range specified in
    -- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'.
    --
    -- #VUID-VkVideoDecodeAV1PictureInfoKHR-pTileSizes-parameter# @pTileSizes@
    -- /must/ be a valid pointer to an array of @tileCount@ @uint32_t@ values
    tileSizes :: Vector Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeAV1PictureInfoKHR)
#endif
deriving instance Show VideoDecodeAV1PictureInfoKHR

instance ToCStruct VideoDecodeAV1PictureInfoKHR where
  withCStruct x f = allocaBytes 80 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeAV1PictureInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_AV1_PICTURE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdPictureInfo'' <- ContT $ withCStruct (stdPictureInfo)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeAV1PictureInfo))) pStdPictureInfo''
    let pReferenceNameSlotIndices = (p `plusPtr` 24 :: Ptr (FixedArray MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR Int32))
    lift $ fillBytes pReferenceNameSlotIndices 0 28
    lift $ unless ((Data.Vector.length $ (referenceNameSlotIndices)) <= MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR) $
      throwIO $ IOError Nothing InvalidArgument "" "referenceNameSlotIndices is too long, a maximum of MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR elements are allowed" Nothing Nothing
    lift $ Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pReferenceNameSlotIndices) `plusPtr` (4 * (i)) :: Ptr Int32) (e)) (referenceNameSlotIndices)
    lift $ poke ((p `plusPtr` 52 :: Ptr Word32)) (frameHeaderOffset)
    let pTileOffsetsLength = Data.Vector.length $ (tileOffsets)
    lift $ unless ((Data.Vector.length $ (tileSizes)) == pTileOffsetsLength) $
      throwIO $ IOError Nothing InvalidArgument "" "pTileSizes and pTileOffsets must have the same length" Nothing Nothing
    lift $ poke ((p `plusPtr` 56 :: Ptr Word32)) ((fromIntegral pTileOffsetsLength :: Word32))
    pPTileOffsets' <- ContT $ allocaBytes @Word32 ((Data.Vector.length (tileOffsets)) * 4)
    lift $ Data.Vector.imapM_ (\i e -> poke (pPTileOffsets' `plusPtr` (4 * (i)) :: Ptr Word32) (e)) (tileOffsets)
    lift $ poke ((p `plusPtr` 64 :: Ptr (Ptr Word32))) (pPTileOffsets')
    pPTileSizes' <- ContT $ allocaBytes @Word32 ((Data.Vector.length (tileSizes)) * 4)
    lift $ Data.Vector.imapM_ (\i e -> poke (pPTileSizes' `plusPtr` (4 * (i)) :: Ptr Word32) (e)) (tileSizes)
    lift $ poke ((p `plusPtr` 72 :: Ptr (Ptr Word32))) (pPTileSizes')
    lift $ f
  cStructSize = 80
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_AV1_PICTURE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdPictureInfo'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeAV1PictureInfo))) pStdPictureInfo''
    lift $ poke ((p `plusPtr` 52 :: Ptr Word32)) (zero)
    lift $ f

instance FromCStruct VideoDecodeAV1PictureInfoKHR where
  peekCStruct p = do
    pStdPictureInfo <- peekCStruct @StdVideoDecodeAV1PictureInfo =<< peek ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeAV1PictureInfo)))
    referenceNameSlotIndices <- generateM (MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR) (\i -> peek @Int32 (((lowerArrayPtr @Int32 ((p `plusPtr` 24 :: Ptr (FixedArray MAX_VIDEO_AV1_REFERENCES_PER_FRAME_KHR Int32)))) `advancePtrBytes` (4 * (i)) :: Ptr Int32)))
    frameHeaderOffset <- peek @Word32 ((p `plusPtr` 52 :: Ptr Word32))
    tileCount <- peek @Word32 ((p `plusPtr` 56 :: Ptr Word32))
    pTileOffsets <- peek @(Ptr Word32) ((p `plusPtr` 64 :: Ptr (Ptr Word32)))
    pTileOffsets' <- generateM (fromIntegral tileCount) (\i -> peek @Word32 ((pTileOffsets `advancePtrBytes` (4 * (i)) :: Ptr Word32)))
    pTileSizes <- peek @(Ptr Word32) ((p `plusPtr` 72 :: Ptr (Ptr Word32)))
    pTileSizes' <- generateM (fromIntegral tileCount) (\i -> peek @Word32 ((pTileSizes `advancePtrBytes` (4 * (i)) :: Ptr Word32)))
    pure $ VideoDecodeAV1PictureInfoKHR
             pStdPictureInfo
             referenceNameSlotIndices
             frameHeaderOffset
             pTileOffsets'
             pTileSizes'

instance Zero VideoDecodeAV1PictureInfoKHR where
  zero = VideoDecodeAV1PictureInfoKHR
           zero
           mempty
           zero
           mempty
           mempty


-- | VkVideoDecodeAV1DpbSlotInfoKHR - Structure specifies AV1 DPB information
-- when decoding a frame
--
-- = Description
--
-- This structure is specified in the @pNext@ chain of
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pSetupReferenceSlot@,
-- if not @NULL@, and the @pNext@ chain of the elements of
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pReferenceSlots@
-- to specify the codec-specific reference picture information for an
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1 AV1 decode operation>.
--
-- [Active Reference Picture Information]
--     When this structure is specified in the @pNext@ chain of the
--     elements of
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pReferenceSlots@,
--     one element is added to the list of
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-active-reference-picture-info active reference pictures>
--     used by the video decode operation for each element of
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pReferenceSlots@
--     as follows:
--
--     -   The image subregion used is determined according to the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-picture-data-access AV1 Decode Picture Data Access>
--         section.
--
--     -   The reference picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--         index specified in the @slotIndex@ member of the corresponding
--         element of
--         'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pReferenceSlots@.
--
--     -   The reference picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-reference-info AV1 reference information>
--         provided in @pStdReferenceInfo@.
--
-- [Reconstructed Picture Information]
--     When this structure is specified in the @pNext@ chain of
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pSetupReferenceSlot@,
--     the information related to the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-reconstructed-picture-info reconstructed picture>
--     is defined as follows:
--
--     -   The image subregion used is determined according to the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-picture-data-access AV1 Decode Picture Data Access>
--         section.
--
--     -   If
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-ref-pic-setup reference picture setup>
--         is requested, then the reconstructed picture is used to
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states activate>
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
--         with the index specified in
--         'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'::@pSetupReferenceSlot->slotIndex@.
--
--     -   The reconstructed picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-reference-info AV1 reference information>
--         provided in @pStdReferenceInfo@.
--
-- [Std Reference Information]
--     The members of the
--     'Vulkan.Video.AV1Decode.StdVideoDecodeAV1ReferenceInfo' structure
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
--     -   @frame_type@ is interpreted as defined in section 6.8.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--         The @frame_type@ member is defined with the type @uint8_t@, but
--         it takes the same values defined in the
--         'Vulkan.Video.AV1.StdVideoAV1FrameType' enumeration type as
--         'Vulkan.Video.AV1Decode.StdVideoDecodeAV1PictureInfo'::@frame_type@.
--
--     -   @RefFrameSignBias@ is a bitmask where bit index i corresponds to
--         @RefFrameSignBias[i]@ as defined in section 6.8.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--     -   @OrderHint@ is interpreted as defined in section 6.8.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>;
--
--     -   @SavedOrderHints@ is interpreted as defined in section 7.20 of
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#aomedia-av1 AV1 Specification>.
--
--         When the AV1 reference information is provided for the
--         reconstructed picture, certain parameters (e.g. @frame_type@)
--         are specified both in the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-picture-info AV1 picture information>
--         and in the AV1 reference information. This is necessary because
--         unlike the AV1 picture information, which is only used for the
--         purposes of the video decode operation in question, the AV1
--         reference information specified for the reconstructed picture
--         /may/ be associated with the activated DPB slot, meaning that
--         some implementations /may/ maintain it as part of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reference-metadata reference picture metadata>
--         corresponding to the video picture resource associated with the
--         DPB slot. When the AV1 reference information is provided for an
--         active reference picture, the specified parameters correspond to
--         the parameters specified when the DPB slot was activated (set
--         up) with the reference picture, as usual, in order to
--         communicate these parameters for implementations that do not
--         maintain any subset of these parameters as part of the DPB
--         slot’s
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#reference-metadata reference picture metadata>.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VideoReferenceSlotInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_av1 VK_KHR_video_decode_av1>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeAV1DpbSlotInfoKHR = VideoDecodeAV1DpbSlotInfoKHR
  { -- | @pStdReferenceInfo@ is a pointer to a
    -- 'Vulkan.Video.AV1Decode.StdVideoDecodeAV1ReferenceInfo' structure
    -- specifying
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-av1-reference-info AV1 reference information>.
    --
    -- #VUID-VkVideoDecodeAV1DpbSlotInfoKHR-pStdReferenceInfo-parameter#
    -- @pStdReferenceInfo@ /must/ be a valid pointer to a valid
    -- 'Vulkan.Video.AV1Decode.StdVideoDecodeAV1ReferenceInfo' value
    stdReferenceInfo :: StdVideoDecodeAV1ReferenceInfo }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeAV1DpbSlotInfoKHR)
#endif
deriving instance Show VideoDecodeAV1DpbSlotInfoKHR

instance ToCStruct VideoDecodeAV1DpbSlotInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeAV1DpbSlotInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_AV1_DPB_SLOT_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdReferenceInfo'' <- ContT $ withCStruct (stdReferenceInfo)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeAV1ReferenceInfo))) pStdReferenceInfo''
    lift $ f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_AV1_DPB_SLOT_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdReferenceInfo'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeAV1ReferenceInfo))) pStdReferenceInfo''
    lift $ f

instance FromCStruct VideoDecodeAV1DpbSlotInfoKHR where
  peekCStruct p = do
    pStdReferenceInfo <- peekCStruct @StdVideoDecodeAV1ReferenceInfo =<< peek ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeAV1ReferenceInfo)))
    pure $ VideoDecodeAV1DpbSlotInfoKHR
             pStdReferenceInfo

instance Zero VideoDecodeAV1DpbSlotInfoKHR where
  zero = VideoDecodeAV1DpbSlotInfoKHR
           zero


type KHR_VIDEO_DECODE_AV1_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_KHR_VIDEO_DECODE_AV1_SPEC_VERSION"
pattern KHR_VIDEO_DECODE_AV1_SPEC_VERSION :: forall a . Integral a => a
pattern KHR_VIDEO_DECODE_AV1_SPEC_VERSION = 1


type KHR_VIDEO_DECODE_AV1_EXTENSION_NAME = "VK_KHR_video_decode_av1"

-- No documentation found for TopLevel "VK_KHR_VIDEO_DECODE_AV1_EXTENSION_NAME"
pattern KHR_VIDEO_DECODE_AV1_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern KHR_VIDEO_DECODE_AV1_EXTENSION_NAME = "VK_KHR_video_decode_av1"

