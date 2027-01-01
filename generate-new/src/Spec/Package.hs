module Spec.Package where

import qualified Data.Text                     as T
import           Relude

data Package = Package
  { pkgName          :: Text
  , pkgOwnsExtension :: Text -> Bool
  }

videoPackage :: Package
videoPackage = Package "Video" ("VK_KHR_video_" `T.isPrefixOf`)

splitPackages :: [Package]
splitPackages = [videoPackage]

extensionPackage :: Text -> Maybe Text
extensionPackage ext = pkgName <$> find (`pkgOwnsExtension` ext) splitPackages
