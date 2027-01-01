{-# language CPP #-}
-- | = Name
--
-- VK_KHR_video_decode_vp9 - device extension
--
-- = VK_KHR_video_decode_vp9
--
-- [__Name String__]
--     @VK_KHR_video_decode_vp9@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     515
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
--     -   Ahmed Abdelkhalek
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_KHR_video_decode_vp9] @aabdelkh%0A*Here describe the issue or question you have about the VK_KHR_video_decode_vp9 extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_KHR_video_decode_vp9.adoc VK_KHR_video_decode_vp9>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2025-04-11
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
-- with the VP9 video compression standard.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceVideoDecodeVP9FeaturesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCapabilitiesKHR':
--
--     -   'VideoDecodeVP9CapabilitiesKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR':
--
--     -   'VideoDecodeVP9PictureInfoKHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoProfileInfoKHR',
--     'Vulkan.Core10.Query.QueryPoolCreateInfo':
--
--     -   'VideoDecodeVP9ProfileInfoKHR'
--
-- == New Enum Constants
--
-- -   'KHR_VIDEO_DECODE_VP9_EXTENSION_NAME'
--
-- -   'KHR_VIDEO_DECODE_VP9_SPEC_VERSION'
--
-- -   'Vulkan.Core10.APIConstants.MAX_VIDEO_VP9_REFERENCES_PER_FRAME_KHR'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_DECODE_VP9_FEATURES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_VP9_CAPABILITIES_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_VP9_PICTURE_INFO_KHR'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_VIDEO_DECODE_VP9_PROFILE_INFO_KHR'
--
-- -   Extending
--     'Vulkan.Extensions.VK_KHR_video_queue.VideoCodecOperationFlagBitsKHR':
--
--     -   'Vulkan.Extensions.VK_KHR_video_queue.VIDEO_CODEC_OPERATION_DECODE_VP9_BIT_KHR'
--
-- == Version History
--
-- -   Revision 1, 2025-04-11 (Daniel Rakos)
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
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_KHR_video_decode_vp9 Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_KHR_video_decode_vp9  ( PhysicalDeviceVideoDecodeVP9FeaturesKHR(..)
                                                  , VideoDecodeVP9ProfileInfoKHR(..)
                                                  , VideoDecodeVP9CapabilitiesKHR(..)
                                                  , VideoDecodeVP9PictureInfoKHR(..)
                                                  , KHR_VIDEO_DECODE_VP9_SPEC_VERSION
                                                  , pattern KHR_VIDEO_DECODE_VP9_SPEC_VERSION
                                                  , KHR_VIDEO_DECODE_VP9_EXTENSION_NAME
                                                  , pattern KHR_VIDEO_DECODE_VP9_EXTENSION_NAME
                                                  , StdVideoVP9ColorConfigFlags(..)
                                                  , StdVideoVP9ColorConfig(..)
                                                  , StdVideoVP9LoopFilterFlags(..)
                                                  , StdVideoVP9LoopFilter(..)
                                                  , StdVideoVP9SegmentationFlags(..)
                                                  , StdVideoVP9Segmentation(..)
                                                  , StdVideoDecodeVP9PictureInfoFlags(..)
                                                  , StdVideoDecodeVP9PictureInfo(..)
                                                  , VideoCodecOperationFlagBitsKHR(..)
                                                  , VideoCodecOperationFlagsKHR
                                                  , StdVideoVP9Profile(..)
                                                  , StdVideoVP9Level(..)
                                                  , StdVideoVP9FrameType(..)
                                                  , StdVideoVP9InterpolationFilter(..)
                                                  , StdVideoVP9ColorSpace(..)
                                                  , MAX_VIDEO_VP9_REFERENCES_PER_FRAME_KHR
                                                  , pattern MAX_VIDEO_VP9_REFERENCES_PER_FRAME_KHR
                                                  , STD_VIDEO_VP9_MAX_REF_FRAMES
                                                  , pattern STD_VIDEO_VP9_MAX_REF_FRAMES
                                                  , STD_VIDEO_VP9_LOOP_FILTER_ADJUSTMENTS
                                                  , pattern STD_VIDEO_VP9_LOOP_FILTER_ADJUSTMENTS
                                                  , STD_VIDEO_VP9_MAX_SEGMENTS
                                                  , pattern STD_VIDEO_VP9_MAX_SEGMENTS
                                                  , STD_VIDEO_VP9_SEG_LVL_MAX
                                                  , pattern STD_VIDEO_VP9_SEG_LVL_MAX
                                                  , STD_VIDEO_VP9_MAX_SEGMENTATION_TREE_PROBS
                                                  , pattern STD_VIDEO_VP9_MAX_SEGMENTATION_TREE_PROBS
                                                  , STD_VIDEO_VP9_MAX_SEGMENTATION_PRED_PROB
                                                  , pattern STD_VIDEO_VP9_MAX_SEGMENTATION_PRED_PROB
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
import Vulkan.Core10.Device (DeviceCreateInfo)
import Vulkan.CStruct.Extends (Extends)
import Vulkan.Core10.APIConstants (MAX_VIDEO_VP9_REFERENCES_PER_FRAME_KHR)
import Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2 (PhysicalDeviceFeatures2)
import Vulkan.Core10.Query (QueryPoolCreateInfo)
import Vulkan.Video.VP9Decode (StdVideoDecodeVP9PictureInfo)
import Vulkan.Video.VP9 (StdVideoVP9Level)
import Vulkan.Video.VP9 (StdVideoVP9Profile)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core10.APIConstants (pattern MAX_VIDEO_VP9_REFERENCES_PER_FRAME_KHR)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_DECODE_VP9_FEATURES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_VP9_CAPABILITIES_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_VP9_PICTURE_INFO_KHR))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_VIDEO_DECODE_VP9_PROFILE_INFO_KHR))
import Vulkan.Video.VP9 (STD_VIDEO_VP9_LOOP_FILTER_ADJUSTMENTS)
import Vulkan.Video.VP9 (STD_VIDEO_VP9_MAX_REF_FRAMES)
import Vulkan.Video.VP9 (STD_VIDEO_VP9_MAX_SEGMENTATION_PRED_PROB)
import Vulkan.Video.VP9 (STD_VIDEO_VP9_MAX_SEGMENTATION_TREE_PROBS)
import Vulkan.Video.VP9 (STD_VIDEO_VP9_MAX_SEGMENTS)
import Vulkan.Video.VP9 (STD_VIDEO_VP9_SEG_LVL_MAX)
import Vulkan.Video.VP9Decode (StdVideoDecodeVP9PictureInfo(..))
import Vulkan.Video.VP9Decode (StdVideoDecodeVP9PictureInfoFlags(..))
import Vulkan.Video.VP9 (StdVideoVP9ColorConfig(..))
import Vulkan.Video.VP9 (StdVideoVP9ColorConfigFlags(..))
import Vulkan.Video.VP9 (StdVideoVP9ColorSpace(..))
import Vulkan.Video.VP9 (StdVideoVP9FrameType(..))
import Vulkan.Video.VP9 (StdVideoVP9InterpolationFilter(..))
import Vulkan.Video.VP9 (StdVideoVP9Level(..))
import Vulkan.Video.VP9 (StdVideoVP9LoopFilter(..))
import Vulkan.Video.VP9 (StdVideoVP9LoopFilterFlags(..))
import Vulkan.Video.VP9 (StdVideoVP9Profile(..))
import Vulkan.Video.VP9 (StdVideoVP9Segmentation(..))
import Vulkan.Video.VP9 (StdVideoVP9SegmentationFlags(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodecOperationFlagBitsKHR(..))
import Vulkan.Extensions.VK_KHR_video_queue (VideoCodecOperationFlagsKHR)
import Vulkan.Video.VP9 (pattern STD_VIDEO_VP9_LOOP_FILTER_ADJUSTMENTS)
import Vulkan.Video.VP9 (pattern STD_VIDEO_VP9_MAX_REF_FRAMES)
import Vulkan.Video.VP9 (pattern STD_VIDEO_VP9_MAX_SEGMENTATION_PRED_PROB)
import Vulkan.Video.VP9 (pattern STD_VIDEO_VP9_MAX_SEGMENTATION_TREE_PROBS)
import Vulkan.Video.VP9 (pattern STD_VIDEO_VP9_MAX_SEGMENTS)
import Vulkan.Video.VP9 (pattern STD_VIDEO_VP9_SEG_LVL_MAX)
-- | VkPhysicalDeviceVideoDecodeVP9FeaturesKHR - Structure describing the
-- video decode VP9 features that can be supported by an implementation
--
-- = Members
--
-- This structure describes the following features:
--
-- = Description
--
-- If the 'PhysicalDeviceVideoDecodeVP9FeaturesKHR' structure is included
-- in the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFeatures2',
-- it is filled in to indicate whether each corresponding feature is
-- supported. If the application wishes to use a
-- 'Vulkan.Core10.Handles.Device' with any features described by
-- 'PhysicalDeviceVideoDecodeVP9FeaturesKHR', it /must/ add an instance of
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_vp9 VK_KHR_video_decode_vp9>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data PhysicalDeviceVideoDecodeVP9FeaturesKHR = PhysicalDeviceVideoDecodeVP9FeaturesKHR
  { -- | #features-videoDecodeVP9# @videoDecodeVP9@ specifies that the
    -- implementation supports
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-vp9 VP9 decode operations>.
    videoDecodeVP9 :: Bool }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceVideoDecodeVP9FeaturesKHR)
#endif
deriving instance Show PhysicalDeviceVideoDecodeVP9FeaturesKHR

instance Extends PhysicalDeviceFeatures2 PhysicalDeviceVideoDecodeVP9FeaturesKHR
instance Extends DeviceCreateInfo PhysicalDeviceVideoDecodeVP9FeaturesKHR

instance ToCStruct PhysicalDeviceVideoDecodeVP9FeaturesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceVideoDecodeVP9FeaturesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_DECODE_VP9_FEATURES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (videoDecodeVP9))
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_VIDEO_DECODE_VP9_FEATURES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct PhysicalDeviceVideoDecodeVP9FeaturesKHR where
  peekCStruct p = do
    videoDecodeVP9 <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    pure $ PhysicalDeviceVideoDecodeVP9FeaturesKHR
             (bool32ToBool videoDecodeVP9)

instance Storable PhysicalDeviceVideoDecodeVP9FeaturesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDeviceVideoDecodeVP9FeaturesKHR where
  zero = PhysicalDeviceVideoDecodeVP9FeaturesKHR
           zero


-- | VkVideoDecodeVP9ProfileInfoKHR - Structure specifying VP9 decode profile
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_vp9 VK_KHR_video_decode_vp9>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeVP9ProfileInfoKHR = VideoDecodeVP9ProfileInfoKHR
  { -- | @stdProfile@ is a 'Vulkan.Video.VP9.StdVideoVP9Profile' value specifying
    -- the VP9 codec profile, as defined in section 7.2 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#google-vp9 VP9 Specification>.
    stdProfile :: StdVideoVP9Profile }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeVP9ProfileInfoKHR)
#endif
deriving instance Show VideoDecodeVP9ProfileInfoKHR

instance Extends QueryPoolCreateInfo VideoDecodeVP9ProfileInfoKHR

instance ToCStruct VideoDecodeVP9ProfileInfoKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeVP9ProfileInfoKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_VP9_PROFILE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoVP9Profile)) (stdProfile)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_VP9_PROFILE_INFO_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoVP9Profile)) (zero)
    f

instance FromCStruct VideoDecodeVP9ProfileInfoKHR where
  peekCStruct p = do
    stdProfile <- peek @StdVideoVP9Profile ((p `plusPtr` 16 :: Ptr StdVideoVP9Profile))
    pure $ VideoDecodeVP9ProfileInfoKHR
             stdProfile

instance Storable VideoDecodeVP9ProfileInfoKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoDecodeVP9ProfileInfoKHR where
  zero = VideoDecodeVP9ProfileInfoKHR
           zero


-- | VkVideoDecodeVP9CapabilitiesKHR - Structure describing VP9 decode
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_vp9 VK_KHR_video_decode_vp9>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeVP9CapabilitiesKHR = VideoDecodeVP9CapabilitiesKHR
  { -- | @maxLevel@ is a 'Vulkan.Video.VP9.StdVideoVP9Level' value specifying the
    -- maximum VP9 level supported by the profile, as defined in section A.1 of
    -- the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#google-vp9 VP9 Specification>.
    maxLevel :: StdVideoVP9Level }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeVP9CapabilitiesKHR)
#endif
deriving instance Show VideoDecodeVP9CapabilitiesKHR

instance ToCStruct VideoDecodeVP9CapabilitiesKHR where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeVP9CapabilitiesKHR{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_VP9_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoVP9Level)) (maxLevel)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_VP9_CAPABILITIES_KHR)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr StdVideoVP9Level)) (zero)
    f

instance FromCStruct VideoDecodeVP9CapabilitiesKHR where
  peekCStruct p = do
    maxLevel <- peek @StdVideoVP9Level ((p `plusPtr` 16 :: Ptr StdVideoVP9Level))
    pure $ VideoDecodeVP9CapabilitiesKHR
             maxLevel

instance Storable VideoDecodeVP9CapabilitiesKHR where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero VideoDecodeVP9CapabilitiesKHR where
  zero = VideoDecodeVP9CapabilitiesKHR
           zero


-- | VkVideoDecodeVP9PictureInfoKHR - Structure specifies VP9 picture
-- information when decoding a frame
--
-- = Description
--
-- This structure is specified in the @pNext@ chain of the
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'
-- structure passed to
-- 'Vulkan.Extensions.VK_KHR_video_decode_queue.cmdDecodeVideoKHR' to
-- specify the codec-specific picture information for an
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-vp9 VP9 decode operation>.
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
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-vp9-picture-data-access VP9 Decode Picture Data Access>
--         section.
--
--     -   The decode output picture is associated with the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-vp9-picture-info VP9 picture information>
--         provided in @pStdPictureInfo@.
--
-- [Std Picture Information]
--     The members of the
--     'Vulkan.Video.VP9Decode.StdVideoDecodeVP9PictureInfo' structure
--     pointed to by @pStdPictureInfo@ are interpreted as follows:
--
--     -   @flags.reserved@ and @reserved1@ are used only for padding
--         purposes and are otherwise ignored;
--
--     -   @ref_frame_sign_bias_mask@ is a bitmask where bit index i
--         corresponds to @ref_frame_sign_bias[i]@ as defined in section
--         7.2 of the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#google-vp9 VP9 Specification>;
--
--     -   the 'Vulkan.Video.VP9.StdVideoVP9ColorConfig' structure pointed
--         to by @pColorConfig@ is interpreted as follows:
--
--         -   @flags.reserved@ and @reserved1@ are used only for padding
--             purposes and are otherwise ignored;
--
--         -   all other members of
--             'Vulkan.Video.VP9.StdVideoVP9ColorConfig' are interpreted as
--             defined in sections 6.2, 6.2.2, and 7.2.2 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#google-vp9 VP9 Specification>;
--
--     -   the 'Vulkan.Video.VP9.StdVideoVP9LoopFilter' structure pointed
--         to by @pLoopFilter@ is interpreted as follows:
--
--         -   @flags.reserved@ is used only for padding purposes and is
--             otherwise ignored;
--
--         -   @update_ref_delta@ is a bitmask where bit index i is
--             interpreted as the value of @update_ref_delta@ corresponding
--             to element i of @loop_filter_ref_deltas@ as defined in
--             section 7.2.8 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#google-vp9 VP9 Specification>;
--
--         -   @update_mode_delta@ is a bitmask where bit index i is
--             interpreted as the value of @update_mode_delta@
--             corresponding to element i of @loop_filter_mode_deltas@ as
--             defined in section 7.2.8 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#google-vp9 VP9 Specification>;
--
--         -   all other members of
--             'Vulkan.Video.VP9.StdVideoVP9LoopFilter' are interpreted as
--             defined in section 7.2.8 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#google-vp9 VP9 Specification>;
--
--             If the syntax elements corresponding to
--             @loop_filter_ref_deltas@ and @loop_filter_mode_deltas@ are
--             not present, the application should specify the previous
--             values, as defined in section 7.2.8 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#google-vp9 VP9 Specification>.
--
--     -   if @flags.segmentation_enabled@ is set, then the
--         'Vulkan.Video.VP9.StdVideoVP9Segmentation' structure pointed to
--         by @pSegmentation@ is interpreted as follows:
--
--         -   @flags.reserved@ is used only for padding purposes and is
--             otherwise ignored;
--
--         -   the elements of @FeatureEnabled@ are bitmasks where bit
--             index j of element i corresponds to @FeatureEnabled[i][j]@
--             as defined in section 6.2.11 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#google-vp9 VP9 Specification>;
--
--         -   @FeatureData@ is interpreted as defined in section 6.2.11 of
--             the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#google-vp9 VP9 Specification>;
--
--         -   all other members of
--             'Vulkan.Video.VP9.StdVideoVP9Segmentation' are interpreted
--             as defined in section 7.2.10 of the
--             <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#google-vp9 VP9 Specification>;
--
--     -   all other members are interpreted as defined in section 7.2 of
--         the
--         <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#google-vp9 VP9 Specification>.
--
-- Reference picture setup is controlled by the value of
-- 'Vulkan.Video.VP9Decode.StdVideoDecodeVP9PictureInfo'::@refresh_frame_flags@.
-- If it is not zero and a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-reconstructed-picture-info reconstructed picture>
-- is specified, then the latter is used as the target of picture
-- reconstruction to
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states activate>
-- the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
-- specified in @pDecodeInfo->pSetupReferenceSlot->slotIndex@. If
-- 'Vulkan.Video.VP9Decode.StdVideoDecodeVP9PictureInfo'::@refresh_frame_flags@
-- is zero, but a
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-reconstructed-picture-info reconstructed picture>
-- is specified, then the corresponding picture reference associated with
-- the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
-- is invalidated, as described in the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot-states DPB Slot States>
-- section.
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_KHR_video_decode_queue.VideoDecodeInfoKHR'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_video_decode_vp9 VK_KHR_video_decode_vp9>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data VideoDecodeVP9PictureInfoKHR = VideoDecodeVP9PictureInfoKHR
  { -- | @pStdPictureInfo@ is a pointer to a
    -- 'Vulkan.Video.VP9Decode.StdVideoDecodeVP9PictureInfo' structure
    -- specifying
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-vp9-picture-info VP9 picture information>.
    --
    -- #VUID-VkVideoDecodeVP9PictureInfoKHR-pStdPictureInfo-parameter#
    -- @pStdPictureInfo@ /must/ be a valid pointer to a valid
    -- 'Vulkan.Video.VP9Decode.StdVideoDecodeVP9PictureInfo' value
    stdPictureInfo :: StdVideoDecodeVP9PictureInfo
  , -- | @referenceNameSlotIndices@ is an array of three
    -- ('Vulkan.Core10.APIConstants.MAX_VIDEO_VP9_REFERENCES_PER_FRAME_KHR',
    -- which is equal to the Video Std definition
    -- 'Vulkan.Video.VP9.STD_VIDEO_VP9_REFS_PER_FRAME') signed integer values
    -- specifying the index of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#dpb-slot DPB slot>
    -- or a negative integer value for each
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#decode-vp9-reference-names VP9 reference name>
    -- used for inter coding. In particular, the DPB slot index for the VP9
    -- reference name @frame@ is specified in
    -- @referenceNameSlotIndices@[@frame@ -
    -- 'Vulkan.Video.VP9.STD_VIDEO_VP9_REFERENCE_NAME_LAST_FRAME'].
    referenceNameSlotIndices :: Vector Int32
  , -- | @uncompressedHeaderOffset@ is the byte offset of the uncompressed frame
    -- header, as defined in section 6.2 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#google-vp9 VP9 Specification>.
    uncompressedHeaderOffset :: Word32
  , -- | @compressedHeaderOffset@ is the byte offset of the compressed frame
    -- header, as defined in section 6.3 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#google-vp9 VP9 Specification>.
    compressedHeaderOffset :: Word32
  , -- | @tilesOffset@ is the byte offset of the frame tile data, as defined in
    -- section 6.4 of the
    -- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#google-vp9 VP9 Specification>.
    tilesOffset :: Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (VideoDecodeVP9PictureInfoKHR)
#endif
deriving instance Show VideoDecodeVP9PictureInfoKHR

instance ToCStruct VideoDecodeVP9PictureInfoKHR where
  withCStruct x f = allocaBytes 48 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p VideoDecodeVP9PictureInfoKHR{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_VP9_PICTURE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdPictureInfo'' <- ContT $ withCStruct (stdPictureInfo)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeVP9PictureInfo))) pStdPictureInfo''
    let pReferenceNameSlotIndices = (p `plusPtr` 24 :: Ptr (FixedArray MAX_VIDEO_VP9_REFERENCES_PER_FRAME_KHR Int32))
    lift $ fillBytes pReferenceNameSlotIndices 0 12
    lift $ unless ((Data.Vector.length $ (referenceNameSlotIndices)) <= MAX_VIDEO_VP9_REFERENCES_PER_FRAME_KHR) $
      throwIO $ IOError Nothing InvalidArgument "" "referenceNameSlotIndices is too long, a maximum of MAX_VIDEO_VP9_REFERENCES_PER_FRAME_KHR elements are allowed" Nothing Nothing
    lift $ Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pReferenceNameSlotIndices) `plusPtr` (4 * (i)) :: Ptr Int32) (e)) (referenceNameSlotIndices)
    lift $ poke ((p `plusPtr` 36 :: Ptr Word32)) (uncompressedHeaderOffset)
    lift $ poke ((p `plusPtr` 40 :: Ptr Word32)) (compressedHeaderOffset)
    lift $ poke ((p `plusPtr` 44 :: Ptr Word32)) (tilesOffset)
    lift $ f
  cStructSize = 48
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_VIDEO_DECODE_VP9_PICTURE_INFO_KHR)
    lift $ poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    pStdPictureInfo'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeVP9PictureInfo))) pStdPictureInfo''
    lift $ poke ((p `plusPtr` 36 :: Ptr Word32)) (zero)
    lift $ poke ((p `plusPtr` 40 :: Ptr Word32)) (zero)
    lift $ poke ((p `plusPtr` 44 :: Ptr Word32)) (zero)
    lift $ f

instance FromCStruct VideoDecodeVP9PictureInfoKHR where
  peekCStruct p = do
    pStdPictureInfo <- peekCStruct @StdVideoDecodeVP9PictureInfo =<< peek ((p `plusPtr` 16 :: Ptr (Ptr StdVideoDecodeVP9PictureInfo)))
    referenceNameSlotIndices <- generateM (MAX_VIDEO_VP9_REFERENCES_PER_FRAME_KHR) (\i -> peek @Int32 (((lowerArrayPtr @Int32 ((p `plusPtr` 24 :: Ptr (FixedArray MAX_VIDEO_VP9_REFERENCES_PER_FRAME_KHR Int32)))) `advancePtrBytes` (4 * (i)) :: Ptr Int32)))
    uncompressedHeaderOffset <- peek @Word32 ((p `plusPtr` 36 :: Ptr Word32))
    compressedHeaderOffset <- peek @Word32 ((p `plusPtr` 40 :: Ptr Word32))
    tilesOffset <- peek @Word32 ((p `plusPtr` 44 :: Ptr Word32))
    pure $ VideoDecodeVP9PictureInfoKHR
             pStdPictureInfo
             referenceNameSlotIndices
             uncompressedHeaderOffset
             compressedHeaderOffset
             tilesOffset

instance Zero VideoDecodeVP9PictureInfoKHR where
  zero = VideoDecodeVP9PictureInfoKHR
           zero
           mempty
           zero
           zero
           zero


type KHR_VIDEO_DECODE_VP9_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_KHR_VIDEO_DECODE_VP9_SPEC_VERSION"
pattern KHR_VIDEO_DECODE_VP9_SPEC_VERSION :: forall a . Integral a => a
pattern KHR_VIDEO_DECODE_VP9_SPEC_VERSION = 1


type KHR_VIDEO_DECODE_VP9_EXTENSION_NAME = "VK_KHR_video_decode_vp9"

-- No documentation found for TopLevel "VK_KHR_VIDEO_DECODE_VP9_EXTENSION_NAME"
pattern KHR_VIDEO_DECODE_VP9_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern KHR_VIDEO_DECODE_VP9_EXTENSION_NAME = "VK_KHR_video_decode_vp9"

