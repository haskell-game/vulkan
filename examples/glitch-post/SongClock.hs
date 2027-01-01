{-# LANGUAGE OverloadedRecordDot #-}

{-| The song position without the steps of the playhead.

The playhead moves once per mixer update, which can take longer than a frame.
This follows it at the speed of the system clock. It never goes back, even when
the tune loops.
-}
module SongClock
  ( SongClock (..)
  , start
  , follow
  ) where

import Tune (loopLength)

data SongClock = SongClock
  { position :: Double
  , readAt :: Double
  }

start :: Double -> SongClock
start now = SongClock{position = 0, readAt = now}

-- | Advance to the current time, given where the playhead is.
follow :: Double -> Float -> SongClock -> SongClock
follow now playhead clock = SongClock{position = max clock.position (expected + correction), readAt = now}
  where
    expected = clock.position + now - clock.readAt
    difference = shortestWay (realToFrac playhead - expected)
    correction = if abs difference > skipped then difference else gentle * difference
    skipped = 0.1
    gentle = 0.02

-- | From one position in the loop to another.
shortestWay :: Double -> Double
shortestWay x = x - loop * fromIntegral (round (x / loop) :: Int)
  where
    loop = realToFrac loopLength
