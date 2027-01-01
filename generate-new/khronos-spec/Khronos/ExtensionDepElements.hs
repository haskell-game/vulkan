{-# LANGUAGE QuasiQuotes #-}

module Khronos.ExtensionDepElements
  ( renderExtensionDepElements
  ) where

import           Prettyprinter
import qualified Data.Text.Extra               as T
import           Data.Traversable
import           Data.Vector                    ( Vector )
import qualified Data.Vector                   as V
import           Error
import           Haskell                        ( HName(..)
                                                , renderType
                                                )
import           Khronos.Utils
import           Polysemy.Input
import           Relude
import           Render.Element
import           Render.SpecInfo
import           Render.Type                    ( cToHsType )
import           Render.Type.Preserve           ( Preserve(DoNotPreserve) )
import           Spec.Package
import           Spec.Types

renderExtensionDepElements
  :: (HasErr r, HasRenderParams r, HasSpecInfo r)
  => Maybe Text
  -> Vector Extension
  -> Sem r RenderElement
renderExtensionDepElements package allExts =
  genRe "Extension dependencies" $ do
    tellExplicitModule
      =<< mkModuleName [fromMaybe "Extensions" package, "Dependencies"]
    tellCanFormat
    renderDeps (functionName "extensionDependencies") exts
    renderCoreRequirements (functionName "extensionCoreRequirement") exts
 where
  exts = V.filter ((== package) . extensionPackage . exName) allExts
  functionName n =
    maybe n (\p -> T.toLower p <> T.upperCaseFirst n) package

renderDeps
  :: (HasRenderElem r, HasRenderParams r, HasErr r, HasSpecInfo r)
  => Text
  -> Vector Extension
  -> Sem r ()
renderDeps functionName exts = do
  SpecInfo {..} <- input
  let defaultCase = "_ -> []"
  cases <-
    for [ e | e@Extension {..} <- V.toList exts, not (V.null exDependencies) ]
      $ \Extension {..} -> do
          namePattern <- fst <$> extensionPatterns exName
          let deps = siExtensionDeps exName
          depPatterns <- traverse (fmap fst . extensionPatterns) deps
          traverse_ tellImport (namePattern : depPatterns)
          pure $ pretty namePattern <+> "->" <+> align
            (list (pretty <$> depPatterns))
  tellImport (TyConName ":::")
  tellImport ''ByteString
  tellExport (ETerm (TermName functionName))
  tellDoc $ vsep
    [ "-- | The set of other extensions required to use this extension"
    , pretty functionName
      <+> ":: (\"extensionName\" ::: ByteString) -> [ByteString]"
    , pretty functionName <+> "= \\case" <> line <> indent
      2
      (vsep (cases <> [defaultCase]))
    ]

renderCoreRequirements
  :: (HasRenderElem r, HasRenderParams r, HasErr r, HasSpecInfo r)
  => Text
  -> Vector Extension
  -> Sem r ()
renderCoreRequirements functionName exts = do
  RenderParams {..} <- input
  tellImport (ConName "API_VERSION_1_0")
  let defaultCase = "_ -> API_VERSION_1_0"
  ver   <- renderType =<< cToHsType DoNotPreserve versionType
  cases <-
    for
        [ (exName, v)
        | Extension {..} <- V.toList exts
        , Just v         <- pure exRequiresCore
        ]
      $ \(name, v) -> do
          namePattern <- fst <$> extensionPatterns name
          tellImport namePattern
          vPat <- versionDoc v
          pure $ pretty namePattern <+> "->" <+> vPat
  tellImport (TyConName ":::")
  tellImport ''Word32
  tellExport (ETerm (TermName functionName))
  tellDoc $ vsep
    [ "-- | The minimum required API version to use this extension"
    , pretty functionName
      <+> ":: (\"extensionName\" ::: ByteString) ->"
      <+> ver
    , pretty functionName <+> "= \\case" <> line <> indent
      2
      (vsep (cases <> [defaultCase]))
    ]
