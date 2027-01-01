{-# language CPP #-}
-- No documentation found for Chapter "VP9"
module Vulkan.Video.VP9  ( StdVideoVP9ColorConfigFlags(..)
                         , StdVideoVP9ColorConfig(..)
                         , StdVideoVP9LoopFilterFlags(..)
                         , StdVideoVP9LoopFilter(..)
                         , StdVideoVP9SegmentationFlags(..)
                         , StdVideoVP9Segmentation(..)
                         , StdVideoVP9Profile( STD_VIDEO_VP9_PROFILE_0
                                             , STD_VIDEO_VP9_PROFILE_1
                                             , STD_VIDEO_VP9_PROFILE_2
                                             , STD_VIDEO_VP9_PROFILE_3
                                             , STD_VIDEO_VP9_PROFILE_INVALID
                                             , ..
                                             )
                         , StdVideoVP9Level( STD_VIDEO_VP9_LEVEL_1_0
                                           , STD_VIDEO_VP9_LEVEL_1_1
                                           , STD_VIDEO_VP9_LEVEL_2_0
                                           , STD_VIDEO_VP9_LEVEL_2_1
                                           , STD_VIDEO_VP9_LEVEL_3_0
                                           , STD_VIDEO_VP9_LEVEL_3_1
                                           , STD_VIDEO_VP9_LEVEL_4_0
                                           , STD_VIDEO_VP9_LEVEL_4_1
                                           , STD_VIDEO_VP9_LEVEL_5_0
                                           , STD_VIDEO_VP9_LEVEL_5_1
                                           , STD_VIDEO_VP9_LEVEL_5_2
                                           , STD_VIDEO_VP9_LEVEL_6_0
                                           , STD_VIDEO_VP9_LEVEL_6_1
                                           , STD_VIDEO_VP9_LEVEL_6_2
                                           , STD_VIDEO_VP9_LEVEL_INVALID
                                           , ..
                                           )
                         , StdVideoVP9FrameType( STD_VIDEO_VP9_FRAME_TYPE_KEY
                                               , STD_VIDEO_VP9_FRAME_TYPE_NON_KEY
                                               , STD_VIDEO_VP9_FRAME_TYPE_INVALID
                                               , ..
                                               )
                         , StdVideoVP9ReferenceName( STD_VIDEO_VP9_REFERENCE_NAME_INTRA_FRAME
                                                   , STD_VIDEO_VP9_REFERENCE_NAME_LAST_FRAME
                                                   , STD_VIDEO_VP9_REFERENCE_NAME_GOLDEN_FRAME
                                                   , STD_VIDEO_VP9_REFERENCE_NAME_ALTREF_FRAME
                                                   , STD_VIDEO_VP9_REFERENCE_NAME_INVALID
                                                   , ..
                                                   )
                         , StdVideoVP9InterpolationFilter( STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP
                                                         , STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP_SMOOTH
                                                         , STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP_SHARP
                                                         , STD_VIDEO_VP9_INTERPOLATION_FILTER_BILINEAR
                                                         , STD_VIDEO_VP9_INTERPOLATION_FILTER_SWITCHABLE
                                                         , STD_VIDEO_VP9_INTERPOLATION_FILTER_INVALID
                                                         , ..
                                                         )
                         , StdVideoVP9ColorSpace( STD_VIDEO_VP9_COLOR_SPACE_UNKNOWN
                                                , STD_VIDEO_VP9_COLOR_SPACE_BT_601
                                                , STD_VIDEO_VP9_COLOR_SPACE_BT_709
                                                , STD_VIDEO_VP9_COLOR_SPACE_SMPTE_170
                                                , STD_VIDEO_VP9_COLOR_SPACE_SMPTE_240
                                                , STD_VIDEO_VP9_COLOR_SPACE_BT_2020
                                                , STD_VIDEO_VP9_COLOR_SPACE_RESERVED
                                                , STD_VIDEO_VP9_COLOR_SPACE_RGB
                                                , STD_VIDEO_VP9_COLOR_SPACE_INVALID
                                                , ..
                                                )
                         , STD_VIDEO_VP9_NUM_REF_FRAMES
                         , pattern STD_VIDEO_VP9_NUM_REF_FRAMES
                         , STD_VIDEO_VP9_REFS_PER_FRAME
                         , pattern STD_VIDEO_VP9_REFS_PER_FRAME
                         , STD_VIDEO_VP9_MAX_REF_FRAMES
                         , pattern STD_VIDEO_VP9_MAX_REF_FRAMES
                         , STD_VIDEO_VP9_LOOP_FILTER_ADJUSTMENTS
                         , pattern STD_VIDEO_VP9_LOOP_FILTER_ADJUSTMENTS
                         , STD_VIDEO_VP9_MAX_SEGMENTS
                         , pattern STD_VIDEO_VP9_MAX_SEGMENTS
                         , STD_VIDEO_VP9_SEG_LVL_MAX
                         , pattern STD_VIDEO_VP9_SEG_LVL_MAX
                         , STD_VIDEO_VP9_MAX_SEGMENTATION_TREE_PROBS
                         , pattern STD_VIDEO_VP9_MAX_SEGMENTATION_TREE_PROBS
                         , STD_VIDEO_VP9_MAX_SEGMENTATION_PRED_PROB
                         , pattern STD_VIDEO_VP9_MAX_SEGMENTATION_PRED_PROB
                         ) where

import Vulkan.CStruct.Utils (FixedArray)
import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import Control.Monad (unless)
import Data.Bits ((.|.))
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Utils (fillBytes)
import GHC.Bits (testBit)
import GHC.IO (throwIO)
import Foreign.Ptr (plusPtr)
import GHC.Show (showsPrec)
import Data.Vector (generateM)
import qualified Data.Vector (imapM_)
import qualified Data.Vector (length)
import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (FromCStruct(..))
import Vulkan.CStruct (ToCStruct)
import Vulkan.CStruct (ToCStruct(..))
import Vulkan.Zero (Zero)
import Vulkan.Zero (Zero(..))
import Data.Typeable (Typeable)
import Foreign.Storable (Storable)
import Foreign.Storable (Storable(peek))
import Foreign.Storable (Storable(poke))
import qualified Foreign.Storable (Storable(..))
import GHC.Generics (Generic)
import GHC.IO.Exception (IOErrorType(..))
import GHC.IO.Exception (IOException(..))
import Data.Int (Int16)
import Data.Int (Int32)
import Data.Int (Int8)
import Foreign.Ptr (Ptr)
import GHC.Read (Read(readPrec))
import GHC.Show (Show(showsPrec))
import Data.Word (Word32)
import Data.Word (Word8)
import Data.ByteString (ByteString)
import Data.Kind (Type)
import Data.Vector (Vector)
import Vulkan.CStruct.Utils (advancePtrBytes)
import Vulkan.CStruct.Utils (flagBit)
import Vulkan.CStruct.Utils (lowerArrayPtr)
import Vulkan.CStruct.Utils (peekByteStringFromSizedVectorPtr)
import Vulkan.CStruct.Utils (pokeFixedLengthByteString)
-- No documentation found for TopLevel "StdVideoVP9ColorConfigFlags"
data StdVideoVP9ColorConfigFlags = StdVideoVP9ColorConfigFlags
  { -- No documentation found for Nested "StdVideoVP9ColorConfigFlags" "color_range"
    color_range :: Bool }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoVP9ColorConfigFlags)
#endif
deriving instance Show StdVideoVP9ColorConfigFlags

instance ToCStruct StdVideoVP9ColorConfigFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoVP9ColorConfigFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (color_range))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoVP9ColorConfigFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let color_range = testBit bits 0
    pure $ StdVideoVP9ColorConfigFlags
             color_range

instance Storable StdVideoVP9ColorConfigFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoVP9ColorConfigFlags where
  zero = StdVideoVP9ColorConfigFlags
           False


-- No documentation found for TopLevel "StdVideoVP9ColorConfig"
data StdVideoVP9ColorConfig = StdVideoVP9ColorConfig
  { -- No documentation found for Nested "StdVideoVP9ColorConfig" "flags"
    flags :: StdVideoVP9ColorConfigFlags
  , -- No documentation found for Nested "StdVideoVP9ColorConfig" "BitDepth"
    bitDepth :: Word8
  , -- No documentation found for Nested "StdVideoVP9ColorConfig" "subsampling_x"
    subsampling_x :: Word8
  , -- No documentation found for Nested "StdVideoVP9ColorConfig" "subsampling_y"
    subsampling_y :: Word8
  , -- No documentation found for Nested "StdVideoVP9ColorConfig" "color_space"
    color_space :: StdVideoVP9ColorSpace
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoVP9ColorConfig)
#endif
deriving instance Show StdVideoVP9ColorConfig

instance ToCStruct StdVideoVP9ColorConfig where
  withCStruct x f = allocaBytes 12 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoVP9ColorConfig{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoVP9ColorConfigFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (bitDepth)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (subsampling_x)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (subsampling_y)
    poke ((p `plusPtr` 7 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 8 :: Ptr StdVideoVP9ColorSpace)) (color_space)
    f
  cStructSize = 12
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoVP9ColorConfigFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 7 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 8 :: Ptr StdVideoVP9ColorSpace)) (zero)
    f

instance FromCStruct StdVideoVP9ColorConfig where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoVP9ColorConfigFlags ((p `plusPtr` 0 :: Ptr StdVideoVP9ColorConfigFlags))
    bitDepth <- peek @Word8 ((p `plusPtr` 4 :: Ptr Word8))
    subsampling_x <- peek @Word8 ((p `plusPtr` 5 :: Ptr Word8))
    subsampling_y <- peek @Word8 ((p `plusPtr` 6 :: Ptr Word8))
    color_space <- peek @StdVideoVP9ColorSpace ((p `plusPtr` 8 :: Ptr StdVideoVP9ColorSpace))
    pure $ StdVideoVP9ColorConfig
             flags bitDepth subsampling_x subsampling_y color_space

instance Storable StdVideoVP9ColorConfig where
  sizeOf ~_ = 12
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoVP9ColorConfig where
  zero = StdVideoVP9ColorConfig
           zero
           zero
           zero
           zero
           zero


-- No documentation found for TopLevel "StdVideoVP9LoopFilterFlags"
data StdVideoVP9LoopFilterFlags = StdVideoVP9LoopFilterFlags
  { -- No documentation found for Nested "StdVideoVP9LoopFilterFlags" "loop_filter_delta_enabled"
    loop_filter_delta_enabled :: Bool
  , -- No documentation found for Nested "StdVideoVP9LoopFilterFlags" "loop_filter_delta_update"
    loop_filter_delta_update :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoVP9LoopFilterFlags)
#endif
deriving instance Show StdVideoVP9LoopFilterFlags

instance ToCStruct StdVideoVP9LoopFilterFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoVP9LoopFilterFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (loop_filter_delta_enabled)) .|.
                                           (flagBit 1 (loop_filter_delta_update))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoVP9LoopFilterFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let loop_filter_delta_enabled = testBit bits 0
    let loop_filter_delta_update = testBit bits 1
    pure $ StdVideoVP9LoopFilterFlags
             loop_filter_delta_enabled loop_filter_delta_update

instance Storable StdVideoVP9LoopFilterFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoVP9LoopFilterFlags where
  zero = StdVideoVP9LoopFilterFlags
           False
           False


-- No documentation found for TopLevel "StdVideoVP9LoopFilter"
data StdVideoVP9LoopFilter = StdVideoVP9LoopFilter
  { -- No documentation found for Nested "StdVideoVP9LoopFilter" "flags"
    flags :: StdVideoVP9LoopFilterFlags
  , -- No documentation found for Nested "StdVideoVP9LoopFilter" "loop_filter_level"
    loop_filter_level :: Word8
  , -- No documentation found for Nested "StdVideoVP9LoopFilter" "loop_filter_sharpness"
    loop_filter_sharpness :: Word8
  , -- No documentation found for Nested "StdVideoVP9LoopFilter" "update_ref_delta"
    update_ref_delta :: Word8
  , -- No documentation found for Nested "StdVideoVP9LoopFilter" "loop_filter_ref_deltas"
    loop_filter_ref_deltas :: Vector Int8
  , -- No documentation found for Nested "StdVideoVP9LoopFilter" "update_mode_delta"
    update_mode_delta :: Word8
  , -- No documentation found for Nested "StdVideoVP9LoopFilter" "loop_filter_mode_deltas"
    loop_filter_mode_deltas :: Vector Int8
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoVP9LoopFilter)
#endif
deriving instance Show StdVideoVP9LoopFilter

instance ToCStruct StdVideoVP9LoopFilter where
  withCStruct x f = allocaBytes 16 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoVP9LoopFilter{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoVP9LoopFilterFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (loop_filter_level)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (loop_filter_sharpness)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (update_ref_delta)
    let pLoop_filter_ref_deltas = (p `plusPtr` 7 :: Ptr (FixedArray STD_VIDEO_VP9_MAX_REF_FRAMES Int8))
    fillBytes pLoop_filter_ref_deltas 0 4
    unless ((Data.Vector.length $ (loop_filter_ref_deltas)) <= STD_VIDEO_VP9_MAX_REF_FRAMES) $
      throwIO $ IOError Nothing InvalidArgument "" "loop_filter_ref_deltas is too long, a maximum of STD_VIDEO_VP9_MAX_REF_FRAMES elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pLoop_filter_ref_deltas) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (loop_filter_ref_deltas)
    poke ((p `plusPtr` 11 :: Ptr Word8)) (update_mode_delta)
    let pLoop_filter_mode_deltas = (p `plusPtr` 12 :: Ptr (FixedArray STD_VIDEO_VP9_LOOP_FILTER_ADJUSTMENTS Int8))
    fillBytes pLoop_filter_mode_deltas 0 2
    unless ((Data.Vector.length $ (loop_filter_mode_deltas)) <= STD_VIDEO_VP9_LOOP_FILTER_ADJUSTMENTS) $
      throwIO $ IOError Nothing InvalidArgument "" "loop_filter_mode_deltas is too long, a maximum of STD_VIDEO_VP9_LOOP_FILTER_ADJUSTMENTS elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pLoop_filter_mode_deltas) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (loop_filter_mode_deltas)
    f
  cStructSize = 16
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoVP9LoopFilterFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 11 :: Ptr Word8)) (zero)
    f

instance FromCStruct StdVideoVP9LoopFilter where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoVP9LoopFilterFlags ((p `plusPtr` 0 :: Ptr StdVideoVP9LoopFilterFlags))
    loop_filter_level <- peek @Word8 ((p `plusPtr` 4 :: Ptr Word8))
    loop_filter_sharpness <- peek @Word8 ((p `plusPtr` 5 :: Ptr Word8))
    update_ref_delta <- peek @Word8 ((p `plusPtr` 6 :: Ptr Word8))
    loop_filter_ref_deltas <- generateM (STD_VIDEO_VP9_MAX_REF_FRAMES) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 7 :: Ptr (FixedArray STD_VIDEO_VP9_MAX_REF_FRAMES Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    update_mode_delta <- peek @Word8 ((p `plusPtr` 11 :: Ptr Word8))
    loop_filter_mode_deltas <- generateM (STD_VIDEO_VP9_LOOP_FILTER_ADJUSTMENTS) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 12 :: Ptr (FixedArray STD_VIDEO_VP9_LOOP_FILTER_ADJUSTMENTS Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    pure $ StdVideoVP9LoopFilter
             flags
             loop_filter_level
             loop_filter_sharpness
             update_ref_delta
             loop_filter_ref_deltas
             update_mode_delta
             loop_filter_mode_deltas

instance Storable StdVideoVP9LoopFilter where
  sizeOf ~_ = 16
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoVP9LoopFilter where
  zero = StdVideoVP9LoopFilter
           zero
           zero
           zero
           zero
           mempty
           zero
           mempty


-- No documentation found for TopLevel "StdVideoVP9SegmentationFlags"
data StdVideoVP9SegmentationFlags = StdVideoVP9SegmentationFlags
  { -- No documentation found for Nested "StdVideoVP9SegmentationFlags" "segmentation_update_map"
    segmentation_update_map :: Bool
  , -- No documentation found for Nested "StdVideoVP9SegmentationFlags" "segmentation_temporal_update"
    segmentation_temporal_update :: Bool
  , -- No documentation found for Nested "StdVideoVP9SegmentationFlags" "segmentation_update_data"
    segmentation_update_data :: Bool
  , -- No documentation found for Nested "StdVideoVP9SegmentationFlags" "segmentation_abs_or_delta_update"
    segmentation_abs_or_delta_update :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoVP9SegmentationFlags)
#endif
deriving instance Show StdVideoVP9SegmentationFlags

instance ToCStruct StdVideoVP9SegmentationFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoVP9SegmentationFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (segmentation_update_map)) .|.
                                           (flagBit 1 (segmentation_temporal_update)) .|.
                                           (flagBit 2 (segmentation_update_data)) .|.
                                           (flagBit 3 (segmentation_abs_or_delta_update))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoVP9SegmentationFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let segmentation_update_map = testBit bits 0
    let segmentation_temporal_update = testBit bits 1
    let segmentation_update_data = testBit bits 2
    let segmentation_abs_or_delta_update = testBit bits 3
    pure $ StdVideoVP9SegmentationFlags
             segmentation_update_map
             segmentation_temporal_update
             segmentation_update_data
             segmentation_abs_or_delta_update

instance Storable StdVideoVP9SegmentationFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoVP9SegmentationFlags where
  zero = StdVideoVP9SegmentationFlags
           False
           False
           False
           False


-- No documentation found for TopLevel "StdVideoVP9Segmentation"
data StdVideoVP9Segmentation = StdVideoVP9Segmentation
  { -- No documentation found for Nested "StdVideoVP9Segmentation" "flags"
    flags :: StdVideoVP9SegmentationFlags
  , -- No documentation found for Nested "StdVideoVP9Segmentation" "segmentation_tree_probs"
    segmentation_tree_probs :: ByteString
  , -- No documentation found for Nested "StdVideoVP9Segmentation" "segmentation_pred_prob"
    segmentation_pred_prob :: ByteString
  , -- No documentation found for Nested "StdVideoVP9Segmentation" "FeatureEnabled"
    featureEnabled :: ByteString
  , -- No documentation found for Nested "StdVideoVP9Segmentation" "FeatureData"
    featureData :: Vector (Vector Int16)
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoVP9Segmentation)
#endif
deriving instance Show StdVideoVP9Segmentation

instance ToCStruct StdVideoVP9Segmentation where
  withCStruct x f = allocaBytes 88 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoVP9Segmentation{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoVP9SegmentationFlags)) (flags)
    pokeFixedLengthByteString ((p `plusPtr` 4 :: Ptr (FixedArray STD_VIDEO_VP9_MAX_SEGMENTATION_TREE_PROBS Word8))) (segmentation_tree_probs)
    pokeFixedLengthByteString ((p `plusPtr` 11 :: Ptr (FixedArray STD_VIDEO_VP9_MAX_SEGMENTATION_PRED_PROB Word8))) (segmentation_pred_prob)
    pokeFixedLengthByteString ((p `plusPtr` 14 :: Ptr (FixedArray STD_VIDEO_VP9_MAX_SEGMENTS Word8))) (featureEnabled)
    let pFeatureData = (p `plusPtr` 22 :: Ptr (FixedArray STD_VIDEO_VP9_MAX_SEGMENTS (FixedArray STD_VIDEO_VP9_SEG_LVL_MAX Int16)))
    fillBytes pFeatureData 0 64
    unless ((Data.Vector.length $ (featureData)) <= STD_VIDEO_VP9_MAX_SEGMENTS) $
      throwIO $ IOError Nothing InvalidArgument "" "FeatureData is too long, a maximum of STD_VIDEO_VP9_MAX_SEGMENTS elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> do
      unless ((Data.Vector.length $ (e)) <= STD_VIDEO_VP9_SEG_LVL_MAX) $
        throwIO $ IOError Nothing InvalidArgument "" "FeatureData is too long, a maximum of STD_VIDEO_VP9_SEG_LVL_MAX elements are allowed" Nothing Nothing
      Data.Vector.imapM_ (\i' e' -> poke ((lowerArrayPtr ((lowerArrayPtr pFeatureData) `plusPtr` (8 * (i)) :: Ptr (FixedArray STD_VIDEO_VP9_SEG_LVL_MAX Int16))) `plusPtr` (2 * (i')) :: Ptr Int16) (e')) (e)) (featureData)
    f
  cStructSize = 88
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoVP9SegmentationFlags)) (zero)
    pokeFixedLengthByteString ((p `plusPtr` 4 :: Ptr (FixedArray STD_VIDEO_VP9_MAX_SEGMENTATION_TREE_PROBS Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 11 :: Ptr (FixedArray STD_VIDEO_VP9_MAX_SEGMENTATION_PRED_PROB Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 14 :: Ptr (FixedArray STD_VIDEO_VP9_MAX_SEGMENTS Word8))) (mempty)
    f

instance FromCStruct StdVideoVP9Segmentation where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoVP9SegmentationFlags ((p `plusPtr` 0 :: Ptr StdVideoVP9SegmentationFlags))
    segmentation_tree_probs <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 4 :: Ptr (FixedArray STD_VIDEO_VP9_MAX_SEGMENTATION_TREE_PROBS Word8)))
    segmentation_pred_prob <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 11 :: Ptr (FixedArray STD_VIDEO_VP9_MAX_SEGMENTATION_PRED_PROB Word8)))
    featureEnabled <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 14 :: Ptr (FixedArray STD_VIDEO_VP9_MAX_SEGMENTS Word8)))
    featureData <- generateM (STD_VIDEO_VP9_MAX_SEGMENTS) (\i -> generateM (STD_VIDEO_VP9_SEG_LVL_MAX) (\i' -> peek @Int16 (((lowerArrayPtr @Int16 (((lowerArrayPtr @(FixedArray STD_VIDEO_VP9_SEG_LVL_MAX Int16) ((p `plusPtr` 22 :: Ptr (FixedArray STD_VIDEO_VP9_MAX_SEGMENTS (FixedArray STD_VIDEO_VP9_SEG_LVL_MAX Int16))))) `advancePtrBytes` (8 * (i)) :: Ptr (FixedArray STD_VIDEO_VP9_SEG_LVL_MAX Int16)))) `advancePtrBytes` (2 * (i')) :: Ptr Int16))))
    pure $ StdVideoVP9Segmentation
             flags
             segmentation_tree_probs
             segmentation_pred_prob
             featureEnabled
             featureData

instance Storable StdVideoVP9Segmentation where
  sizeOf ~_ = 88
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoVP9Segmentation where
  zero = StdVideoVP9Segmentation
           zero
           mempty
           mempty
           mempty
           mempty


-- No documentation found for TopLevel "StdVideoVP9Profile"
newtype StdVideoVP9Profile = StdVideoVP9Profile Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoVP9Profile" "STD_VIDEO_VP9_PROFILE_0"
pattern STD_VIDEO_VP9_PROFILE_0 = StdVideoVP9Profile 0

-- No documentation found for Nested "StdVideoVP9Profile" "STD_VIDEO_VP9_PROFILE_1"
pattern STD_VIDEO_VP9_PROFILE_1 = StdVideoVP9Profile 1

-- No documentation found for Nested "StdVideoVP9Profile" "STD_VIDEO_VP9_PROFILE_2"
pattern STD_VIDEO_VP9_PROFILE_2 = StdVideoVP9Profile 2

-- No documentation found for Nested "StdVideoVP9Profile" "STD_VIDEO_VP9_PROFILE_3"
pattern STD_VIDEO_VP9_PROFILE_3 = StdVideoVP9Profile 3

-- No documentation found for Nested "StdVideoVP9Profile" "STD_VIDEO_VP9_PROFILE_INVALID"
pattern STD_VIDEO_VP9_PROFILE_INVALID = StdVideoVP9Profile 2147483647

{-# COMPLETE
  STD_VIDEO_VP9_PROFILE_0
  , STD_VIDEO_VP9_PROFILE_1
  , STD_VIDEO_VP9_PROFILE_2
  , STD_VIDEO_VP9_PROFILE_3
  , STD_VIDEO_VP9_PROFILE_INVALID ::
    StdVideoVP9Profile
  #-}

conNameStdVideoVP9Profile :: String
conNameStdVideoVP9Profile = "StdVideoVP9Profile"

enumPrefixStdVideoVP9Profile :: String
enumPrefixStdVideoVP9Profile = "STD_VIDEO_VP9_PROFILE_"

showTableStdVideoVP9Profile :: [(StdVideoVP9Profile, String)]
showTableStdVideoVP9Profile =
  [ (STD_VIDEO_VP9_PROFILE_0, "0")
  , (STD_VIDEO_VP9_PROFILE_1, "1")
  , (STD_VIDEO_VP9_PROFILE_2, "2")
  , (STD_VIDEO_VP9_PROFILE_3, "3")
  , (STD_VIDEO_VP9_PROFILE_INVALID, "INVALID")
  ]

instance Show StdVideoVP9Profile where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoVP9Profile
      showTableStdVideoVP9Profile
      conNameStdVideoVP9Profile
      (\(StdVideoVP9Profile x) -> x)
      (showsPrec 11)

instance Read StdVideoVP9Profile where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoVP9Profile
      showTableStdVideoVP9Profile
      conNameStdVideoVP9Profile
      StdVideoVP9Profile

-- No documentation found for TopLevel "StdVideoVP9Level"
newtype StdVideoVP9Level = StdVideoVP9Level Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoVP9Level" "STD_VIDEO_VP9_LEVEL_1_0"
pattern STD_VIDEO_VP9_LEVEL_1_0 = StdVideoVP9Level 0

-- No documentation found for Nested "StdVideoVP9Level" "STD_VIDEO_VP9_LEVEL_1_1"
pattern STD_VIDEO_VP9_LEVEL_1_1 = StdVideoVP9Level 1

-- No documentation found for Nested "StdVideoVP9Level" "STD_VIDEO_VP9_LEVEL_2_0"
pattern STD_VIDEO_VP9_LEVEL_2_0 = StdVideoVP9Level 2

-- No documentation found for Nested "StdVideoVP9Level" "STD_VIDEO_VP9_LEVEL_2_1"
pattern STD_VIDEO_VP9_LEVEL_2_1 = StdVideoVP9Level 3

-- No documentation found for Nested "StdVideoVP9Level" "STD_VIDEO_VP9_LEVEL_3_0"
pattern STD_VIDEO_VP9_LEVEL_3_0 = StdVideoVP9Level 4

-- No documentation found for Nested "StdVideoVP9Level" "STD_VIDEO_VP9_LEVEL_3_1"
pattern STD_VIDEO_VP9_LEVEL_3_1 = StdVideoVP9Level 5

-- No documentation found for Nested "StdVideoVP9Level" "STD_VIDEO_VP9_LEVEL_4_0"
pattern STD_VIDEO_VP9_LEVEL_4_0 = StdVideoVP9Level 6

-- No documentation found for Nested "StdVideoVP9Level" "STD_VIDEO_VP9_LEVEL_4_1"
pattern STD_VIDEO_VP9_LEVEL_4_1 = StdVideoVP9Level 7

-- No documentation found for Nested "StdVideoVP9Level" "STD_VIDEO_VP9_LEVEL_5_0"
pattern STD_VIDEO_VP9_LEVEL_5_0 = StdVideoVP9Level 8

-- No documentation found for Nested "StdVideoVP9Level" "STD_VIDEO_VP9_LEVEL_5_1"
pattern STD_VIDEO_VP9_LEVEL_5_1 = StdVideoVP9Level 9

-- No documentation found for Nested "StdVideoVP9Level" "STD_VIDEO_VP9_LEVEL_5_2"
pattern STD_VIDEO_VP9_LEVEL_5_2 = StdVideoVP9Level 10

-- No documentation found for Nested "StdVideoVP9Level" "STD_VIDEO_VP9_LEVEL_6_0"
pattern STD_VIDEO_VP9_LEVEL_6_0 = StdVideoVP9Level 11

-- No documentation found for Nested "StdVideoVP9Level" "STD_VIDEO_VP9_LEVEL_6_1"
pattern STD_VIDEO_VP9_LEVEL_6_1 = StdVideoVP9Level 12

-- No documentation found for Nested "StdVideoVP9Level" "STD_VIDEO_VP9_LEVEL_6_2"
pattern STD_VIDEO_VP9_LEVEL_6_2 = StdVideoVP9Level 13

-- No documentation found for Nested "StdVideoVP9Level" "STD_VIDEO_VP9_LEVEL_INVALID"
pattern STD_VIDEO_VP9_LEVEL_INVALID = StdVideoVP9Level 2147483647

{-# COMPLETE
  STD_VIDEO_VP9_LEVEL_1_0
  , STD_VIDEO_VP9_LEVEL_1_1
  , STD_VIDEO_VP9_LEVEL_2_0
  , STD_VIDEO_VP9_LEVEL_2_1
  , STD_VIDEO_VP9_LEVEL_3_0
  , STD_VIDEO_VP9_LEVEL_3_1
  , STD_VIDEO_VP9_LEVEL_4_0
  , STD_VIDEO_VP9_LEVEL_4_1
  , STD_VIDEO_VP9_LEVEL_5_0
  , STD_VIDEO_VP9_LEVEL_5_1
  , STD_VIDEO_VP9_LEVEL_5_2
  , STD_VIDEO_VP9_LEVEL_6_0
  , STD_VIDEO_VP9_LEVEL_6_1
  , STD_VIDEO_VP9_LEVEL_6_2
  , STD_VIDEO_VP9_LEVEL_INVALID ::
    StdVideoVP9Level
  #-}

conNameStdVideoVP9Level :: String
conNameStdVideoVP9Level = "StdVideoVP9Level"

enumPrefixStdVideoVP9Level :: String
enumPrefixStdVideoVP9Level = "STD_VIDEO_VP9_LEVEL_"

showTableStdVideoVP9Level :: [(StdVideoVP9Level, String)]
showTableStdVideoVP9Level =
  [ (STD_VIDEO_VP9_LEVEL_1_0, "1_0")
  , (STD_VIDEO_VP9_LEVEL_1_1, "1_1")
  , (STD_VIDEO_VP9_LEVEL_2_0, "2_0")
  , (STD_VIDEO_VP9_LEVEL_2_1, "2_1")
  , (STD_VIDEO_VP9_LEVEL_3_0, "3_0")
  , (STD_VIDEO_VP9_LEVEL_3_1, "3_1")
  , (STD_VIDEO_VP9_LEVEL_4_0, "4_0")
  , (STD_VIDEO_VP9_LEVEL_4_1, "4_1")
  , (STD_VIDEO_VP9_LEVEL_5_0, "5_0")
  , (STD_VIDEO_VP9_LEVEL_5_1, "5_1")
  , (STD_VIDEO_VP9_LEVEL_5_2, "5_2")
  , (STD_VIDEO_VP9_LEVEL_6_0, "6_0")
  , (STD_VIDEO_VP9_LEVEL_6_1, "6_1")
  , (STD_VIDEO_VP9_LEVEL_6_2, "6_2")
  , (STD_VIDEO_VP9_LEVEL_INVALID, "INVALID")
  ]

instance Show StdVideoVP9Level where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoVP9Level
      showTableStdVideoVP9Level
      conNameStdVideoVP9Level
      (\(StdVideoVP9Level x) -> x)
      (showsPrec 11)

instance Read StdVideoVP9Level where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoVP9Level
      showTableStdVideoVP9Level
      conNameStdVideoVP9Level
      StdVideoVP9Level

-- No documentation found for TopLevel "StdVideoVP9FrameType"
newtype StdVideoVP9FrameType = StdVideoVP9FrameType Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoVP9FrameType" "STD_VIDEO_VP9_FRAME_TYPE_KEY"
pattern STD_VIDEO_VP9_FRAME_TYPE_KEY = StdVideoVP9FrameType 0

-- No documentation found for Nested "StdVideoVP9FrameType" "STD_VIDEO_VP9_FRAME_TYPE_NON_KEY"
pattern STD_VIDEO_VP9_FRAME_TYPE_NON_KEY = StdVideoVP9FrameType 1

-- No documentation found for Nested "StdVideoVP9FrameType" "STD_VIDEO_VP9_FRAME_TYPE_INVALID"
pattern STD_VIDEO_VP9_FRAME_TYPE_INVALID = StdVideoVP9FrameType 2147483647

{-# COMPLETE
  STD_VIDEO_VP9_FRAME_TYPE_KEY
  , STD_VIDEO_VP9_FRAME_TYPE_NON_KEY
  , STD_VIDEO_VP9_FRAME_TYPE_INVALID ::
    StdVideoVP9FrameType
  #-}

conNameStdVideoVP9FrameType :: String
conNameStdVideoVP9FrameType = "StdVideoVP9FrameType"

enumPrefixStdVideoVP9FrameType :: String
enumPrefixStdVideoVP9FrameType = "STD_VIDEO_VP9_FRAME_TYPE_"

showTableStdVideoVP9FrameType :: [(StdVideoVP9FrameType, String)]
showTableStdVideoVP9FrameType =
  [ (STD_VIDEO_VP9_FRAME_TYPE_KEY, "KEY")
  , (STD_VIDEO_VP9_FRAME_TYPE_NON_KEY, "NON_KEY")
  ,
    ( STD_VIDEO_VP9_FRAME_TYPE_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoVP9FrameType where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoVP9FrameType
      showTableStdVideoVP9FrameType
      conNameStdVideoVP9FrameType
      (\(StdVideoVP9FrameType x) -> x)
      (showsPrec 11)

instance Read StdVideoVP9FrameType where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoVP9FrameType
      showTableStdVideoVP9FrameType
      conNameStdVideoVP9FrameType
      StdVideoVP9FrameType

-- No documentation found for TopLevel "StdVideoVP9ReferenceName"
newtype StdVideoVP9ReferenceName = StdVideoVP9ReferenceName Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoVP9ReferenceName" "STD_VIDEO_VP9_REFERENCE_NAME_INTRA_FRAME"
pattern STD_VIDEO_VP9_REFERENCE_NAME_INTRA_FRAME = StdVideoVP9ReferenceName 0

-- No documentation found for Nested "StdVideoVP9ReferenceName" "STD_VIDEO_VP9_REFERENCE_NAME_LAST_FRAME"
pattern STD_VIDEO_VP9_REFERENCE_NAME_LAST_FRAME = StdVideoVP9ReferenceName 1

-- No documentation found for Nested "StdVideoVP9ReferenceName" "STD_VIDEO_VP9_REFERENCE_NAME_GOLDEN_FRAME"
pattern STD_VIDEO_VP9_REFERENCE_NAME_GOLDEN_FRAME = StdVideoVP9ReferenceName 2

-- No documentation found for Nested "StdVideoVP9ReferenceName" "STD_VIDEO_VP9_REFERENCE_NAME_ALTREF_FRAME"
pattern STD_VIDEO_VP9_REFERENCE_NAME_ALTREF_FRAME = StdVideoVP9ReferenceName 3

-- No documentation found for Nested "StdVideoVP9ReferenceName" "STD_VIDEO_VP9_REFERENCE_NAME_INVALID"
pattern STD_VIDEO_VP9_REFERENCE_NAME_INVALID = StdVideoVP9ReferenceName 2147483647

{-# COMPLETE
  STD_VIDEO_VP9_REFERENCE_NAME_INTRA_FRAME
  , STD_VIDEO_VP9_REFERENCE_NAME_LAST_FRAME
  , STD_VIDEO_VP9_REFERENCE_NAME_GOLDEN_FRAME
  , STD_VIDEO_VP9_REFERENCE_NAME_ALTREF_FRAME
  , STD_VIDEO_VP9_REFERENCE_NAME_INVALID ::
    StdVideoVP9ReferenceName
  #-}

conNameStdVideoVP9ReferenceName :: String
conNameStdVideoVP9ReferenceName = "StdVideoVP9ReferenceName"

enumPrefixStdVideoVP9ReferenceName :: String
enumPrefixStdVideoVP9ReferenceName = "STD_VIDEO_VP9_REFERENCE_NAME_"

showTableStdVideoVP9ReferenceName :: [(StdVideoVP9ReferenceName, String)]
showTableStdVideoVP9ReferenceName =
  [
    ( STD_VIDEO_VP9_REFERENCE_NAME_INTRA_FRAME
    , "INTRA_FRAME"
    )
  ,
    ( STD_VIDEO_VP9_REFERENCE_NAME_LAST_FRAME
    , "LAST_FRAME"
    )
  ,
    ( STD_VIDEO_VP9_REFERENCE_NAME_GOLDEN_FRAME
    , "GOLDEN_FRAME"
    )
  ,
    ( STD_VIDEO_VP9_REFERENCE_NAME_ALTREF_FRAME
    , "ALTREF_FRAME"
    )
  ,
    ( STD_VIDEO_VP9_REFERENCE_NAME_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoVP9ReferenceName where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoVP9ReferenceName
      showTableStdVideoVP9ReferenceName
      conNameStdVideoVP9ReferenceName
      (\(StdVideoVP9ReferenceName x) -> x)
      (showsPrec 11)

instance Read StdVideoVP9ReferenceName where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoVP9ReferenceName
      showTableStdVideoVP9ReferenceName
      conNameStdVideoVP9ReferenceName
      StdVideoVP9ReferenceName

-- No documentation found for TopLevel "StdVideoVP9InterpolationFilter"
newtype StdVideoVP9InterpolationFilter = StdVideoVP9InterpolationFilter Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoVP9InterpolationFilter" "STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP"
pattern STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP = StdVideoVP9InterpolationFilter 0

-- No documentation found for Nested "StdVideoVP9InterpolationFilter" "STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP_SMOOTH"
pattern STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP_SMOOTH = StdVideoVP9InterpolationFilter 1

-- No documentation found for Nested "StdVideoVP9InterpolationFilter" "STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP_SHARP"
pattern STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP_SHARP = StdVideoVP9InterpolationFilter 2

-- No documentation found for Nested "StdVideoVP9InterpolationFilter" "STD_VIDEO_VP9_INTERPOLATION_FILTER_BILINEAR"
pattern STD_VIDEO_VP9_INTERPOLATION_FILTER_BILINEAR = StdVideoVP9InterpolationFilter 3

-- No documentation found for Nested "StdVideoVP9InterpolationFilter" "STD_VIDEO_VP9_INTERPOLATION_FILTER_SWITCHABLE"
pattern STD_VIDEO_VP9_INTERPOLATION_FILTER_SWITCHABLE = StdVideoVP9InterpolationFilter 4

-- No documentation found for Nested "StdVideoVP9InterpolationFilter" "STD_VIDEO_VP9_INTERPOLATION_FILTER_INVALID"
pattern STD_VIDEO_VP9_INTERPOLATION_FILTER_INVALID = StdVideoVP9InterpolationFilter 2147483647

{-# COMPLETE
  STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP
  , STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP_SMOOTH
  , STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP_SHARP
  , STD_VIDEO_VP9_INTERPOLATION_FILTER_BILINEAR
  , STD_VIDEO_VP9_INTERPOLATION_FILTER_SWITCHABLE
  , STD_VIDEO_VP9_INTERPOLATION_FILTER_INVALID ::
    StdVideoVP9InterpolationFilter
  #-}

conNameStdVideoVP9InterpolationFilter :: String
conNameStdVideoVP9InterpolationFilter = "StdVideoVP9InterpolationFilter"

enumPrefixStdVideoVP9InterpolationFilter :: String
enumPrefixStdVideoVP9InterpolationFilter = "STD_VIDEO_VP9_INTERPOLATION_FILTER_"

showTableStdVideoVP9InterpolationFilter :: [(StdVideoVP9InterpolationFilter, String)]
showTableStdVideoVP9InterpolationFilter =
  [
    ( STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP
    , "EIGHTTAP"
    )
  ,
    ( STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP_SMOOTH
    , "EIGHTTAP_SMOOTH"
    )
  ,
    ( STD_VIDEO_VP9_INTERPOLATION_FILTER_EIGHTTAP_SHARP
    , "EIGHTTAP_SHARP"
    )
  ,
    ( STD_VIDEO_VP9_INTERPOLATION_FILTER_BILINEAR
    , "BILINEAR"
    )
  ,
    ( STD_VIDEO_VP9_INTERPOLATION_FILTER_SWITCHABLE
    , "SWITCHABLE"
    )
  ,
    ( STD_VIDEO_VP9_INTERPOLATION_FILTER_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoVP9InterpolationFilter where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoVP9InterpolationFilter
      showTableStdVideoVP9InterpolationFilter
      conNameStdVideoVP9InterpolationFilter
      (\(StdVideoVP9InterpolationFilter x) -> x)
      (showsPrec 11)

instance Read StdVideoVP9InterpolationFilter where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoVP9InterpolationFilter
      showTableStdVideoVP9InterpolationFilter
      conNameStdVideoVP9InterpolationFilter
      StdVideoVP9InterpolationFilter

-- No documentation found for TopLevel "StdVideoVP9ColorSpace"
newtype StdVideoVP9ColorSpace = StdVideoVP9ColorSpace Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoVP9ColorSpace" "STD_VIDEO_VP9_COLOR_SPACE_UNKNOWN"
pattern STD_VIDEO_VP9_COLOR_SPACE_UNKNOWN = StdVideoVP9ColorSpace 0

-- No documentation found for Nested "StdVideoVP9ColorSpace" "STD_VIDEO_VP9_COLOR_SPACE_BT_601"
pattern STD_VIDEO_VP9_COLOR_SPACE_BT_601 = StdVideoVP9ColorSpace 1

-- No documentation found for Nested "StdVideoVP9ColorSpace" "STD_VIDEO_VP9_COLOR_SPACE_BT_709"
pattern STD_VIDEO_VP9_COLOR_SPACE_BT_709 = StdVideoVP9ColorSpace 2

-- No documentation found for Nested "StdVideoVP9ColorSpace" "STD_VIDEO_VP9_COLOR_SPACE_SMPTE_170"
pattern STD_VIDEO_VP9_COLOR_SPACE_SMPTE_170 = StdVideoVP9ColorSpace 3

-- No documentation found for Nested "StdVideoVP9ColorSpace" "STD_VIDEO_VP9_COLOR_SPACE_SMPTE_240"
pattern STD_VIDEO_VP9_COLOR_SPACE_SMPTE_240 = StdVideoVP9ColorSpace 4

-- No documentation found for Nested "StdVideoVP9ColorSpace" "STD_VIDEO_VP9_COLOR_SPACE_BT_2020"
pattern STD_VIDEO_VP9_COLOR_SPACE_BT_2020 = StdVideoVP9ColorSpace 5

-- No documentation found for Nested "StdVideoVP9ColorSpace" "STD_VIDEO_VP9_COLOR_SPACE_RESERVED"
pattern STD_VIDEO_VP9_COLOR_SPACE_RESERVED = StdVideoVP9ColorSpace 6

-- No documentation found for Nested "StdVideoVP9ColorSpace" "STD_VIDEO_VP9_COLOR_SPACE_RGB"
pattern STD_VIDEO_VP9_COLOR_SPACE_RGB = StdVideoVP9ColorSpace 7

-- No documentation found for Nested "StdVideoVP9ColorSpace" "STD_VIDEO_VP9_COLOR_SPACE_INVALID"
pattern STD_VIDEO_VP9_COLOR_SPACE_INVALID = StdVideoVP9ColorSpace 2147483647

{-# COMPLETE
  STD_VIDEO_VP9_COLOR_SPACE_UNKNOWN
  , STD_VIDEO_VP9_COLOR_SPACE_BT_601
  , STD_VIDEO_VP9_COLOR_SPACE_BT_709
  , STD_VIDEO_VP9_COLOR_SPACE_SMPTE_170
  , STD_VIDEO_VP9_COLOR_SPACE_SMPTE_240
  , STD_VIDEO_VP9_COLOR_SPACE_BT_2020
  , STD_VIDEO_VP9_COLOR_SPACE_RESERVED
  , STD_VIDEO_VP9_COLOR_SPACE_RGB
  , STD_VIDEO_VP9_COLOR_SPACE_INVALID ::
    StdVideoVP9ColorSpace
  #-}

conNameStdVideoVP9ColorSpace :: String
conNameStdVideoVP9ColorSpace = "StdVideoVP9ColorSpace"

enumPrefixStdVideoVP9ColorSpace :: String
enumPrefixStdVideoVP9ColorSpace = "STD_VIDEO_VP9_COLOR_SPACE_"

showTableStdVideoVP9ColorSpace :: [(StdVideoVP9ColorSpace, String)]
showTableStdVideoVP9ColorSpace =
  [
    ( STD_VIDEO_VP9_COLOR_SPACE_UNKNOWN
    , "UNKNOWN"
    )
  , (STD_VIDEO_VP9_COLOR_SPACE_BT_601, "BT_601")
  , (STD_VIDEO_VP9_COLOR_SPACE_BT_709, "BT_709")
  ,
    ( STD_VIDEO_VP9_COLOR_SPACE_SMPTE_170
    , "SMPTE_170"
    )
  ,
    ( STD_VIDEO_VP9_COLOR_SPACE_SMPTE_240
    , "SMPTE_240"
    )
  ,
    ( STD_VIDEO_VP9_COLOR_SPACE_BT_2020
    , "BT_2020"
    )
  ,
    ( STD_VIDEO_VP9_COLOR_SPACE_RESERVED
    , "RESERVED"
    )
  , (STD_VIDEO_VP9_COLOR_SPACE_RGB, "RGB")
  ,
    ( STD_VIDEO_VP9_COLOR_SPACE_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoVP9ColorSpace where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoVP9ColorSpace
      showTableStdVideoVP9ColorSpace
      conNameStdVideoVP9ColorSpace
      (\(StdVideoVP9ColorSpace x) -> x)
      (showsPrec 11)

instance Read StdVideoVP9ColorSpace where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoVP9ColorSpace
      showTableStdVideoVP9ColorSpace
      conNameStdVideoVP9ColorSpace
      StdVideoVP9ColorSpace

type STD_VIDEO_VP9_NUM_REF_FRAMES = 8

-- No documentation found for TopLevel "STD_VIDEO_VP9_NUM_REF_FRAMES"
pattern STD_VIDEO_VP9_NUM_REF_FRAMES :: forall a . Integral a => a
pattern STD_VIDEO_VP9_NUM_REF_FRAMES = 8


type STD_VIDEO_VP9_REFS_PER_FRAME = 3

-- No documentation found for TopLevel "STD_VIDEO_VP9_REFS_PER_FRAME"
pattern STD_VIDEO_VP9_REFS_PER_FRAME :: forall a . Integral a => a
pattern STD_VIDEO_VP9_REFS_PER_FRAME = 3


type STD_VIDEO_VP9_MAX_REF_FRAMES = 4

-- No documentation found for TopLevel "STD_VIDEO_VP9_MAX_REF_FRAMES"
pattern STD_VIDEO_VP9_MAX_REF_FRAMES :: forall a . Integral a => a
pattern STD_VIDEO_VP9_MAX_REF_FRAMES = 4


type STD_VIDEO_VP9_LOOP_FILTER_ADJUSTMENTS = 2

-- No documentation found for TopLevel "STD_VIDEO_VP9_LOOP_FILTER_ADJUSTMENTS"
pattern STD_VIDEO_VP9_LOOP_FILTER_ADJUSTMENTS :: forall a . Integral a => a
pattern STD_VIDEO_VP9_LOOP_FILTER_ADJUSTMENTS = 2


type STD_VIDEO_VP9_MAX_SEGMENTS = 8

-- No documentation found for TopLevel "STD_VIDEO_VP9_MAX_SEGMENTS"
pattern STD_VIDEO_VP9_MAX_SEGMENTS :: forall a . Integral a => a
pattern STD_VIDEO_VP9_MAX_SEGMENTS = 8


type STD_VIDEO_VP9_SEG_LVL_MAX = 4

-- No documentation found for TopLevel "STD_VIDEO_VP9_SEG_LVL_MAX"
pattern STD_VIDEO_VP9_SEG_LVL_MAX :: forall a . Integral a => a
pattern STD_VIDEO_VP9_SEG_LVL_MAX = 4


type STD_VIDEO_VP9_MAX_SEGMENTATION_TREE_PROBS = 7

-- No documentation found for TopLevel "STD_VIDEO_VP9_MAX_SEGMENTATION_TREE_PROBS"
pattern STD_VIDEO_VP9_MAX_SEGMENTATION_TREE_PROBS :: forall a . Integral a => a
pattern STD_VIDEO_VP9_MAX_SEGMENTATION_TREE_PROBS = 7


type STD_VIDEO_VP9_MAX_SEGMENTATION_PRED_PROB = 3

-- No documentation found for TopLevel "STD_VIDEO_VP9_MAX_SEGMENTATION_PRED_PROB"
pattern STD_VIDEO_VP9_MAX_SEGMENTATION_PRED_PROB :: forall a . Integral a => a
pattern STD_VIDEO_VP9_MAX_SEGMENTATION_PRED_PROB = 3

