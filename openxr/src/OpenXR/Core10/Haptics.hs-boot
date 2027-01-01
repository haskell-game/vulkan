{-# language CPP #-}
-- No documentation found for Chapter "Haptics"
module OpenXR.Core10.Haptics  ( HapticBaseHeader
                              , HapticActionInfo
                              ) where

import OpenXR.CStruct (FromCStruct)
import OpenXR.CStruct (ToCStruct)
import Data.Kind (Type)

data HapticBaseHeader

instance ToCStruct HapticBaseHeader
instance Show HapticBaseHeader

instance FromCStruct HapticBaseHeader


data HapticActionInfo

instance ToCStruct HapticActionInfo
instance Show HapticActionInfo

instance FromCStruct HapticActionInfo

