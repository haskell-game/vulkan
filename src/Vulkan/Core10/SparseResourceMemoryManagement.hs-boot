{-# language CPP #-}
-- No documentation found for Chapter "SparseResourceMemoryManagement"
module Vulkan.Core10.SparseResourceMemoryManagement  ( BindSparseInfo
                                                     , ImageSubresource
                                                     , SparseImageFormatProperties
                                                     , SparseImageMemoryRequirements
                                                     ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)
import {-# SOURCE #-} Vulkan.CStruct.Extends (Chain)
import {-# SOURCE #-} Vulkan.CStruct.Extends (Extendss)
import {-# SOURCE #-} Vulkan.CStruct.Extends (PeekChain)
import {-# SOURCE #-} Vulkan.CStruct.Extends (PokeChain)
type role BindSparseInfo nominal
data BindSparseInfo (es :: [Type])

instance ( Extendss BindSparseInfo es
         , PokeChain es ) => ToCStruct (BindSparseInfo es)
instance Show (Chain es) => Show (BindSparseInfo es)

instance ( Extendss BindSparseInfo es
         , PeekChain es ) => FromCStruct (BindSparseInfo es)


data ImageSubresource

instance ToCStruct ImageSubresource
instance Show ImageSubresource

instance FromCStruct ImageSubresource


data SparseImageFormatProperties

instance ToCStruct SparseImageFormatProperties
instance Show SparseImageFormatProperties

instance FromCStruct SparseImageFormatProperties


data SparseImageMemoryRequirements

instance ToCStruct SparseImageMemoryRequirements
instance Show SparseImageMemoryRequirements

instance FromCStruct SparseImageMemoryRequirements

