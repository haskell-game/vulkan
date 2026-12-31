{-# language CPP #-}
-- No documentation found for Chapter "PrivateDataSlotCreateFlagBits"
module Vulkan.Core13.Enums.PrivateDataSlotCreateFlagBits  ( PrivateDataSlotCreateFlags
                                                          , PrivateDataSlotCreateFlagBits(..)
                                                          ) where

import Data.Bits (Bits)
import Data.Bits (FiniteBits)
import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import GHC.Show (showString)
import Numeric (showHex)
import Vulkan.Zero (Zero)
import Foreign.Storable (Storable)
import GHC.Read (Read(readPrec))
import GHC.Show (Show(showsPrec))
import Vulkan.Core10.FundamentalTypes (Flags)
type PrivateDataSlotCreateFlags = PrivateDataSlotCreateFlagBits

-- | VkPrivateDataSlotCreateFlagBits - Bitmask specifying additional
-- parameters of a private data slot
--
-- = Description
--
-- -   <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VkPrivateDataSlotCreateFlagBitsEXT VK_PRIVATE_DATA_SLOT_CREATE_BASE_OBJECT_HANDLE_BIT_NV>
--     specifies that calling
--     'Vulkan.Core13.Promoted_From_VK_EXT_private_data.getPrivateData'
--     with this slot will return the implementation’s base handle for the
--     object rather than any previously set private data.
--     'Vulkan.Core13.Promoted_From_VK_EXT_private_data.setPrivateData'
--     /must/ not be called with a slot created with this flag.
--
-- = See Also
--
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_EXT_private_data VK_EXT_private_data>,
-- <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_VERSION_1_3 VK_VERSION_1_3>,
-- 'PrivateDataSlotCreateFlags'
newtype PrivateDataSlotCreateFlagBits = PrivateDataSlotCreateFlagBits Flags
  deriving newtype (Eq, Ord, Storable, Zero, Bits, FiniteBits)

conNamePrivateDataSlotCreateFlagBits :: String
conNamePrivateDataSlotCreateFlagBits = "PrivateDataSlotCreateFlagBits"

enumPrefixPrivateDataSlotCreateFlagBits :: String
enumPrefixPrivateDataSlotCreateFlagBits = ""

showTablePrivateDataSlotCreateFlagBits :: [(PrivateDataSlotCreateFlagBits, String)]
showTablePrivateDataSlotCreateFlagBits = []

instance Show PrivateDataSlotCreateFlagBits where
  showsPrec =
    enumShowsPrec
      enumPrefixPrivateDataSlotCreateFlagBits
      showTablePrivateDataSlotCreateFlagBits
      conNamePrivateDataSlotCreateFlagBits
      (\(PrivateDataSlotCreateFlagBits x) -> x)
      (\x -> showString "0x" . showHex x)

instance Read PrivateDataSlotCreateFlagBits where
  readPrec =
    enumReadPrec
      enumPrefixPrivateDataSlotCreateFlagBits
      showTablePrivateDataSlotCreateFlagBits
      conNamePrivateDataSlotCreateFlagBits
      PrivateDataSlotCreateFlagBits
