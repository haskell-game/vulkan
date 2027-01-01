{-# language CPP #-}
-- No documentation found for Chapter "Dependencies"
module Vulkan.Video.Dependencies  ( videoExtensionDependencies
                                  , videoExtensionCoreRequirement
                                  ) where

import Data.Word (Word32)
import Data.ByteString (ByteString)
import Vulkan.NamedType ((:::))
import Vulkan.Core10 (pattern API_VERSION_1_0)
-- | The set of other extensions required to use this extension
videoExtensionDependencies :: ("extensionName" ::: ByteString) -> [ByteString]
videoExtensionDependencies = \case
  _ -> []

-- | The minimum required API version to use this extension
videoExtensionCoreRequirement :: ("extensionName" ::: ByteString) -> Word32
videoExtensionCoreRequirement = \case
  _ -> API_VERSION_1_0
