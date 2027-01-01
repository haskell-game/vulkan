module Render.Aggregate where

import           Data.List.Extra                ( (\\)
                                                , inits
                                                , nubOrd
                                                )
import qualified Data.Map                      as Map
import           Data.Text                      ( Text
                                                , intercalate
                                                , splitOn
                                                )
import           Data.Vector                    ( Vector )
import qualified Data.Vector                   as V
import           Polysemy
import           Prelude

import           Data.Maybe                     ( isJust
                                                , isNothing
                                                )
import           Render.Element
import           Spec.Package
import           Write.Segment

mergeElements
  :: HasRenderParams r
  => (ModName -> Maybe Text)
  -> [(ModName, Vector RenderElement)]
  -> Sem r [Segment ModName RenderElement]
mergeElements package ss = do
  mods <- noAggregateModules
  let unpackedSegments = [ (m, rs) | (m, rs) <- ss, not (V.null rs) ] -- Don't write empty segments
      initialModNames  = nubOrd . fmap fst $ unpackedSegments
      allModNames      = nubOrd
        [ ancestorOrSelf
        | m              <- initialModNames
        , -- tail for (ModName "")
          ancestorOrSelf <-
          fmap (ModName . intercalate ".")
          . tail
          . inits
          . splitOn "."
          . unModName
          $ m
        ]

      packageModNames = nubOrd [ m | m <- initialModNames, isJust (package m) ]

      allReexportedModNames = allModNames \\ mods
      aggregates            = makeAggregateRenderElements
        aggregateParent
        (  filter (isNothing . package) allReexportedModNames
        <> (packageModNames \\ mods)
        )

      aggregateParent m = case package m of
        Just p | package (parentModule m) /= Just p ->
          ModName (rootModule m <> "." <> p)
        _ -> parentModule m

      parentModule = ModName . intercalate "." . init . splitOn "." . unModName
      rootModule   = head . splitOn "." . unModName

      -- Merge segments with the same module
      segments =
        fmap (uncurry Segment)
          . Map.toList
          . Map.fromListWith (<>)
          $ (unpackedSegments <> (fmap V.singleton <$> aggregates))
  pure segments

makeAggregateRenderElements
  :: (ModName -> ModName) -> [ModName] -> [(ModName, RenderElement)]
makeAggregateRenderElements parentOf ms =
  [ (parentOf m, re)
  | m <- ms
  , let re = run . genRe "aggregate" $ tellReexportMod m
  ]

noAggregateModules :: HasRenderParams r => Sem r [ModName]
noAggregateModules = traverse
  mkModuleName
  (  [ ["CStruct", "Utils"]
     , ["CStruct", "Extends"]
     , ["Dynamic"]
     , ["Exception"]
     , []
     ]
  <> [ [pkgName, "Dynamic"] | Package {..} <- splitPackages ]
  )
