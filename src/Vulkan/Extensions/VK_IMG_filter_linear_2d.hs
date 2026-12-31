{-# language CPP #-}
-- | = Name
--
-- VK_IMG_filter_linear_2d - device extension
--
-- = VK_IMG_filter_linear_2d
--
-- [__Name String__]
--     @VK_IMG_filter_linear_2d@
--
-- [__Extension Type__]
--     Device extension
--
-- [__Registered Extension Number__]
--     601
--
-- [__Revision__]
--     1
--
-- [__Ratification Status__]
--     Not ratified
--
-- [__Extension and Version Dependencies__]
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#VK_KHR_format_feature_flags2 VK_KHR_format_feature_flags2>
--     or
--     <https://www.khronos.org/registry/vulkan/specs/1.2-extensions/html/vkspec.html#versions-1.3 Vulkan Version 1.3>
--
-- [__Contact__]
--
--     -   Jarred Davies
--
-- == Other Extension Metadata
--
-- [__Last Modified Date__]
--     2026-05-22
--
-- [__IP Status__]
--     No known IP claims.
--
-- [__Contributors__]
--
--     -   Jarred Davies, Imagination
--
-- == Description
--
-- This extension introduces
-- 'Vulkan.Core13.Enums.FormatFeatureFlags2.FORMAT_FEATURE_2_SAMPLED_IMAGE_FILTER_LINEAR_2D_BIT_IMG',
-- which indicates that a format supports the behavior of
-- 'Vulkan.Core13.Enums.FormatFeatureFlags2.FORMAT_FEATURE_2_SAMPLED_IMAGE_FILTER_LINEAR_BIT'
-- but only for 1D and 2D image types.
--
-- == New Enum Constants
--
-- -   'IMG_FILTER_LINEAR_2D_EXTENSION_NAME'
--
-- -   'IMG_FILTER_LINEAR_2D_SPEC_VERSION'
--
-- -   Extending
--     'Vulkan.Core13.Enums.FormatFeatureFlags2.FormatFeatureFlagBits2':
--
--     -   'Vulkan.Core13.Enums.FormatFeatureFlags2.FORMAT_FEATURE_2_SAMPLED_IMAGE_FILTER_LINEAR_2D_BIT_IMG'
--
-- == Issues
--
-- None.
--
-- == Version History
--
-- -   Revision 1, 2026-05-22 (Jarred Davies)
--
--     -   Initial version
--
-- == See Also
--
-- No cross-references are available
--
-- == Document Notes
--
-- For more information, see the
-- <https://registry.khronos.org/vulkan/specs/latest/html/vkspec.html#VK_IMG_filter_linear_2d Vulkan Specification>.
--
-- This page is a generated document. Fixes and changes should be made to
-- the generator scripts, not directly.
module Vulkan.Extensions.VK_IMG_filter_linear_2d  ( IMG_FILTER_LINEAR_2D_SPEC_VERSION
                                                  , pattern IMG_FILTER_LINEAR_2D_SPEC_VERSION
                                                  , IMG_FILTER_LINEAR_2D_EXTENSION_NAME
                                                  , pattern IMG_FILTER_LINEAR_2D_EXTENSION_NAME
                                                  ) where

import Data.String (IsString)

type IMG_FILTER_LINEAR_2D_SPEC_VERSION = 1

-- No documentation found for TopLevel "VK_IMG_FILTER_LINEAR_2D_SPEC_VERSION"
pattern IMG_FILTER_LINEAR_2D_SPEC_VERSION :: forall a . Integral a => a
pattern IMG_FILTER_LINEAR_2D_SPEC_VERSION = 1


type IMG_FILTER_LINEAR_2D_EXTENSION_NAME = "VK_IMG_filter_linear_2d"

-- No documentation found for TopLevel "VK_IMG_FILTER_LINEAR_2D_EXTENSION_NAME"
pattern IMG_FILTER_LINEAR_2D_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern IMG_FILTER_LINEAR_2D_EXTENSION_NAME = "VK_IMG_filter_linear_2d"

