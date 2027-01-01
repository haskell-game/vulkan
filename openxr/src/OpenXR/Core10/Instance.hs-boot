{-# language CPP #-}
-- No documentation found for Chapter "Instance"
module OpenXR.Core10.Instance  ( InstanceCreateInfo
                               , EventDataBuffer
                               , InstanceProperties
                               ) where

import OpenXR.CStruct (FromCStruct)
import OpenXR.CStruct (ToCStruct)
import Data.Kind (Type)
import {-# SOURCE #-} OpenXR.CStruct.Extends (Chain)
import {-# SOURCE #-} OpenXR.CStruct.Extends (Extendss)
import {-# SOURCE #-} OpenXR.CStruct.Extends (PeekChain)
import {-# SOURCE #-} OpenXR.CStruct.Extends (PokeChain)
type role InstanceCreateInfo nominal
data InstanceCreateInfo (es :: [Type])

instance ( Extendss InstanceCreateInfo es
         , PokeChain es ) => ToCStruct (InstanceCreateInfo es)
instance Show (Chain es) => Show (InstanceCreateInfo es)

instance ( Extendss InstanceCreateInfo es
         , PeekChain es ) => FromCStruct (InstanceCreateInfo es)


data EventDataBuffer

instance ToCStruct EventDataBuffer
instance Show EventDataBuffer

instance FromCStruct EventDataBuffer


data InstanceProperties

instance ToCStruct InstanceProperties
instance Show InstanceProperties

instance FromCStruct InstanceProperties

