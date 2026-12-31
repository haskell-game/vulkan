{-# language CPP #-}
-- | = Name
--
-- VK_ARM_tensor_controls - device extension
--
-- = VK_ARM_tensor_controls
--
-- [__Name String__]
--     @VK_ARM_tensor_controls@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     566
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Not ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_ARM_tensors VK_ARM_tensors>
--
-- [__Contact__]
--
--     -   Kevin Petit
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_ARM_tensor_controls] @kevinpetit%0A*Here describe the issue or question you have about the VK_ARM_tensor_controls extension* >
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2026-06-17
--
-- [__Interactions and External Dependencies__]
--     None
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Kévin Petit, Arm Ltd.
--
--     -   Emma Lynn Mulier (Ben Yossef), Arm Ltd.
--
--     -   Oualid Khelifi, Arm Ltd.
--
--     -   Matteo Martincigh, Arm Ltd.
--
--     -   Matt Wash, Arm Ltd.
--
--     -   Einar Hov, Arm Ltd.
--
-- == Description
--
-- This extension adds support for a few tensor features supported on Arm
-- hardware.
--
-- == New Structures
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.FormatProperties2':
--
--     -   'TensorExplicitTilingFormatPropertiesARM'
--
-- -   Extending 'Vulkan.Extensions.VK_ARM_tensors.TensorCreateInfoARM':
--
--     -   'TensorRollingBackingCreateInfoARM'
--
-- == New Enum Constants
--
-- -   'ARM_TENSOR_CONTROLS_EXTENSION_NAME'
--
-- -   'ARM_TENSOR_CONTROLS_SPEC_VERSION'
--
-- -   'Vulkan.Core10.APIConstants.MAX_TENSOR_CREATE_INFO_ROLLING_BACKING_WRAP_COUNT_ARM'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_TENSOR_EXPLICIT_TILING_FORMAT_PROPERTIES_ARM'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_TENSOR_ROLLING_BACKING_CREATE_INFO_ARM'
--
-- -   Extending 'Vulkan.Extensions.VK_ARM_tensors.TensorTilingARM':
--
--     -   'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BLOCK_U_INTERLEAVED_64K_ARM'
--
--     -   'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BLOCK_U_INTERLEAVED_ARM'
--
--     -   'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BRICK_16_WIDE_ARM'
--
--     -   'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BRICK_4_WIDE_ARM'
--
--     -   'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BRICK_8_WIDE_ARM'
--
-- == New SPIR-V Capabilities
--
-- None.
--
-- == Issues
--
-- None.
--
-- == Version History
--
-- -   Revision 1, 2026-06-17 (Kévin Petit)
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
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_ARM_tensor_controls Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_ARM_tensor_controls  ( TensorExplicitTilingFormatPropertiesARM(..)
                                                 , TensorRollingBackingCreateInfoARM(..)
                                                 , ARM_TENSOR_CONTROLS_SPEC_VERSION
                                                 , pattern ARM_TENSOR_CONTROLS_SPEC_VERSION
                                                 , ARM_TENSOR_CONTROLS_EXTENSION_NAME
                                                 , pattern ARM_TENSOR_CONTROLS_EXTENSION_NAME
                                                 , TensorTilingARM(..)
                                                 , MAX_TENSOR_CREATE_INFO_ROLLING_BACKING_WRAP_COUNT_ARM
                                                 , pattern MAX_TENSOR_CREATE_INFO_ROLLING_BACKING_WRAP_COUNT_ARM
                                                 ) where

import Vulkan.CStruct.Utils (FixedArray)
import Control.Monad (unless)
import Foreign.Marshal.Alloc (allocaBytes)
import GHC.IO (throwIO)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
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
import Foreign.Ptr (Ptr)
import Data.Word (Word32)
import Data.Kind (Type)
import Data.Vector (Vector)
import Vulkan.CStruct.Utils (advancePtrBytes)
import Vulkan.CStruct.Utils (lowerArrayPtr)
import Vulkan.Core13.Enums.FormatFeatureFlags2 (FormatFeatureFlags2)
import Vulkan.Core10.APIConstants (MAX_TENSOR_CREATE_INFO_ROLLING_BACKING_WRAP_COUNT_ARM)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core10.APIConstants (pattern MAX_TENSOR_CREATE_INFO_ROLLING_BACKING_WRAP_COUNT_ARM)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_TENSOR_EXPLICIT_TILING_FORMAT_PROPERTIES_ARM))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_TENSOR_ROLLING_BACKING_CREATE_INFO_ARM))
import Vulkan.Core10.APIConstants (MAX_TENSOR_CREATE_INFO_ROLLING_BACKING_WRAP_COUNT_ARM)
import Vulkan.Extensions.VK_ARM_tensors (TensorTilingARM(..))
import Vulkan.Core10.APIConstants (pattern MAX_TENSOR_CREATE_INFO_ROLLING_BACKING_WRAP_COUNT_ARM)
-- | VkTensorExplicitTilingFormatPropertiesARM - Structure specifying
-- properties of a format used to describe tensor elements with
-- ARM-specific explicit tiling
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.FormatProperties2'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_ARM_tensor_controls VK_ARM_tensor_controls>,
-- 'Vulkan.Core13.Enums.FormatFeatureFlags2.FormatFeatureFlags2',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data TensorExplicitTilingFormatPropertiesARM = TensorExplicitTilingFormatPropertiesARM
  { -- | @brick16TilingTensorFeatures@ is a bitmask of
    -- 'Vulkan.Core13.Enums.FormatFeatureFlags2.FormatFeatureFlagBits2'
    -- specifying features supported by tensors created with a @tiling@
    -- parameter of
    -- 'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BRICK_16_WIDE_ARM'.
    brick16TilingTensorFeatures :: FormatFeatureFlags2
  , -- | @brick8TilingTensorFeatures@ is a bitmask of
    -- 'Vulkan.Core13.Enums.FormatFeatureFlags2.FormatFeatureFlagBits2'
    -- specifying features supported by tensors created with a @tiling@
    -- parameter of
    -- 'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BRICK_8_WIDE_ARM'.
    brick8TilingTensorFeatures :: FormatFeatureFlags2
  , -- | @brick4TilingTensorFeatures@ is a bitmask of
    -- 'Vulkan.Core13.Enums.FormatFeatureFlags2.FormatFeatureFlagBits2'
    -- specifying features supported by tensors created with a @tiling@
    -- parameter of
    -- 'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BRICK_4_WIDE_ARM'.
    brick4TilingTensorFeatures :: FormatFeatureFlags2
  , -- | @blockUTilingTensorFeatures@ is a bitmask of
    -- 'Vulkan.Core13.Enums.FormatFeatureFlags2.FormatFeatureFlagBits2'
    -- specifying features supported by tensors created with a @tiling@
    -- parameter of
    -- 'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BLOCK_U_INTERLEAVED_ARM'.
    blockUTilingTensorFeatures :: FormatFeatureFlags2
  , -- | @blockU64kTilingTensorFeatures@ is a bitmask of
    -- 'Vulkan.Core13.Enums.FormatFeatureFlags2.FormatFeatureFlagBits2'
    -- specifying features supported by tensors created with a @tiling@
    -- parameter of
    -- 'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BLOCK_U_INTERLEAVED_64K_ARM'.
    blockU64kTilingTensorFeatures :: FormatFeatureFlags2
  }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (TensorExplicitTilingFormatPropertiesARM)
#endif
deriving instance Show TensorExplicitTilingFormatPropertiesARM

instance ToCStruct TensorExplicitTilingFormatPropertiesARM where
  withCStruct x f = allocaBytes 56 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p TensorExplicitTilingFormatPropertiesARM{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_TENSOR_EXPLICIT_TILING_FORMAT_PROPERTIES_ARM)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr FormatFeatureFlags2)) (brick16TilingTensorFeatures)
    poke ((p `plusPtr` 24 :: Ptr FormatFeatureFlags2)) (brick8TilingTensorFeatures)
    poke ((p `plusPtr` 32 :: Ptr FormatFeatureFlags2)) (brick4TilingTensorFeatures)
    poke ((p `plusPtr` 40 :: Ptr FormatFeatureFlags2)) (blockUTilingTensorFeatures)
    poke ((p `plusPtr` 48 :: Ptr FormatFeatureFlags2)) (blockU64kTilingTensorFeatures)
    f
  cStructSize = 56
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_TENSOR_EXPLICIT_TILING_FORMAT_PROPERTIES_ARM)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr FormatFeatureFlags2)) (zero)
    poke ((p `plusPtr` 24 :: Ptr FormatFeatureFlags2)) (zero)
    poke ((p `plusPtr` 32 :: Ptr FormatFeatureFlags2)) (zero)
    poke ((p `plusPtr` 40 :: Ptr FormatFeatureFlags2)) (zero)
    poke ((p `plusPtr` 48 :: Ptr FormatFeatureFlags2)) (zero)
    f

instance FromCStruct TensorExplicitTilingFormatPropertiesARM where
  peekCStruct p = do
    brick16TilingTensorFeatures <- peek @FormatFeatureFlags2 ((p `plusPtr` 16 :: Ptr FormatFeatureFlags2))
    brick8TilingTensorFeatures <- peek @FormatFeatureFlags2 ((p `plusPtr` 24 :: Ptr FormatFeatureFlags2))
    brick4TilingTensorFeatures <- peek @FormatFeatureFlags2 ((p `plusPtr` 32 :: Ptr FormatFeatureFlags2))
    blockUTilingTensorFeatures <- peek @FormatFeatureFlags2 ((p `plusPtr` 40 :: Ptr FormatFeatureFlags2))
    blockU64kTilingTensorFeatures <- peek @FormatFeatureFlags2 ((p `plusPtr` 48 :: Ptr FormatFeatureFlags2))
    pure $ TensorExplicitTilingFormatPropertiesARM
             brick16TilingTensorFeatures
             brick8TilingTensorFeatures
             brick4TilingTensorFeatures
             blockUTilingTensorFeatures
             blockU64kTilingTensorFeatures

instance Storable TensorExplicitTilingFormatPropertiesARM where
  sizeOf ~_ = 56
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero TensorExplicitTilingFormatPropertiesARM where
  zero = TensorExplicitTilingFormatPropertiesARM
           zero
           zero
           zero
           zero
           zero


-- | VkTensorRollingBackingCreateInfoARM - Structure specifying the
-- parameters of a newly created tensor object with rolling backing
--
-- == Rolling backing common parameters
--
-- Valid values for some rolling backing creation parameters are calculated
-- from others that are a function of tensor creation parameters. To
-- improve the readability of Valid Usage rules for
-- 'TensorRollingBackingCreateInfoARM', these latter values are defined
-- once in this inset.
--
-- -   Let uint32_t @brickOuterSize@ define the size of a brick along its
--     outermost dimension.
--
--     -   If
--         'Vulkan.Extensions.VK_ARM_tensors.TensorDescriptionARM'::@tiling@
--         is
--         'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BRICK_16_WIDE_ARM',
--         then @brickOuterSize@ = 16.
--
--     -   If
--         'Vulkan.Extensions.VK_ARM_tensors.TensorDescriptionARM'::@tiling@
--         is
--         'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BRICK_8_WIDE_ARM',
--         then @brickOuterSize@ = 8.
--
--     -   If
--         'Vulkan.Extensions.VK_ARM_tensors.TensorDescriptionARM'::@tiling@
--         is
--         'Vulkan.Extensions.VK_ARM_tensors.TENSOR_TILING_BRICK_4_WIDE_ARM',
--         then @brickOuterSize@ = 4.
--
--     -   Otherwise, @brickOuterSize@ = 1.
--
-- -   Let uint32_t @elementSize@ define the size of individual elements of
--     the tensor.
--
-- == Valid Usage
--
-- -   #VUID-VkTensorRollingBackingCreateInfoARM-wraps-09835# For each i
--     where i \<
--     'Vulkan.Extensions.VK_ARM_tensors.TensorDescriptionARM'::@dimensionCount@,
--     @wraps@[i] /must/ be less than or equal to
--     'Vulkan.Extensions.VK_ARM_tensors.TensorDescriptionARM'::@pDimensions@[i]
--
-- -   #VUID-VkTensorRollingBackingCreateInfoARM-wraps-09836# For each i
--     where i \<
--     'Vulkan.Extensions.VK_ARM_tensors.TensorDescriptionARM'::@dimensionCount@,
--     @wraps@[i] /must/ either be equal to
--     'Vulkan.Extensions.VK_ARM_tensors.TensorDescriptionARM'::@pDimensions@[i]
--     or /must/ be less than 2^16
--
-- -   #VUID-VkTensorRollingBackingCreateInfoARM-wraps-09837# For each i
--     where i \<
--     'Vulkan.Extensions.VK_ARM_tensors.TensorDescriptionARM'::@dimensionCount@,
--     if @wraps@[i] is not equal to
--     'Vulkan.Extensions.VK_ARM_tensors.TensorDescriptionARM'::@pDimensions@[i]
--     and one element @wraps@[j] with j \< i is not a power of two, then
--     @wraps@[i] /must/ be a power of two
--
-- -   #VUID-VkTensorRollingBackingCreateInfoARM-wraps-09838# If
--     'Vulkan.Extensions.VK_ARM_tensors.TensorDescriptionARM'::@dimensionCount@
--     is greater than 1, then @wraps@[@dimensionCount@ - 2] /must/ be a
--     multiple of @brickOuterSize@ or /must/ be equal to
--     'Vulkan.Extensions.VK_ARM_tensors.TensorDescriptionARM'::@pDimensions@[@dimensionCount@
--     - 2]
--
-- -   #VUID-VkTensorRollingBackingCreateInfoARM-wraps-09839# If
--     @brickOuterSize@ is not equal to 1, then @wraps@[@dimensionCount@ -
--     1] /must/ be a multiple of 64 \/ @brickOuterSize@ \/ @elementSize@
--     or be equal to
--     'Vulkan.Extensions.VK_ARM_tensors.TensorDescriptionARM'::@pDimensions@[@dimensionCount@
--     - 1]
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkTensorRollingBackingCreateInfoARM-sType-sType# @sType@
--     /must/ be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_TENSOR_ROLLING_BACKING_CREATE_INFO_ARM'
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Extensions.VK_ARM_tensors.TensorCreateInfoARM'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_ARM_tensor_controls VK_ARM_tensor_controls>,
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data TensorRollingBackingCreateInfoARM = TensorRollingBackingCreateInfoARM
  { -- | @wraps@ is an array of
    -- 'Vulkan.Core10.APIConstants.MAX_TENSOR_CREATE_INFO_ROLLING_BACKING_WRAP_COUNT_ARM'
    -- 32-bit integers specifying the size of the rolling window for the tensor
    -- along each of its dimensions.
    wraps :: Vector Word32 }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (TensorRollingBackingCreateInfoARM)
#endif
deriving instance Show TensorRollingBackingCreateInfoARM

instance ToCStruct TensorRollingBackingCreateInfoARM where
  withCStruct x f = allocaBytes 32 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p TensorRollingBackingCreateInfoARM{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_TENSOR_ROLLING_BACKING_CREATE_INFO_ARM)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    unless ((Data.Vector.length $ (wraps)) <= MAX_TENSOR_CREATE_INFO_ROLLING_BACKING_WRAP_COUNT_ARM) $
      throwIO $ IOError Nothing InvalidArgument "" "wraps is too long, a maximum of MAX_TENSOR_CREATE_INFO_ROLLING_BACKING_WRAP_COUNT_ARM elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr ((p `plusPtr` 16 :: Ptr (FixedArray MAX_TENSOR_CREATE_INFO_ROLLING_BACKING_WRAP_COUNT_ARM Word32)))) `plusPtr` (4 * (i)) :: Ptr Word32) (e)) (wraps)
    f
  cStructSize = 32
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_TENSOR_ROLLING_BACKING_CREATE_INFO_ARM)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    f

instance FromCStruct TensorRollingBackingCreateInfoARM where
  peekCStruct p = do
    wraps <- generateM (MAX_TENSOR_CREATE_INFO_ROLLING_BACKING_WRAP_COUNT_ARM) (\i -> peek @Word32 (((lowerArrayPtr @Word32 ((p `plusPtr` 16 :: Ptr (FixedArray MAX_TENSOR_CREATE_INFO_ROLLING_BACKING_WRAP_COUNT_ARM Word32)))) `advancePtrBytes` (4 * (i)) :: Ptr Word32)))
    pure $ TensorRollingBackingCreateInfoARM
             wraps

instance Storable TensorRollingBackingCreateInfoARM where
  sizeOf ~_ = 32
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero TensorRollingBackingCreateInfoARM where
  zero = TensorRollingBackingCreateInfoARM
           mempty


type ARM_TENSOR_CONTROLS_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_ARM_TENSOR_CONTROLS_SPEC_VERSION"
pattern ARM_TENSOR_CONTROLS_SPEC_VERSION :: forall a . Integral a => a
pattern ARM_TENSOR_CONTROLS_SPEC_VERSION = 1


type ARM_TENSOR_CONTROLS_EXTENSION_NAME = "VK_ARM_tensor_controls"

-- No documentation found for TopLevel "VK_ARM_TENSOR_CONTROLS_EXTENSION_NAME"
pattern ARM_TENSOR_CONTROLS_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern ARM_TENSOR_CONTROLS_EXTENSION_NAME = "VK_ARM_tensor_controls"

