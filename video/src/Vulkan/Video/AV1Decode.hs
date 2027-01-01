{-# language CPP #-}
-- No documentation found for Chapter "AV1Decode"
module Vulkan.Video.AV1Decode  ( StdVideoDecodeAV1PictureInfoFlags(..)
                               , StdVideoDecodeAV1PictureInfo(..)
                               , StdVideoDecodeAV1ReferenceInfoFlags(..)
                               , StdVideoDecodeAV1ReferenceInfo(..)
                               , STD_VULKAN_VIDEO_CODEC_AV1_DECODE_SPEC_VERSION
                               , pattern STD_VULKAN_VIDEO_CODEC_AV1_DECODE_SPEC_VERSION
                               , STD_VULKAN_VIDEO_CODEC_AV1_DECODE_EXTENSION_NAME
                               , pattern STD_VULKAN_VIDEO_CODEC_AV1_DECODE_EXTENSION_NAME
                               , STD_VULKAN_VIDEO_CODEC_AV1_DECODE_API_VERSION_1_0_0
                               , pattern STD_VULKAN_VIDEO_CODEC_AV1_DECODE_API_VERSION_1_0_0
                               ) where

import Vulkan.CStruct.Utils (FixedArray)
import Control.Monad (unless)
import Data.Bits ((.|.))
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Utils (fillBytes)
import Foreign.Marshal.Utils (maybePeek)
import GHC.Bits (testBit)
import GHC.IO (throwIO)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import Control.Monad.Trans.Class (lift)
import Control.Monad.Trans.Cont (evalContT)
import Data.Vector (generateM)
import qualified Data.Vector (imapM_)
import qualified Data.Vector (length)
import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (FromCStruct(..))
import Vulkan.CStruct (ToCStruct)
import Vulkan.CStruct (ToCStruct(..))
import Vulkan.Zero (Zero(..))
import Data.String (IsString)
import Data.Typeable (Typeable)
import Foreign.Storable (Storable)
import Foreign.Storable (Storable(peek))
import Foreign.Storable (Storable(poke))
import qualified Foreign.Storable (Storable(..))
import GHC.Generics (Generic)
import GHC.IO.Exception (IOErrorType(..))
import GHC.IO.Exception (IOException(..))
import Foreign.Ptr (Ptr)
import Data.Word (Word32)
import Data.Word (Word8)
import Data.ByteString (ByteString)
import Data.Kind (Type)
import Control.Monad.Trans.Cont (ContT(..))
import Data.Vector (Vector)
import Vulkan.CStruct.Utils (advancePtrBytes)
import Vulkan.CStruct.Utils (flagBit)
import Vulkan.CStruct.Utils (lowerArrayPtr)
import Vulkan.CStruct.Utils (peekByteStringFromSizedVectorPtr)
import Vulkan.CStruct.Utils (pokeFixedLengthByteString)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_NUM_REF_FRAMES)
import Vulkan.Video.AV1 (STD_VIDEO_AV1_SKIP_MODE_FRAMES)
import Vulkan.Video.AV1 (StdVideoAV1CDEF)
import Vulkan.Video.AV1 (StdVideoAV1FilmGrain)
import Vulkan.Video.AV1 (StdVideoAV1FrameType)
import Vulkan.Video.AV1 (StdVideoAV1GlobalMotion)
import Vulkan.Video.AV1 (StdVideoAV1InterpolationFilter)
import Vulkan.Video.AV1 (StdVideoAV1LoopFilter)
import Vulkan.Video.AV1 (StdVideoAV1LoopRestoration)
import Vulkan.Video.AV1 (StdVideoAV1Quantization)
import Vulkan.Video.AV1 (StdVideoAV1Segmentation)
import Vulkan.Video.AV1 (StdVideoAV1TileInfo)
import Vulkan.Video.AV1 (StdVideoAV1TxMode)
import Vulkan.Video.AV1 (pattern STD_VIDEO_AV1_NUM_REF_FRAMES)
-- No documentation found for TopLevel "StdVideoDecodeAV1PictureInfoFlags"
data StdVideoDecodeAV1PictureInfoFlags = StdVideoDecodeAV1PictureInfoFlags
  { -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "error_resilient_mode"
    error_resilient_mode :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "disable_cdf_update"
    disable_cdf_update :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "use_superres"
    use_superres :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "render_and_frame_size_different"
    render_and_frame_size_different :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "allow_screen_content_tools"
    allow_screen_content_tools :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "is_filter_switchable"
    is_filter_switchable :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "force_integer_mv"
    force_integer_mv :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "frame_size_override_flag"
    frame_size_override_flag :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "buffer_removal_time_present_flag"
    buffer_removal_time_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "allow_intrabc"
    allow_intrabc :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "frame_refs_short_signaling"
    frame_refs_short_signaling :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "allow_high_precision_mv"
    allow_high_precision_mv :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "is_motion_mode_switchable"
    is_motion_mode_switchable :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "use_ref_frame_mvs"
    use_ref_frame_mvs :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "disable_frame_end_update_cdf"
    disable_frame_end_update_cdf :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "allow_warped_motion"
    allow_warped_motion :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "reduced_tx_set"
    reduced_tx_set :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "reference_select"
    reference_select :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "skip_mode_present"
    skip_mode_present :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "delta_q_present"
    delta_q_present :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "delta_lf_present"
    delta_lf_present :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "delta_lf_multi"
    delta_lf_multi :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "segmentation_enabled"
    segmentation_enabled :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "segmentation_update_map"
    segmentation_update_map :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "segmentation_temporal_update"
    segmentation_temporal_update :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "segmentation_update_data"
    segmentation_update_data :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "UsesLr"
    usesLr :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "usesChromaLr"
    usesChromaLr :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfoFlags" "apply_grain"
    apply_grain :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoDecodeAV1PictureInfoFlags)
#endif
deriving instance Show StdVideoDecodeAV1PictureInfoFlags

instance ToCStruct StdVideoDecodeAV1PictureInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoDecodeAV1PictureInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (error_resilient_mode)) .|.
                                           (flagBit 1 (disable_cdf_update)) .|.
                                           (flagBit 2 (use_superres)) .|.
                                           (flagBit 3 (render_and_frame_size_different)) .|.
                                           (flagBit 4 (allow_screen_content_tools)) .|.
                                           (flagBit 5 (is_filter_switchable)) .|.
                                           (flagBit 6 (force_integer_mv)) .|.
                                           (flagBit 7 (frame_size_override_flag)) .|.
                                           (flagBit 8 (buffer_removal_time_present_flag)) .|.
                                           (flagBit 9 (allow_intrabc)) .|.
                                           (flagBit 10 (frame_refs_short_signaling)) .|.
                                           (flagBit 11 (allow_high_precision_mv)) .|.
                                           (flagBit 12 (is_motion_mode_switchable)) .|.
                                           (flagBit 13 (use_ref_frame_mvs)) .|.
                                           (flagBit 14 (disable_frame_end_update_cdf)) .|.
                                           (flagBit 15 (allow_warped_motion)) .|.
                                           (flagBit 16 (reduced_tx_set)) .|.
                                           (flagBit 17 (reference_select)) .|.
                                           (flagBit 18 (skip_mode_present)) .|.
                                           (flagBit 19 (delta_q_present)) .|.
                                           (flagBit 20 (delta_lf_present)) .|.
                                           (flagBit 21 (delta_lf_multi)) .|.
                                           (flagBit 22 (segmentation_enabled)) .|.
                                           (flagBit 23 (segmentation_update_map)) .|.
                                           (flagBit 24 (segmentation_temporal_update)) .|.
                                           (flagBit 25 (segmentation_update_data)) .|.
                                           (flagBit 26 (usesLr)) .|.
                                           (flagBit 27 (usesChromaLr)) .|.
                                           (flagBit 28 (apply_grain))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoDecodeAV1PictureInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let error_resilient_mode = testBit bits 0
    let disable_cdf_update = testBit bits 1
    let use_superres = testBit bits 2
    let render_and_frame_size_different = testBit bits 3
    let allow_screen_content_tools = testBit bits 4
    let is_filter_switchable = testBit bits 5
    let force_integer_mv = testBit bits 6
    let frame_size_override_flag = testBit bits 7
    let buffer_removal_time_present_flag = testBit bits 8
    let allow_intrabc = testBit bits 9
    let frame_refs_short_signaling = testBit bits 10
    let allow_high_precision_mv = testBit bits 11
    let is_motion_mode_switchable = testBit bits 12
    let use_ref_frame_mvs = testBit bits 13
    let disable_frame_end_update_cdf = testBit bits 14
    let allow_warped_motion = testBit bits 15
    let reduced_tx_set = testBit bits 16
    let reference_select = testBit bits 17
    let skip_mode_present = testBit bits 18
    let delta_q_present = testBit bits 19
    let delta_lf_present = testBit bits 20
    let delta_lf_multi = testBit bits 21
    let segmentation_enabled = testBit bits 22
    let segmentation_update_map = testBit bits 23
    let segmentation_temporal_update = testBit bits 24
    let segmentation_update_data = testBit bits 25
    let usesLr = testBit bits 26
    let usesChromaLr = testBit bits 27
    let apply_grain = testBit bits 28
    pure $ StdVideoDecodeAV1PictureInfoFlags
             error_resilient_mode
             disable_cdf_update
             use_superres
             render_and_frame_size_different
             allow_screen_content_tools
             is_filter_switchable
             force_integer_mv
             frame_size_override_flag
             buffer_removal_time_present_flag
             allow_intrabc
             frame_refs_short_signaling
             allow_high_precision_mv
             is_motion_mode_switchable
             use_ref_frame_mvs
             disable_frame_end_update_cdf
             allow_warped_motion
             reduced_tx_set
             reference_select
             skip_mode_present
             delta_q_present
             delta_lf_present
             delta_lf_multi
             segmentation_enabled
             segmentation_update_map
             segmentation_temporal_update
             segmentation_update_data
             usesLr
             usesChromaLr
             apply_grain

instance Storable StdVideoDecodeAV1PictureInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoDecodeAV1PictureInfoFlags where
  zero = StdVideoDecodeAV1PictureInfoFlags
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False
           False


-- No documentation found for TopLevel "StdVideoDecodeAV1PictureInfo"
data StdVideoDecodeAV1PictureInfo = StdVideoDecodeAV1PictureInfo
  { -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "flags"
    flags :: StdVideoDecodeAV1PictureInfoFlags
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "frame_type"
    frame_type :: StdVideoAV1FrameType
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "current_frame_id"
    current_frame_id :: Word32
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "OrderHint"
    orderHint :: Word8
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "primary_ref_frame"
    primary_ref_frame :: Word8
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "refresh_frame_flags"
    refresh_frame_flags :: Word8
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "interpolation_filter"
    interpolation_filter :: StdVideoAV1InterpolationFilter
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "TxMode"
    txMode :: StdVideoAV1TxMode
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "delta_q_res"
    delta_q_res :: Word8
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "delta_lf_res"
    delta_lf_res :: Word8
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "SkipModeFrame"
    skipModeFrame :: ByteString
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "coded_denom"
    coded_denom :: Word8
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "OrderHints"
    orderHints :: ByteString
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "expectedFrameId"
    expectedFrameId :: Vector Word32
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "pTileInfo"
    tileInfo :: StdVideoAV1TileInfo
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "pQuantization"
    quantization :: StdVideoAV1Quantization
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "pSegmentation"
    segmentation :: Maybe StdVideoAV1Segmentation
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "pLoopFilter"
    loopFilter :: StdVideoAV1LoopFilter
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "pCDEF"
    cDEF :: Maybe StdVideoAV1CDEF
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "pLoopRestoration"
    loopRestoration :: Maybe StdVideoAV1LoopRestoration
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "pGlobalMotion"
    globalMotion :: StdVideoAV1GlobalMotion
  , -- No documentation found for Nested "StdVideoDecodeAV1PictureInfo" "pFilmGrain"
    filmGrain :: Maybe StdVideoAV1FilmGrain
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoDecodeAV1PictureInfo)
#endif
deriving instance Show StdVideoDecodeAV1PictureInfo

instance ToCStruct StdVideoDecodeAV1PictureInfo where
  withCStruct x f = allocaBytes 136 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoDecodeAV1PictureInfo{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoDecodeAV1PictureInfoFlags)) (flags)
    lift $ poke ((p `plusPtr` 4 :: Ptr StdVideoAV1FrameType)) (frame_type)
    lift $ poke ((p `plusPtr` 8 :: Ptr Word32)) (current_frame_id)
    lift $ poke ((p `plusPtr` 12 :: Ptr Word8)) (orderHint)
    lift $ poke ((p `plusPtr` 13 :: Ptr Word8)) (primary_ref_frame)
    lift $ poke ((p `plusPtr` 14 :: Ptr Word8)) (refresh_frame_flags)
    lift $ poke ((p `plusPtr` 15 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 16 :: Ptr StdVideoAV1InterpolationFilter)) (interpolation_filter)
    lift $ poke ((p `plusPtr` 20 :: Ptr StdVideoAV1TxMode)) (txMode)
    lift $ poke ((p `plusPtr` 24 :: Ptr Word8)) (delta_q_res)
    lift $ poke ((p `plusPtr` 25 :: Ptr Word8)) (delta_lf_res)
    lift $ pokeFixedLengthByteString ((p `plusPtr` 26 :: Ptr (FixedArray STD_VIDEO_AV1_SKIP_MODE_FRAMES Word8))) (skipModeFrame)
    lift $ poke ((p `plusPtr` 28 :: Ptr Word8)) (coded_denom)
    lift $ poke ((p `plusPtr` 29 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 30 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 31 :: Ptr Word8)) (0)
    lift $ pokeFixedLengthByteString ((p `plusPtr` 32 :: Ptr (FixedArray STD_VIDEO_AV1_NUM_REF_FRAMES Word8))) (orderHints)
    let pExpectedFrameId = (p `plusPtr` 40 :: Ptr (FixedArray STD_VIDEO_AV1_NUM_REF_FRAMES Word32))
    lift $ fillBytes pExpectedFrameId 0 32
    lift $ unless ((Data.Vector.length $ (expectedFrameId)) <= STD_VIDEO_AV1_NUM_REF_FRAMES) $
      throwIO $ IOError Nothing InvalidArgument "" "expectedFrameId is too long, a maximum of STD_VIDEO_AV1_NUM_REF_FRAMES elements are allowed" Nothing Nothing
    lift $ Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pExpectedFrameId) `plusPtr` (4 * (i)) :: Ptr Word32) (e)) (expectedFrameId)
    pTileInfo'' <- ContT $ withCStruct (tileInfo)
    lift $ poke ((p `plusPtr` 72 :: Ptr (Ptr StdVideoAV1TileInfo))) pTileInfo''
    pQuantization'' <- ContT $ withCStruct (quantization)
    lift $ poke ((p `plusPtr` 80 :: Ptr (Ptr StdVideoAV1Quantization))) pQuantization''
    pSegmentation'' <- case (segmentation) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 88 :: Ptr (Ptr StdVideoAV1Segmentation))) pSegmentation''
    pLoopFilter'' <- ContT $ withCStruct (loopFilter)
    lift $ poke ((p `plusPtr` 96 :: Ptr (Ptr StdVideoAV1LoopFilter))) pLoopFilter''
    pCDEF'' <- case (cDEF) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 104 :: Ptr (Ptr StdVideoAV1CDEF))) pCDEF''
    pLoopRestoration'' <- case (loopRestoration) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 112 :: Ptr (Ptr StdVideoAV1LoopRestoration))) pLoopRestoration''
    pGlobalMotion'' <- ContT $ withCStruct (globalMotion)
    lift $ poke ((p `plusPtr` 120 :: Ptr (Ptr StdVideoAV1GlobalMotion))) pGlobalMotion''
    pFilmGrain'' <- case (filmGrain) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 128 :: Ptr (Ptr StdVideoAV1FilmGrain))) pFilmGrain''
    lift $ f
  cStructSize = 136
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoDecodeAV1PictureInfoFlags)) (zero)
    lift $ poke ((p `plusPtr` 4 :: Ptr StdVideoAV1FrameType)) (zero)
    lift $ poke ((p `plusPtr` 8 :: Ptr Word32)) (zero)
    lift $ poke ((p `plusPtr` 12 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 13 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 14 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 15 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 16 :: Ptr StdVideoAV1InterpolationFilter)) (zero)
    lift $ poke ((p `plusPtr` 20 :: Ptr StdVideoAV1TxMode)) (zero)
    lift $ poke ((p `plusPtr` 24 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 25 :: Ptr Word8)) (zero)
    lift $ pokeFixedLengthByteString ((p `plusPtr` 26 :: Ptr (FixedArray STD_VIDEO_AV1_SKIP_MODE_FRAMES Word8))) (mempty)
    lift $ poke ((p `plusPtr` 28 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 29 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 30 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 31 :: Ptr Word8)) (0)
    lift $ pokeFixedLengthByteString ((p `plusPtr` 32 :: Ptr (FixedArray STD_VIDEO_AV1_NUM_REF_FRAMES Word8))) (mempty)
    pTileInfo'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 72 :: Ptr (Ptr StdVideoAV1TileInfo))) pTileInfo''
    pQuantization'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 80 :: Ptr (Ptr StdVideoAV1Quantization))) pQuantization''
    pLoopFilter'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 96 :: Ptr (Ptr StdVideoAV1LoopFilter))) pLoopFilter''
    pGlobalMotion'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 120 :: Ptr (Ptr StdVideoAV1GlobalMotion))) pGlobalMotion''
    lift $ f

instance FromCStruct StdVideoDecodeAV1PictureInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoDecodeAV1PictureInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoDecodeAV1PictureInfoFlags))
    frame_type <- peek @StdVideoAV1FrameType ((p `plusPtr` 4 :: Ptr StdVideoAV1FrameType))
    current_frame_id <- peek @Word32 ((p `plusPtr` 8 :: Ptr Word32))
    orderHint <- peek @Word8 ((p `plusPtr` 12 :: Ptr Word8))
    primary_ref_frame <- peek @Word8 ((p `plusPtr` 13 :: Ptr Word8))
    refresh_frame_flags <- peek @Word8 ((p `plusPtr` 14 :: Ptr Word8))
    interpolation_filter <- peek @StdVideoAV1InterpolationFilter ((p `plusPtr` 16 :: Ptr StdVideoAV1InterpolationFilter))
    txMode <- peek @StdVideoAV1TxMode ((p `plusPtr` 20 :: Ptr StdVideoAV1TxMode))
    delta_q_res <- peek @Word8 ((p `plusPtr` 24 :: Ptr Word8))
    delta_lf_res <- peek @Word8 ((p `plusPtr` 25 :: Ptr Word8))
    skipModeFrame <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 26 :: Ptr (FixedArray STD_VIDEO_AV1_SKIP_MODE_FRAMES Word8)))
    coded_denom <- peek @Word8 ((p `plusPtr` 28 :: Ptr Word8))
    orderHints <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 32 :: Ptr (FixedArray STD_VIDEO_AV1_NUM_REF_FRAMES Word8)))
    expectedFrameId <- generateM (STD_VIDEO_AV1_NUM_REF_FRAMES) (\i -> peek @Word32 (((lowerArrayPtr @Word32 ((p `plusPtr` 40 :: Ptr (FixedArray STD_VIDEO_AV1_NUM_REF_FRAMES Word32)))) `advancePtrBytes` (4 * (i)) :: Ptr Word32)))
    pTileInfo <- peekCStruct @StdVideoAV1TileInfo =<< peek ((p `plusPtr` 72 :: Ptr (Ptr StdVideoAV1TileInfo)))
    pQuantization <- peekCStruct @StdVideoAV1Quantization =<< peek ((p `plusPtr` 80 :: Ptr (Ptr StdVideoAV1Quantization)))
    pSegmentation <- peek @(Ptr StdVideoAV1Segmentation) ((p `plusPtr` 88 :: Ptr (Ptr StdVideoAV1Segmentation)))
    pSegmentation' <- maybePeek (\j -> peekCStruct @StdVideoAV1Segmentation (j)) pSegmentation
    pLoopFilter <- peekCStruct @StdVideoAV1LoopFilter =<< peek ((p `plusPtr` 96 :: Ptr (Ptr StdVideoAV1LoopFilter)))
    pCDEF <- peek @(Ptr StdVideoAV1CDEF) ((p `plusPtr` 104 :: Ptr (Ptr StdVideoAV1CDEF)))
    pCDEF' <- maybePeek (\j -> peekCStruct @StdVideoAV1CDEF (j)) pCDEF
    pLoopRestoration <- peek @(Ptr StdVideoAV1LoopRestoration) ((p `plusPtr` 112 :: Ptr (Ptr StdVideoAV1LoopRestoration)))
    pLoopRestoration' <- maybePeek (\j -> peekCStruct @StdVideoAV1LoopRestoration (j)) pLoopRestoration
    pGlobalMotion <- peekCStruct @StdVideoAV1GlobalMotion =<< peek ((p `plusPtr` 120 :: Ptr (Ptr StdVideoAV1GlobalMotion)))
    pFilmGrain <- peek @(Ptr StdVideoAV1FilmGrain) ((p `plusPtr` 128 :: Ptr (Ptr StdVideoAV1FilmGrain)))
    pFilmGrain' <- maybePeek (\j -> peekCStruct @StdVideoAV1FilmGrain (j)) pFilmGrain
    pure $ StdVideoDecodeAV1PictureInfo
             flags
             frame_type
             current_frame_id
             orderHint
             primary_ref_frame
             refresh_frame_flags
             interpolation_filter
             txMode
             delta_q_res
             delta_lf_res
             skipModeFrame
             coded_denom
             orderHints
             expectedFrameId
             pTileInfo
             pQuantization
             pSegmentation'
             pLoopFilter
             pCDEF'
             pLoopRestoration'
             pGlobalMotion
             pFilmGrain'

instance Zero StdVideoDecodeAV1PictureInfo where
  zero = StdVideoDecodeAV1PictureInfo
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           mempty
           zero
           mempty
           mempty
           zero
           zero
           Nothing
           zero
           Nothing
           Nothing
           zero
           Nothing


-- No documentation found for TopLevel "StdVideoDecodeAV1ReferenceInfoFlags"
data StdVideoDecodeAV1ReferenceInfoFlags = StdVideoDecodeAV1ReferenceInfoFlags
  { -- No documentation found for Nested "StdVideoDecodeAV1ReferenceInfoFlags" "disable_frame_end_update_cdf"
    disable_frame_end_update_cdf :: Bool
  , -- No documentation found for Nested "StdVideoDecodeAV1ReferenceInfoFlags" "segmentation_enabled"
    segmentation_enabled :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoDecodeAV1ReferenceInfoFlags)
#endif
deriving instance Show StdVideoDecodeAV1ReferenceInfoFlags

instance ToCStruct StdVideoDecodeAV1ReferenceInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoDecodeAV1ReferenceInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (disable_frame_end_update_cdf)) .|.
                                           (flagBit 1 (segmentation_enabled))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoDecodeAV1ReferenceInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let disable_frame_end_update_cdf = testBit bits 0
    let segmentation_enabled = testBit bits 1
    pure $ StdVideoDecodeAV1ReferenceInfoFlags
             disable_frame_end_update_cdf segmentation_enabled

instance Storable StdVideoDecodeAV1ReferenceInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoDecodeAV1ReferenceInfoFlags where
  zero = StdVideoDecodeAV1ReferenceInfoFlags
           False
           False


-- No documentation found for TopLevel "StdVideoDecodeAV1ReferenceInfo"
data StdVideoDecodeAV1ReferenceInfo = StdVideoDecodeAV1ReferenceInfo
  { -- No documentation found for Nested "StdVideoDecodeAV1ReferenceInfo" "flags"
    flags :: StdVideoDecodeAV1ReferenceInfoFlags
  , -- No documentation found for Nested "StdVideoDecodeAV1ReferenceInfo" "frame_type"
    frame_type :: Word8
  , -- No documentation found for Nested "StdVideoDecodeAV1ReferenceInfo" "RefFrameSignBias"
    refFrameSignBias :: Word8
  , -- No documentation found for Nested "StdVideoDecodeAV1ReferenceInfo" "OrderHint"
    orderHint :: Word8
  , -- No documentation found for Nested "StdVideoDecodeAV1ReferenceInfo" "SavedOrderHints"
    savedOrderHints :: ByteString
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoDecodeAV1ReferenceInfo)
#endif
deriving instance Show StdVideoDecodeAV1ReferenceInfo

instance ToCStruct StdVideoDecodeAV1ReferenceInfo where
  withCStruct x f = allocaBytes 16 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoDecodeAV1ReferenceInfo{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoDecodeAV1ReferenceInfoFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (frame_type)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (refFrameSignBias)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (orderHint)
    pokeFixedLengthByteString ((p `plusPtr` 7 :: Ptr (FixedArray STD_VIDEO_AV1_NUM_REF_FRAMES Word8))) (savedOrderHints)
    f
  cStructSize = 16
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoDecodeAV1ReferenceInfoFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (zero)
    pokeFixedLengthByteString ((p `plusPtr` 7 :: Ptr (FixedArray STD_VIDEO_AV1_NUM_REF_FRAMES Word8))) (mempty)
    f

instance FromCStruct StdVideoDecodeAV1ReferenceInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoDecodeAV1ReferenceInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoDecodeAV1ReferenceInfoFlags))
    frame_type <- peek @Word8 ((p `plusPtr` 4 :: Ptr Word8))
    refFrameSignBias <- peek @Word8 ((p `plusPtr` 5 :: Ptr Word8))
    orderHint <- peek @Word8 ((p `plusPtr` 6 :: Ptr Word8))
    savedOrderHints <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 7 :: Ptr (FixedArray STD_VIDEO_AV1_NUM_REF_FRAMES Word8)))
    pure $ StdVideoDecodeAV1ReferenceInfo
             flags frame_type refFrameSignBias orderHint savedOrderHints

instance Storable StdVideoDecodeAV1ReferenceInfo where
  sizeOf ~_ = 16
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoDecodeAV1ReferenceInfo where
  zero = StdVideoDecodeAV1ReferenceInfo
           zero
           zero
           zero
           zero
           mempty


type STD_VULKAN_VIDEO_CODEC_AV1_DECODE_SPEC_VERSION = 0x400000

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_AV1_DECODE_SPEC_VERSION"
pattern STD_VULKAN_VIDEO_CODEC_AV1_DECODE_SPEC_VERSION :: Word32
pattern STD_VULKAN_VIDEO_CODEC_AV1_DECODE_SPEC_VERSION = 0x400000


type STD_VULKAN_VIDEO_CODEC_AV1_DECODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_av1_decode"

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_AV1_DECODE_EXTENSION_NAME"
pattern STD_VULKAN_VIDEO_CODEC_AV1_DECODE_EXTENSION_NAME :: forall a . (Eq a, IsString a) => a
pattern STD_VULKAN_VIDEO_CODEC_AV1_DECODE_EXTENSION_NAME = "VK_STD_vulkan_video_codec_av1_decode"


type STD_VULKAN_VIDEO_CODEC_AV1_DECODE_API_VERSION_1_0_0 = 0x400000

-- No documentation found for TopLevel "VK_STD_VULKAN_VIDEO_CODEC_AV1_DECODE_API_VERSION_1_0_0"
pattern STD_VULKAN_VIDEO_CODEC_AV1_DECODE_API_VERSION_1_0_0 :: Word32
pattern STD_VULKAN_VIDEO_CODEC_AV1_DECODE_API_VERSION_1_0_0 = 0x400000

