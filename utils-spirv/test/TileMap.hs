module TileMap (tileMap) where

import Data.Word (Word32)
import Geomancy.Tile (Tile)
import Language.Haskell.TH (Name, TyLit (NumTyLit), Type (AppT, ConT, LitT))
import Numeric.Half (Half)

import Vulkan.Utils.SpirV.Types (MemberShape (..), NumericType (..), ScalarType (..), TypeMap, geomancyTypeMap)

tileMap :: TypeMap
tileMap = \case
  NumericType STFloat (ShVector 4) [height, columns] -> Just (tile (4 * columns) height ''Float)
  NumericType STHalf (ShVector 4) [height, columns] -> Just (tile (4 * columns) height ''Half)
  other -> geomancyTypeMap other

tile :: Word32 -> Word32 -> Name -> Type
tile width height scalar = ConT ''Tile `AppT` nat width `AppT` nat height `AppT` ConT scalar
  where
    nat = LitT . NumTyLit . fromIntegral
