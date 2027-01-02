{-# LANGUAGE OverloadedRecordDot #-}

{-| The H.264 track of an MP4 file.

Sound, edit lists and fragmented files are ignored.
-}
module Video.Mp4
  ( Movie (..)
  , Sample (..)
  , parse
  ) where

import Control.Monad (foldM)
import Data.Bits (shiftL, (.&.), (.|.))
import Data.ByteString (ByteString)
import qualified Data.ByteString as B
import Data.Int (Int32)
import Data.List (unfoldr)
import Data.Maybe (listToMaybe, mapMaybe)

data Movie = Movie
  { sequenceSets :: [ByteString]
  , pictureSets :: [ByteString]
  , samples :: [Sample]
  -- ^ In decode order.
  , duration :: Double
  }

-- | One coded picture.
data Sample = Sample
  { time :: Double
  -- ^ When to show it, in seconds from the first picture.
  , units :: [ByteString]
  -- ^ NAL units without start codes.
  }

parse :: ByteString -> Either String Movie
parse file =
  maybe (Left "no H.264 track found, is it an MP4 file?") Right do
    moov <- at ["moov"] file
    listToMaybe (mapMaybe (track file) [body | ("trak", body) <- boxes moov])

track :: ByteString -> ByteString -> Maybe Movie
track file trak = do
  header <- at ["mdia", "mdhd"] trak
  table <- at ["mdia", "minf", "stbl"] trak
  entry <- at ["stsd"] table >>= at ["avc1"] . B.drop 8
  config <- at ["avcC"] (B.drop visualSampleEntrySize entry)
  durations <- expand <$> (at ["stts"] table >>= rows 2)
  sizes <- sampleSizes <$> at ["stsz"] table
  runs <- at ["stsc"] table >>= rows 3
  chunks <- chunkOffsets table
  let
    delays = maybe [] expand (at ["ctts"] table >>= rows 2)
    shown = zipWith (+) (scanl (+) 0 durations) (map signed delays <> repeat 0)
    offsets = sampleOffsets runs chunks sizes
    ticks = zipWith const shown sizes
    seconds n = fromIntegral (n :: Int) / fromIntegral (timescale header)
    (sequenceSets, pictureSets) = parameterSets config
    unitsAt offset size = prefixed (lengthSize config) (B.take size (B.drop offset file))
  pure
    Movie
      { sequenceSets
      , pictureSets
      , samples =
          [ Sample{time = seconds (tick - minimum ticks), units = unitsAt offset size}
          | (tick, offset, size) <- zip3 ticks offsets sizes
          ]
      , duration = seconds (sum durations)
      }

visualSampleEntrySize :: Int
visualSampleEntrySize = 78

timescale :: ByteString -> Int
timescale header = word 4 (B.drop (if B.take 1 header == "\1" then 20 else 12) header)

lengthSize :: ByteString -> Int
lengthSize config = (word 1 (B.drop 4 config) .&. 3) + 1

parameterSets :: ByteString -> ([ByteString], [ByteString])
parameterSets config = (sequenceSets, pictureSets)
  where
    (sequenceSets, rest) = counted (B.drop 5 config)
    (pictureSets, _) = counted rest
    counted bytes = go (word 1 bytes .&. 31) (B.drop 1 bytes)
    go :: Int -> ByteString -> ([ByteString], ByteString)
    go 0 bytes = ([], bytes)
    go n bytes =
      let
        (set, after) = B.splitAt (word 2 bytes) (B.drop 2 bytes)
        (sets, end) = go (n - 1) after
      in
        (set : sets, end)

sampleSizes :: ByteString -> [Int]
sampleSizes table = case word 4 (B.drop 4 table) of
  0 -> take count (columns 4 (B.drop 12 table))
  size -> replicate count size
  where
    count = word 4 (B.drop 8 table)

chunkOffsets :: ByteString -> Maybe [Int]
chunkOffsets table = case at ["stco"] table of
  Just offsets -> Just (columns 4 (B.drop 8 offsets))
  Nothing -> columns 8 . B.drop 8 <$> at ["co64"] table

sampleOffsets :: [[Int]] -> [Int] -> [Int] -> [Int]
sampleOffsets runs chunks = go (zip chunks perChunk)
  where
    firsts = [first | first : _ <- runs]
    perChunk =
      concat
        [ replicate (next - first) count
        | (first : count : _, next) <- zip runs (drop 1 firsts <> [length chunks + 1])
        ]
    go ((offset, count) : rest) sizes@(_ : _) =
      let (here, later) = splitAt count sizes
      in take (length here) (scanl (+) offset here) <> go rest later
    go _ _ = []

at :: [ByteString] -> ByteString -> Maybe ByteString
at path bytes = foldM (\body name -> lookup name (boxes body)) bytes path

boxes :: ByteString -> [(ByteString, ByteString)]
boxes = unfoldr \bytes ->
  let
    (header, size) = case word 4 bytes of
      0 -> (8, B.length bytes)
      1 -> (16, word 8 (B.drop 8 bytes))
      short -> (8, short)
    (box, rest) = B.splitAt (max header size) bytes
  in
    if B.length bytes < 8
      then Nothing
      else Just ((B.take 4 (B.drop 4 bytes), B.drop header box), rest)

prefixed :: Int -> ByteString -> [ByteString]
prefixed size = unfoldr \bytes ->
  if B.length bytes <= size
    then Nothing
    else Just (B.splitAt (word size bytes) (B.drop size bytes))

rows :: Int -> ByteString -> Maybe [[Int]]
rows width table = Just (unfoldr row (columns 4 (B.drop 8 table)))
  where
    row values = if length (take width values) < width then Nothing else Just (splitAt width values)

expand :: [[Int]] -> [Int]
expand runs = concat [replicate count value | [count, value] <- runs]

columns :: Int -> ByteString -> [Int]
columns size = unfoldr \bytes ->
  if B.length bytes < size then Nothing else Just (word size bytes, B.drop size bytes)

signed :: Int -> Int
signed n = fromIntegral (fromIntegral n :: Int32)

word :: Int -> ByteString -> Int
word size = B.foldl' (\n byte -> n `shiftL` 8 .|. fromIntegral byte) 0 . B.take size
