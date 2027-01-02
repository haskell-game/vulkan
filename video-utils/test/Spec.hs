module Main (main) where

import Data.Bits (shiftL, (.|.))
import Data.ByteString (ByteString)
import Data.ByteString qualified as B
import System.IO.Temp (withSystemTempDirectory)
import Test.Tasty (TestTree, defaultMain, testGroup)
import Test.Tasty.HUnit (testCase, (@?=))
import Vulkan.Video.Utils.Mp4 (Track (..))
import Vulkan.Video.Utils.Mp4 qualified as Mp4

main :: IO ()
main = defaultMain mp4

mp4 :: TestTree
mp4 =
  testGroup
    "Mp4"
    [ testCase "boxes cover the whole file" do
        file <- written [(0, True, ["key"]), (0.5, False, ["next", "one"])]
        map fst (boxes file) @?= ["ftyp", "mdat", "moov"]
    , testCase "samples are where the index says" do
        file <- written [(0, True, ["key"]), (0.5, False, ["next", "one"])]
        let
          start = number (B.drop 8 (sampleTable "co64" file))
          samples = B.drop start file
        numbers (B.drop 8 (sampleTable "stsz" file)) @?= [2, 7, 15]
        B.take 22 samples @?= "\0\0\0\3key\0\0\0\4next\0\0\0\3one"
    , testCase "pictures last until the next one" do
        file <- written [(0, True, ["a"]), (0.5, False, ["b"]), (0.75, False, ["c"])]
        numbers (B.drop 4 (sampleTable "stts" file)) @?= [2, 1, 45000, 2, 22500]
    , testCase "a lone picture lasts a second" do
        file <- written [(0, True, ["a"])]
        numbers (B.drop 4 (sampleTable "stts" file)) @?= [1, 1, 90000]
    , testCase "only key pictures are marked" do
        file <- written [(0, True, ["a"]), (1, False, ["b"]), (2, True, ["c"])]
        numbers (B.drop 4 (sampleTable "stss" file)) @?= [2, 1, 3]
    ]

written :: [(Double, Bool, [ByteString])] -> IO ByteString
written pictures = withSystemTempDirectory "vulkan-video-utils" \directory -> do
  let path = directory <> "/test.mp4"
  movie <- Mp4.create path Track{width = 64, height = 32, sequenceSet = "\x67\x64\x00\x2a", pictureSet = "\x68"}
  mapM_ (\(time, isKey, units) -> Mp4.append movie time isKey units) pictures
  Mp4.close movie
  B.readFile path

sampleTable :: ByteString -> ByteString -> ByteString
sampleTable name file = foldl inside file ["moov", "trak", "mdia", "minf", "stbl", name]
  where
    inside outer box = maybe (error ("no box " <> show box)) id (lookup box (boxes outer))

boxes :: ByteString -> [(ByteString, ByteString)]
boxes file
  | B.null file = []
  | size == 1 = box 16 (number (B.take 8 (B.drop 8 file)))
  | otherwise = box 8 size
  where
    size = number (B.take 4 file)
    box header whole = (B.take 4 (B.drop 4 file), B.take (whole - header) (B.drop header file)) : boxes (B.drop whole file)

numbers :: ByteString -> [Int]
numbers bytes
  | B.null bytes = []
  | otherwise = number (B.take 4 bytes) : numbers (B.drop 4 bytes)

number :: ByteString -> Int
number = B.foldl' (\total byte -> (total `shiftL` 8) .|. fromIntegral byte) 0
