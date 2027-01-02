{-# LANGUAGE OverloadedLists #-}

{-| The H.264 side of the recording.

A key picture starts each group. The others only refer to the one before them,
so the pictures are stored in the order they are shown.
-}
module Vulkan.Video.Utils.Encoder.H264
  ( Picture (..)
  , pictureAt
  , referenceSlots
  , codedExtent
  , levelFor
  , sequenceSet
  , pictureSet
  , pictureInfo
  , referenceInfo
  , sliceHeader
  , splitUnits
  ) where

import Data.Bits (complement, (.&.))
import Data.ByteString qualified as B
import Data.Int (Int32)
import Data.Maybe (listToMaybe)
import Data.Word (Word16, Word32)
import Vulkan.Core10 qualified as Vk
import Vulkan.Video.H264 qualified as Std
import Vulkan.Video.H264Encode qualified as Std
import Vulkan.Zero (zero)

data Picture = Picture
  { isKey :: Bool
  , group :: Word16
  , frameNum :: Word32
  -- ^ The position in the group.
  , slot :: Int32
  -- ^ Where it is kept as a reference.
  }

-- | The pictures are numbered from zero, and every @interval@th is a key picture.
pictureAt :: Int -> Int -> Picture
pictureAt interval number =
  Picture
    { isKey = position == 0
    , group = fromIntegral (number `div` interval)
    , frameNum = fromIntegral position
    , slot = fromIntegral (number `mod` referenceSlots)
    }
  where
    position = number `mod` interval

-- | One for the picture itself, and one for the picture before it.
referenceSlots :: (Num a) => a
referenceSlots = 2

-- | Rounded up to whole macroblocks.
codedExtent :: Vk.Extent2D -> Vk.Extent2D
codedExtent (Vk.Extent2D width height) = Vk.Extent2D (roundUp width) (roundUp height)
  where
    roundUp size = (size + 15) .&. complement 15

{- | The lowest level for 60 pictures of this size per second, but at least 4.2.

Players use it to tell if they can keep up.
-}
levelFor :: Vk.Extent2D -> Maybe Std.StdVideoH264LevelIdc
levelFor coded = listToMaybe [level | (level, largest, fastest) <- levels, macroblocks <= largest, 60 * macroblocks <= fastest]
  where
    macroblocks = (coded.width `div` 16) * (coded.height `div` 16)
    levels =
      [ (Std.STD_VIDEO_H264_LEVEL_IDC_4_2, 8704, 522240)
      , (Std.STD_VIDEO_H264_LEVEL_IDC_5_0, 22080, 589824)
      , (Std.STD_VIDEO_H264_LEVEL_IDC_5_1, 36864, 983040)
      , (Std.STD_VIDEO_H264_LEVEL_IDC_5_2, 36864, 2073600)
      , (Std.STD_VIDEO_H264_LEVEL_IDC_6_0, 139264, 4177920)
      , (Std.STD_VIDEO_H264_LEVEL_IDC_6_1, 139264, 8355840)
      , (Std.STD_VIDEO_H264_LEVEL_IDC_6_2, 139264, 16711680)
      ]

sequenceSet :: Std.StdVideoH264LevelIdc -> Vk.Extent2D -> Std.StdVideoH264SequenceParameterSet
sequenceSet level extent =
  Std.StdVideoH264SequenceParameterSet
    { flags =
        zero
          { Std.direct_8x8_inference_flag = True
          , Std.frame_mbs_only_flag = True
          , Std.frame_cropping_flag = extent /= coded
          , Std.vui_parameters_present_flag = True
          }
    , profile_idc = Std.STD_VIDEO_H264_PROFILE_IDC_HIGH
    , level_idc = level
    , chroma_format_idc = Std.STD_VIDEO_H264_CHROMA_FORMAT_IDC_420
    , seq_parameter_set_id = 0
    , bit_depth_luma_minus8 = 0
    , bit_depth_chroma_minus8 = 0
    , log2_max_frame_num_minus4 = 12
    , pic_order_cnt_type = Std.STD_VIDEO_H264_POC_TYPE_0
    , offset_for_non_ref_pic = 0
    , offset_for_top_to_bottom_field = 0
    , log2_max_pic_order_cnt_lsb_minus4 = 12
    , max_num_ref_frames = 1
    , pic_width_in_mbs_minus1 = coded.width `div` 16 - 1
    , pic_height_in_map_units_minus1 = coded.height `div` 16 - 1
    , frame_crop_left_offset = 0
    , frame_crop_right_offset = (coded.width - extent.width) `div` 2
    , frame_crop_top_offset = 0
    , frame_crop_bottom_offset = (coded.height - extent.height) `div` 2
    , offsetForRefFrame = []
    , scalingLists = Nothing
    , sequenceParameterSetVui = Just videoUsability
    }
  where
    coded = codedExtent extent

videoUsability :: Std.StdVideoH264SequenceParameterSetVui
videoUsability =
  Std.StdVideoH264SequenceParameterSetVui
    { flags =
        zero
          { Std.video_signal_type_present_flag = True
          , Std.color_description_present_flag = True
          , Std.bitstream_restriction_flag = True
          }
    , aspect_ratio_idc = zero
    , sar_width = 0
    , sar_height = 0
    , video_format = 5
    , colour_primaries = bt709
    , transfer_characteristics = bt709
    , matrix_coefficients = bt709
    , num_units_in_tick = 0
    , time_scale = 0
    , max_num_reorder_frames = 0
    , max_dec_frame_buffering = 1
    , chroma_sample_loc_type_top_field = 0
    , chroma_sample_loc_type_bottom_field = 0
    , hrdParameters = Nothing
    }
  where
    bt709 = 1

pictureSet :: Bool -> Std.StdVideoH264PictureParameterSet
pictureSet transform8x8 =
  Std.StdVideoH264PictureParameterSet
    { flags =
        zero
          { Std.transform_8x8_mode_flag = transform8x8
          , Std.deblocking_filter_control_present_flag = True
          , Std.entropy_coding_mode_flag = True
          }
    , seq_parameter_set_id = 0
    , pic_parameter_set_id = 0
    , num_ref_idx_l0_default_active_minus1 = 0
    , num_ref_idx_l1_default_active_minus1 = 0
    , weighted_bipred_idc = Std.STD_VIDEO_H264_WEIGHTED_BIPRED_IDC_DEFAULT
    , pic_init_qp_minus26 = 0
    , pic_init_qs_minus26 = 0
    , chroma_qp_index_offset = 0
    , second_chroma_qp_index_offset = 0
    , scalingLists = Nothing
    }

pictureInfo :: Picture -> Maybe Picture -> Std.StdVideoEncodeH264PictureInfo
pictureInfo picture reference =
  Std.StdVideoEncodeH264PictureInfo
    { flags = zero{Std.idrPicFlag = picture.isKey, Std.is_reference = True}
    , seq_parameter_set_id = 0
    , pic_parameter_set_id = 0
    , idr_pic_id = picture.group
    , primary_pic_type = pictureType picture
    , frame_num = picture.frameNum
    , picOrderCnt = order picture
    , temporal_id = 0
    , refLists =
        Just
          Std.StdVideoEncodeH264ReferenceListsInfo
            { flags = zero
            , num_ref_idx_l0_active_minus1 = 0
            , num_ref_idx_l1_active_minus1 = 0
            , refPicList0 = B.take Std.STD_VIDEO_H264_MAX_NUM_LIST_REF (foldMap (B.singleton . fromIntegral . (.slot)) reference <> unused)
            , refPicList1 = unused
            , refList0ModOperations = []
            , refList1ModOperations = []
            , refPicMarkingOperations = []
            }
    }
  where
    unused = B.replicate Std.STD_VIDEO_H264_MAX_NUM_LIST_REF Std.STD_VIDEO_H264_NO_REFERENCE_PICTURE

referenceInfo :: Picture -> Std.StdVideoEncodeH264ReferenceInfo
referenceInfo picture =
  Std.StdVideoEncodeH264ReferenceInfo
    { flags = zero
    , primary_pic_type = pictureType picture
    , frameNum = picture.frameNum
    , picOrderCnt = order picture
    , long_term_pic_num = 0
    , long_term_frame_idx = 0
    , temporal_id = 0
    }

sliceHeader :: Picture -> Std.StdVideoEncodeH264SliceHeader
sliceHeader picture =
  Std.StdVideoEncodeH264SliceHeader
    { flags = zero
    , first_mb_in_slice = 0
    , slice_type = if picture.isKey then Std.STD_VIDEO_H264_SLICE_TYPE_I else Std.STD_VIDEO_H264_SLICE_TYPE_P
    , slice_alpha_c0_offset_div2 = 0
    , slice_beta_offset_div2 = 0
    , slice_qp_delta = 0
    , cabac_init_idc = Std.STD_VIDEO_H264_CABAC_INIT_IDC_0
    , disable_deblocking_filter_idc = Std.STD_VIDEO_H264_DISABLE_DEBLOCKING_FILTER_IDC_DISABLED
    , weightTable = Nothing
    }

pictureType :: Picture -> Std.StdVideoH264PictureType
pictureType picture = if picture.isKey then Std.STD_VIDEO_H264_PICTURE_TYPE_IDR else Std.STD_VIDEO_H264_PICTURE_TYPE_P

-- | Counted in fields, two for each picture.
order :: Picture -> Int32
order picture = 2 * fromIntegral picture.frameNum

-- | The NAL units between the start codes.
splitUnits :: B.ByteString -> [B.ByteString]
splitUnits bytes = case B.breakSubstring startCode bytes of
  (_, "") -> []
  (_, rest) ->
    let (unit, next) = B.breakSubstring startCode (B.drop (B.length startCode) rest)
    in B.dropWhileEnd (== 0) unit : splitUnits next
  where
    startCode = "\0\0\1"
