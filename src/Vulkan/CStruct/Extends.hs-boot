{-# language CPP #-}
-- No documentation found for Chapter "Extends"
module Vulkan.CStruct.Extends  ( Extendss
                               , PeekChain
                               , PokeChain
                               , Chain
                               , BaseOutStructure
                               ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Constraint)
import Data.Kind (Type)

class PeekChain (xs :: [Type])
class PokeChain (xs :: [Type])
class Extends (p :: [Type] -> Type) (x :: Type)
type family Extendss (p :: [Type] -> Type) (xs :: [Type]) :: Constraint where
  Extendss p '[]      = ()
  Extendss p (x : xs) = (Extends p x, Extendss p xs)
type family Chain (xs :: [Type]) = (r :: Type) | r -> xs where
  Chain '[]    = ()
  Chain (x:xs) = (x, Chain xs)


data BaseOutStructure

instance ToCStruct BaseOutStructure
instance Show BaseOutStructure

instance FromCStruct BaseOutStructure

