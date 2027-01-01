{-| Function pointers for extensions packaged outside of @vulkan@.

Meant to be imported qualified.
-}
module Vulkan.Dynamic.Extension
  ( ExtensionCmds
  , GetProcAddr
  , new
  , load
  ) where

import Data.Dynamic (Dynamic, fromDynamic, toDyn)
import Data.Foldable (asum)
import Data.IORef (IORef, atomicModifyIORef', newIORef, readIORef)
import Data.Typeable (Typeable)
import Foreign.C.Types (CChar)
import Foreign.Ptr (FunPtr, Ptr, nullFunPtr)
import Vulkan.Zero (Zero (..))

type GetProcAddr = forall a. Ptr CChar -> IO (FunPtr a)

-- | The tables loaded so far from one instance or device.
data ExtensionCmds
  = NoExtensionCmds
  | ExtensionCmds GetProcAddr (IORef [Dynamic])

-- | Always equal, the handles already tell apart what the tables belong to.
instance Eq ExtensionCmds where
  _ == _ = True

instance Show ExtensionCmds where
  show _ = "ExtensionCmds"

instance Zero ExtensionCmds where
  zero = NoExtensionCmds

new :: GetProcAddr -> IO ExtensionCmds
new getProcAddr = ExtensionCmds getProcAddr <$> newIORef []

-- | Get the table of this type, filling it on the first use.
load :: (Typeable cmds) => (GetProcAddr -> IO cmds) -> ExtensionCmds -> IO cmds
load fill = \case
  NoExtensionCmds -> fill (const (pure nullFunPtr))
  ExtensionCmds getProcAddr tables -> do
    loaded <- readIORef tables
    case asum (fromDynamic <$> loaded) of
      Just cmds -> pure cmds
      Nothing -> do
        cmds <- fill getProcAddr
        atomicModifyIORef' tables (\others -> (toDyn cmds : others, ()))
        pure cmds
