{-# language CPP #-}
-- No documentation found for Chapter "Pass"
module Vulkan.Core10.Pass  ( FramebufferCreateInfo
                           , RenderPassCreateInfo
                           ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)
import {-# SOURCE #-} Vulkan.CStruct.Extends (Chain)
import {-# SOURCE #-} Vulkan.CStruct.Extends (Extendss)
import {-# SOURCE #-} Vulkan.CStruct.Extends (PeekChain)
import {-# SOURCE #-} Vulkan.CStruct.Extends (PokeChain)
type role FramebufferCreateInfo nominal
data FramebufferCreateInfo (es :: [Type])

instance ( Extendss FramebufferCreateInfo es
         , PokeChain es ) => ToCStruct (FramebufferCreateInfo es)
instance Show (Chain es) => Show (FramebufferCreateInfo es)

instance ( Extendss FramebufferCreateInfo es
         , PeekChain es ) => FromCStruct (FramebufferCreateInfo es)


type role RenderPassCreateInfo nominal
data RenderPassCreateInfo (es :: [Type])

instance ( Extendss RenderPassCreateInfo es
         , PokeChain es ) => ToCStruct (RenderPassCreateInfo es)
instance Show (Chain es) => Show (RenderPassCreateInfo es)

instance ( Extendss RenderPassCreateInfo es
         , PeekChain es ) => FromCStruct (RenderPassCreateInfo es)

