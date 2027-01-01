{-# LANGUAGE CPP #-}

module Render.SpecInfo where

import           Algebra.Graph.Relation
import           Algebra.Graph.ToGraph
import           CType
import qualified Data.HashMap.Strict           as Map
import qualified Data.HashSet                  as Set
import           Error
import           Polysemy
import           Polysemy.Input
import           Relude                  hiding ( Handle, first )

import           Data.List.Extra                ( nubOrd )
import qualified Data.Vector                   as V
import           Render.Element
import           Spec.Package
import           Spec.Types

type HasSpecInfo r = Member (Input SpecInfo) r

type SizeMap = CType -> Maybe (Int, Int)

-- TODO: Rename to HeaderInfo
data SpecInfo = SpecInfo
  { siIsUnion                   :: CName -> Maybe Union
  , siIsStruct                  :: CName -> Maybe Struct
  , siIsHandle                  :: CName -> Maybe Handle
  , siIsCommand                 :: CName -> Maybe Command
  , siIsDisabledCommand         :: CName -> Maybe Command
  , siIsEnum                    :: CName -> Maybe Enum'
  , siContainsUnion             :: CName -> [Union]
  , siTypeSize                  :: SizeMap
  , siAppearsInPositivePosition :: CName -> Bool
  , siAppearsInNegativePosition :: CName -> Bool
  , siGetAliases                :: CName -> [CName]
  , siExtensionType             :: Text -> Maybe ExtensionType
  , siExtensionDeps             :: Text -> [Text]
  , siPackage                   :: CName -> Maybe Text
  }

instance Semigroup SpecInfo where
  s1 <> s2 = SpecInfo
    { siIsUnion                   = first siIsUnion
    , siIsStruct                  = first siIsStruct
    , siIsHandle                  = first siIsHandle
    , siIsCommand                 = first siIsCommand
    , siIsDisabledCommand         = first siIsDisabledCommand
    , siIsEnum                    = first siIsEnum
    , siContainsUnion             = applyBoth siContainsUnion (liftA2 (<>))
    , siTypeSize                  = first siTypeSize
    , siAppearsInPositivePosition = applyBoth siAppearsInPositivePosition
                                              (liftA2 (||))
    , siAppearsInNegativePosition = applyBoth siAppearsInNegativePosition
                                              (liftA2 (||))
    , siGetAliases                = applyBoth siGetAliases (liftA2 (<>))
    , siExtensionType             = first siExtensionType
    , siExtensionDeps             = applyBoth siExtensionDeps (liftA2 (<>))
    , siPackage                   = first siPackage
    }
   where
    first :: (SpecInfo -> (a -> Maybe b)) -> a -> Maybe b
    first f = applyBoth f (liftA2 (<|>))
    applyBoth :: (SpecInfo -> a) -> (a -> a -> b) -> b
    applyBoth f x = x (f s1) (f s2)

instance Monoid SpecInfo where
  mempty = SpecInfo (const Nothing)
                    (const Nothing)
                    (const Nothing)
                    (const Nothing)
                    (const Nothing)
                    (const Nothing)
                    (const [])
                    (const Nothing)
                    (const False)
                    (const False)
                    (const [])
                    (const Nothing)
                    (const [])
                    (const Nothing)

specSpecInfo :: Spec t -> (CType -> Maybe (Int, Int)) -> SpecInfo
specSpecInfo Spec {..} siTypeSize =
  let
    mkLookup n f =
      let m = Map.fromList [ (n s, s) | s <- toList f ]
      in  (`Map.lookup` m) . resolveAlias
    siIsUnion   = mkLookup sName specUnions
    siIsStruct  = mkLookup sName specStructs
    siIsHandle  = mkLookup hName specHandles
    siIsCommand = mkLookup cName specCommands
    siIsDisabledCommand =
      let disabledCommandNames = Set.fromList
            [ c
            | Extension {..} <- toList specDisabledExtensions
            , Require {..}   <- toList exRequires
            , c              <- toList rCommandNames
            ]
      in  \n -> if Set.member n disabledCommandNames
            then siIsCommand n
            else Nothing
    siIsEnum = mkLookup eName specEnums
    typeParentRelation =
      edges
        $  [ (t, sName)
           | Struct {..} <- toList specStructs
           , m           <- toList (smType <$> sMembers)
           , t           <- getAllTypeNames m
           ]
        <> [ (t, sName)
           | Struct {..} <- toList specUnions
           , m           <- toList (smType <$> sMembers)
           , t           <- getAllTypeNames m
           ]
    containsUnionMap = Map.fromListWith
      (<>)
      [ (t, [u])
      | u <- toList specUnions
#if MIN_VERSION_algebraic_graphs(0,7,0)
      , t <- reachable typeParentRelation (sName u)
#else
      , t <- reachable (sName u) typeParentRelation
#endif
      ]
    siContainsUnion = fromMaybe mempty . (`Map.lookup` containsUnionMap)
    aliasMap =
      Map.fromList [ (aName, aTarget) | Alias {..} <- toList specAliases ]
    -- TODO: Handle alias cycles!
    resolveAlias :: CName -> CName
    resolveAlias n = maybe n resolveAlias (Map.lookup n aliasMap)
    negativeTypes = Set.fromList
      [ t
      | Command {..}   <- toList specCommands
      , Parameter {..} <- toList cParameters
      , t              <- getAllTypeNames pType
      ]
    positiveTypes = Set.fromList
      [ t
      | Command {..} <- toList specCommands
      , t            <- getAllTypeNames cReturnType
      ]
    siAppearsInNegativePosition = (`Set.member` negativeTypes)
    siAppearsInPositivePosition = (`Set.member` positiveTypes)
    siGetAliases :: CName -> [CName]
    siGetAliases =
      let reverseAliasMap = Map.fromListWith
            (<>)
            [ (aTarget, [aName]) | Alias {..} <- toList specAliases ]
          go n = do
            a <- Map.lookupDefault [] n reverseAliasMap
            a : go a
      in  go
    siExtensionType =
      let exMap = Map.fromList
            $  [ (exName, exType) | Extension {..} <- toList specExtensions ]
            <> [ (exName, exType) | Extension {..} <- toList specDisabledExtensions ]
      in  (`Map.lookup` exMap)
    siExtensionDeps =
      let
        depMap = Map.fromList
          [ (exName, V.toList exDependencies)
          | Extension {..} <- toList specExtensions
          ]
        close n =
          let immediateDeps = fromMaybe mempty (Map.lookup n depMap)
          in  concat (immediateDeps : (close <$> immediateDeps))
      in
        nubOrd . close
    requiredNames =
      concatMap (\Require {..} -> toList rTypeNames <> toList rCommandNames)
    coreNames = Set.fromList
      (  concat [ requiredNames fRequires | Feature {..} <- toList specFeatures ]
      <> concat
           [ requiredNames exRequires
           | Extension {..} <- toList specExtensions
           , isNothing (extensionPackage exName)
           ]
      )
    packageNames = Map.fromList
      (  [ (n, owner)
         | Extension {..} <- toList specExtensions
         , Just owner     <- pure (extensionPackage exName)
         , n              <- requiredNames exRequires
         , not (n `Set.member` coreNames)
         ]
      <> [ (n, pkgName videoPackage)
         | VideoHeader {..} <- toList specVideoHeaders
         , n                <- requiredNames vhRequires
         ]
      )
    siPackage = (`Map.lookup` packageNames)
  in
    SpecInfo { .. }

withSpecInfo
  :: HasRenderParams r
  => Spec t
  -> (CType -> Maybe (Int, Int))
  -> Sem (Input SpecInfo ': r) a
  -> Sem r a
withSpecInfo spec typeSize r =
  let si = specSpecInfo spec typeSize in runInputConst si r

getPackage :: HasSpecInfo r => CName -> Sem r (Maybe Text)
getPackage t = ($ t) <$> inputs siPackage

isVisibleFrom :: HasSpecInfo r => CName -> CName -> Sem r Bool
isVisibleFrom from n = do
  fromPackage <- getPackage from
  getPackage n <&> \case
    Nothing -> True
    package -> package == fromPackage

getStruct :: HasSpecInfo r => CName -> Sem r (Maybe Struct)
getStruct t = ($ t) <$> inputs siIsStruct

getUnion :: HasSpecInfo r => CName -> Sem r (Maybe Union)
getUnion t = ($ t) <$> inputs siIsUnion

containsUnion :: HasSpecInfo r => CName -> Sem r [Union]
containsUnion t = ($ t) <$> inputs siContainsUnion

getHandle :: HasSpecInfo r => CName -> Sem r (Maybe Handle)
getHandle t = ($ t) <$> inputs siIsHandle

getCommand :: HasSpecInfo r => CName -> Sem r (Maybe Command)
getCommand t = ($ t) <$> inputs siIsCommand

getDisabledCommand :: HasSpecInfo r => CName -> Sem r (Maybe Command)
getDisabledCommand t = ($ t) <$> inputs siIsDisabledCommand

getTypeSize :: (HasErr r, HasSpecInfo r) => CType -> Sem r (Int, Int)
getTypeSize t = do
  typeSize <- inputs siTypeSize
  let arraySize = \case
        Array qualifier count element -> do
          (elements   , _        ) <- typeSize (Array qualifier count Char)
          (elementSize, alignment) <- typeSize element
          pure (elements * elementSize, alignment)
        _ -> Nothing
  note ("Unable to get size for " <> show t) (typeSize t <|> arraySize t)

appearsInPositivePosition :: HasSpecInfo r => CName -> Sem r Bool
appearsInPositivePosition s = ($ s) <$> inputs siAppearsInPositivePosition

appearsInNegativePosition :: HasSpecInfo r => CName -> Sem r Bool
appearsInNegativePosition s = ($ s) <$> inputs siAppearsInNegativePosition

getAliases :: HasSpecInfo r => CName -> Sem r [CName]
getAliases s = ($ s) <$> inputs siGetAliases
