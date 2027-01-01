{-# LANGUAGE OverloadedRecordDot #-}

-- | Writes an MP4 file with a single H.264 track, one picture at a time.
module Recording.Mp4
  ( Track (..)
  , Movie
  , create
  , append
  , close
  ) where

import Data.Bits (shiftL)
import qualified Data.ByteString as B
import Data.ByteString.Builder (Builder)
import qualified Data.ByteString.Builder as Builder
import qualified Data.ByteString.Lazy as L
import Data.IORef (IORef, modifyIORef', newIORef, readIORef)
import qualified Data.List.NonEmpty as NonEmpty
import Data.Word (Word16, Word32, Word64)
import System.IO (Handle, IOMode (..), SeekMode (..), hClose, hSeek, openBinaryFile)

data Track = Track
  { width :: Word32
  , height :: Word32
  , sequenceSet :: B.ByteString
  , pictureSet :: B.ByteString
  }

data Movie = Movie
  { handle :: Handle
  , track :: Track
  , samples :: IORef [Sample]
  -- ^ The last one first.
  }

data Sample = Sample
  { size :: Word32
  , isKey :: Bool
  , start :: Word64
  -- ^ In ticks.
  }

ticksPerSecond :: (Num a) => a
ticksPerSecond = 90000

create :: FilePath -> Track -> IO Movie
create path track = do
  handle <- openBinaryFile path WriteMode
  Builder.hPutBuilder handle (fileType <> mediaHeader 0)
  samples <- newIORef []
  pure Movie{handle, track, samples}

{- | Add a picture to show from the given time on, in seconds.

The NAL units come without start codes. The first picture always starts at zero.
-}
append :: Movie -> Double -> Bool -> [B.ByteString] -> IO ()
append movie time isKey units = do
  let
    bytes = L.toStrict . Builder.toLazyByteString $ foldMap (\unit -> u32 (length32 unit) <> Builder.byteString unit) units
    start = \case
      [] -> 0
      before : _ -> max (before.start + 1) (round (time * ticksPerSecond))
  B.hPut movie.handle bytes
  modifyIORef' movie.samples \samples -> Sample{size = length32 bytes, isKey, start = start samples} : samples

-- | Write the index. The file is not playable before that.
close :: Movie -> IO ()
close movie = do
  samples <- reverse <$> readIORef movie.samples
  Builder.hPutBuilder movie.handle (index movie.track samples)
  hSeek movie.handle AbsoluteSeek (fromIntegral (built fileType))
  Builder.hPutBuilder movie.handle (mediaHeader (sum [fromIntegral sample.size | sample <- samples]))
  hClose movie.handle

fileType :: Builder
fileType = box "ftyp" (ascii "isom" <> u32 0x200 <> foldMap ascii ["isom", "iso2", "avc1", "mp41"])

-- | With a 64-bit size, which is patched in the end.
mediaHeader :: Word64 -> Builder
mediaHeader size = u32 1 <> ascii "mdat" <> u64 (16 + size)

mediaStart :: Word64
mediaStart = built (fileType <> mediaHeader 0)

index :: Track -> [Sample] -> Builder
index track samples =
  box "moov" $
    full "mvhd" 0 0 (u32 0 <> u32 0 <> u32 ticksPerSecond <> u32 duration <> u32 0x10000 <> u16 0x100 <> zeros 10 <> identity <> zeros 24 <> u32 2)
      <> box "trak" (header <> box "mdia" media)
  where
    lengths = sampleLengths samples
    duration = sum lengths
    header =
      full "tkhd" 0 3 $
        u32 0 <> u32 0 <> u32 1 <> u32 0 <> u32 duration <> zeros 16 <> identity <> u32 (track.width `shiftL` 16) <> u32 (track.height `shiftL` 16)
    media =
      full "mdhd" 0 0 (u32 0 <> u32 0 <> u32 ticksPerSecond <> u32 duration <> u16 undetermined <> u16 0)
        <> full "hdlr" 0 0 (u32 0 <> ascii "vide" <> zeros 12 <> zeros 1)
        <> box "minf" (full "vmhd" 0 1 (zeros 8) <> box "dinf" references <> box "stbl" (table track samples lengths))
    references = full "dref" 0 0 (u32 1 <> full "url " 0 1 mempty)
    undetermined = 0x55C4

-- | The last picture stays for as long as the one before it, or a second if it is alone.
sampleLengths :: [Sample] -> [Word32]
sampleLengths samples = zipWith const (between <> [lastLength]) samples
  where
    starts = [sample.start | sample <- samples]
    between = [fromIntegral (next - start) | (start, next) <- zip starts (drop 1 starts)]
    lastLength = case reverse between of
      [] -> ticksPerSecond
      before : _ -> before

table :: Track -> [Sample] -> [Word32] -> Builder
table track samples lengths =
  full "stsd" 0 0 (u32 1 <> box "avc1" (description track))
    <> full "stts" 0 0 (u32 (fromIntegral (length runs)) <> foldMap (\run -> u32 (fromIntegral (length run)) <> u32 (NonEmpty.head run)) runs)
    <> full "stss" 0 0 (u32 (fromIntegral (length keys)) <> foldMap u32 keys)
    <> full "stsc" 0 0 (u32 1 <> u32 1 <> u32 count <> u32 1)
    <> full "stsz" 0 0 (u32 0 <> u32 count <> foldMap (\sample -> u32 sample.size) samples)
    <> full "co64" 0 0 (u32 1 <> u64 mediaStart)
  where
    count = fromIntegral (length samples)
    runs = NonEmpty.group lengths
    keys = [number | (number, sample) <- zip [1 ..] samples, sample.isKey]

description :: Track -> Builder
description track =
  zeros 6
    <> u16 1
    <> zeros 16
    <> u16 (fromIntegral track.width)
    <> u16 (fromIntegral track.height)
    <> u32 dpi72
    <> u32 dpi72
    <> u32 0
    <> u16 1
    <> zeros 32
    <> u16 24
    <> u16 0xFFFF
    <> box "avcC" configuration
    <> box "colr" (ascii "nclx" <> u16 bt709 <> u16 bt709 <> u16 bt709 <> Builder.word8 0)
  where
    dpi72 = 0x480000
    bt709 = 1
    configuration =
      Builder.word8 1
        <> Builder.byteString (B.take 3 (B.drop 1 track.sequenceSet))
        <> Builder.word8 0xFF
        <> Builder.word8 0xE1
        <> parameterSet track.sequenceSet
        <> Builder.word8 1
        <> parameterSet track.pictureSet
        <> highProfile
    parameterSet unit = u16 (fromIntegral (B.length unit)) <> Builder.byteString unit
    highProfile = Builder.word8 0xFD <> Builder.word8 0xF8 <> Builder.word8 0xF8 <> Builder.word8 0

box :: String -> Builder -> Builder
box name contents = u32 (8 + fromIntegral (built contents)) <> ascii name <> contents

-- | A box with a version and flags.
full :: String -> Word32 -> Word32 -> Builder -> Builder
full name version flags contents = box name (u32 (version `shiftL` 24 + flags) <> contents)

identity :: Builder
identity = foldMap u32 [0x10000, 0, 0, 0, 0x10000, 0, 0, 0, 0x40000000]

built :: Builder -> Word64
built = fromIntegral . L.length . Builder.toLazyByteString

zeros :: Int -> Builder
zeros count = Builder.byteString (B.replicate count 0)

length32 :: B.ByteString -> Word32
length32 = fromIntegral . B.length

ascii :: String -> Builder
ascii = Builder.string7

u16 :: Word16 -> Builder
u16 = Builder.word16BE

u32 :: Word32 -> Builder
u32 = Builder.word32BE

u64 :: Word64 -> Builder
u64 = Builder.word64BE
