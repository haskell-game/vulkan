{-# LANGUAGE OverloadedRecordDot #-}

{-| The decoding plan of a movie.

Pictures are not stored in the order they are shown, because B-frames refer to
later ones. The plan assigns each picture to a slot of the decoded picture
buffer, where it stays for as long as it is needed, either as a reference or to
be shown.
-}
module Video.Reel
  ( Reel (..)
  , Picture (..)
  , Reference (..)
  , fromMovie
  , codedExtent
  , visibleExtent
  , Playhead (..)
  , start
  , advance
  ) where

import Control.Monad.Trans.Class (lift)
import Control.Monad.Trans.State.Strict (StateT, evalStateT, get, put)
import Data.Bits (shiftL)
import Data.ByteString (ByteString)
import Data.Int (Int32)
import Data.List (maximumBy, nub, nubBy, sortOn)
import Data.Ord (comparing)
import Data.Vector (Vector)
import qualified Data.Vector as V
import qualified Vulkan.Core10 as Vk
import qualified Vulkan.Video.H264 as Std
import qualified Vulkan.Video.H264Decode as Std

import Video.H264 (Color, Marking (..), Slice (..))
import qualified Video.H264 as H264
import Video.Mp4 (Movie)
import qualified Video.Mp4 as Mp4

data Reel = Reel
  { sequenceSet :: Std.StdVideoH264SequenceParameterSet
  , pictureSets :: [Std.StdVideoH264PictureParameterSet]
  , color :: Color
  , pictures :: [Picture]
  -- ^ In decode order.
  , duration :: Double
  , slots :: Int
  }

data Picture = Picture
  { index :: Int
  , time :: Double
  , due :: Double
  -- ^ The earliest time at which this or any later picture is shown.
  , slices :: [ByteString]
  , info :: Std.StdVideoDecodeH264PictureInfo
  , self :: Reference
  , references :: [Reference]
  }

data Reference = Reference
  { slot :: Int
  , frameNum :: Int
  , order :: Vector Int32
  }

fromMovie :: Movie -> Either String Reel
fromMovie movie = do
  sequence' <- parseSequences movie
  pictureSets <- parsePictures movie
  let
    dues = scanr1 min [sample.time | sample <- movie.samples]
    planned = traverse (plan sequence' pictureSets) (zip3 [0 ..] dues movie.samples)
  pictures <- evalStateT planned Buffer{held = [], waiting = [], orderBase = 0, orderLow = 0}
  case pictures of
    first : _ | first.info.flags.idrPicFlag -> Right ()
    _ -> Left "the video doesn't start with a key frame"
  pure
    Reel
      { sequenceSet = sequence'.std
      , pictureSets
      , color = sequence'.color
      , pictures
      , duration = movie.duration
      , slots = 1 + maximum [picture.self.slot | picture <- pictures]
      }

-- | Parameter sets among the samples override the ones in the file header.
parseSequences :: Movie -> Either String H264.Sequence
parseSequences movie =
  case if null (among H264.isSequence movie) then nub movie.sequenceSets else among H264.isSequence movie of
    [single] -> H264.parseSequence single
    sets -> Left ("expected one sequence parameter set, got " <> show (length sets))

parsePictures :: Movie -> Either String [Std.StdVideoH264PictureParameterSet]
parsePictures movie = do
  current <- traverse H264.parsePicture (among H264.isPicture movie)
  initial <- traverse H264.parsePicture movie.pictureSets
  if length (distinct current) < length current
    then Left "the picture parameter sets change during the video"
    else Right (distinct (current <> initial))
  where
    distinct = nubBy \one other -> one.pic_parameter_set_id == other.pic_parameter_set_id

among :: (ByteString -> Bool) -> Movie -> [ByteString]
among wanted movie = nub [unit | sample <- movie.samples, unit <- sample.units, wanted unit]

data Buffer = Buffer
  { held :: [Reference]
  , waiting :: [(Double, Int)]
  , orderBase :: Int
  , orderLow :: Int
  }

plan
  :: H264.Sequence
  -> [Std.StdVideoH264PictureParameterSet]
  -> (Int, Double, Mp4.Sample)
  -> StateT Buffer (Either String) Picture
plan sequence' pictureSets (index, due, sample) = do
  let slices = filter H264.isSlice sample.units
  headers <- lift (traverse (H264.parseSlice sequence' pictureSets) slices)
  header <- case headers of
    first : _ -> pure first
    [] -> lift (Left ("no slices in picture " <> show index))
  before <- get
  let
    buffer = if header.isIdr then before{held = [], orderBase = 0, orderLow = 0} else before
    waiting = filter ((>= due) . fst) buffer.waiting
    taken = map snd waiting <> [reference.slot | reference <- buffer.held]
    slot = until (`notElem` taken) (+ 1) 0
    (counted, top) = pictureOrder sequence'.std header buffer
    order = V.fromList [fromIntegral top, fromIntegral (top + header.orderDelta)]
    self = Reference{slot, frameNum = header.frameNum, order}
  put
    counted
      { held = if header.isReference then self : keepReferences sequence'.std header buffer.held else buffer.held
      , waiting = (sample.time, slot) : waiting
      }
  pure
    Picture
      { index
      , time = sample.time
      , due
      , slices
      , info =
          Std.StdVideoDecodeH264PictureInfo
            { flags =
                Std.StdVideoDecodeH264PictureInfoFlags
                  { field_pic_flag = False
                  , is_intra = all (.isIntra) headers
                  , idrPicFlag = header.isIdr
                  , bottom_field_flag = False
                  , is_reference = header.isReference
                  , complementary_field_pair = False
                  }
            , seq_parameter_set_id = sequence'.std.seq_parameter_set_id
            , pic_parameter_set_id = header.pictureSet
            , frame_num = fromIntegral header.frameNum
            , idr_pic_id = fromIntegral header.idrId
            , picOrderCnt = order
            }
      , self
      , references = buffer.held
      }

pictureOrder :: Std.StdVideoH264SequenceParameterSet -> Slice -> Buffer -> (Buffer, Int)
pictureOrder std header buffer
  | std.pic_order_cnt_type == Std.STD_VIDEO_H264_POC_TYPE_0 =
      let
        range = 16 `shiftL` fromIntegral std.log2_max_pic_order_cnt_lsb_minus4
        step = header.orderLow - buffer.orderLow
        base
          | step <= negate (range `div` 2) = buffer.orderBase + range
          | step > range `div` 2 = buffer.orderBase - range
          | otherwise = buffer.orderBase
        next = if header.isReference then buffer{orderBase = base, orderLow = header.orderLow} else buffer
      in
        (next, base + header.orderLow)
  | otherwise =
      let base = if header.frameNum < buffer.orderLow then buffer.orderBase + frameNumRange std else buffer.orderBase
      in ( buffer{orderBase = base, orderLow = header.frameNum}
         , 2 * (base + header.frameNum) - (if header.isReference then 0 else 1)
         )

keepReferences :: Std.StdVideoH264SequenceParameterSet -> Slice -> [Reference] -> [Reference]
keepReferences std header held = case header.marking of
  SlidingWindow -> drop (length held + 1 - max 1 (fromIntegral std.max_num_ref_frames)) (sortOn pictureNum held)
  Drop differences -> filter ((`notElem` map (header.frameNum - 1 -) differences) . pictureNum) held
  where
    pictureNum reference
      | reference.frameNum > header.frameNum = reference.frameNum - frameNumRange std
      | otherwise = reference.frameNum

frameNumRange :: Std.StdVideoH264SequenceParameterSet -> Int
frameNumRange std = 16 `shiftL` fromIntegral std.log2_max_frame_num_minus4

-- | The size in whole macroblocks.
codedExtent :: Reel -> Vk.Extent2D
codedExtent reel =
  Vk.Extent2D
    (16 * (reel.sequenceSet.pic_width_in_mbs_minus1 + 1))
    (16 * (reel.sequenceSet.pic_height_in_map_units_minus1 + 1))

-- | The size without the padding at the right and at the bottom.
visibleExtent :: Reel -> Vk.Extent2D
visibleExtent reel =
  Vk.Extent2D
    (width - 2 * reel.sequenceSet.frame_crop_right_offset)
    (height - 2 * reel.sequenceSet.frame_crop_bottom_offset)
  where
    Vk.Extent2D width height = codedExtent reel

data Playhead = Playhead
  { upcoming :: [Picture]
  , ready :: [Picture]
  }

-- | Play the reel in an endless loop.
start :: Reel -> Playhead
start reel = Playhead{upcoming = concatMap pass [0 ..], ready = []}
  where
    pass n = [shift (n * reel.duration) picture | picture <- reel.pictures]
    shift offset picture = picture{time = picture.time + offset, due = picture.due + offset}

{- | Move to the given time.

Returns the pictures to decode now, and the one to show after that.
-}
advance :: Double -> Playhead -> (Playhead, [Picture], Picture)
advance now playhead = (Playhead{upcoming, ready}, decoded, shown)
  where
    (decoded, upcoming) = span ((<= now) . (.due)) playhead.upcoming
    available = playhead.ready <> decoded
    shown = maximumBy (comparing (.time)) (filter ((<= now) . (.time)) available)
    ready = filter ((>= shown.time) . (.time)) available
