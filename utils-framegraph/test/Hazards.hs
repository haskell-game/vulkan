{-| An independent synchronization checker for small graphs.

Replays what the hooks recorded against what the schedule waits for, and
reports every pair of accesses nothing orders. It knows stages, access masks,
layouts and owners, and shares no code with the adapter.
-}
module Hazards
  ( Step (..)
  , Touch (..)
  , Dependency (..)
  , Kind (..)
  , Start (..)
  , Owner (..)
  , hazards
  ) where

import Data.Bits (complement, (.&.), (.|.))
import Data.List qualified as List
import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map
import Data.Word (Word32, Word64)

-- | One pass, in registration order.
data Step = Step
  { name :: String
  , queue :: Int
  , host :: Bool
  , signal :: Word64
  , waits :: [(Int, Word64, Word32)]
  -- ^ producer queue, value and stages
  , before :: [Dependency]
  , touches :: [Touch]
  , after :: [Dependency]
  }
  deriving (Show)

-- | What the pass body does to the resource.
data Touch = Touch
  { stage :: Word32
  , access :: Word32
  , layout :: Int
  , writes :: Bool
  }
  deriving (Show)

-- | A barrier, with the layouts as plain numbers and 0 for undefined.
data Dependency = Dependency
  { src :: (Word32, Word32)
  , dst :: (Word32, Word32)
  , layouts :: (Int, Int)
  , kind :: Kind
  }
  deriving (Show)

data Kind = Plain | ReleaseTo Word32 | AcquireFrom Word32
  deriving (Eq, Show)

{- | Something later work has to be ordered after, and where it already is.

@reach@ holds, per queue, the stages ordered after the event and the accesses
it is visible to in each. Single stage bits key it.
-}
data Event = Event
  { label :: String
  , at :: Int
  , stage :: Word32
  , access :: Word32
  , exclusive :: Bool
  , handover :: Bool
  -- ^ only the owner changes, which the host does not notice
  , byHost :: Bool
  , fresh :: Bool
  -- ^ no barrier has made it available yet
  , reach :: Map (Int, Word32) Word32
  , signalled :: Map Int Word64
  -- ^ the first value of each timeline that implies it
  }

-- | Where the resource is between two graphs.
data Start = Start
  { layout :: Int
  , owner :: Owner
  }
  deriving (Eq, Show)

-- | The first family to use a resource owns it. Ownership of a shared one is not tracked.
data Owner = Unclaimed | Released | Owned Word32
  deriving (Eq, Show)

data World = World
  { events :: [Event]
  , place :: Start
  , problems :: [String]
  }

-- | The problems in a schedule, and where it leaves the resource.
hazards :: (Int -> Word32) -> Bool -> Start -> [Step] -> ([String], Start)
hazards familyOf shared start steps = (reverse done.problems, done.place)
  where
    done = List.foldl' step World{events = [], place = start, problems = []} steps

    step w0 s = signal s (List.foldl' (barrier s) (List.foldl' (touch s) (List.foldl' (barrier s) (wait s w0) s.before) s.touches) s.after)

    owns :: Step -> World -> Bool
    owns s w = w.place.owner == Unclaimed || w.place.owner == Owned (familyOf s.queue)

    complain :: World -> [String] -> [String]
    complain w found = reverse found <> w.problems

    wait :: Step -> World -> World
    wait s w = World{events = map arrive w.events, place = w.place, problems = w.problems}
      where
        arrive e = case [stages | (q, v, stages) <- s.waits, Just v' <- [Map.lookup q e.signalled], v' <= v] of
          [] -> e
          stages -> e{fresh = False, reach = Map.unionWith (.|.) e.reach (Map.fromList [((s.queue, b), sight e) | b <- bits (List.foldl' (.|.) 0 stages)])}
        sight e
          | s.host = List.foldl' (.|.) 0 [a | ((_, 0x4000), a) <- Map.toList e.reach]
          | otherwise = maxBound

    signal :: Step -> World -> World
    signal s w = World{events = map stamp w.events, place = w.place, problems = w.problems}
      where
        stamp e
          | e.at == s.queue || any ((== s.queue) . fst) (Map.keys e.reach) = e{signalled = Map.insertWith min s.queue s.signal e.signalled}
          | otherwise = e

    barrier :: Step -> World -> Dependency -> World
    barrier s w d =
      World
        { events = [event | moves] <> map spread w.events
        , place =
            Start
              { layout = if moves then new else w.place.layout
              , owner = case d.kind of
                  Plain | old /= 0 || not moves -> w.place.owner
                  ReleaseTo _ -> Released
                  _ -> Owned (familyOf s.queue)
              }
        , problems = complain w (unordered <> mislaid <> misowned)
        }
      where
        (old, new) = d.layouts
        moves = old /= new || d.kind /= Plain
        srcStage = if fst d.src .&. 0x12000 /= 0 then maxBound else fst d.src
        direct e = e.at == s.queue && e.stage .&. srcStage /= 0
        ordered e = direct e || any (\b -> Map.member (s.queue, b) e.reach) (bits srcStage)
        spread e
          | ordered e =
              let stale = e.fresh && not (direct e && e.access .&. complement (snd d.src) == 0)
              in e{fresh = stale, reach = Map.unionWith (.|.) e.reach (Map.fromList [((s.queue, b), if stale then 0 else snd d.dst) | b <- bits (fst d.dst)])}
          | otherwise = e
        event =
          Event
            { label = s.name <> "'s transition"
            , at = s.queue
            , stage = 0
            , access = 0
            , exclusive = True
            , handover = old == new
            , byHost = False
            , fresh = False
            , reach = Map.fromList [((s.queue, b), snd d.dst) | b <- bits (fst d.dst)]
            , signalled = Map.empty
            }
        unordered = [s.name <> "'s transition races with " <> e.label | moves, e <- w.events, not (e.byHost && old == new), not (ordered e)]
        mislaid = case d.kind of
          AcquireFrom _ -> [s.name <> " acquires into another layout" | new /= w.place.layout]
          _ -> [s.name <> " transitions from layout " <> show old <> " but it is in " <> show w.place.layout | old /= 0, old /= w.place.layout]
        misowned = case d.kind of
          ReleaseTo _ | not (owns s w) -> [s.name <> " releases what it does not own"]
          AcquireFrom _ | w.place.owner /= Released -> [s.name <> " acquires what nobody released"]
          _ -> []

    touch :: Step -> World -> Touch -> World
    touch s w t =
      World
        { events = event : w.events
        , place = if w.place.owner == Unclaimed && not s.host then w.place{owner = Owned (familyOf s.queue)} else w.place
        , problems = complain w (races <> mislaid <> misowned)
        }
      where
        synced e = all (\b -> maybe False (\seen -> not e.exclusive || t.access .&. complement seen == 0) (Map.lookup (s.queue, b) e.reach)) (bits t.stage)
        races = [s.name <> " races with " <> e.label | e <- w.events, e.label /= s.name, e.exclusive || t.writes, not (e.handover && s.host), not (synced e)]
        mislaid = [s.name <> " expects layout " <> show t.layout <> " but it is in " <> show w.place.layout | t.layout /= w.place.layout]
        misowned = [s.name <> " uses it outside the owning family" | not shared, not s.host, not (owns s w)]
        event =
          Event
            { label = s.name
            , at = s.queue
            , stage = t.stage
            , access = t.access
            , exclusive = t.writes
            , handover = False
            , byHost = s.host
            , fresh = t.writes
            , reach = Map.empty
            , signalled = Map.empty
            }

{- | The single bits of a destination mask.

ALL_COMMANDS covers every stage, and nothing waits for BOTTOM_OF_PIPE.
-}
bits :: Word32 -> [Word32]
bits s
  | s .&. 0x10000 /= 0 = every
  | otherwise = [b | b <- every, b /= 0x2000, s .&. b /= 0]
  where
    every = map (2 ^) [0 :: Int .. 16]
