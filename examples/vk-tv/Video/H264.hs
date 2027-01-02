{-# LANGUAGE OverloadedRecordDot #-}

{-| H.264 headers, as far as the GPU leaves them to us.

The hardware decodes the slices, but it has to be told what is in the parameter
sets, and which pictures the slices refer to.

Only progressive 8-bit 4:2:0 video without long-term references is supported.
This is what most encoders produce by default.
-}
module Video.H264
  ( Sequence (..)
  , Color (..)
  , parseSequence
  , parsePicture
  , Slice (..)
  , Marking (..)
  , isSequence
  , isPicture
  , isSlice
  , parseSlice
  ) where

import Control.Monad (replicateM, replicateM_, void, when)
import Control.Monad.Trans.Class (lift)
import Control.Monad.Trans.State.Strict (StateT (..), evalStateT, gets)
import Data.Bits (testBit, (.&.))
import Data.ByteString (ByteString)
import qualified Data.ByteString as B
import Data.List (elemIndex)
import Data.Word (Word8)
import qualified Vulkan.Video.H264 as Std

data Sequence = Sequence
  { std :: Std.StdVideoH264SequenceParameterSet
  , color :: Color
  }

-- | How to get from Y′CbCr to RGB.
data Color = Color
  { matrix :: Int
  -- ^ @matrix_coefficients@, 2 when unspecified.
  , fullRange :: Bool
  }

-- | Parse a sequence parameter set.
parseSequence :: ByteString -> Either String Sequence
parseSequence = parseUnit do
  profile <- u 8 :: Bits Int
  constraint_set0_flag <- flag
  constraint_set1_flag <- flag
  constraint_set2_flag <- flag
  constraint_set3_flag <- flag
  constraint_set4_flag <- flag
  constraint_set5_flag <- flag
  skip (u 2)
  level_idc <- u 8 >>= level
  seq_parameter_set_id <- ue
  qpprime_y_zero_transform_bypass_flag <- if profile >= 100 then fidelityExtensions else pure False
  log2_max_frame_num_minus4 <- ue
  orderType <- ue :: Bits Int
  when (orderType == 1) $ unsupported "picture order count type 1"
  log2_max_pic_order_cnt_lsb_minus4 <- if orderType == 0 then ue else pure 0
  max_num_ref_frames <- ue
  gaps_in_frame_num_value_allowed_flag <- flag
  pic_width_in_mbs_minus1 <- ue
  pic_height_in_map_units_minus1 <- ue
  frame_mbs_only_flag <- flag
  when (not frame_mbs_only_flag) $ unsupported "interlaced video"
  direct_8x8_inference_flag <- flag
  frame_cropping_flag <- flag
  let crop = if frame_cropping_flag then ue else pure 0
  frame_crop_left_offset <- crop
  frame_crop_right_offset <- crop
  frame_crop_top_offset <- crop
  frame_crop_bottom_offset <- crop
  hasUsability <- flag
  color <- if hasUsability then usability else pure Color{matrix = unspecified, fullRange = False}
  let
    flags =
      Std.StdVideoH264SpsFlags
        { mb_adaptive_frame_field_flag = False
        , delta_pic_order_always_zero_flag = False
        , separate_colour_plane_flag = False
        , seq_scaling_matrix_present_flag = False
        , vui_parameters_present_flag = False
        , ..
        }
    std =
      Std.StdVideoH264SequenceParameterSet
        { profile_idc = Std.StdVideoH264ProfileIdc (fromIntegral profile)
        , chroma_format_idc = Std.STD_VIDEO_H264_CHROMA_FORMAT_IDC_420
        , bit_depth_luma_minus8 = 0
        , bit_depth_chroma_minus8 = 0
        , pic_order_cnt_type = Std.StdVideoH264PocType (fromIntegral orderType)
        , offset_for_non_ref_pic = 0
        , offset_for_top_to_bottom_field = 0
        , offsetForRefFrame = mempty
        , scalingLists = Nothing
        , sequenceParameterSetVui = Nothing
        , ..
        }
  pure Sequence{..}

level :: Int -> Bits Std.StdVideoH264LevelIdc
level idc = case elemIndex idc known of
  Just index -> pure (Std.StdVideoH264LevelIdc (fromIntegral index))
  Nothing -> unsupported ("level " <> show idc)
  where
    known = [10, 11, 12, 13, 20, 21, 22, 30, 31, 32, 40, 41, 42, 50, 51, 52, 60, 61, 62]

fidelityExtensions :: Bits Bool
fidelityExtensions = do
  chroma <- ue :: Bits Int
  when (chroma /= 1) $ unsupported "chroma subsampling other than 4:2:0"
  lumaDepth <- ue :: Bits Int
  chromaDepth <- ue
  when (lumaDepth + chromaDepth /= 0) $ unsupported "more than 8 bits per component"
  bypass <- flag
  scaling <- flag
  when scaling $ unsupported "custom scaling lists"
  pure bypass

usability :: Bits Color
usability = do
  hasAspect <- flag
  when hasAspect do
    aspect <- u 8 :: Bits Int
    when (aspect == customAspect) $ skip (u 32)
  hasOverscan <- flag
  when hasOverscan $ skip (u 1)
  hasSignal <- flag
  if hasSignal
    then do
      skip (u 3)
      fullRange <- flag
      hasColor <- flag
      matrix <- if hasColor then skip (u 16) *> u 8 else pure unspecified
      pure Color{matrix, fullRange}
    else pure Color{matrix = unspecified, fullRange = False}
  where
    customAspect = 255

unspecified :: Int
unspecified = 2

-- | Parse a picture parameter set.
parsePicture :: ByteString -> Either String Std.StdVideoH264PictureParameterSet
parsePicture = parseUnit do
  pic_parameter_set_id <- ue
  seq_parameter_set_id <- ue
  entropy_coding_mode_flag <- flag
  bottom_field_pic_order_in_frame_present_flag <- flag
  sliceGroups <- ue :: Bits Int
  when (sliceGroups /= 0) $ unsupported "slice groups"
  num_ref_idx_l0_default_active_minus1 <- ue
  num_ref_idx_l1_default_active_minus1 <- ue
  weighted_pred_flag <- flag
  weighted_bipred_idc <- Std.StdVideoH264WeightedBipredIdc <$> u 2
  pic_init_qp_minus26 <- se
  pic_init_qs_minus26 <- se
  chroma_qp_index_offset <- se
  deblocking_filter_control_present_flag <- flag
  constrained_intra_pred_flag <- flag
  redundant_pic_cnt_present_flag <- flag
  extended <- gets (or . drop 1)
  transform_8x8_mode_flag <- if extended then flag else pure False
  scaling <- if extended then flag else pure False
  when scaling $ unsupported "custom scaling lists"
  second_chroma_qp_index_offset <- if extended then se else pure chroma_qp_index_offset
  pure
    Std.StdVideoH264PictureParameterSet
      { flags = Std.StdVideoH264PpsFlags{pic_scaling_matrix_present_flag = False, ..}
      , scalingLists = Nothing
      , ..
      }

-- | What the decoder can't find out from a slice by itself.
data Slice = Slice
  { isIdr :: Bool
  , isReference :: Bool
  , isIntra :: Bool
  , pictureSet :: Word8
  , frameNum :: Int
  , idrId :: Int
  , orderLow :: Int
  , orderDelta :: Int
  , marking :: Marking
  }

-- | Which references to drop after the picture.
data Marking
  = -- | The oldest one, when there is no space left.
    SlidingWindow
  | -- | The ones with these @difference_of_pic_nums_minus1@.
    Drop [Int]

isSequence :: ByteString -> Bool
isSequence unit = unitType unit == 7

isPicture :: ByteString -> Bool
isPicture unit = unitType unit == 8

isSlice :: ByteString -> Bool
isSlice unit = unitType unit `elem` [1, 5]

unitType :: ByteString -> Word8
unitType unit = if B.null unit then 0 else B.head unit .&. 31

-- | Parse the header of a slice.
parseSlice :: Sequence -> [Std.StdVideoH264PictureParameterSet] -> ByteString -> Either String Slice
parseSlice Sequence{std} pictureSets unit = flip parseUnit unit do
  skip ue
  kind <- (`mod` 5) <$> ue :: Bits Int
  pictureSet <- ue
  pps <- case [set | set <- pictureSets, set.pic_parameter_set_id == pictureSet] of
    set : _ -> pure set
    [] -> lift (Left ("missing picture parameter set " <> show pictureSet))
  frameNum <- u (fromIntegral std.log2_max_frame_num_minus4 + 4)
  idrId <- if isIdr then ue else pure 0
  let ordered = std.pic_order_cnt_type == Std.STD_VIDEO_H264_POC_TYPE_0
  orderLow <- if ordered then u (fromIntegral std.log2_max_pic_order_cnt_lsb_minus4 + 4) else pure 0
  orderDelta <- if ordered && pps.flags.bottom_field_pic_order_in_frame_present_flag then se else pure 0
  when pps.flags.redundant_pic_cnt_present_flag $ skip ue
  let
    isB = kind == 1
    isP = kind == 0 || kind == 3
  when isB $ skip (u 1)
  overridden <- if isP || isB then flag else pure False
  let active count = if overridden then ue else pure (fromIntegral count) :: Bits Int
  forward <- if isP || isB then active pps.num_ref_idx_l0_default_active_minus1 else pure 0
  backward <- if isB then active pps.num_ref_idx_l1_default_active_minus1 else pure 0
  when (isP || isB) skipReordering
  when isB skipReordering
  let explicitB = pps.weighted_bipred_idc == Std.STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_EXPLICIT
  when (isP && pps.flags.weighted_pred_flag || isB && explicitB) do
    replicateM_ 2 (skip ue)
    replicateM_ (forward + 1) skipWeights
    when isB $ replicateM_ (backward + 1) skipWeights
  marking <- if isReference then referenceMarking isIdr else pure SlidingWindow
  pure Slice{isIntra = kind == 2 || kind == 4, ..}
  where
    isIdr = unitType unit == 5
    isReference = B.head unit .&. 0x60 /= 0

skipReordering :: Bits ()
skipReordering = do
  present <- flag
  when present loop
  where
    loop = do
      operation <- ue :: Bits Int
      when (operation /= 3) $ skip ue *> loop

skipWeights :: Bits ()
skipWeights = do
  luma <- flag
  when luma $ replicateM_ 2 (skip se)
  chroma <- flag
  when chroma $ replicateM_ 4 (skip se)

referenceMarking :: Bool -> Bits Marking
referenceMarking isIdr
  | isIdr = do
      skip (u 1)
      longTerm <- flag
      when longTerm $ unsupported "long-term references"
      pure SlidingWindow
  | otherwise = do
      adaptive <- flag
      if adaptive then Drop <$> operations else pure SlidingWindow
  where
    operations =
      (ue :: Bits Int) >>= \case
        0 -> pure []
        1 -> (:) <$> ue <*> operations
        _ -> unsupported "long-term references"

type Bits = StateT [Bool] (Either String)

parseUnit :: Bits a -> ByteString -> Either String a
parseUnit parser = evalStateT parser . concatMap bits . unescape . B.unpack . B.drop 1
  where
    bits byte = map (testBit byte) [7, 6 .. 0]

unescape :: [Word8] -> [Word8]
unescape = \case
  0 : 0 : 3 : rest -> 0 : 0 : unescape rest
  byte : rest -> byte : unescape rest
  [] -> []

unsupported :: String -> Bits a
unsupported what = lift (Left ("unsupported H.264 feature: " <> what))

skip :: Bits Int -> Bits ()
skip = void

flag :: Bits Bool
flag = StateT \case
  bit : rest -> Right (bit, rest)
  [] -> Left "truncated H.264 header"

u :: (Num a) => Int -> Bits a
u size = foldl (\n bit -> 2 * n + (if bit then 1 else 0)) 0 <$> replicateM size flag

ue :: (Num a) => Bits a
ue = go 0
  where
    go zeros = do
      stop <- flag
      if stop then (+ (2 ^ zeros - 1)) <$> u zeros else go (zeros + 1)

se :: (Num a) => Bits a
se = do
  code <- ue :: Bits Int
  pure (fromIntegral (if odd code then (code + 1) `div` 2 else negate (code `div` 2)))
