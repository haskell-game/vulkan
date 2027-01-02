{-| Ordering the consumers of one resource version across queues.

The compiler makes every consumer wait for the producer, and nothing makes
consumers wait for each other. That is right as long as they only read. An
image read in two layouts, or an @EXCLUSIVE@ resource read by two queue
families, changes hands between its readers as well.

'order' adds those waits to a compiled schedule. Consumers are taken in
registration order and split into runs that share a layout and an owner:

* Consumers of one run stay parallel.
* A run starts once the previous one is done, and its first consumer moves the
  resource over.
* The producer itself moves the resource for the first run, unless its owner
  changes. Its first release does the move, and the others follow it on the same
  queue. That puts a reader on the producer's queue first, then the host.
* The host sees what a device pass left only after a release aimed at it, even in
  the same layout.

Added waits only name earlier passes, so a schedule can't deadlock on them.
-}
module Vulkan.Utils.FrameGraph.Fanout
  ( order
  ) where

import Control.Applicative ((<|>))
import Control.Monad.IO.Class (MonadIO (..))
import Data.Bits ((.&.))
import Data.Foldable (toList)
import Data.IORef (modifyIORef', readIORef)
import Data.IntMap.Strict (IntMap)
import Data.IntMap.Strict qualified as IntMap
import Data.List qualified as List
import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map
import Data.Maybe (isJust, isNothing, listToMaybe, mapMaybe)
import Data.Sequence qualified as Seq
import Data.Set qualified as Set
import Data.Text (Text)
import Data.Traversable (for)
import Data.Word (Word32, Word64)
import Type.Reflection (eqTypeRep, typeRep, type (:~~:) (HRefl))

import Fragr qualified as FG
import Fragr.Graph (FrameGraph (..), PassNode (..), ResourceEntry (..), ResourceNode (..), SomeEntry (..))
import Fragr.Sync (Compiled (..))
import Vulkan.Core10 qualified as Vk
import Vulkan.Utils.FrameGraph.Buffer qualified as Buffer
import Vulkan.Utils.FrameGraph.Image qualified as Image
import Vulkan.Utils.FrameGraph.Recorder (Recorder)
import Vulkan.Zero (zero)

{- | Order the consumers of every version in a compiled graph.

Run it between 'FG.compile' and 'FG.executeQueued'. The drivers of
"Vulkan.Utils.FrameGraph.Driver" already do. Doing it twice changes nothing.

Takes the family behind each queue, and 'Nothing' for a queue that owns
nothing, like the host's.
-}
order :: (MonadIO m) => (FG.QueueId -> Maybe Word32) -> FrameGraph Recorder () -> m ()
order familyOf graph = liftIO do
  readIORef graph.compiledRef >>= \case
    Just compiled | spansQueues (map (.queue) (IntMap.elems compiled.passSync)) -> do
      versions <- versionsOf graph compiled
      let passSync = plan familyOf versions compiled.passSync
      modifyIORef' graph.compiledRef (fmap \c -> c{passSync})
    _ -> pure ()

spansQueues :: [FG.QueueId] -> Bool
spansQueues = \case
  q : qs -> any (/= q) qs
  [] -> False

-- | A version of a resource and everything that consumes it.
data Version = Version
  { name :: Text
  , node :: Int
  , renamed :: Maybe Int
  -- ^ the node of the next version
  , producer :: Maybe Int
  , start :: Maybe Vk.ImageLayout
  -- ^ the layout an import arrives in, when no pass produces it
  , shared :: Bool
  , consumers :: [Consumer]
  }

data Consumer = Consumer
  { passId :: Int
  , access :: FG.Access
  -- ^ the first access, which the resource has to be moved for
  , target :: Target
  , renames :: Bool
  }

-- | What an access needs from the resource before it can start.
data Target = Target
  { layout :: Vk.ImageLayout
  , host :: Bool
  }

-- | Consumers that can use the resource at the same time.
data Run = Run
  { moved :: Bool
  -- ^ to another owner
  , relaid :: Bool
  , leader :: Consumer
  , followers :: [Consumer]
  }

-- | Who has the resource after a run.
data Progress = Progress
  { holder :: Maybe Int
  -- ^ the last device pass to have used it, which does the releasing
  , present :: [Consumer]
  {- ^ Everyone using the current layout. A host read can outlast a change of
  owner.
  -}
  }

-- | What a version adds to the schedule, by pass.
data Edits = Edits
  { waits :: IntMap [(Int, FG.Access)]
  , acquires :: IntMap [FG.Transfer]
  , releases :: IntMap [FG.Transfer]
  }

instance Semigroup Edits where
  Edits w1 a1 r1 <> Edits w2 a2 r2 = Edits (add w1 w2) (add a1 a2) (add r1 r2)
    where
      add :: IntMap [a] -> IntMap [a] -> IntMap [a]
      add = IntMap.unionWith (<>)

instance Monoid Edits where
  mempty = Edits IntMap.empty IntMap.empty IntMap.empty

plan :: (FG.QueueId -> Maybe Word32) -> [Version] -> IntMap FG.PassSync -> IntMap FG.PassSync
plan familyOf versions syncs = reduceWaits (IntMap.mapWithKey apply stripped)
  where
    queueOf p = (syncs IntMap.! p).queue
    contested = filter (\v -> spansQueues (map queueOf (toList v.producer <> map (.passId) v.consumers))) versions
    stripped = List.foldl' strip syncs contested
    edits = foldMap (handOffs familyOf syncs) contested
    apply p s =
      s
        { FG.waits = List.foldl' (wait s.queue) s.waits (at p edits.waits)
        , FG.acquires = s.acquires <> at p edits.acquires
        , FG.releases = s.releases <> at p edits.releases
        }
    wait queue ws (p, access)
      | queueOf p == queue = ws
      | otherwise = FG.Wait{queue = queueOf p, value = (syncs IntMap.! p).signal, covers = [access]} : ws
    at :: Int -> IntMap [a] -> [a]
    at = IntMap.findWithDefault []

-- | Drop the compiler's own transfers of a version.
strip :: IntMap FG.PassSync -> Version -> IntMap FG.PassSync
strip syncs v = List.foldl' (flip (IntMap.adjust unhand)) syncs (toList v.producer <> map (.passId) v.consumers)
  where
    renamer = listToMaybe [c.passId | c <- v.consumers, c.renames]
    unhand s =
      s
        { FG.acquires = if Just s.passId == v.producer then s.acquires else filter (not . carries v) s.acquires
        , FG.releases = filter (if Just s.passId == renamer then (/= v.node) . FG.transferId else not . carries v) s.releases
        }

-- | Whether a transfer moves this version, under its own handle or its renamer's.
carries :: Version -> FG.Transfer -> Bool
carries v t = FG.transferId t == v.node || Just (FG.transferId t) == v.renamed

handOffs :: (FG.QueueId -> Maybe Word32) -> IntMap FG.PassSync -> Version -> Edits
handOffs familyOf syncs v = case runs owner0 v.start v.consumers of
  [] -> mempty
  first : rest -> settle first <> go (advance Progress{holder = v.producer, present = []} first) rest
  where
    queueOf :: Int -> FG.QueueId
    queueOf p = (syncs IntMap.! p).queue

    foreignTo :: Int -> Consumer -> Bool
    foreignTo p c = queueOf c.passId /= queueOf p

    owner0
      | v.shared = Nothing
      | otherwise = familyOf . queueOf =<< v.producer

    runs :: Maybe Word32 -> Maybe Vk.ImageLayout -> [Consumer] -> [Run]
    runs owner layout = \case
      [] -> []
      c : cs ->
        let
          moved = takesOver owner c
          owner' = if moved then familyOf (queueOf c.passId) else owner
          (followers, rest) = span (\f -> f.target.layout == c.target.layout && not (takesOver owner' f)) cs
        in
          Run{moved, relaid = layout /= Just c.target.layout, leader = c, followers} : runs owner' (Just c.target.layout) rest

    takesOver :: Maybe Word32 -> Consumer -> Bool
    takesOver owner c = not c.target.host && isJust owner && isJust family && family /= owner
      where
        family = familyOf (queueOf c.passId)

    go :: Progress -> [Run] -> Edits
    go progress = \case
      [] -> mempty
      run : rest -> follow progress run <> go (advance progress run) rest

    advance :: Progress -> Run -> Progress
    advance Progress{holder, present} run =
      Progress
        { holder = List.foldl' (\h c -> if c.target.host then h else Just c.passId) holder (members run)
        , present = if run.relaid then members run else present <> members run
        }

    members :: Run -> [Consumer]
    members run = run.leader : run.followers

    settle :: Run -> Edits
    settle run = case v.producer of
      Just p
        | run.moved -> transfer p run.leader <> led run
        | otherwise -> foldMap (handed p) (ownReader p run) <> foldMap (keep p) (hosts <> others)
        where
          (hosts, others) = List.partition (.target.host) (members run)
      Nothing
        | run.relaid -> led run
        | otherwise -> mempty

    ownReader :: Int -> Run -> [Consumer]
    ownReader p run
      | any (foreignTo p) (members run) = take 1 [c | c <- members run, not (foreignTo p c), not c.renames, not c.target.host]
      | otherwise = []

    handed, keep, transfer :: Int -> Consumer -> Edits
    handed p c = mempty{releases = IntMap.singleton p [transferTo c c.access]}
    keep p c = case filter (carries v) (syncs IntMap.! c.passId).acquires of
      [] -> mempty
      kept ->
        mempty
          { acquires = IntMap.singleton c.passId kept
          , releases = IntMap.singleton p [FG.Transfer{handle, peer = queueOf c.passId, flags} | FG.Transfer{handle, flags} <- kept]
          }

    follow :: Progress -> Run -> Edits
    follow Progress{holder, present} run
      | run.moved, Just h <- holder = vacated h <> transfer h run.leader <> led run
      | run.leader.target.host, Just h <- holder = vacated h <> handed h run.leader <> afterPass h (members run)
      | otherwise = foldMap (\m -> afterPass m.passId [run.leader]) present <> led run
      where
        vacated h = case [m | m <- present, m.passId /= h, run.relaid || not m.target.host] of
          ms
            | any ((> h) . (.passId)) ms ->
                error
                  ( "Vulkan.Utils.FrameGraph: "
                      <> show v.name
                      <> " is read by the host, and then needed in another layout by a queue family that does not own it: "
                      <> "no device pass is left to release it, mark it 'sharedAcrossQueues' (CONCURRENT)"
                  )
            | otherwise -> mempty{waits = IntMap.singleton h [(m.passId, entry) | m <- ms, entry <- entryOf h]}
        entryOf h = [c.access | c <- v.consumers, c.passId == h]

    led :: Run -> Edits
    led run = afterPass run.leader.passId run.followers <> foldMap (handed run.leader.passId) (take 1 (filter (.target.host) run.followers))

    afterPass :: Int -> [Consumer] -> Edits
    afterPass p cs = mempty{waits = IntMap.fromListWith (<>) [(c.passId, [(p, c.access)]) | c <- cs, c.passId /= p]}

    transfer p c =
      Edits
        { waits = IntMap.singleton c.passId [(p, atAnyStage c.access)]
        , acquires = IntMap.singleton c.passId [transferFrom p c.access]
        , releases = IntMap.singleton p [transferTo c c.access]
        }

    transferTo :: Consumer -> FG.Access -> FG.Transfer
    transferTo c (FG.Access handle flags) = FG.Transfer{handle, peer = queueOf c.passId, flags}

    transferFrom :: Int -> FG.Access -> FG.Transfer
    transferFrom p (FG.Access handle flags) = FG.Transfer{handle, peer = queueOf p, flags}

    atAnyStage :: FG.Access -> FG.Access
    atAnyStage (FG.Access handle _) = FG.Access handle Nothing

-- | The value to wait for on a queue, and the accesses behind the wait.
type Need = (Word64, [FG.Access])

-- | The pass holding each (consuming, producing) queue pair's latest wait, and every pass's waits.
type Reduced = (Map (FG.QueueId, FG.QueueId) (Word64, Int), IntMap (Map FG.QueueId Need))

{- | Merge each pass's waits per queue and drop the ones an earlier pass on the
same queue already implies.

The implied wait's accesses move to the wait behind it, which has to cover
their stages.
-}
reduceWaits :: IntMap FG.PassSync -> IntMap FG.PassSync
reduceWaits syncs = IntMap.mapWithKey put syncs
  where
    put p s = s{FG.waits = [FG.Wait{queue, value, covers} | (queue, (value, covers)) <- Map.toAscList (IntMap.findWithDefault Map.empty p kept)]}
    (_, kept) = List.foldl' reduce (Map.empty, IntMap.empty) (IntMap.toAscList syncs)

    reduce :: Reduced -> (Int, FG.PassSync) -> Reduced
    reduce acc (p, s) = Map.foldlWithKey' (place p s.queue) acc (Map.fromListWith widen [(w.queue, (w.value, w.covers)) | w <- s.waits])

    place :: Int -> FG.QueueId -> Reduced -> FG.QueueId -> Need -> Reduced
    place p queue (marks, out) from need@(value, covers) = case Map.lookup (queue, from) marks of
      Just (mark, keeper)
        | value <= mark -> (marks, IntMap.adjust (Map.adjust (widen (0, covers)) from) keeper out)
      _ -> (Map.insert (queue, from) (value, p) marks, IntMap.insertWith Map.union p (Map.singleton from need) out)

    widen :: Need -> Need -> Need
    widen (v1, c1) (v2, c2)
      | null c1 || null c2 = (max v1 v2, everyStage)
      | otherwise = (max v1 v2, Set.toAscList (Set.fromList (c1 <> c2)))
    everyStage = []

versionsOf :: FrameGraph Recorder () -> Compiled -> IO [Version]
versionsOf graph compiled = do
  passes <- filter (\p -> IntMap.member p.passId compiled.passSync) . toList <$> readIORef graph.passesRef
  nodes <- readIORef graph.nodesRef
  entries <- readIORef graph.entriesRef
  let
    readersOf = IntMap.fromListWith (flip (<>)) [(accessNode a, [(p.passId, a)]) | p <- passes, a <- p.reads]
    writersOf = IntMap.fromListWith (flip (<>)) [(accessNode a, [(p.passId, a)]) | p <- passes, a <- p.writes]
    byVersion = Map.fromList [((n.resourceId, n.version), n.nodeId) | n <- toList nodes]
  for [(n, found) | n <- toList nodes, Just found <- [IntMap.lookup n.nodeId readersOf]] \(n, found) -> do
    let
      entry = entries `Seq.index` n.resourceId
      producer = fst <$> (listToMaybe =<< IntMap.lookup n.nodeId writersOf)
      renamed = Map.lookup (n.resourceId, n.version + 1) byVersion
      rewrites = maybe [] (\r -> IntMap.findWithDefault [] r writersOf) renamed
      perPass = IntMap.fromListWith (flip (<>)) [(p, [a]) | (p, a) <- found, Just p /= producer]
    start <- if isNothing producer then arrival entry else pure Nothing
    pure
      Version
        { name = entry.name
        , node = n.nodeId
        , renamed
        , producer
        , start
        , shared = entry.shared
        , consumers = mapMaybe (consumer rewrites) (IntMap.toAscList perPass)
        }
  where
    accessNode (FG.Access handle _) = FG.handleId handle

{- | How a pass consumes a version, given its reads and the writes of the next one.

A pass that only renames the version enters it with its write.
-}
consumer :: [(Int, FG.Access)] -> (Int, [FG.Access]) -> Maybe Consumer
consumer rewrites (passId, accesses) =
  listToMaybe (mapMaybe (entering False) accesses)
    <|> listToMaybe (mapMaybe (entering True) [a | (p, a) <- rewrites, p == passId])
  where
    entering renames access = (\target -> Consumer{passId, access, target, renames}) <$> targetOf access

-- | 'Nothing' for accesses without flags and for resources of other adapters.
targetOf :: FG.Access -> Maybe Target
targetOf (FG.Access (_ :: FG.Handle r) flags) = do
  usage <- flags
  imageTarget usage <|> bufferTarget usage
  where
    imageTarget usage = do
      HRefl <- eqTypeRep (typeRep @r) (typeRep @Image.ManagedImage)
      let Image.ImageState{layout, stage} = Image.usageState usage
      pure Target{layout, host = onHost stage}
    bufferTarget usage = do
      HRefl <- eqTypeRep (typeRep @r) (typeRep @Buffer.ManagedBuffer)
      pure Target{layout = Vk.IMAGE_LAYOUT_GENERAL, host = onHost (Buffer.usageState usage).stage}
    onHost stage = stage .&. Vk.PIPELINE_STAGE_HOST_BIT /= zero

arrival :: ResourceEntry Recorder () -> IO (Maybe Vk.ImageLayout)
arrival entry = case entry.payload of
  SomeEntry rep _ objRef
    | Just HRefl <- eqTypeRep rep (typeRep @Image.ManagedImage) ->
        readIORef objRef >>= traverse \mi -> (.layout) <$> readIORef mi.stateRef
    | otherwise -> pure (Just Vk.IMAGE_LAYOUT_GENERAL)
