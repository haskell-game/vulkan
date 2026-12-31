{-# language CPP #-}
-- | = Name
--
-- VK_EXT_image_tiling_control - device extension
--
-- = VK_EXT_image_tiling_control
--
-- [__Name String__]
--     @VK_EXT_image_tiling_control@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     688
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Not ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_get_physical_device_properties2 VK_KHR_get_physical_device_properties2>
--     or
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.1 Vulkan Version 1.1>
--
-- [__Contact__]
--
--     -   Noah Fredriks
--         <https://github.com/KhronosGroup/Vulkan-Docs/issues/new?body=[VK_EXT_image_tiling_control] @noahf%0A*Here describe the issue or question you have about the VK_EXT_image_tiling_control extension* >
--
-- [__Extension Proposal__]
--     <https://github.com/KhronosGroup/Vulkan-Docs/tree/main/proposals/VK_EXT_image_tiling_control.adoc VK_EXT_image_tiling_control>
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2026-06-19
--
-- [__Interactions and External Dependencies__]
--
--     -   Interacts with
--         <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_maintenance4 VK_KHR_maintenance4>
--
--     -   Interacts with
--         <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_maintenance5 VK_KHR_maintenance5>
--
--     -   Interacts with
--         <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_image_drm_format_modifier VK_EXT_image_drm_format_modifier>
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Noah Fredriks, AMD
--
--     -   Stu Smith, AMD
--
--     -   Tobias Hector, AMD
--
--     -   Hans-Kristian Arntzen, Valve
--
--     -   Ralph Potter, Samsung
--
--     -   James Jones, NVIDIA
--
--     -   Lionel Landwerlin, Intel
--
--     -   Daniel Story, Nintendo
--
-- == Description
--
-- This extension provides per-image selection of optimal tiling
-- arrangements by extending 'Vulkan.Core10.Image.ImageCreateInfo' with
-- 'ImageTilingControlCreateInfoEXT' when multiple arrangements are
-- supported by the implementation.
--
-- 'IMAGE_TILING_CONTROL_DEFAULT_EXT' /can/ be set to use the tiling
-- arrangement that is the same selection as with the
-- 'ImageTilingControlCreateInfoEXT' structure omitted.
--
-- 'IMAGE_TILING_CONTROL_MIN_SIZE_EXT' /can/ be set to minimize memory size
-- requirements with reduced consideration for memory access performance.
--
-- 'IMAGE_TILING_CONTROL_MAX_PERFORMANCE_EXT' /can/ be set to maximize
-- memory access performance with reduced consideration for increases in
-- memory size requirements.
--
-- == New Structures
--
-- -   Extending 'Vulkan.Core10.Image.ImageCreateInfo':
--
--     -   'ImageTilingControlCreateInfoEXT'
--
-- -   Extending
--     'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2',
--     'Vulkan.Core10.Device.DeviceCreateInfo':
--
--     -   'PhysicalDeviceImageTilingControlFeaturesEXT'
--
-- == New Enums
--
-- -   'ImageTilingControlEXT'
--
-- == New Enum Constants
--
-- -   'EXT_IMAGE_TILING_CONTROL_EXTENSION_NAME'
--
-- -   'EXT_IMAGE_TILING_CONTROL_SPEC_VERSION'
--
-- -   Extending 'Vulkan.Core10.Enums.StructureType.StructureType':
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_IMAGE_TILING_CONTROL_CREATE_INFO_EXT'
--
--     -   'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_PHYSICAL_DEVICE_IMAGE_TILING_CONTROL_FEATURES_EXT'
--
-- == Version History
--
-- -   Revision 1, 2026-06-19 (Noah Fredriks)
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
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_EXT_image_tiling_control Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_EXT_image_tiling_control  ( PhysicalDeviceImageTilingControlFeaturesEXT(..)
                                                      , ImageTilingControlCreateInfoEXT(..)
                                                      , ImageTilingControlEXT( IMAGE_TILING_CONTROL_DEFAULT_EXT
                                                                             , IMAGE_TILING_CONTROL_MIN_SIZE_EXT
                                                                             , IMAGE_TILING_CONTROL_MAX_PERFORMANCE_EXT
                                                                             , ..
                                                                             )
                                                      , EXT_IMAGE_TILING_CONTROL_SPEC_VERSION
                                                      , pattern EXT_IMAGE_TILING_CONTROL_SPEC_VERSION
                                                      , EXT_IMAGE_TILING_CONTROL_EXTENSION_NAME
                                                      , pattern EXT_IMAGE_TILING_CONTROL_EXTENSION_NAME
                                                      ) where

import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import GHC.Show (showsPrec)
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
import Data.Int (Int32)
import Foreign.Ptr (Ptr)
import GHC.Read (Read(readPrec))
import GHC.Show (Show(showsPrec))
import Data.Kind (Type)
import Vulkan.Core10.FundamentalTypes (bool32ToBool)
import Vulkan.Core10.FundamentalTypes (boolToBool32)
import Vulkan.Core10.FundamentalTypes (Bool32)
import Vulkan.Core10.Enums.StructureType (StructureType)
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_IMAGE_TILING_CONTROL_CREATE_INFO_EXT))
import Vulkan.Core10.Enums.StructureType (StructureType(STRUCTURE_TYPE_PHYSICAL_DEVICE_IMAGE_TILING_CONTROL_FEATURES_EXT))
-- | VkPhysicalDeviceImageTilingControlFeaturesEXT - Structure describing
-- features supported by VK_EXT_image_tiling_control
--
-- = Members
--
-- This structure describes the following feature:
--
-- = Description
--
-- If the 'PhysicalDeviceImageTilingControlFeaturesEXT' structure is
-- included in the @pNext@ chain of the
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.PhysicalDeviceFeatures2'
-- structure passed to
-- 'Vulkan.Core11.Promoted_From_VK_KHR_get_physical_device_properties2.getPhysicalDeviceFeatures2',
-- it is filled in to indicate whether each corresponding feature is
-- supported. If the application wishes to use a
-- 'Vulkan.Core10.Handles.Device' with any features described by
-- 'PhysicalDeviceImageTilingControlFeaturesEXT', it /must/ add an instance
-- of the structure, with the desired feature members set to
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
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_image_tiling_control VK_EXT_image_tiling_control>,
-- 'Vulkan.Core10.FundamentalTypes.Bool32',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data PhysicalDeviceImageTilingControlFeaturesEXT = PhysicalDeviceImageTilingControlFeaturesEXT
  { -- | #features-imageTilingControl# @imageTilingControl@ indicates that the
    -- implementation supports control of optimal tiling arrangements at image
    -- creation time.
    imageTilingControl :: Bool }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (PhysicalDeviceImageTilingControlFeaturesEXT)
#endif
deriving instance Show PhysicalDeviceImageTilingControlFeaturesEXT

instance ToCStruct PhysicalDeviceImageTilingControlFeaturesEXT where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p PhysicalDeviceImageTilingControlFeaturesEXT{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_IMAGE_TILING_CONTROL_FEATURES_EXT)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (imageTilingControl))
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_PHYSICAL_DEVICE_IMAGE_TILING_CONTROL_FEATURES_EXT)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr Bool32)) (boolToBool32 (zero))
    f

instance FromCStruct PhysicalDeviceImageTilingControlFeaturesEXT where
  peekCStruct p = do
    imageTilingControl <- peek @Bool32 ((p `plusPtr` 16 :: Ptr Bool32))
    pure $ PhysicalDeviceImageTilingControlFeaturesEXT
             (bool32ToBool imageTilingControl)

instance Storable PhysicalDeviceImageTilingControlFeaturesEXT where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero PhysicalDeviceImageTilingControlFeaturesEXT where
  zero = PhysicalDeviceImageTilingControlFeaturesEXT
           zero


-- | VkImageTilingControlCreateInfoEXT - Specifies additional creation
-- parameters for image tiling
--
-- == Valid Usage
--
-- -   #VUID-VkImageTilingControlCreateInfoEXT-imageTiling-12481# If
--     'ImageTilingControlCreateInfoEXT'::@imageTiling@ is not
--     'IMAGE_TILING_CONTROL_DEFAULT_EXT', the
--     <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#features-imageTilingControl imageTilingControl>
--     feature /must/ be enabled
--
-- -   #VUID-VkImageTilingControlCreateInfoEXT-imageTiling-12479# If
--     'ImageTilingControlCreateInfoEXT'::@imageTiling@ is not
--     'IMAGE_TILING_CONTROL_DEFAULT_EXT',
--     'Vulkan.Core10.Image.ImageCreateInfo'::@tiling@ /must/ not be
--     'Vulkan.Core10.Enums.ImageTiling.IMAGE_TILING_LINEAR'
--
-- == Valid Usage (Implicit)
--
-- -   #VUID-VkImageTilingControlCreateInfoEXT-sType-sType# @sType@ /must/
--     be
--     'Vulkan.Core10.Enums.StructureType.STRUCTURE_TYPE_IMAGE_TILING_CONTROL_CREATE_INFO_EXT'
--
-- -   #VUID-VkImageTilingControlCreateInfoEXT-tilingControl-parameter#
--     @tilingControl@ /must/ be a valid 'ImageTilingControlEXT' value
--
-- == Structure Chaining
--
-- [<https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#fundamentals-validusage-pNext Extends the structure>]
--
--     -   'Vulkan.Core10.Image.ImageCreateInfo'
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_image_tiling_control VK_EXT_image_tiling_control>,
-- 'ImageTilingControlEXT',
-- 'Vulkan.Core10.Enums.StructureType.StructureType'
data ImageTilingControlCreateInfoEXT = ImageTilingControlCreateInfoEXT
  { -- No documentation found for Nested "VkImageTilingControlCreateInfoEXT" "tilingControl"
    tilingControl :: ImageTilingControlEXT }
  deriving (Typeable, Eq)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (ImageTilingControlCreateInfoEXT)
#endif
deriving instance Show ImageTilingControlCreateInfoEXT

instance ToCStruct ImageTilingControlCreateInfoEXT where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p ImageTilingControlCreateInfoEXT{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_IMAGE_TILING_CONTROL_CREATE_INFO_EXT)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr ImageTilingControlEXT)) (tilingControl)
    f
  cStructSize = 24
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StructureType)) (STRUCTURE_TYPE_IMAGE_TILING_CONTROL_CREATE_INFO_EXT)
    poke ((p `plusPtr` 8 :: Ptr (Ptr ()))) (nullPtr)
    poke ((p `plusPtr` 16 :: Ptr ImageTilingControlEXT)) (zero)
    f

instance FromCStruct ImageTilingControlCreateInfoEXT where
  peekCStruct p = do
    tilingControl <- peek @ImageTilingControlEXT ((p `plusPtr` 16 :: Ptr ImageTilingControlEXT))
    pure $ ImageTilingControlCreateInfoEXT
             tilingControl

instance Storable ImageTilingControlCreateInfoEXT where
  sizeOf ~_ = 24
  alignment ~_ = 8
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero ImageTilingControlCreateInfoEXT where
  zero = ImageTilingControlCreateInfoEXT
           zero


-- | VkImageTilingControlEXT - Specifies image tiling arrangement
--
-- = Description
--
-- -   'IMAGE_TILING_CONTROL_DEFAULT_EXT' specifies that the image tiling
--     arrangement balances memory size requirements and memory access
--     performance. It is the same selection as with the
--     'ImageTilingControlCreateInfoEXT' structure omitted from the @pNext@
--     chain of 'Vulkan.Core10.Image.ImageCreateInfo'.
--
-- -   'IMAGE_TILING_CONTROL_MIN_SIZE_EXT' specifies that the image tiling
--     arrangement minimizes memory size requirements with reduced
--     consideration for memory access performance.
--
-- -   'IMAGE_TILING_CONTROL_MAX_PERFORMANCE_EXT' specifies that the image
--     tiling arrangement maximizes memory access performance with reduced
--     consideration for increases in memory size requirements.
--
-- These enumeration values only select the preferred tiling arrangement
-- out of the subset that the implementation supports, which is dependent
-- on the other image creation parameters.
--
-- There are cases where multiple enumeration values will result in the
-- same tiling arrangement, especially for images with extents that are
-- multiples of optimal tiling block sizes. For these cases, no tradeoff
-- exists for the image.
--
-- The memory size requirements of the image are less than or equal when
-- using 'IMAGE_TILING_CONTROL_MIN_SIZE_EXT'. However, there are no
-- performance guarantees when using
-- 'IMAGE_TILING_CONTROL_MAX_PERFORMANCE_EXT' as image access times are
-- dependent on other variables such as the shader access pattern.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_image_tiling_control VK_EXT_image_tiling_control>,
-- 'ImageTilingControlCreateInfoEXT'
newtype ImageTilingControlEXT = ImageTilingControlEXT Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "VkImageTilingControlEXT" "VK_IMAGE_TILING_CONTROL_DEFAULT_EXT"
pattern IMAGE_TILING_CONTROL_DEFAULT_EXT = ImageTilingControlEXT 0

-- No documentation found for Nested "VkImageTilingControlEXT" "VK_IMAGE_TILING_CONTROL_MIN_SIZE_EXT"
pattern IMAGE_TILING_CONTROL_MIN_SIZE_EXT = ImageTilingControlEXT 1

-- No documentation found for Nested "VkImageTilingControlEXT" "VK_IMAGE_TILING_CONTROL_MAX_PERFORMANCE_EXT"
pattern IMAGE_TILING_CONTROL_MAX_PERFORMANCE_EXT = ImageTilingControlEXT 2

{-# COMPLETE
  IMAGE_TILING_CONTROL_DEFAULT_EXT
  , IMAGE_TILING_CONTROL_MIN_SIZE_EXT
  , IMAGE_TILING_CONTROL_MAX_PERFORMANCE_EXT ::
    ImageTilingControlEXT
  #-}

conNameImageTilingControlEXT :: String
conNameImageTilingControlEXT = "ImageTilingControlEXT"

enumPrefixImageTilingControlEXT :: String
enumPrefixImageTilingControlEXT = "IMAGE_TILING_CONTROL_"

showTableImageTilingControlEXT :: [(ImageTilingControlEXT, String)]
showTableImageTilingControlEXT =
  [
    ( IMAGE_TILING_CONTROL_DEFAULT_EXT
    , "DEFAULT_EXT"
    )
  ,
    ( IMAGE_TILING_CONTROL_MIN_SIZE_EXT
    , "MIN_SIZE_EXT"
    )
  ,
    ( IMAGE_TILING_CONTROL_MAX_PERFORMANCE_EXT
    , "MAX_PERFORMANCE_EXT"
    )
  ]

instance Show ImageTilingControlEXT where
  showsPrec =
    enumShowsPrec
      enumPrefixImageTilingControlEXT
      showTableImageTilingControlEXT
      conNameImageTilingControlEXT
      (\(ImageTilingControlEXT x) -> x)
      (showsPrec 11)

instance Read ImageTilingControlEXT where
  readPrec =
    enumReadPrec
      enumPrefixImageTilingControlEXT
      showTableImageTilingControlEXT
      conNameImageTilingControlEXT
      ImageTilingControlEXT

type EXT_IMAGE_TILING_CONTROL_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_EXT_IMAGE_TILING_CONTROL_SPEC_VERSION"
pattern EXT_IMAGE_TILING_CONTROL_SPEC_VERSION :: forall a . Integral a => a
pattern EXT_IMAGE_TILING_CONTROL_SPEC_VERSION = 1


type EXT_IMAGE_TILING_CONTROL_EXTENSION_NAME = "VK_EXT_image_tiling_control"

-- No documentation found for TopLevel "VK_EXT_IMAGE_TILING_CONTROL_EXTENSION_NAME"
pattern EXT_IMAGE_TILING_CONTROL_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern EXT_IMAGE_TILING_CONTROL_EXTENSION_NAME = "VK_EXT_image_tiling_control"

