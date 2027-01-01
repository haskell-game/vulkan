{-# language CPP #-}
-- No documentation found for Chapter "Space"
module OpenXR.Core10.Space  ( SpaceLocation
                            , SpaceVelocity
                            , ActionSpaceCreateInfo
                            , ReferenceSpaceCreateInfo
                            ) where

import OpenXR.CStruct (FromCStruct)
import OpenXR.CStruct (ToCStruct)
import Data.Kind (Type)
import {-# SOURCE #-} OpenXR.CStruct.Extends (Chain)
import {-# SOURCE #-} OpenXR.CStruct.Extends (Extendss)
import {-# SOURCE #-} OpenXR.CStruct.Extends (PeekChain)
import {-# SOURCE #-} OpenXR.CStruct.Extends (PokeChain)
type role SpaceLocation nominal
data SpaceLocation (es :: [Type])

instance ( Extendss SpaceLocation es
         , PokeChain es ) => ToCStruct (SpaceLocation es)
instance Show (Chain es) => Show (SpaceLocation es)

instance ( Extendss SpaceLocation es
         , PeekChain es ) => FromCStruct (SpaceLocation es)


data SpaceVelocity

instance ToCStruct SpaceVelocity
instance Show SpaceVelocity

instance FromCStruct SpaceVelocity


data ActionSpaceCreateInfo

instance ToCStruct ActionSpaceCreateInfo
instance Show ActionSpaceCreateInfo

instance FromCStruct ActionSpaceCreateInfo


data ReferenceSpaceCreateInfo

instance ToCStruct ReferenceSpaceCreateInfo
instance Show ReferenceSpaceCreateInfo

instance FromCStruct ReferenceSpaceCreateInfo

