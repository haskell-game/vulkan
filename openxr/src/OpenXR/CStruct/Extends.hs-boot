{-# language CPP #-}
-- No documentation found for Chapter "Extends"
module OpenXR.CStruct.Extends  ( Extendss
                               , PeekChain
                               , PokeChain
                               , Chain
                               ) where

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

