{-# language CPP #-}
-- No documentation found for Chapter "ChromaLocation"
module Vulkan.Core11.Enums.ChromaLocation  (ChromaLocation( CHROMA_LOCATION_COSITED_EVEN
                                                          , CHROMA_LOCATION_MIDPOINT
                                                          , ..
                                                          )) where

import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import GHC.Show (showsPrec)
import Vulkan.Zero (Zero)
import Foreign.Storable (Storable)
import Data.Int (Int32)
import GHC.Read (Read(readPrec))
import GHC.Show (Show(showsPrec))

-- | VkChromaLocation - Position of downsampled chroma samples
--
-- = Description
--
-- -   'CHROMA_LOCATION_COSITED_EVEN' specifies that downsampled chroma
--     samples are aligned with luma samples with even coordinates.
--
-- -   'CHROMA_LOCATION_MIDPOINT' specifies that downsampled chroma samples
--     are located half way between each even luma sample and the nearest
--     higher odd luma sample.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_sampler_ycbcr_conversion VK_KHR_sampler_ycbcr_conversion>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_VERSION_1_1 VK_VERSION_1_1>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkAndroidHardwareBufferFormatProperties2ANDROID VkAndroidHardwareBufferFormatProperties2ANDROID>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkAndroidHardwareBufferFormatPropertiesANDROID VkAndroidHardwareBufferFormatPropertiesANDROID>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkBufferCollectionPropertiesFUCHSIA VkBufferCollectionPropertiesFUCHSIA>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkNativeBufferFormatPropertiesOHOS VkNativeBufferFormatPropertiesOHOS>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkPhysicalDeviceExternalFormatResolvePropertiesANDROID VkPhysicalDeviceExternalFormatResolvePropertiesANDROID>,
-- 'Vulkan.Core11.Promoted_From_VK_KHR_sampler_ycbcr_conversion.SamplerYcbcrConversionCreateInfo',
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkScreenBufferFormatPropertiesQNX VkScreenBufferFormatPropertiesQNX>
newtype ChromaLocation = ChromaLocation Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "VkChromaLocation" "VK_CHROMA_LOCATION_COSITED_EVEN"
pattern CHROMA_LOCATION_COSITED_EVEN = ChromaLocation 0

-- No documentation found for Nested "VkChromaLocation" "VK_CHROMA_LOCATION_MIDPOINT"
pattern CHROMA_LOCATION_MIDPOINT = ChromaLocation 1

{-# COMPLETE
  CHROMA_LOCATION_COSITED_EVEN
  , CHROMA_LOCATION_MIDPOINT ::
    ChromaLocation
  #-}

conNameChromaLocation :: String
conNameChromaLocation = "ChromaLocation"

enumPrefixChromaLocation :: String
enumPrefixChromaLocation = "CHROMA_LOCATION_"

showTableChromaLocation :: [(ChromaLocation, String)]
showTableChromaLocation =
  [ (CHROMA_LOCATION_COSITED_EVEN, "COSITED_EVEN")
  , (CHROMA_LOCATION_MIDPOINT, "MIDPOINT")
  ]

instance Show ChromaLocation where
  showsPrec =
    enumShowsPrec
      enumPrefixChromaLocation
      showTableChromaLocation
      conNameChromaLocation
      (\(ChromaLocation x) -> x)
      (showsPrec 11)

instance Read ChromaLocation where
  readPrec =
    enumReadPrec
      enumPrefixChromaLocation
      showTableChromaLocation
      conNameChromaLocation
      ChromaLocation
