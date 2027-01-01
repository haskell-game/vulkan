{-# language CPP #-}
-- No documentation found for Chapter "AV1"
module Vulkan.Video.AV1  ( pattern STD_VIDEO_AV1_COLOR_PRIMARIES_BT_UNSPECIFIED
                         , StdVideoAV1ColorConfigFlags(..)
                         , StdVideoAV1ColorConfig(..)
                         , StdVideoAV1TimingInfoFlags(..)
                         , StdVideoAV1TimingInfo(..)
                         , StdVideoAV1SequenceHeaderFlags(..)
                         , StdVideoAV1SequenceHeader(..)
                         , StdVideoAV1LoopFilterFlags(..)
                         , StdVideoAV1LoopFilter(..)
                         , StdVideoAV1QuantizationFlags(..)
                         , StdVideoAV1Quantization(..)
                         , StdVideoAV1Segmentation(..)
                         , StdVideoAV1TileInfoFlags(..)
                         , StdVideoAV1TileInfo(..)
                         , StdVideoAV1CDEF(..)
                         , StdVideoAV1LoopRestoration(..)
                         , StdVideoAV1GlobalMotion(..)
                         , StdVideoAV1FilmGrainFlags(..)
                         , StdVideoAV1FilmGrain(..)
                         , StdVideoAV1Profile( STD_VIDEO_AV1_PROFILE_MAIN
                                             , STD_VIDEO_AV1_PROFILE_HIGH
                                             , STD_VIDEO_AV1_PROFILE_PROFESSIONAL
                                             , STD_VIDEO_AV1_PROFILE_INVALID
                                             , ..
                                             )
                         , StdVideoAV1Level( STD_VIDEO_AV1_LEVEL_2_0
                                           , STD_VIDEO_AV1_LEVEL_2_1
                                           , STD_VIDEO_AV1_LEVEL_2_2
                                           , STD_VIDEO_AV1_LEVEL_2_3
                                           , STD_VIDEO_AV1_LEVEL_3_0
                                           , STD_VIDEO_AV1_LEVEL_3_1
                                           , STD_VIDEO_AV1_LEVEL_3_2
                                           , STD_VIDEO_AV1_LEVEL_3_3
                                           , STD_VIDEO_AV1_LEVEL_4_0
                                           , STD_VIDEO_AV1_LEVEL_4_1
                                           , STD_VIDEO_AV1_LEVEL_4_2
                                           , STD_VIDEO_AV1_LEVEL_4_3
                                           , STD_VIDEO_AV1_LEVEL_5_0
                                           , STD_VIDEO_AV1_LEVEL_5_1
                                           , STD_VIDEO_AV1_LEVEL_5_2
                                           , STD_VIDEO_AV1_LEVEL_5_3
                                           , STD_VIDEO_AV1_LEVEL_6_0
                                           , STD_VIDEO_AV1_LEVEL_6_1
                                           , STD_VIDEO_AV1_LEVEL_6_2
                                           , STD_VIDEO_AV1_LEVEL_6_3
                                           , STD_VIDEO_AV1_LEVEL_7_0
                                           , STD_VIDEO_AV1_LEVEL_7_1
                                           , STD_VIDEO_AV1_LEVEL_7_2
                                           , STD_VIDEO_AV1_LEVEL_7_3
                                           , STD_VIDEO_AV1_LEVEL_INVALID
                                           , ..
                                           )
                         , StdVideoAV1FrameType( STD_VIDEO_AV1_FRAME_TYPE_KEY
                                               , STD_VIDEO_AV1_FRAME_TYPE_INTER
                                               , STD_VIDEO_AV1_FRAME_TYPE_INTRA_ONLY
                                               , STD_VIDEO_AV1_FRAME_TYPE_SWITCH
                                               , STD_VIDEO_AV1_FRAME_TYPE_INVALID
                                               , ..
                                               )
                         , StdVideoAV1ReferenceName( STD_VIDEO_AV1_REFERENCE_NAME_INTRA_FRAME
                                                   , STD_VIDEO_AV1_REFERENCE_NAME_LAST_FRAME
                                                   , STD_VIDEO_AV1_REFERENCE_NAME_LAST2_FRAME
                                                   , STD_VIDEO_AV1_REFERENCE_NAME_LAST3_FRAME
                                                   , STD_VIDEO_AV1_REFERENCE_NAME_GOLDEN_FRAME
                                                   , STD_VIDEO_AV1_REFERENCE_NAME_BWDREF_FRAME
                                                   , STD_VIDEO_AV1_REFERENCE_NAME_ALTREF2_FRAME
                                                   , STD_VIDEO_AV1_REFERENCE_NAME_ALTREF_FRAME
                                                   , STD_VIDEO_AV1_REFERENCE_NAME_INVALID
                                                   , ..
                                                   )
                         , StdVideoAV1InterpolationFilter( STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP
                                                         , STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP_SMOOTH
                                                         , STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP_SHARP
                                                         , STD_VIDEO_AV1_INTERPOLATION_FILTER_BILINEAR
                                                         , STD_VIDEO_AV1_INTERPOLATION_FILTER_SWITCHABLE
                                                         , STD_VIDEO_AV1_INTERPOLATION_FILTER_INVALID
                                                         , ..
                                                         )
                         , StdVideoAV1TxMode( STD_VIDEO_AV1_TX_MODE_ONLY_4X4
                                            , STD_VIDEO_AV1_TX_MODE_LARGEST
                                            , STD_VIDEO_AV1_TX_MODE_SELECT
                                            , STD_VIDEO_AV1_TX_MODE_INVALID
                                            , ..
                                            )
                         , StdVideoAV1FrameRestorationType( STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_NONE
                                                          , STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_WIENER
                                                          , STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_SGRPROJ
                                                          , STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_SWITCHABLE
                                                          , STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_INVALID
                                                          , ..
                                                          )
                         , StdVideoAV1ColorPrimaries( STD_VIDEO_AV1_COLOR_PRIMARIES_BT_709
                                                    , STD_VIDEO_AV1_COLOR_PRIMARIES_UNSPECIFIED
                                                    , STD_VIDEO_AV1_COLOR_PRIMARIES_BT_470_M
                                                    , STD_VIDEO_AV1_COLOR_PRIMARIES_BT_470_B_G
                                                    , STD_VIDEO_AV1_COLOR_PRIMARIES_BT_601
                                                    , STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_240
                                                    , STD_VIDEO_AV1_COLOR_PRIMARIES_GENERIC_FILM
                                                    , STD_VIDEO_AV1_COLOR_PRIMARIES_BT_2020
                                                    , STD_VIDEO_AV1_COLOR_PRIMARIES_XYZ
                                                    , STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_431
                                                    , STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_432
                                                    , STD_VIDEO_AV1_COLOR_PRIMARIES_EBU_3213
                                                    , STD_VIDEO_AV1_COLOR_PRIMARIES_INVALID
                                                    , ..
                                                    )
                         , StdVideoAV1TransferCharacteristics( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_RESERVED_0
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_709
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_UNSPECIFIED
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_RESERVED_3
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_470_M
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_470_B_G
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_601
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_240
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LINEAR
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LOG_100
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LOG_100_SQRT10
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_IEC_61966
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_1361
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SRGB
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_2020_10_BIT
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_2020_12_BIT
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_2084
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_428
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_HLG
                                                             , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_INVALID
                                                             , ..
                                                             )
                         , StdVideoAV1MatrixCoefficients( STD_VIDEO_AV1_MATRIX_COEFFICIENTS_IDENTITY
                                                        , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_709
                                                        , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_UNSPECIFIED
                                                        , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_RESERVED_3
                                                        , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_FCC
                                                        , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_470_B_G
                                                        , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_601
                                                        , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_240
                                                        , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_YCGCO
                                                        , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_2020_NCL
                                                        , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_2020_CL
                                                        , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_2085
                                                        , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_CHROMAT_NCL
                                                        , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_CHROMAT_CL
                                                        , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_ICTCP
                                                        , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_INVALID
                                                        , ..
                                                        )
                         , StdVideoAV1ChromaSamplePosition( STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_UNKNOWN
                                                          , STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_VERTICAL
                                                          , STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_COLOCATED
                                                          , STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_RESERVED
                                                          , STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_INVALID
                                                          , ..
                                                          )
                         , STD_VIDEO_AV1_NUM_REF_FRAMES
                         , pattern STD_VIDEO_AV1_NUM_REF_FRAMES
                         , STD_VIDEO_AV1_REFS_PER_FRAME
                         , pattern STD_VIDEO_AV1_REFS_PER_FRAME
                         , STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME
                         , pattern STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME
                         , STD_VIDEO_AV1_MAX_TILE_COLS
                         , pattern STD_VIDEO_AV1_MAX_TILE_COLS
                         , STD_VIDEO_AV1_MAX_TILE_ROWS
                         , pattern STD_VIDEO_AV1_MAX_TILE_ROWS
                         , STD_VIDEO_AV1_MAX_SEGMENTS
                         , pattern STD_VIDEO_AV1_MAX_SEGMENTS
                         , STD_VIDEO_AV1_SEG_LVL_MAX
                         , pattern STD_VIDEO_AV1_SEG_LVL_MAX
                         , STD_VIDEO_AV1_PRIMARY_REF_NONE
                         , pattern STD_VIDEO_AV1_PRIMARY_REF_NONE
                         , STD_VIDEO_AV1_SELECT_INTEGER_MV
                         , pattern STD_VIDEO_AV1_SELECT_INTEGER_MV
                         , STD_VIDEO_AV1_SELECT_SCREEN_CONTENT_TOOLS
                         , pattern STD_VIDEO_AV1_SELECT_SCREEN_CONTENT_TOOLS
                         , STD_VIDEO_AV1_SKIP_MODE_FRAMES
                         , pattern STD_VIDEO_AV1_SKIP_MODE_FRAMES
                         , STD_VIDEO_AV1_MAX_LOOP_FILTER_STRENGTHS
                         , pattern STD_VIDEO_AV1_MAX_LOOP_FILTER_STRENGTHS
                         , STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS
                         , pattern STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS
                         , STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS
                         , pattern STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS
                         , STD_VIDEO_AV1_MAX_NUM_PLANES
                         , pattern STD_VIDEO_AV1_MAX_NUM_PLANES
                         , STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS
                         , pattern STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS
                         , STD_VIDEO_AV1_MAX_NUM_Y_POINTS
                         , pattern STD_VIDEO_AV1_MAX_NUM_Y_POINTS
                         , STD_VIDEO_AV1_MAX_NUM_CB_POINTS
                         , pattern STD_VIDEO_AV1_MAX_NUM_CB_POINTS
                         , STD_VIDEO_AV1_MAX_NUM_CR_POINTS
                         , pattern STD_VIDEO_AV1_MAX_NUM_CR_POINTS
                         , STD_VIDEO_AV1_MAX_NUM_POS_LUMA
                         , pattern STD_VIDEO_AV1_MAX_NUM_POS_LUMA
                         , STD_VIDEO_AV1_MAX_NUM_POS_CHROMA
                         , pattern STD_VIDEO_AV1_MAX_NUM_POS_CHROMA
                         ) where

import Vulkan.CStruct.Utils (FixedArray)
import Vulkan.Internal.Utils (enumReadPrec)
import Vulkan.Internal.Utils (enumShowsPrec)
import Control.Monad (unless)
import Data.Bits ((.|.))
import Foreign.Marshal.Alloc (allocaBytes)
import Foreign.Marshal.Utils (fillBytes)
import Foreign.Marshal.Utils (maybePeek)
import GHC.Bits (testBit)
import GHC.IO (throwIO)
import Foreign.Ptr (nullPtr)
import Foreign.Ptr (plusPtr)
import GHC.Show (showsPrec)
import Control.Monad.Trans.Class (lift)
import Control.Monad.Trans.Cont (evalContT)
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
import Data.Word (Word16)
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
-- No documentation found for TopLevel "STD_VIDEO_AV1_COLOR_PRIMARIES_BT_UNSPECIFIED"
pattern STD_VIDEO_AV1_COLOR_PRIMARIES_BT_UNSPECIFIED = STD_VIDEO_AV1_COLOR_PRIMARIES_UNSPECIFIED


-- No documentation found for TopLevel "StdVideoAV1ColorConfigFlags"
data StdVideoAV1ColorConfigFlags = StdVideoAV1ColorConfigFlags
  { -- No documentation found for Nested "StdVideoAV1ColorConfigFlags" "mono_chrome"
    mono_chrome :: Bool
  , -- No documentation found for Nested "StdVideoAV1ColorConfigFlags" "color_range"
    color_range :: Bool
  , -- No documentation found for Nested "StdVideoAV1ColorConfigFlags" "separate_uv_delta_q"
    separate_uv_delta_q :: Bool
  , -- No documentation found for Nested "StdVideoAV1ColorConfigFlags" "color_description_present_flag"
    color_description_present_flag :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1ColorConfigFlags)
#endif
deriving instance Show StdVideoAV1ColorConfigFlags

instance ToCStruct StdVideoAV1ColorConfigFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1ColorConfigFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (mono_chrome)) .|.
                                           (flagBit 1 (color_range)) .|.
                                           (flagBit 2 (separate_uv_delta_q)) .|.
                                           (flagBit 3 (color_description_present_flag))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoAV1ColorConfigFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let mono_chrome = testBit bits 0
    let color_range = testBit bits 1
    let separate_uv_delta_q = testBit bits 2
    let color_description_present_flag = testBit bits 3
    pure $ StdVideoAV1ColorConfigFlags
             mono_chrome
             color_range
             separate_uv_delta_q
             color_description_present_flag

instance Storable StdVideoAV1ColorConfigFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoAV1ColorConfigFlags where
  zero = StdVideoAV1ColorConfigFlags
           False
           False
           False
           False


-- No documentation found for TopLevel "StdVideoAV1ColorConfig"
data StdVideoAV1ColorConfig = StdVideoAV1ColorConfig
  { -- No documentation found for Nested "StdVideoAV1ColorConfig" "flags"
    flags :: StdVideoAV1ColorConfigFlags
  , -- No documentation found for Nested "StdVideoAV1ColorConfig" "BitDepth"
    bitDepth :: Word8
  , -- No documentation found for Nested "StdVideoAV1ColorConfig" "subsampling_x"
    subsampling_x :: Word8
  , -- No documentation found for Nested "StdVideoAV1ColorConfig" "subsampling_y"
    subsampling_y :: Word8
  , -- No documentation found for Nested "StdVideoAV1ColorConfig" "color_primaries"
    color_primaries :: StdVideoAV1ColorPrimaries
  , -- No documentation found for Nested "StdVideoAV1ColorConfig" "transfer_characteristics"
    transfer_characteristics :: StdVideoAV1TransferCharacteristics
  , -- No documentation found for Nested "StdVideoAV1ColorConfig" "matrix_coefficients"
    matrix_coefficients :: StdVideoAV1MatrixCoefficients
  , -- No documentation found for Nested "StdVideoAV1ColorConfig" "chroma_sample_position"
    chroma_sample_position :: StdVideoAV1ChromaSamplePosition
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1ColorConfig)
#endif
deriving instance Show StdVideoAV1ColorConfig

instance ToCStruct StdVideoAV1ColorConfig where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1ColorConfig{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoAV1ColorConfigFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (bitDepth)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (subsampling_x)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (subsampling_y)
    poke ((p `plusPtr` 7 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 8 :: Ptr StdVideoAV1ColorPrimaries)) (color_primaries)
    poke ((p `plusPtr` 12 :: Ptr StdVideoAV1TransferCharacteristics)) (transfer_characteristics)
    poke ((p `plusPtr` 16 :: Ptr StdVideoAV1MatrixCoefficients)) (matrix_coefficients)
    poke ((p `plusPtr` 20 :: Ptr StdVideoAV1ChromaSamplePosition)) (chroma_sample_position)
    f
  cStructSize = 24
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoAV1ColorConfigFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 7 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 8 :: Ptr StdVideoAV1ColorPrimaries)) (zero)
    poke ((p `plusPtr` 12 :: Ptr StdVideoAV1TransferCharacteristics)) (zero)
    poke ((p `plusPtr` 16 :: Ptr StdVideoAV1MatrixCoefficients)) (zero)
    poke ((p `plusPtr` 20 :: Ptr StdVideoAV1ChromaSamplePosition)) (zero)
    f

instance FromCStruct StdVideoAV1ColorConfig where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoAV1ColorConfigFlags ((p `plusPtr` 0 :: Ptr StdVideoAV1ColorConfigFlags))
    bitDepth <- peek @Word8 ((p `plusPtr` 4 :: Ptr Word8))
    subsampling_x <- peek @Word8 ((p `plusPtr` 5 :: Ptr Word8))
    subsampling_y <- peek @Word8 ((p `plusPtr` 6 :: Ptr Word8))
    color_primaries <- peek @StdVideoAV1ColorPrimaries ((p `plusPtr` 8 :: Ptr StdVideoAV1ColorPrimaries))
    transfer_characteristics <- peek @StdVideoAV1TransferCharacteristics ((p `plusPtr` 12 :: Ptr StdVideoAV1TransferCharacteristics))
    matrix_coefficients <- peek @StdVideoAV1MatrixCoefficients ((p `plusPtr` 16 :: Ptr StdVideoAV1MatrixCoefficients))
    chroma_sample_position <- peek @StdVideoAV1ChromaSamplePosition ((p `plusPtr` 20 :: Ptr StdVideoAV1ChromaSamplePosition))
    pure $ StdVideoAV1ColorConfig
             flags
             bitDepth
             subsampling_x
             subsampling_y
             color_primaries
             transfer_characteristics
             matrix_coefficients
             chroma_sample_position

instance Storable StdVideoAV1ColorConfig where
  sizeOf ~_ = 24
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoAV1ColorConfig where
  zero = StdVideoAV1ColorConfig
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero


-- No documentation found for TopLevel "StdVideoAV1TimingInfoFlags"
data StdVideoAV1TimingInfoFlags = StdVideoAV1TimingInfoFlags
  { -- No documentation found for Nested "StdVideoAV1TimingInfoFlags" "equal_picture_interval"
    equal_picture_interval :: Bool }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1TimingInfoFlags)
#endif
deriving instance Show StdVideoAV1TimingInfoFlags

instance ToCStruct StdVideoAV1TimingInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1TimingInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (equal_picture_interval))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoAV1TimingInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let equal_picture_interval = testBit bits 0
    pure $ StdVideoAV1TimingInfoFlags
             equal_picture_interval

instance Storable StdVideoAV1TimingInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoAV1TimingInfoFlags where
  zero = StdVideoAV1TimingInfoFlags
           False


-- No documentation found for TopLevel "StdVideoAV1TimingInfo"
data StdVideoAV1TimingInfo = StdVideoAV1TimingInfo
  { -- No documentation found for Nested "StdVideoAV1TimingInfo" "flags"
    flags :: StdVideoAV1TimingInfoFlags
  , -- No documentation found for Nested "StdVideoAV1TimingInfo" "num_units_in_display_tick"
    num_units_in_display_tick :: Word32
  , -- No documentation found for Nested "StdVideoAV1TimingInfo" "time_scale"
    time_scale :: Word32
  , -- No documentation found for Nested "StdVideoAV1TimingInfo" "num_ticks_per_picture_minus_1"
    num_ticks_per_picture_minus_1 :: Word32
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1TimingInfo)
#endif
deriving instance Show StdVideoAV1TimingInfo

instance ToCStruct StdVideoAV1TimingInfo where
  withCStruct x f = allocaBytes 16 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1TimingInfo{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoAV1TimingInfoFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr Word32)) (num_units_in_display_tick)
    poke ((p `plusPtr` 8 :: Ptr Word32)) (time_scale)
    poke ((p `plusPtr` 12 :: Ptr Word32)) (num_ticks_per_picture_minus_1)
    f
  cStructSize = 16
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoAV1TimingInfoFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word32)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Word32)) (zero)
    f

instance FromCStruct StdVideoAV1TimingInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoAV1TimingInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoAV1TimingInfoFlags))
    num_units_in_display_tick <- peek @Word32 ((p `plusPtr` 4 :: Ptr Word32))
    time_scale <- peek @Word32 ((p `plusPtr` 8 :: Ptr Word32))
    num_ticks_per_picture_minus_1 <- peek @Word32 ((p `plusPtr` 12 :: Ptr Word32))
    pure $ StdVideoAV1TimingInfo
             flags
             num_units_in_display_tick
             time_scale
             num_ticks_per_picture_minus_1

instance Storable StdVideoAV1TimingInfo where
  sizeOf ~_ = 16
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoAV1TimingInfo where
  zero = StdVideoAV1TimingInfo
           zero
           zero
           zero
           zero


-- No documentation found for TopLevel "StdVideoAV1SequenceHeaderFlags"
data StdVideoAV1SequenceHeaderFlags = StdVideoAV1SequenceHeaderFlags
  { -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "still_picture"
    still_picture :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "reduced_still_picture_header"
    reduced_still_picture_header :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "use_128x128_superblock"
    use_128x128_superblock :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "enable_filter_intra"
    enable_filter_intra :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "enable_intra_edge_filter"
    enable_intra_edge_filter :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "enable_interintra_compound"
    enable_interintra_compound :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "enable_masked_compound"
    enable_masked_compound :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "enable_warped_motion"
    enable_warped_motion :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "enable_dual_filter"
    enable_dual_filter :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "enable_order_hint"
    enable_order_hint :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "enable_jnt_comp"
    enable_jnt_comp :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "enable_ref_frame_mvs"
    enable_ref_frame_mvs :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "frame_id_numbers_present_flag"
    frame_id_numbers_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "enable_superres"
    enable_superres :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "enable_cdef"
    enable_cdef :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "enable_restoration"
    enable_restoration :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "film_grain_params_present"
    film_grain_params_present :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "timing_info_present_flag"
    timing_info_present_flag :: Bool
  , -- No documentation found for Nested "StdVideoAV1SequenceHeaderFlags" "initial_display_delay_present_flag"
    initial_display_delay_present_flag :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1SequenceHeaderFlags)
#endif
deriving instance Show StdVideoAV1SequenceHeaderFlags

instance ToCStruct StdVideoAV1SequenceHeaderFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1SequenceHeaderFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (still_picture)) .|.
                                           (flagBit 1 (reduced_still_picture_header)) .|.
                                           (flagBit 2 (use_128x128_superblock)) .|.
                                           (flagBit 3 (enable_filter_intra)) .|.
                                           (flagBit 4 (enable_intra_edge_filter)) .|.
                                           (flagBit 5 (enable_interintra_compound)) .|.
                                           (flagBit 6 (enable_masked_compound)) .|.
                                           (flagBit 7 (enable_warped_motion)) .|.
                                           (flagBit 8 (enable_dual_filter)) .|.
                                           (flagBit 9 (enable_order_hint)) .|.
                                           (flagBit 10 (enable_jnt_comp)) .|.
                                           (flagBit 11 (enable_ref_frame_mvs)) .|.
                                           (flagBit 12 (frame_id_numbers_present_flag)) .|.
                                           (flagBit 13 (enable_superres)) .|.
                                           (flagBit 14 (enable_cdef)) .|.
                                           (flagBit 15 (enable_restoration)) .|.
                                           (flagBit 16 (film_grain_params_present)) .|.
                                           (flagBit 17 (timing_info_present_flag)) .|.
                                           (flagBit 18 (initial_display_delay_present_flag))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoAV1SequenceHeaderFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let still_picture = testBit bits 0
    let reduced_still_picture_header = testBit bits 1
    let use_128x128_superblock = testBit bits 2
    let enable_filter_intra = testBit bits 3
    let enable_intra_edge_filter = testBit bits 4
    let enable_interintra_compound = testBit bits 5
    let enable_masked_compound = testBit bits 6
    let enable_warped_motion = testBit bits 7
    let enable_dual_filter = testBit bits 8
    let enable_order_hint = testBit bits 9
    let enable_jnt_comp = testBit bits 10
    let enable_ref_frame_mvs = testBit bits 11
    let frame_id_numbers_present_flag = testBit bits 12
    let enable_superres = testBit bits 13
    let enable_cdef = testBit bits 14
    let enable_restoration = testBit bits 15
    let film_grain_params_present = testBit bits 16
    let timing_info_present_flag = testBit bits 17
    let initial_display_delay_present_flag = testBit bits 18
    pure $ StdVideoAV1SequenceHeaderFlags
             still_picture
             reduced_still_picture_header
             use_128x128_superblock
             enable_filter_intra
             enable_intra_edge_filter
             enable_interintra_compound
             enable_masked_compound
             enable_warped_motion
             enable_dual_filter
             enable_order_hint
             enable_jnt_comp
             enable_ref_frame_mvs
             frame_id_numbers_present_flag
             enable_superres
             enable_cdef
             enable_restoration
             film_grain_params_present
             timing_info_present_flag
             initial_display_delay_present_flag

instance Storable StdVideoAV1SequenceHeaderFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoAV1SequenceHeaderFlags where
  zero = StdVideoAV1SequenceHeaderFlags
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


-- No documentation found for TopLevel "StdVideoAV1SequenceHeader"
data StdVideoAV1SequenceHeader = StdVideoAV1SequenceHeader
  { -- No documentation found for Nested "StdVideoAV1SequenceHeader" "flags"
    flags :: StdVideoAV1SequenceHeaderFlags
  , -- No documentation found for Nested "StdVideoAV1SequenceHeader" "seq_profile"
    seq_profile :: StdVideoAV1Profile
  , -- No documentation found for Nested "StdVideoAV1SequenceHeader" "frame_width_bits_minus_1"
    frame_width_bits_minus_1 :: Word8
  , -- No documentation found for Nested "StdVideoAV1SequenceHeader" "frame_height_bits_minus_1"
    frame_height_bits_minus_1 :: Word8
  , -- No documentation found for Nested "StdVideoAV1SequenceHeader" "max_frame_width_minus_1"
    max_frame_width_minus_1 :: Word16
  , -- No documentation found for Nested "StdVideoAV1SequenceHeader" "max_frame_height_minus_1"
    max_frame_height_minus_1 :: Word16
  , -- No documentation found for Nested "StdVideoAV1SequenceHeader" "delta_frame_id_length_minus_2"
    delta_frame_id_length_minus_2 :: Word8
  , -- No documentation found for Nested "StdVideoAV1SequenceHeader" "additional_frame_id_length_minus_1"
    additional_frame_id_length_minus_1 :: Word8
  , -- No documentation found for Nested "StdVideoAV1SequenceHeader" "order_hint_bits_minus_1"
    order_hint_bits_minus_1 :: Word8
  , -- No documentation found for Nested "StdVideoAV1SequenceHeader" "seq_force_integer_mv"
    seq_force_integer_mv :: Word8
  , -- No documentation found for Nested "StdVideoAV1SequenceHeader" "seq_force_screen_content_tools"
    seq_force_screen_content_tools :: Word8
  , -- No documentation found for Nested "StdVideoAV1SequenceHeader" "pColorConfig"
    colorConfig :: StdVideoAV1ColorConfig
  , -- No documentation found for Nested "StdVideoAV1SequenceHeader" "pTimingInfo"
    timingInfo :: Maybe StdVideoAV1TimingInfo
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1SequenceHeader)
#endif
deriving instance Show StdVideoAV1SequenceHeader

instance ToCStruct StdVideoAV1SequenceHeader where
  withCStruct x f = allocaBytes 40 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1SequenceHeader{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoAV1SequenceHeaderFlags)) (flags)
    lift $ poke ((p `plusPtr` 4 :: Ptr StdVideoAV1Profile)) (seq_profile)
    lift $ poke ((p `plusPtr` 8 :: Ptr Word8)) (frame_width_bits_minus_1)
    lift $ poke ((p `plusPtr` 9 :: Ptr Word8)) (frame_height_bits_minus_1)
    lift $ poke ((p `plusPtr` 10 :: Ptr Word16)) (max_frame_width_minus_1)
    lift $ poke ((p `plusPtr` 12 :: Ptr Word16)) (max_frame_height_minus_1)
    lift $ poke ((p `plusPtr` 14 :: Ptr Word8)) (delta_frame_id_length_minus_2)
    lift $ poke ((p `plusPtr` 15 :: Ptr Word8)) (additional_frame_id_length_minus_1)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word8)) (order_hint_bits_minus_1)
    lift $ poke ((p `plusPtr` 17 :: Ptr Word8)) (seq_force_integer_mv)
    lift $ poke ((p `plusPtr` 18 :: Ptr Word8)) (seq_force_screen_content_tools)
    lift $ poke ((p `plusPtr` 19 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 21 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 22 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 23 :: Ptr Word8)) (0)
    pColorConfig'' <- ContT $ withCStruct (colorConfig)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoAV1ColorConfig))) pColorConfig''
    pTimingInfo'' <- case (timingInfo) of
      Nothing -> pure nullPtr
      Just j -> ContT $ withCStruct (j)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr StdVideoAV1TimingInfo))) pTimingInfo''
    lift $ f
  cStructSize = 40
  cStructAlignment = 8
  pokeZeroCStruct p f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoAV1SequenceHeaderFlags)) (zero)
    lift $ poke ((p `plusPtr` 4 :: Ptr StdVideoAV1Profile)) (zero)
    lift $ poke ((p `plusPtr` 8 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 9 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 10 :: Ptr Word16)) (zero)
    lift $ poke ((p `plusPtr` 12 :: Ptr Word16)) (zero)
    lift $ poke ((p `plusPtr` 14 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 15 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 16 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 17 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 18 :: Ptr Word8)) (zero)
    lift $ poke ((p `plusPtr` 19 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 20 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 21 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 22 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 23 :: Ptr Word8)) (0)
    pColorConfig'' <- ContT $ withCStruct (zero)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr StdVideoAV1ColorConfig))) pColorConfig''
    lift $ f

instance FromCStruct StdVideoAV1SequenceHeader where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoAV1SequenceHeaderFlags ((p `plusPtr` 0 :: Ptr StdVideoAV1SequenceHeaderFlags))
    seq_profile <- peek @StdVideoAV1Profile ((p `plusPtr` 4 :: Ptr StdVideoAV1Profile))
    frame_width_bits_minus_1 <- peek @Word8 ((p `plusPtr` 8 :: Ptr Word8))
    frame_height_bits_minus_1 <- peek @Word8 ((p `plusPtr` 9 :: Ptr Word8))
    max_frame_width_minus_1 <- peek @Word16 ((p `plusPtr` 10 :: Ptr Word16))
    max_frame_height_minus_1 <- peek @Word16 ((p `plusPtr` 12 :: Ptr Word16))
    delta_frame_id_length_minus_2 <- peek @Word8 ((p `plusPtr` 14 :: Ptr Word8))
    additional_frame_id_length_minus_1 <- peek @Word8 ((p `plusPtr` 15 :: Ptr Word8))
    order_hint_bits_minus_1 <- peek @Word8 ((p `plusPtr` 16 :: Ptr Word8))
    seq_force_integer_mv <- peek @Word8 ((p `plusPtr` 17 :: Ptr Word8))
    seq_force_screen_content_tools <- peek @Word8 ((p `plusPtr` 18 :: Ptr Word8))
    pColorConfig <- peekCStruct @StdVideoAV1ColorConfig =<< peek ((p `plusPtr` 24 :: Ptr (Ptr StdVideoAV1ColorConfig)))
    pTimingInfo <- peek @(Ptr StdVideoAV1TimingInfo) ((p `plusPtr` 32 :: Ptr (Ptr StdVideoAV1TimingInfo)))
    pTimingInfo' <- maybePeek (\j -> peekCStruct @StdVideoAV1TimingInfo (j)) pTimingInfo
    pure $ StdVideoAV1SequenceHeader
             flags
             seq_profile
             frame_width_bits_minus_1
             frame_height_bits_minus_1
             max_frame_width_minus_1
             max_frame_height_minus_1
             delta_frame_id_length_minus_2
             additional_frame_id_length_minus_1
             order_hint_bits_minus_1
             seq_force_integer_mv
             seq_force_screen_content_tools
             pColorConfig
             pTimingInfo'

instance Zero StdVideoAV1SequenceHeader where
  zero = StdVideoAV1SequenceHeader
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
           zero
           zero
           Nothing


-- No documentation found for TopLevel "StdVideoAV1LoopFilterFlags"
data StdVideoAV1LoopFilterFlags = StdVideoAV1LoopFilterFlags
  { -- No documentation found for Nested "StdVideoAV1LoopFilterFlags" "loop_filter_delta_enabled"
    loop_filter_delta_enabled :: Bool
  , -- No documentation found for Nested "StdVideoAV1LoopFilterFlags" "loop_filter_delta_update"
    loop_filter_delta_update :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1LoopFilterFlags)
#endif
deriving instance Show StdVideoAV1LoopFilterFlags

instance ToCStruct StdVideoAV1LoopFilterFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1LoopFilterFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (loop_filter_delta_enabled)) .|.
                                           (flagBit 1 (loop_filter_delta_update))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoAV1LoopFilterFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let loop_filter_delta_enabled = testBit bits 0
    let loop_filter_delta_update = testBit bits 1
    pure $ StdVideoAV1LoopFilterFlags
             loop_filter_delta_enabled loop_filter_delta_update

instance Storable StdVideoAV1LoopFilterFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoAV1LoopFilterFlags where
  zero = StdVideoAV1LoopFilterFlags
           False
           False


-- No documentation found for TopLevel "StdVideoAV1LoopFilter"
data StdVideoAV1LoopFilter = StdVideoAV1LoopFilter
  { -- No documentation found for Nested "StdVideoAV1LoopFilter" "flags"
    flags :: StdVideoAV1LoopFilterFlags
  , -- No documentation found for Nested "StdVideoAV1LoopFilter" "loop_filter_level"
    loop_filter_level :: ByteString
  , -- No documentation found for Nested "StdVideoAV1LoopFilter" "loop_filter_sharpness"
    loop_filter_sharpness :: Word8
  , -- No documentation found for Nested "StdVideoAV1LoopFilter" "update_ref_delta"
    update_ref_delta :: Word8
  , -- No documentation found for Nested "StdVideoAV1LoopFilter" "loop_filter_ref_deltas"
    loop_filter_ref_deltas :: Vector Int8
  , -- No documentation found for Nested "StdVideoAV1LoopFilter" "update_mode_delta"
    update_mode_delta :: Word8
  , -- No documentation found for Nested "StdVideoAV1LoopFilter" "loop_filter_mode_deltas"
    loop_filter_mode_deltas :: Vector Int8
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1LoopFilter)
#endif
deriving instance Show StdVideoAV1LoopFilter

instance ToCStruct StdVideoAV1LoopFilter where
  withCStruct x f = allocaBytes 24 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1LoopFilter{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoAV1LoopFilterFlags)) (flags)
    pokeFixedLengthByteString ((p `plusPtr` 4 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_LOOP_FILTER_STRENGTHS Word8))) (loop_filter_level)
    poke ((p `plusPtr` 8 :: Ptr Word8)) (loop_filter_sharpness)
    poke ((p `plusPtr` 9 :: Ptr Word8)) (update_ref_delta)
    let pLoop_filter_ref_deltas = (p `plusPtr` 10 :: Ptr (FixedArray STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME Int8))
    fillBytes pLoop_filter_ref_deltas 0 8
    unless ((Data.Vector.length $ (loop_filter_ref_deltas)) <= STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME) $
      throwIO $ IOError Nothing InvalidArgument "" "loop_filter_ref_deltas is too long, a maximum of STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pLoop_filter_ref_deltas) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (loop_filter_ref_deltas)
    poke ((p `plusPtr` 18 :: Ptr Word8)) (update_mode_delta)
    let pLoop_filter_mode_deltas = (p `plusPtr` 19 :: Ptr (FixedArray STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS Int8))
    fillBytes pLoop_filter_mode_deltas 0 2
    unless ((Data.Vector.length $ (loop_filter_mode_deltas)) <= STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS) $
      throwIO $ IOError Nothing InvalidArgument "" "loop_filter_mode_deltas is too long, a maximum of STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pLoop_filter_mode_deltas) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (loop_filter_mode_deltas)
    f
  cStructSize = 24
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoAV1LoopFilterFlags)) (zero)
    pokeFixedLengthByteString ((p `plusPtr` 4 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_LOOP_FILTER_STRENGTHS Word8))) (mempty)
    poke ((p `plusPtr` 8 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 9 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 18 :: Ptr Word8)) (zero)
    f

instance FromCStruct StdVideoAV1LoopFilter where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoAV1LoopFilterFlags ((p `plusPtr` 0 :: Ptr StdVideoAV1LoopFilterFlags))
    loop_filter_level <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 4 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_LOOP_FILTER_STRENGTHS Word8)))
    loop_filter_sharpness <- peek @Word8 ((p `plusPtr` 8 :: Ptr Word8))
    update_ref_delta <- peek @Word8 ((p `plusPtr` 9 :: Ptr Word8))
    loop_filter_ref_deltas <- generateM (STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 10 :: Ptr (FixedArray STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    update_mode_delta <- peek @Word8 ((p `plusPtr` 18 :: Ptr Word8))
    loop_filter_mode_deltas <- generateM (STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 19 :: Ptr (FixedArray STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    pure $ StdVideoAV1LoopFilter
             flags
             loop_filter_level
             loop_filter_sharpness
             update_ref_delta
             loop_filter_ref_deltas
             update_mode_delta
             loop_filter_mode_deltas

instance Storable StdVideoAV1LoopFilter where
  sizeOf ~_ = 24
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoAV1LoopFilter where
  zero = StdVideoAV1LoopFilter
           zero
           mempty
           zero
           zero
           mempty
           zero
           mempty


-- No documentation found for TopLevel "StdVideoAV1QuantizationFlags"
data StdVideoAV1QuantizationFlags = StdVideoAV1QuantizationFlags
  { -- No documentation found for Nested "StdVideoAV1QuantizationFlags" "using_qmatrix"
    using_qmatrix :: Bool
  , -- No documentation found for Nested "StdVideoAV1QuantizationFlags" "diff_uv_delta"
    diff_uv_delta :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1QuantizationFlags)
#endif
deriving instance Show StdVideoAV1QuantizationFlags

instance ToCStruct StdVideoAV1QuantizationFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1QuantizationFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (using_qmatrix)) .|.
                                           (flagBit 1 (diff_uv_delta))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoAV1QuantizationFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let using_qmatrix = testBit bits 0
    let diff_uv_delta = testBit bits 1
    pure $ StdVideoAV1QuantizationFlags
             using_qmatrix diff_uv_delta

instance Storable StdVideoAV1QuantizationFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoAV1QuantizationFlags where
  zero = StdVideoAV1QuantizationFlags
           False
           False


-- No documentation found for TopLevel "StdVideoAV1Quantization"
data StdVideoAV1Quantization = StdVideoAV1Quantization
  { -- No documentation found for Nested "StdVideoAV1Quantization" "flags"
    flags :: StdVideoAV1QuantizationFlags
  , -- No documentation found for Nested "StdVideoAV1Quantization" "base_q_idx"
    base_q_idx :: Word8
  , -- No documentation found for Nested "StdVideoAV1Quantization" "DeltaQYDc"
    deltaQYDc :: Int8
  , -- No documentation found for Nested "StdVideoAV1Quantization" "DeltaQUDc"
    deltaQUDc :: Int8
  , -- No documentation found for Nested "StdVideoAV1Quantization" "DeltaQUAc"
    deltaQUAc :: Int8
  , -- No documentation found for Nested "StdVideoAV1Quantization" "DeltaQVDc"
    deltaQVDc :: Int8
  , -- No documentation found for Nested "StdVideoAV1Quantization" "DeltaQVAc"
    deltaQVAc :: Int8
  , -- No documentation found for Nested "StdVideoAV1Quantization" "qm_y"
    qm_y :: Word8
  , -- No documentation found for Nested "StdVideoAV1Quantization" "qm_u"
    qm_u :: Word8
  , -- No documentation found for Nested "StdVideoAV1Quantization" "qm_v"
    qm_v :: Word8
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1Quantization)
#endif
deriving instance Show StdVideoAV1Quantization

instance ToCStruct StdVideoAV1Quantization where
  withCStruct x f = allocaBytes 16 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1Quantization{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoAV1QuantizationFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (base_q_idx)
    poke ((p `plusPtr` 5 :: Ptr Int8)) (deltaQYDc)
    poke ((p `plusPtr` 6 :: Ptr Int8)) (deltaQUDc)
    poke ((p `plusPtr` 7 :: Ptr Int8)) (deltaQUAc)
    poke ((p `plusPtr` 8 :: Ptr Int8)) (deltaQVDc)
    poke ((p `plusPtr` 9 :: Ptr Int8)) (deltaQVAc)
    poke ((p `plusPtr` 10 :: Ptr Word8)) (qm_y)
    poke ((p `plusPtr` 11 :: Ptr Word8)) (qm_u)
    poke ((p `plusPtr` 12 :: Ptr Word8)) (qm_v)
    f
  cStructSize = 16
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoAV1QuantizationFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 5 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 7 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 9 :: Ptr Int8)) (zero)
    poke ((p `plusPtr` 10 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 11 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 12 :: Ptr Word8)) (zero)
    f

instance FromCStruct StdVideoAV1Quantization where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoAV1QuantizationFlags ((p `plusPtr` 0 :: Ptr StdVideoAV1QuantizationFlags))
    base_q_idx <- peek @Word8 ((p `plusPtr` 4 :: Ptr Word8))
    deltaQYDc <- peek @Int8 ((p `plusPtr` 5 :: Ptr Int8))
    deltaQUDc <- peek @Int8 ((p `plusPtr` 6 :: Ptr Int8))
    deltaQUAc <- peek @Int8 ((p `plusPtr` 7 :: Ptr Int8))
    deltaQVDc <- peek @Int8 ((p `plusPtr` 8 :: Ptr Int8))
    deltaQVAc <- peek @Int8 ((p `plusPtr` 9 :: Ptr Int8))
    qm_y <- peek @Word8 ((p `plusPtr` 10 :: Ptr Word8))
    qm_u <- peek @Word8 ((p `plusPtr` 11 :: Ptr Word8))
    qm_v <- peek @Word8 ((p `plusPtr` 12 :: Ptr Word8))
    pure $ StdVideoAV1Quantization
             flags
             base_q_idx
             deltaQYDc
             deltaQUDc
             deltaQUAc
             deltaQVDc
             deltaQVAc
             qm_y
             qm_u
             qm_v

instance Storable StdVideoAV1Quantization where
  sizeOf ~_ = 16
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoAV1Quantization where
  zero = StdVideoAV1Quantization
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


-- No documentation found for TopLevel "StdVideoAV1Segmentation"
data StdVideoAV1Segmentation = StdVideoAV1Segmentation
  { -- No documentation found for Nested "StdVideoAV1Segmentation" "FeatureEnabled"
    featureEnabled :: ByteString
  , -- No documentation found for Nested "StdVideoAV1Segmentation" "FeatureData"
    featureData :: Vector (Vector Int16)
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1Segmentation)
#endif
deriving instance Show StdVideoAV1Segmentation

instance ToCStruct StdVideoAV1Segmentation where
  withCStruct x f = allocaBytes 136 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1Segmentation{..} f = do
    pokeFixedLengthByteString ((p `plusPtr` 0 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_SEGMENTS Word8))) (featureEnabled)
    let pFeatureData = (p `plusPtr` 8 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_SEGMENTS (FixedArray STD_VIDEO_AV1_SEG_LVL_MAX Int16)))
    fillBytes pFeatureData 0 128
    unless ((Data.Vector.length $ (featureData)) <= STD_VIDEO_AV1_MAX_SEGMENTS) $
      throwIO $ IOError Nothing InvalidArgument "" "FeatureData is too long, a maximum of STD_VIDEO_AV1_MAX_SEGMENTS elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> do
      unless ((Data.Vector.length $ (e)) <= STD_VIDEO_AV1_SEG_LVL_MAX) $
        throwIO $ IOError Nothing InvalidArgument "" "FeatureData is too long, a maximum of STD_VIDEO_AV1_SEG_LVL_MAX elements are allowed" Nothing Nothing
      Data.Vector.imapM_ (\i' e' -> poke ((lowerArrayPtr ((lowerArrayPtr pFeatureData) `plusPtr` (16 * (i)) :: Ptr (FixedArray STD_VIDEO_AV1_SEG_LVL_MAX Int16))) `plusPtr` (2 * (i')) :: Ptr Int16) (e')) (e)) (featureData)
    f
  cStructSize = 136
  cStructAlignment = 2
  pokeZeroCStruct p f = do
    pokeFixedLengthByteString ((p `plusPtr` 0 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_SEGMENTS Word8))) (mempty)
    f

instance FromCStruct StdVideoAV1Segmentation where
  peekCStruct p = do
    featureEnabled <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 0 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_SEGMENTS Word8)))
    featureData <- generateM (STD_VIDEO_AV1_MAX_SEGMENTS) (\i -> generateM (STD_VIDEO_AV1_SEG_LVL_MAX) (\i' -> peek @Int16 (((lowerArrayPtr @Int16 (((lowerArrayPtr @(FixedArray STD_VIDEO_AV1_SEG_LVL_MAX Int16) ((p `plusPtr` 8 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_SEGMENTS (FixedArray STD_VIDEO_AV1_SEG_LVL_MAX Int16))))) `advancePtrBytes` (16 * (i)) :: Ptr (FixedArray STD_VIDEO_AV1_SEG_LVL_MAX Int16)))) `advancePtrBytes` (2 * (i')) :: Ptr Int16))))
    pure $ StdVideoAV1Segmentation
             featureEnabled featureData

instance Storable StdVideoAV1Segmentation where
  sizeOf ~_ = 136
  alignment ~_ = 2
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoAV1Segmentation where
  zero = StdVideoAV1Segmentation
           mempty
           mempty


-- No documentation found for TopLevel "StdVideoAV1TileInfoFlags"
data StdVideoAV1TileInfoFlags = StdVideoAV1TileInfoFlags
  { -- No documentation found for Nested "StdVideoAV1TileInfoFlags" "uniform_tile_spacing_flag"
    uniform_tile_spacing_flag :: Bool }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1TileInfoFlags)
#endif
deriving instance Show StdVideoAV1TileInfoFlags

instance ToCStruct StdVideoAV1TileInfoFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1TileInfoFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (uniform_tile_spacing_flag))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoAV1TileInfoFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let uniform_tile_spacing_flag = testBit bits 0
    pure $ StdVideoAV1TileInfoFlags
             uniform_tile_spacing_flag

instance Storable StdVideoAV1TileInfoFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoAV1TileInfoFlags where
  zero = StdVideoAV1TileInfoFlags
           False


-- No documentation found for TopLevel "StdVideoAV1TileInfo"
data StdVideoAV1TileInfo = StdVideoAV1TileInfo
  { -- No documentation found for Nested "StdVideoAV1TileInfo" "flags"
    flags :: StdVideoAV1TileInfoFlags
  , -- No documentation found for Nested "StdVideoAV1TileInfo" "context_update_tile_id"
    context_update_tile_id :: Word16
  , -- No documentation found for Nested "StdVideoAV1TileInfo" "tile_size_bytes_minus_1"
    tile_size_bytes_minus_1 :: Word8
  , -- No documentation found for Nested "StdVideoAV1TileInfo" "pMiColStarts"
    miColStarts :: Vector Word16
  , -- No documentation found for Nested "StdVideoAV1TileInfo" "pMiRowStarts"
    miRowStarts :: Vector Word16
  , -- No documentation found for Nested "StdVideoAV1TileInfo" "pWidthInSbsMinus1"
    widthInSbsMinus1 :: Vector Word16
  , -- No documentation found for Nested "StdVideoAV1TileInfo" "pHeightInSbsMinus1"
    heightInSbsMinus1 :: Vector Word16
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1TileInfo)
#endif
deriving instance Show StdVideoAV1TileInfo

instance ToCStruct StdVideoAV1TileInfo where
  withCStruct x f = allocaBytes 48 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1TileInfo{..} f = evalContT $ do
    lift $ poke ((p `plusPtr` 0 :: Ptr StdVideoAV1TileInfoFlags)) (flags)
    let pMiColStartsLength = Data.Vector.length $ (miColStarts)
    lift $ unless ((Data.Vector.length $ (widthInSbsMinus1)) == pMiColStartsLength) $
      throwIO $ IOError Nothing InvalidArgument "" "pWidthInSbsMinus1 and pMiColStarts must have the same length" Nothing Nothing
    lift $ poke ((p `plusPtr` 4 :: Ptr Word8)) ((fromIntegral pMiColStartsLength :: Word8))
    let pMiRowStartsLength = Data.Vector.length $ (miRowStarts)
    lift $ unless ((Data.Vector.length $ (heightInSbsMinus1)) == pMiRowStartsLength) $
      throwIO $ IOError Nothing InvalidArgument "" "pHeightInSbsMinus1 and pMiRowStarts must have the same length" Nothing Nothing
    lift $ poke ((p `plusPtr` 5 :: Ptr Word8)) ((fromIntegral pMiRowStartsLength :: Word8))
    lift $ poke ((p `plusPtr` 6 :: Ptr Word16)) (context_update_tile_id)
    lift $ poke ((p `plusPtr` 8 :: Ptr Word8)) (tile_size_bytes_minus_1)
    lift $ poke ((p `plusPtr` 9 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 10 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 11 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 12 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 13 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 14 :: Ptr Word8)) (0)
    lift $ poke ((p `plusPtr` 15 :: Ptr Word8)) (0)
    pPMiColStarts' <- ContT $ allocaBytes @Word16 ((Data.Vector.length (miColStarts)) * 2)
    lift $ Data.Vector.imapM_ (\i e -> poke (pPMiColStarts' `plusPtr` (2 * (i)) :: Ptr Word16) (e)) (miColStarts)
    lift $ poke ((p `plusPtr` 16 :: Ptr (Ptr Word16))) (pPMiColStarts')
    pPMiRowStarts' <- ContT $ allocaBytes @Word16 ((Data.Vector.length (miRowStarts)) * 2)
    lift $ Data.Vector.imapM_ (\i e -> poke (pPMiRowStarts' `plusPtr` (2 * (i)) :: Ptr Word16) (e)) (miRowStarts)
    lift $ poke ((p `plusPtr` 24 :: Ptr (Ptr Word16))) (pPMiRowStarts')
    pPWidthInSbsMinus1' <- ContT $ allocaBytes @Word16 ((Data.Vector.length (widthInSbsMinus1)) * 2)
    lift $ Data.Vector.imapM_ (\i e -> poke (pPWidthInSbsMinus1' `plusPtr` (2 * (i)) :: Ptr Word16) (e)) (widthInSbsMinus1)
    lift $ poke ((p `plusPtr` 32 :: Ptr (Ptr Word16))) (pPWidthInSbsMinus1')
    pPHeightInSbsMinus1' <- ContT $ allocaBytes @Word16 ((Data.Vector.length (heightInSbsMinus1)) * 2)
    lift $ Data.Vector.imapM_ (\i e -> poke (pPHeightInSbsMinus1' `plusPtr` (2 * (i)) :: Ptr Word16) (e)) (heightInSbsMinus1)
    lift $ poke ((p `plusPtr` 40 :: Ptr (Ptr Word16))) (pPHeightInSbsMinus1')
    lift $ f
  cStructSize = 48
  cStructAlignment = 8
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoAV1TileInfoFlags)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 9 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 10 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 11 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 12 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 13 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 14 :: Ptr Word8)) (0)
    poke ((p `plusPtr` 15 :: Ptr Word8)) (0)
    f

instance FromCStruct StdVideoAV1TileInfo where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoAV1TileInfoFlags ((p `plusPtr` 0 :: Ptr StdVideoAV1TileInfoFlags))
    context_update_tile_id <- peek @Word16 ((p `plusPtr` 6 :: Ptr Word16))
    tile_size_bytes_minus_1 <- peek @Word8 ((p `plusPtr` 8 :: Ptr Word8))
    tileCols <- peek @Word8 ((p `plusPtr` 4 :: Ptr Word8))
    pMiColStarts <- peek @(Ptr Word16) ((p `plusPtr` 16 :: Ptr (Ptr Word16)))
    pMiColStarts' <- generateM (fromIntegral tileCols) (\i -> peek @Word16 ((pMiColStarts `advancePtrBytes` (2 * (i)) :: Ptr Word16)))
    tileRows <- peek @Word8 ((p `plusPtr` 5 :: Ptr Word8))
    pMiRowStarts <- peek @(Ptr Word16) ((p `plusPtr` 24 :: Ptr (Ptr Word16)))
    pMiRowStarts' <- generateM (fromIntegral tileRows) (\i -> peek @Word16 ((pMiRowStarts `advancePtrBytes` (2 * (i)) :: Ptr Word16)))
    pWidthInSbsMinus1 <- peek @(Ptr Word16) ((p `plusPtr` 32 :: Ptr (Ptr Word16)))
    pWidthInSbsMinus1' <- generateM (fromIntegral tileCols) (\i -> peek @Word16 ((pWidthInSbsMinus1 `advancePtrBytes` (2 * (i)) :: Ptr Word16)))
    pHeightInSbsMinus1 <- peek @(Ptr Word16) ((p `plusPtr` 40 :: Ptr (Ptr Word16)))
    pHeightInSbsMinus1' <- generateM (fromIntegral tileRows) (\i -> peek @Word16 ((pHeightInSbsMinus1 `advancePtrBytes` (2 * (i)) :: Ptr Word16)))
    pure $ StdVideoAV1TileInfo
             flags
             context_update_tile_id
             tile_size_bytes_minus_1
             pMiColStarts'
             pMiRowStarts'
             pWidthInSbsMinus1'
             pHeightInSbsMinus1'

instance Zero StdVideoAV1TileInfo where
  zero = StdVideoAV1TileInfo
           zero
           zero
           zero
           mempty
           mempty
           mempty
           mempty


-- No documentation found for TopLevel "StdVideoAV1CDEF"
data StdVideoAV1CDEF = StdVideoAV1CDEF
  { -- No documentation found for Nested "StdVideoAV1CDEF" "cdef_damping_minus_3"
    cdef_damping_minus_3 :: Word8
  , -- No documentation found for Nested "StdVideoAV1CDEF" "cdef_bits"
    cdef_bits :: Word8
  , -- No documentation found for Nested "StdVideoAV1CDEF" "cdef_y_pri_strength"
    cdef_y_pri_strength :: ByteString
  , -- No documentation found for Nested "StdVideoAV1CDEF" "cdef_y_sec_strength"
    cdef_y_sec_strength :: ByteString
  , -- No documentation found for Nested "StdVideoAV1CDEF" "cdef_uv_pri_strength"
    cdef_uv_pri_strength :: ByteString
  , -- No documentation found for Nested "StdVideoAV1CDEF" "cdef_uv_sec_strength"
    cdef_uv_sec_strength :: ByteString
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1CDEF)
#endif
deriving instance Show StdVideoAV1CDEF

instance ToCStruct StdVideoAV1CDEF where
  withCStruct x f = allocaBytes 34 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1CDEF{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word8)) (cdef_damping_minus_3)
    poke ((p `plusPtr` 1 :: Ptr Word8)) (cdef_bits)
    pokeFixedLengthByteString ((p `plusPtr` 2 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS Word8))) (cdef_y_pri_strength)
    pokeFixedLengthByteString ((p `plusPtr` 10 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS Word8))) (cdef_y_sec_strength)
    pokeFixedLengthByteString ((p `plusPtr` 18 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS Word8))) (cdef_uv_pri_strength)
    pokeFixedLengthByteString ((p `plusPtr` 26 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS Word8))) (cdef_uv_sec_strength)
    f
  cStructSize = 34
  cStructAlignment = 1
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 1 :: Ptr Word8)) (zero)
    pokeFixedLengthByteString ((p `plusPtr` 2 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 10 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 18 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 26 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS Word8))) (mempty)
    f

instance FromCStruct StdVideoAV1CDEF where
  peekCStruct p = do
    cdef_damping_minus_3 <- peek @Word8 ((p `plusPtr` 0 :: Ptr Word8))
    cdef_bits <- peek @Word8 ((p `plusPtr` 1 :: Ptr Word8))
    cdef_y_pri_strength <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 2 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS Word8)))
    cdef_y_sec_strength <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 10 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS Word8)))
    cdef_uv_pri_strength <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 18 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS Word8)))
    cdef_uv_sec_strength <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 26 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS Word8)))
    pure $ StdVideoAV1CDEF
             cdef_damping_minus_3
             cdef_bits
             cdef_y_pri_strength
             cdef_y_sec_strength
             cdef_uv_pri_strength
             cdef_uv_sec_strength

instance Storable StdVideoAV1CDEF where
  sizeOf ~_ = 34
  alignment ~_ = 1
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoAV1CDEF where
  zero = StdVideoAV1CDEF
           zero
           zero
           mempty
           mempty
           mempty
           mempty


-- No documentation found for TopLevel "StdVideoAV1LoopRestoration"
data StdVideoAV1LoopRestoration = StdVideoAV1LoopRestoration
  { -- No documentation found for Nested "StdVideoAV1LoopRestoration" "FrameRestorationType"
    frameRestorationType :: Vector StdVideoAV1FrameRestorationType
  , -- No documentation found for Nested "StdVideoAV1LoopRestoration" "LoopRestorationSize"
    loopRestorationSize :: Vector Word16
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1LoopRestoration)
#endif
deriving instance Show StdVideoAV1LoopRestoration

instance ToCStruct StdVideoAV1LoopRestoration where
  withCStruct x f = allocaBytes 20 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1LoopRestoration{..} f = do
    let pFrameRestorationType = (p `plusPtr` 0 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_PLANES StdVideoAV1FrameRestorationType))
    fillBytes pFrameRestorationType 0 12
    unless ((Data.Vector.length $ (frameRestorationType)) <= STD_VIDEO_AV1_MAX_NUM_PLANES) $
      throwIO $ IOError Nothing InvalidArgument "" "FrameRestorationType is too long, a maximum of STD_VIDEO_AV1_MAX_NUM_PLANES elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pFrameRestorationType) `plusPtr` (4 * (i)) :: Ptr StdVideoAV1FrameRestorationType) (e)) (frameRestorationType)
    let pLoopRestorationSize = (p `plusPtr` 12 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_PLANES Word16))
    fillBytes pLoopRestorationSize 0 6
    unless ((Data.Vector.length $ (loopRestorationSize)) <= STD_VIDEO_AV1_MAX_NUM_PLANES) $
      throwIO $ IOError Nothing InvalidArgument "" "LoopRestorationSize is too long, a maximum of STD_VIDEO_AV1_MAX_NUM_PLANES elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pLoopRestorationSize) `plusPtr` (2 * (i)) :: Ptr Word16) (e)) (loopRestorationSize)
    f
  cStructSize = 20
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoAV1LoopRestoration where
  peekCStruct p = do
    frameRestorationType <- generateM (STD_VIDEO_AV1_MAX_NUM_PLANES) (\i -> peek @StdVideoAV1FrameRestorationType (((lowerArrayPtr @StdVideoAV1FrameRestorationType ((p `plusPtr` 0 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_PLANES StdVideoAV1FrameRestorationType)))) `advancePtrBytes` (4 * (i)) :: Ptr StdVideoAV1FrameRestorationType)))
    loopRestorationSize <- generateM (STD_VIDEO_AV1_MAX_NUM_PLANES) (\i -> peek @Word16 (((lowerArrayPtr @Word16 ((p `plusPtr` 12 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_PLANES Word16)))) `advancePtrBytes` (2 * (i)) :: Ptr Word16)))
    pure $ StdVideoAV1LoopRestoration
             frameRestorationType loopRestorationSize

instance Storable StdVideoAV1LoopRestoration where
  sizeOf ~_ = 20
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoAV1LoopRestoration where
  zero = StdVideoAV1LoopRestoration
           mempty
           mempty


-- No documentation found for TopLevel "StdVideoAV1GlobalMotion"
data StdVideoAV1GlobalMotion = StdVideoAV1GlobalMotion
  { -- No documentation found for Nested "StdVideoAV1GlobalMotion" "GmType"
    gmType :: ByteString
  , -- No documentation found for Nested "StdVideoAV1GlobalMotion" "gm_params"
    gm_params :: Vector (Vector Int32)
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1GlobalMotion)
#endif
deriving instance Show StdVideoAV1GlobalMotion

instance ToCStruct StdVideoAV1GlobalMotion where
  withCStruct x f = allocaBytes 200 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1GlobalMotion{..} f = do
    pokeFixedLengthByteString ((p `plusPtr` 0 :: Ptr (FixedArray STD_VIDEO_AV1_NUM_REF_FRAMES Word8))) (gmType)
    let pGm_params = (p `plusPtr` 8 :: Ptr (FixedArray STD_VIDEO_AV1_NUM_REF_FRAMES (FixedArray STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS Int32)))
    fillBytes pGm_params 0 192
    unless ((Data.Vector.length $ (gm_params)) <= STD_VIDEO_AV1_NUM_REF_FRAMES) $
      throwIO $ IOError Nothing InvalidArgument "" "gm_params is too long, a maximum of STD_VIDEO_AV1_NUM_REF_FRAMES elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> do
      unless ((Data.Vector.length $ (e)) <= STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS) $
        throwIO $ IOError Nothing InvalidArgument "" "gm_params is too long, a maximum of STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS elements are allowed" Nothing Nothing
      Data.Vector.imapM_ (\i' e' -> poke ((lowerArrayPtr ((lowerArrayPtr pGm_params) `plusPtr` (24 * (i)) :: Ptr (FixedArray STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS Int32))) `plusPtr` (4 * (i')) :: Ptr Int32) (e')) (e)) (gm_params)
    f
  cStructSize = 200
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    pokeFixedLengthByteString ((p `plusPtr` 0 :: Ptr (FixedArray STD_VIDEO_AV1_NUM_REF_FRAMES Word8))) (mempty)
    f

instance FromCStruct StdVideoAV1GlobalMotion where
  peekCStruct p = do
    gmType <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 0 :: Ptr (FixedArray STD_VIDEO_AV1_NUM_REF_FRAMES Word8)))
    gm_params <- generateM (STD_VIDEO_AV1_NUM_REF_FRAMES) (\i -> generateM (STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS) (\i' -> peek @Int32 (((lowerArrayPtr @Int32 (((lowerArrayPtr @(FixedArray STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS Int32) ((p `plusPtr` 8 :: Ptr (FixedArray STD_VIDEO_AV1_NUM_REF_FRAMES (FixedArray STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS Int32))))) `advancePtrBytes` (24 * (i)) :: Ptr (FixedArray STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS Int32)))) `advancePtrBytes` (4 * (i')) :: Ptr Int32))))
    pure $ StdVideoAV1GlobalMotion
             gmType gm_params

instance Storable StdVideoAV1GlobalMotion where
  sizeOf ~_ = 200
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoAV1GlobalMotion where
  zero = StdVideoAV1GlobalMotion
           mempty
           mempty


-- No documentation found for TopLevel "StdVideoAV1FilmGrainFlags"
data StdVideoAV1FilmGrainFlags = StdVideoAV1FilmGrainFlags
  { -- No documentation found for Nested "StdVideoAV1FilmGrainFlags" "chroma_scaling_from_luma"
    chroma_scaling_from_luma :: Bool
  , -- No documentation found for Nested "StdVideoAV1FilmGrainFlags" "overlap_flag"
    overlap_flag :: Bool
  , -- No documentation found for Nested "StdVideoAV1FilmGrainFlags" "clip_to_restricted_range"
    clip_to_restricted_range :: Bool
  , -- No documentation found for Nested "StdVideoAV1FilmGrainFlags" "update_grain"
    update_grain :: Bool
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1FilmGrainFlags)
#endif
deriving instance Show StdVideoAV1FilmGrainFlags

instance ToCStruct StdVideoAV1FilmGrainFlags where
  withCStruct x f = allocaBytes 4 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1FilmGrainFlags{..} f = do
    poke ((p `plusPtr` 0 :: Ptr Word32)) (((flagBit 0 (chroma_scaling_from_luma)) .|.
                                           (flagBit 1 (overlap_flag)) .|.
                                           (flagBit 2 (clip_to_restricted_range)) .|.
                                           (flagBit 3 (update_grain))))
    f
  cStructSize = 4
  cStructAlignment = 4
  pokeZeroCStruct _ f = f

instance FromCStruct StdVideoAV1FilmGrainFlags where
  peekCStruct p = do
    bits <- peek @Word32 ((p `plusPtr` 0 :: Ptr Word32))
    let chroma_scaling_from_luma = testBit bits 0
    let overlap_flag = testBit bits 1
    let clip_to_restricted_range = testBit bits 2
    let update_grain = testBit bits 3
    pure $ StdVideoAV1FilmGrainFlags
             chroma_scaling_from_luma
             overlap_flag
             clip_to_restricted_range
             update_grain

instance Storable StdVideoAV1FilmGrainFlags where
  sizeOf ~_ = 4
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoAV1FilmGrainFlags where
  zero = StdVideoAV1FilmGrainFlags
           False
           False
           False
           False


-- No documentation found for TopLevel "StdVideoAV1FilmGrain"
data StdVideoAV1FilmGrain = StdVideoAV1FilmGrain
  { -- No documentation found for Nested "StdVideoAV1FilmGrain" "flags"
    flags :: StdVideoAV1FilmGrainFlags
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "grain_scaling_minus_8"
    grain_scaling_minus_8 :: Word8
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "ar_coeff_lag"
    ar_coeff_lag :: Word8
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "ar_coeff_shift_minus_6"
    ar_coeff_shift_minus_6 :: Word8
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "grain_scale_shift"
    grain_scale_shift :: Word8
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "grain_seed"
    grain_seed :: Word16
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "film_grain_params_ref_idx"
    film_grain_params_ref_idx :: Word8
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "num_y_points"
    num_y_points :: Word8
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "point_y_value"
    point_y_value :: ByteString
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "point_y_scaling"
    point_y_scaling :: ByteString
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "num_cb_points"
    num_cb_points :: Word8
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "point_cb_value"
    point_cb_value :: ByteString
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "point_cb_scaling"
    point_cb_scaling :: ByteString
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "num_cr_points"
    num_cr_points :: Word8
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "point_cr_value"
    point_cr_value :: ByteString
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "point_cr_scaling"
    point_cr_scaling :: ByteString
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "ar_coeffs_y_plus_128"
    ar_coeffs_y_plus_128 :: Vector Int8
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "ar_coeffs_cb_plus_128"
    ar_coeffs_cb_plus_128 :: Vector Int8
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "ar_coeffs_cr_plus_128"
    ar_coeffs_cr_plus_128 :: Vector Int8
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "cb_mult"
    cb_mult :: Word8
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "cb_luma_mult"
    cb_luma_mult :: Word8
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "cb_offset"
    cb_offset :: Word16
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "cr_mult"
    cr_mult :: Word8
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "cr_luma_mult"
    cr_luma_mult :: Word8
  , -- No documentation found for Nested "StdVideoAV1FilmGrain" "cr_offset"
    cr_offset :: Word16
  }
  deriving (Typeable)
#if defined(GENERIC_INSTANCES)
deriving instance Generic (StdVideoAV1FilmGrain)
#endif
deriving instance Show StdVideoAV1FilmGrain

instance ToCStruct StdVideoAV1FilmGrain where
  withCStruct x f = allocaBytes 164 $ \p -> pokeCStruct p x (f p)
  pokeCStruct p StdVideoAV1FilmGrain{..} f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoAV1FilmGrainFlags)) (flags)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (grain_scaling_minus_8)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (ar_coeff_lag)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (ar_coeff_shift_minus_6)
    poke ((p `plusPtr` 7 :: Ptr Word8)) (grain_scale_shift)
    poke ((p `plusPtr` 8 :: Ptr Word16)) (grain_seed)
    poke ((p `plusPtr` 10 :: Ptr Word8)) (film_grain_params_ref_idx)
    poke ((p `plusPtr` 11 :: Ptr Word8)) (num_y_points)
    pokeFixedLengthByteString ((p `plusPtr` 12 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_Y_POINTS Word8))) (point_y_value)
    pokeFixedLengthByteString ((p `plusPtr` 26 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_Y_POINTS Word8))) (point_y_scaling)
    poke ((p `plusPtr` 40 :: Ptr Word8)) (num_cb_points)
    pokeFixedLengthByteString ((p `plusPtr` 41 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_CB_POINTS Word8))) (point_cb_value)
    pokeFixedLengthByteString ((p `plusPtr` 51 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_CB_POINTS Word8))) (point_cb_scaling)
    poke ((p `plusPtr` 61 :: Ptr Word8)) (num_cr_points)
    pokeFixedLengthByteString ((p `plusPtr` 62 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_CR_POINTS Word8))) (point_cr_value)
    pokeFixedLengthByteString ((p `plusPtr` 72 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_CR_POINTS Word8))) (point_cr_scaling)
    let pAr_coeffs_y_plus_128 = (p `plusPtr` 82 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_POS_LUMA Int8))
    fillBytes pAr_coeffs_y_plus_128 0 24
    unless ((Data.Vector.length $ (ar_coeffs_y_plus_128)) <= STD_VIDEO_AV1_MAX_NUM_POS_LUMA) $
      throwIO $ IOError Nothing InvalidArgument "" "ar_coeffs_y_plus_128 is too long, a maximum of STD_VIDEO_AV1_MAX_NUM_POS_LUMA elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pAr_coeffs_y_plus_128) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (ar_coeffs_y_plus_128)
    let pAr_coeffs_cb_plus_128 = (p `plusPtr` 106 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_POS_CHROMA Int8))
    fillBytes pAr_coeffs_cb_plus_128 0 25
    unless ((Data.Vector.length $ (ar_coeffs_cb_plus_128)) <= STD_VIDEO_AV1_MAX_NUM_POS_CHROMA) $
      throwIO $ IOError Nothing InvalidArgument "" "ar_coeffs_cb_plus_128 is too long, a maximum of STD_VIDEO_AV1_MAX_NUM_POS_CHROMA elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pAr_coeffs_cb_plus_128) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (ar_coeffs_cb_plus_128)
    let pAr_coeffs_cr_plus_128 = (p `plusPtr` 131 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_POS_CHROMA Int8))
    fillBytes pAr_coeffs_cr_plus_128 0 25
    unless ((Data.Vector.length $ (ar_coeffs_cr_plus_128)) <= STD_VIDEO_AV1_MAX_NUM_POS_CHROMA) $
      throwIO $ IOError Nothing InvalidArgument "" "ar_coeffs_cr_plus_128 is too long, a maximum of STD_VIDEO_AV1_MAX_NUM_POS_CHROMA elements are allowed" Nothing Nothing
    Data.Vector.imapM_ (\i e -> poke ((lowerArrayPtr pAr_coeffs_cr_plus_128) `plusPtr` (1 * (i)) :: Ptr Int8) (e)) (ar_coeffs_cr_plus_128)
    poke ((p `plusPtr` 156 :: Ptr Word8)) (cb_mult)
    poke ((p `plusPtr` 157 :: Ptr Word8)) (cb_luma_mult)
    poke ((p `plusPtr` 158 :: Ptr Word16)) (cb_offset)
    poke ((p `plusPtr` 160 :: Ptr Word8)) (cr_mult)
    poke ((p `plusPtr` 161 :: Ptr Word8)) (cr_luma_mult)
    poke ((p `plusPtr` 162 :: Ptr Word16)) (cr_offset)
    f
  cStructSize = 164
  cStructAlignment = 4
  pokeZeroCStruct p f = do
    poke ((p `plusPtr` 0 :: Ptr StdVideoAV1FilmGrainFlags)) (zero)
    poke ((p `plusPtr` 4 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 5 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 6 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 7 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 8 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 10 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 11 :: Ptr Word8)) (zero)
    pokeFixedLengthByteString ((p `plusPtr` 12 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_Y_POINTS Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 26 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_Y_POINTS Word8))) (mempty)
    poke ((p `plusPtr` 40 :: Ptr Word8)) (zero)
    pokeFixedLengthByteString ((p `plusPtr` 41 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_CB_POINTS Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 51 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_CB_POINTS Word8))) (mempty)
    poke ((p `plusPtr` 61 :: Ptr Word8)) (zero)
    pokeFixedLengthByteString ((p `plusPtr` 62 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_CR_POINTS Word8))) (mempty)
    pokeFixedLengthByteString ((p `plusPtr` 72 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_CR_POINTS Word8))) (mempty)
    poke ((p `plusPtr` 156 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 157 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 158 :: Ptr Word16)) (zero)
    poke ((p `plusPtr` 160 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 161 :: Ptr Word8)) (zero)
    poke ((p `plusPtr` 162 :: Ptr Word16)) (zero)
    f

instance FromCStruct StdVideoAV1FilmGrain where
  peekCStruct p = do
    flags <- peekCStruct @StdVideoAV1FilmGrainFlags ((p `plusPtr` 0 :: Ptr StdVideoAV1FilmGrainFlags))
    grain_scaling_minus_8 <- peek @Word8 ((p `plusPtr` 4 :: Ptr Word8))
    ar_coeff_lag <- peek @Word8 ((p `plusPtr` 5 :: Ptr Word8))
    ar_coeff_shift_minus_6 <- peek @Word8 ((p `plusPtr` 6 :: Ptr Word8))
    grain_scale_shift <- peek @Word8 ((p `plusPtr` 7 :: Ptr Word8))
    grain_seed <- peek @Word16 ((p `plusPtr` 8 :: Ptr Word16))
    film_grain_params_ref_idx <- peek @Word8 ((p `plusPtr` 10 :: Ptr Word8))
    num_y_points <- peek @Word8 ((p `plusPtr` 11 :: Ptr Word8))
    point_y_value <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 12 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_Y_POINTS Word8)))
    point_y_scaling <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 26 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_Y_POINTS Word8)))
    num_cb_points <- peek @Word8 ((p `plusPtr` 40 :: Ptr Word8))
    point_cb_value <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 41 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_CB_POINTS Word8)))
    point_cb_scaling <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 51 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_CB_POINTS Word8)))
    num_cr_points <- peek @Word8 ((p `plusPtr` 61 :: Ptr Word8))
    point_cr_value <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 62 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_CR_POINTS Word8)))
    point_cr_scaling <- peekByteStringFromSizedVectorPtr ((p `plusPtr` 72 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_CR_POINTS Word8)))
    ar_coeffs_y_plus_128 <- generateM (STD_VIDEO_AV1_MAX_NUM_POS_LUMA) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 82 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_POS_LUMA Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    ar_coeffs_cb_plus_128 <- generateM (STD_VIDEO_AV1_MAX_NUM_POS_CHROMA) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 106 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_POS_CHROMA Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    ar_coeffs_cr_plus_128 <- generateM (STD_VIDEO_AV1_MAX_NUM_POS_CHROMA) (\i -> peek @Int8 (((lowerArrayPtr @Int8 ((p `plusPtr` 131 :: Ptr (FixedArray STD_VIDEO_AV1_MAX_NUM_POS_CHROMA Int8)))) `advancePtrBytes` (1 * (i)) :: Ptr Int8)))
    cb_mult <- peek @Word8 ((p `plusPtr` 156 :: Ptr Word8))
    cb_luma_mult <- peek @Word8 ((p `plusPtr` 157 :: Ptr Word8))
    cb_offset <- peek @Word16 ((p `plusPtr` 158 :: Ptr Word16))
    cr_mult <- peek @Word8 ((p `plusPtr` 160 :: Ptr Word8))
    cr_luma_mult <- peek @Word8 ((p `plusPtr` 161 :: Ptr Word8))
    cr_offset <- peek @Word16 ((p `plusPtr` 162 :: Ptr Word16))
    pure $ StdVideoAV1FilmGrain
             flags
             grain_scaling_minus_8
             ar_coeff_lag
             ar_coeff_shift_minus_6
             grain_scale_shift
             grain_seed
             film_grain_params_ref_idx
             num_y_points
             point_y_value
             point_y_scaling
             num_cb_points
             point_cb_value
             point_cb_scaling
             num_cr_points
             point_cr_value
             point_cr_scaling
             ar_coeffs_y_plus_128
             ar_coeffs_cb_plus_128
             ar_coeffs_cr_plus_128
             cb_mult
             cb_luma_mult
             cb_offset
             cr_mult
             cr_luma_mult
             cr_offset

instance Storable StdVideoAV1FilmGrain where
  sizeOf ~_ = 164
  alignment ~_ = 4
  peek = peekCStruct
  poke ptr poked = pokeCStruct ptr poked (pure ())

instance Zero StdVideoAV1FilmGrain where
  zero = StdVideoAV1FilmGrain
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           zero
           mempty
           mempty
           zero
           mempty
           mempty
           zero
           mempty
           mempty
           mempty
           mempty
           mempty
           zero
           zero
           zero
           zero
           zero
           zero


-- No documentation found for TopLevel "StdVideoAV1Profile"
newtype StdVideoAV1Profile = StdVideoAV1Profile Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoAV1Profile" "STD_VIDEO_AV1_PROFILE_MAIN"
pattern STD_VIDEO_AV1_PROFILE_MAIN = StdVideoAV1Profile 0

-- No documentation found for Nested "StdVideoAV1Profile" "STD_VIDEO_AV1_PROFILE_HIGH"
pattern STD_VIDEO_AV1_PROFILE_HIGH = StdVideoAV1Profile 1

-- No documentation found for Nested "StdVideoAV1Profile" "STD_VIDEO_AV1_PROFILE_PROFESSIONAL"
pattern STD_VIDEO_AV1_PROFILE_PROFESSIONAL = StdVideoAV1Profile 2

-- No documentation found for Nested "StdVideoAV1Profile" "STD_VIDEO_AV1_PROFILE_INVALID"
pattern STD_VIDEO_AV1_PROFILE_INVALID = StdVideoAV1Profile 2147483647

{-# COMPLETE
  STD_VIDEO_AV1_PROFILE_MAIN
  , STD_VIDEO_AV1_PROFILE_HIGH
  , STD_VIDEO_AV1_PROFILE_PROFESSIONAL
  , STD_VIDEO_AV1_PROFILE_INVALID ::
    StdVideoAV1Profile
  #-}

conNameStdVideoAV1Profile :: String
conNameStdVideoAV1Profile = "StdVideoAV1Profile"

enumPrefixStdVideoAV1Profile :: String
enumPrefixStdVideoAV1Profile = "STD_VIDEO_AV1_PROFILE_"

showTableStdVideoAV1Profile :: [(StdVideoAV1Profile, String)]
showTableStdVideoAV1Profile =
  [ (STD_VIDEO_AV1_PROFILE_MAIN, "MAIN")
  , (STD_VIDEO_AV1_PROFILE_HIGH, "HIGH")
  ,
    ( STD_VIDEO_AV1_PROFILE_PROFESSIONAL
    , "PROFESSIONAL"
    )
  , (STD_VIDEO_AV1_PROFILE_INVALID, "INVALID")
  ]

instance Show StdVideoAV1Profile where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoAV1Profile
      showTableStdVideoAV1Profile
      conNameStdVideoAV1Profile
      (\(StdVideoAV1Profile x) -> x)
      (showsPrec 11)

instance Read StdVideoAV1Profile where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoAV1Profile
      showTableStdVideoAV1Profile
      conNameStdVideoAV1Profile
      StdVideoAV1Profile

-- No documentation found for TopLevel "StdVideoAV1Level"
newtype StdVideoAV1Level = StdVideoAV1Level Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_2_0"
pattern STD_VIDEO_AV1_LEVEL_2_0 = StdVideoAV1Level 0

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_2_1"
pattern STD_VIDEO_AV1_LEVEL_2_1 = StdVideoAV1Level 1

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_2_2"
pattern STD_VIDEO_AV1_LEVEL_2_2 = StdVideoAV1Level 2

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_2_3"
pattern STD_VIDEO_AV1_LEVEL_2_3 = StdVideoAV1Level 3

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_3_0"
pattern STD_VIDEO_AV1_LEVEL_3_0 = StdVideoAV1Level 4

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_3_1"
pattern STD_VIDEO_AV1_LEVEL_3_1 = StdVideoAV1Level 5

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_3_2"
pattern STD_VIDEO_AV1_LEVEL_3_2 = StdVideoAV1Level 6

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_3_3"
pattern STD_VIDEO_AV1_LEVEL_3_3 = StdVideoAV1Level 7

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_4_0"
pattern STD_VIDEO_AV1_LEVEL_4_0 = StdVideoAV1Level 8

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_4_1"
pattern STD_VIDEO_AV1_LEVEL_4_1 = StdVideoAV1Level 9

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_4_2"
pattern STD_VIDEO_AV1_LEVEL_4_2 = StdVideoAV1Level 10

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_4_3"
pattern STD_VIDEO_AV1_LEVEL_4_3 = StdVideoAV1Level 11

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_5_0"
pattern STD_VIDEO_AV1_LEVEL_5_0 = StdVideoAV1Level 12

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_5_1"
pattern STD_VIDEO_AV1_LEVEL_5_1 = StdVideoAV1Level 13

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_5_2"
pattern STD_VIDEO_AV1_LEVEL_5_2 = StdVideoAV1Level 14

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_5_3"
pattern STD_VIDEO_AV1_LEVEL_5_3 = StdVideoAV1Level 15

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_6_0"
pattern STD_VIDEO_AV1_LEVEL_6_0 = StdVideoAV1Level 16

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_6_1"
pattern STD_VIDEO_AV1_LEVEL_6_1 = StdVideoAV1Level 17

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_6_2"
pattern STD_VIDEO_AV1_LEVEL_6_2 = StdVideoAV1Level 18

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_6_3"
pattern STD_VIDEO_AV1_LEVEL_6_3 = StdVideoAV1Level 19

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_7_0"
pattern STD_VIDEO_AV1_LEVEL_7_0 = StdVideoAV1Level 20

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_7_1"
pattern STD_VIDEO_AV1_LEVEL_7_1 = StdVideoAV1Level 21

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_7_2"
pattern STD_VIDEO_AV1_LEVEL_7_2 = StdVideoAV1Level 22

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_7_3"
pattern STD_VIDEO_AV1_LEVEL_7_3 = StdVideoAV1Level 23

-- No documentation found for Nested "StdVideoAV1Level" "STD_VIDEO_AV1_LEVEL_INVALID"
pattern STD_VIDEO_AV1_LEVEL_INVALID = StdVideoAV1Level 2147483647

{-# COMPLETE
  STD_VIDEO_AV1_LEVEL_2_0
  , STD_VIDEO_AV1_LEVEL_2_1
  , STD_VIDEO_AV1_LEVEL_2_2
  , STD_VIDEO_AV1_LEVEL_2_3
  , STD_VIDEO_AV1_LEVEL_3_0
  , STD_VIDEO_AV1_LEVEL_3_1
  , STD_VIDEO_AV1_LEVEL_3_2
  , STD_VIDEO_AV1_LEVEL_3_3
  , STD_VIDEO_AV1_LEVEL_4_0
  , STD_VIDEO_AV1_LEVEL_4_1
  , STD_VIDEO_AV1_LEVEL_4_2
  , STD_VIDEO_AV1_LEVEL_4_3
  , STD_VIDEO_AV1_LEVEL_5_0
  , STD_VIDEO_AV1_LEVEL_5_1
  , STD_VIDEO_AV1_LEVEL_5_2
  , STD_VIDEO_AV1_LEVEL_5_3
  , STD_VIDEO_AV1_LEVEL_6_0
  , STD_VIDEO_AV1_LEVEL_6_1
  , STD_VIDEO_AV1_LEVEL_6_2
  , STD_VIDEO_AV1_LEVEL_6_3
  , STD_VIDEO_AV1_LEVEL_7_0
  , STD_VIDEO_AV1_LEVEL_7_1
  , STD_VIDEO_AV1_LEVEL_7_2
  , STD_VIDEO_AV1_LEVEL_7_3
  , STD_VIDEO_AV1_LEVEL_INVALID ::
    StdVideoAV1Level
  #-}

conNameStdVideoAV1Level :: String
conNameStdVideoAV1Level = "StdVideoAV1Level"

enumPrefixStdVideoAV1Level :: String
enumPrefixStdVideoAV1Level = "STD_VIDEO_AV1_LEVEL_"

showTableStdVideoAV1Level :: [(StdVideoAV1Level, String)]
showTableStdVideoAV1Level =
  [ (STD_VIDEO_AV1_LEVEL_2_0, "2_0")
  , (STD_VIDEO_AV1_LEVEL_2_1, "2_1")
  , (STD_VIDEO_AV1_LEVEL_2_2, "2_2")
  , (STD_VIDEO_AV1_LEVEL_2_3, "2_3")
  , (STD_VIDEO_AV1_LEVEL_3_0, "3_0")
  , (STD_VIDEO_AV1_LEVEL_3_1, "3_1")
  , (STD_VIDEO_AV1_LEVEL_3_2, "3_2")
  , (STD_VIDEO_AV1_LEVEL_3_3, "3_3")
  , (STD_VIDEO_AV1_LEVEL_4_0, "4_0")
  , (STD_VIDEO_AV1_LEVEL_4_1, "4_1")
  , (STD_VIDEO_AV1_LEVEL_4_2, "4_2")
  , (STD_VIDEO_AV1_LEVEL_4_3, "4_3")
  , (STD_VIDEO_AV1_LEVEL_5_0, "5_0")
  , (STD_VIDEO_AV1_LEVEL_5_1, "5_1")
  , (STD_VIDEO_AV1_LEVEL_5_2, "5_2")
  , (STD_VIDEO_AV1_LEVEL_5_3, "5_3")
  , (STD_VIDEO_AV1_LEVEL_6_0, "6_0")
  , (STD_VIDEO_AV1_LEVEL_6_1, "6_1")
  , (STD_VIDEO_AV1_LEVEL_6_2, "6_2")
  , (STD_VIDEO_AV1_LEVEL_6_3, "6_3")
  , (STD_VIDEO_AV1_LEVEL_7_0, "7_0")
  , (STD_VIDEO_AV1_LEVEL_7_1, "7_1")
  , (STD_VIDEO_AV1_LEVEL_7_2, "7_2")
  , (STD_VIDEO_AV1_LEVEL_7_3, "7_3")
  , (STD_VIDEO_AV1_LEVEL_INVALID, "INVALID")
  ]

instance Show StdVideoAV1Level where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoAV1Level
      showTableStdVideoAV1Level
      conNameStdVideoAV1Level
      (\(StdVideoAV1Level x) -> x)
      (showsPrec 11)

instance Read StdVideoAV1Level where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoAV1Level
      showTableStdVideoAV1Level
      conNameStdVideoAV1Level
      StdVideoAV1Level

-- No documentation found for TopLevel "StdVideoAV1FrameType"
newtype StdVideoAV1FrameType = StdVideoAV1FrameType Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoAV1FrameType" "STD_VIDEO_AV1_FRAME_TYPE_KEY"
pattern STD_VIDEO_AV1_FRAME_TYPE_KEY = StdVideoAV1FrameType 0

-- No documentation found for Nested "StdVideoAV1FrameType" "STD_VIDEO_AV1_FRAME_TYPE_INTER"
pattern STD_VIDEO_AV1_FRAME_TYPE_INTER = StdVideoAV1FrameType 1

-- No documentation found for Nested "StdVideoAV1FrameType" "STD_VIDEO_AV1_FRAME_TYPE_INTRA_ONLY"
pattern STD_VIDEO_AV1_FRAME_TYPE_INTRA_ONLY = StdVideoAV1FrameType 2

-- No documentation found for Nested "StdVideoAV1FrameType" "STD_VIDEO_AV1_FRAME_TYPE_SWITCH"
pattern STD_VIDEO_AV1_FRAME_TYPE_SWITCH = StdVideoAV1FrameType 3

-- No documentation found for Nested "StdVideoAV1FrameType" "STD_VIDEO_AV1_FRAME_TYPE_INVALID"
pattern STD_VIDEO_AV1_FRAME_TYPE_INVALID = StdVideoAV1FrameType 2147483647

{-# COMPLETE
  STD_VIDEO_AV1_FRAME_TYPE_KEY
  , STD_VIDEO_AV1_FRAME_TYPE_INTER
  , STD_VIDEO_AV1_FRAME_TYPE_INTRA_ONLY
  , STD_VIDEO_AV1_FRAME_TYPE_SWITCH
  , STD_VIDEO_AV1_FRAME_TYPE_INVALID ::
    StdVideoAV1FrameType
  #-}

conNameStdVideoAV1FrameType :: String
conNameStdVideoAV1FrameType = "StdVideoAV1FrameType"

enumPrefixStdVideoAV1FrameType :: String
enumPrefixStdVideoAV1FrameType = "STD_VIDEO_AV1_FRAME_TYPE_"

showTableStdVideoAV1FrameType :: [(StdVideoAV1FrameType, String)]
showTableStdVideoAV1FrameType =
  [ (STD_VIDEO_AV1_FRAME_TYPE_KEY, "KEY")
  , (STD_VIDEO_AV1_FRAME_TYPE_INTER, "INTER")
  ,
    ( STD_VIDEO_AV1_FRAME_TYPE_INTRA_ONLY
    , "INTRA_ONLY"
    )
  , (STD_VIDEO_AV1_FRAME_TYPE_SWITCH, "SWITCH")
  ,
    ( STD_VIDEO_AV1_FRAME_TYPE_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoAV1FrameType where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoAV1FrameType
      showTableStdVideoAV1FrameType
      conNameStdVideoAV1FrameType
      (\(StdVideoAV1FrameType x) -> x)
      (showsPrec 11)

instance Read StdVideoAV1FrameType where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoAV1FrameType
      showTableStdVideoAV1FrameType
      conNameStdVideoAV1FrameType
      StdVideoAV1FrameType

-- No documentation found for TopLevel "StdVideoAV1ReferenceName"
newtype StdVideoAV1ReferenceName = StdVideoAV1ReferenceName Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoAV1ReferenceName" "STD_VIDEO_AV1_REFERENCE_NAME_INTRA_FRAME"
pattern STD_VIDEO_AV1_REFERENCE_NAME_INTRA_FRAME = StdVideoAV1ReferenceName 0

-- No documentation found for Nested "StdVideoAV1ReferenceName" "STD_VIDEO_AV1_REFERENCE_NAME_LAST_FRAME"
pattern STD_VIDEO_AV1_REFERENCE_NAME_LAST_FRAME = StdVideoAV1ReferenceName 1

-- No documentation found for Nested "StdVideoAV1ReferenceName" "STD_VIDEO_AV1_REFERENCE_NAME_LAST2_FRAME"
pattern STD_VIDEO_AV1_REFERENCE_NAME_LAST2_FRAME = StdVideoAV1ReferenceName 2

-- No documentation found for Nested "StdVideoAV1ReferenceName" "STD_VIDEO_AV1_REFERENCE_NAME_LAST3_FRAME"
pattern STD_VIDEO_AV1_REFERENCE_NAME_LAST3_FRAME = StdVideoAV1ReferenceName 3

-- No documentation found for Nested "StdVideoAV1ReferenceName" "STD_VIDEO_AV1_REFERENCE_NAME_GOLDEN_FRAME"
pattern STD_VIDEO_AV1_REFERENCE_NAME_GOLDEN_FRAME = StdVideoAV1ReferenceName 4

-- No documentation found for Nested "StdVideoAV1ReferenceName" "STD_VIDEO_AV1_REFERENCE_NAME_BWDREF_FRAME"
pattern STD_VIDEO_AV1_REFERENCE_NAME_BWDREF_FRAME = StdVideoAV1ReferenceName 5

-- No documentation found for Nested "StdVideoAV1ReferenceName" "STD_VIDEO_AV1_REFERENCE_NAME_ALTREF2_FRAME"
pattern STD_VIDEO_AV1_REFERENCE_NAME_ALTREF2_FRAME = StdVideoAV1ReferenceName 6

-- No documentation found for Nested "StdVideoAV1ReferenceName" "STD_VIDEO_AV1_REFERENCE_NAME_ALTREF_FRAME"
pattern STD_VIDEO_AV1_REFERENCE_NAME_ALTREF_FRAME = StdVideoAV1ReferenceName 7

-- No documentation found for Nested "StdVideoAV1ReferenceName" "STD_VIDEO_AV1_REFERENCE_NAME_INVALID"
pattern STD_VIDEO_AV1_REFERENCE_NAME_INVALID = StdVideoAV1ReferenceName 2147483647

{-# COMPLETE
  STD_VIDEO_AV1_REFERENCE_NAME_INTRA_FRAME
  , STD_VIDEO_AV1_REFERENCE_NAME_LAST_FRAME
  , STD_VIDEO_AV1_REFERENCE_NAME_LAST2_FRAME
  , STD_VIDEO_AV1_REFERENCE_NAME_LAST3_FRAME
  , STD_VIDEO_AV1_REFERENCE_NAME_GOLDEN_FRAME
  , STD_VIDEO_AV1_REFERENCE_NAME_BWDREF_FRAME
  , STD_VIDEO_AV1_REFERENCE_NAME_ALTREF2_FRAME
  , STD_VIDEO_AV1_REFERENCE_NAME_ALTREF_FRAME
  , STD_VIDEO_AV1_REFERENCE_NAME_INVALID ::
    StdVideoAV1ReferenceName
  #-}

conNameStdVideoAV1ReferenceName :: String
conNameStdVideoAV1ReferenceName = "StdVideoAV1ReferenceName"

enumPrefixStdVideoAV1ReferenceName :: String
enumPrefixStdVideoAV1ReferenceName = "STD_VIDEO_AV1_REFERENCE_NAME_"

showTableStdVideoAV1ReferenceName :: [(StdVideoAV1ReferenceName, String)]
showTableStdVideoAV1ReferenceName =
  [
    ( STD_VIDEO_AV1_REFERENCE_NAME_INTRA_FRAME
    , "INTRA_FRAME"
    )
  ,
    ( STD_VIDEO_AV1_REFERENCE_NAME_LAST_FRAME
    , "LAST_FRAME"
    )
  ,
    ( STD_VIDEO_AV1_REFERENCE_NAME_LAST2_FRAME
    , "LAST2_FRAME"
    )
  ,
    ( STD_VIDEO_AV1_REFERENCE_NAME_LAST3_FRAME
    , "LAST3_FRAME"
    )
  ,
    ( STD_VIDEO_AV1_REFERENCE_NAME_GOLDEN_FRAME
    , "GOLDEN_FRAME"
    )
  ,
    ( STD_VIDEO_AV1_REFERENCE_NAME_BWDREF_FRAME
    , "BWDREF_FRAME"
    )
  ,
    ( STD_VIDEO_AV1_REFERENCE_NAME_ALTREF2_FRAME
    , "ALTREF2_FRAME"
    )
  ,
    ( STD_VIDEO_AV1_REFERENCE_NAME_ALTREF_FRAME
    , "ALTREF_FRAME"
    )
  ,
    ( STD_VIDEO_AV1_REFERENCE_NAME_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoAV1ReferenceName where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoAV1ReferenceName
      showTableStdVideoAV1ReferenceName
      conNameStdVideoAV1ReferenceName
      (\(StdVideoAV1ReferenceName x) -> x)
      (showsPrec 11)

instance Read StdVideoAV1ReferenceName where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoAV1ReferenceName
      showTableStdVideoAV1ReferenceName
      conNameStdVideoAV1ReferenceName
      StdVideoAV1ReferenceName

-- No documentation found for TopLevel "StdVideoAV1InterpolationFilter"
newtype StdVideoAV1InterpolationFilter = StdVideoAV1InterpolationFilter Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoAV1InterpolationFilter" "STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP"
pattern STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP = StdVideoAV1InterpolationFilter 0

-- No documentation found for Nested "StdVideoAV1InterpolationFilter" "STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP_SMOOTH"
pattern STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP_SMOOTH = StdVideoAV1InterpolationFilter 1

-- No documentation found for Nested "StdVideoAV1InterpolationFilter" "STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP_SHARP"
pattern STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP_SHARP = StdVideoAV1InterpolationFilter 2

-- No documentation found for Nested "StdVideoAV1InterpolationFilter" "STD_VIDEO_AV1_INTERPOLATION_FILTER_BILINEAR"
pattern STD_VIDEO_AV1_INTERPOLATION_FILTER_BILINEAR = StdVideoAV1InterpolationFilter 3

-- No documentation found for Nested "StdVideoAV1InterpolationFilter" "STD_VIDEO_AV1_INTERPOLATION_FILTER_SWITCHABLE"
pattern STD_VIDEO_AV1_INTERPOLATION_FILTER_SWITCHABLE = StdVideoAV1InterpolationFilter 4

-- No documentation found for Nested "StdVideoAV1InterpolationFilter" "STD_VIDEO_AV1_INTERPOLATION_FILTER_INVALID"
pattern STD_VIDEO_AV1_INTERPOLATION_FILTER_INVALID = StdVideoAV1InterpolationFilter 2147483647

{-# COMPLETE
  STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP
  , STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP_SMOOTH
  , STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP_SHARP
  , STD_VIDEO_AV1_INTERPOLATION_FILTER_BILINEAR
  , STD_VIDEO_AV1_INTERPOLATION_FILTER_SWITCHABLE
  , STD_VIDEO_AV1_INTERPOLATION_FILTER_INVALID ::
    StdVideoAV1InterpolationFilter
  #-}

conNameStdVideoAV1InterpolationFilter :: String
conNameStdVideoAV1InterpolationFilter = "StdVideoAV1InterpolationFilter"

enumPrefixStdVideoAV1InterpolationFilter :: String
enumPrefixStdVideoAV1InterpolationFilter = "STD_VIDEO_AV1_INTERPOLATION_FILTER_"

showTableStdVideoAV1InterpolationFilter :: [(StdVideoAV1InterpolationFilter, String)]
showTableStdVideoAV1InterpolationFilter =
  [
    ( STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP
    , "EIGHTTAP"
    )
  ,
    ( STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP_SMOOTH
    , "EIGHTTAP_SMOOTH"
    )
  ,
    ( STD_VIDEO_AV1_INTERPOLATION_FILTER_EIGHTTAP_SHARP
    , "EIGHTTAP_SHARP"
    )
  ,
    ( STD_VIDEO_AV1_INTERPOLATION_FILTER_BILINEAR
    , "BILINEAR"
    )
  ,
    ( STD_VIDEO_AV1_INTERPOLATION_FILTER_SWITCHABLE
    , "SWITCHABLE"
    )
  ,
    ( STD_VIDEO_AV1_INTERPOLATION_FILTER_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoAV1InterpolationFilter where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoAV1InterpolationFilter
      showTableStdVideoAV1InterpolationFilter
      conNameStdVideoAV1InterpolationFilter
      (\(StdVideoAV1InterpolationFilter x) -> x)
      (showsPrec 11)

instance Read StdVideoAV1InterpolationFilter where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoAV1InterpolationFilter
      showTableStdVideoAV1InterpolationFilter
      conNameStdVideoAV1InterpolationFilter
      StdVideoAV1InterpolationFilter

-- No documentation found for TopLevel "StdVideoAV1TxMode"
newtype StdVideoAV1TxMode = StdVideoAV1TxMode Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoAV1TxMode" "STD_VIDEO_AV1_TX_MODE_ONLY_4X4"
pattern STD_VIDEO_AV1_TX_MODE_ONLY_4X4 = StdVideoAV1TxMode 0

-- No documentation found for Nested "StdVideoAV1TxMode" "STD_VIDEO_AV1_TX_MODE_LARGEST"
pattern STD_VIDEO_AV1_TX_MODE_LARGEST = StdVideoAV1TxMode 1

-- No documentation found for Nested "StdVideoAV1TxMode" "STD_VIDEO_AV1_TX_MODE_SELECT"
pattern STD_VIDEO_AV1_TX_MODE_SELECT = StdVideoAV1TxMode 2

-- No documentation found for Nested "StdVideoAV1TxMode" "STD_VIDEO_AV1_TX_MODE_INVALID"
pattern STD_VIDEO_AV1_TX_MODE_INVALID = StdVideoAV1TxMode 2147483647

{-# COMPLETE
  STD_VIDEO_AV1_TX_MODE_ONLY_4X4
  , STD_VIDEO_AV1_TX_MODE_LARGEST
  , STD_VIDEO_AV1_TX_MODE_SELECT
  , STD_VIDEO_AV1_TX_MODE_INVALID ::
    StdVideoAV1TxMode
  #-}

conNameStdVideoAV1TxMode :: String
conNameStdVideoAV1TxMode = "StdVideoAV1TxMode"

enumPrefixStdVideoAV1TxMode :: String
enumPrefixStdVideoAV1TxMode = "STD_VIDEO_AV1_TX_MODE_"

showTableStdVideoAV1TxMode :: [(StdVideoAV1TxMode, String)]
showTableStdVideoAV1TxMode =
  [ (STD_VIDEO_AV1_TX_MODE_ONLY_4X4, "ONLY_4X4")
  , (STD_VIDEO_AV1_TX_MODE_LARGEST, "LARGEST")
  , (STD_VIDEO_AV1_TX_MODE_SELECT, "SELECT")
  , (STD_VIDEO_AV1_TX_MODE_INVALID, "INVALID")
  ]

instance Show StdVideoAV1TxMode where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoAV1TxMode
      showTableStdVideoAV1TxMode
      conNameStdVideoAV1TxMode
      (\(StdVideoAV1TxMode x) -> x)
      (showsPrec 11)

instance Read StdVideoAV1TxMode where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoAV1TxMode
      showTableStdVideoAV1TxMode
      conNameStdVideoAV1TxMode
      StdVideoAV1TxMode

-- No documentation found for TopLevel "StdVideoAV1FrameRestorationType"
newtype StdVideoAV1FrameRestorationType = StdVideoAV1FrameRestorationType Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoAV1FrameRestorationType" "STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_NONE"
pattern STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_NONE = StdVideoAV1FrameRestorationType 0

-- No documentation found for Nested "StdVideoAV1FrameRestorationType" "STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_WIENER"
pattern STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_WIENER = StdVideoAV1FrameRestorationType 1

-- No documentation found for Nested "StdVideoAV1FrameRestorationType" "STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_SGRPROJ"
pattern STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_SGRPROJ = StdVideoAV1FrameRestorationType 2

-- No documentation found for Nested "StdVideoAV1FrameRestorationType" "STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_SWITCHABLE"
pattern STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_SWITCHABLE = StdVideoAV1FrameRestorationType 3

-- No documentation found for Nested "StdVideoAV1FrameRestorationType" "STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_INVALID"
pattern STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_INVALID = StdVideoAV1FrameRestorationType 2147483647

{-# COMPLETE
  STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_NONE
  , STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_WIENER
  , STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_SGRPROJ
  , STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_SWITCHABLE
  , STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_INVALID ::
    StdVideoAV1FrameRestorationType
  #-}

conNameStdVideoAV1FrameRestorationType :: String
conNameStdVideoAV1FrameRestorationType = "StdVideoAV1FrameRestorationType"

enumPrefixStdVideoAV1FrameRestorationType :: String
enumPrefixStdVideoAV1FrameRestorationType = "STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_"

showTableStdVideoAV1FrameRestorationType :: [(StdVideoAV1FrameRestorationType, String)]
showTableStdVideoAV1FrameRestorationType =
  [
    ( STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_NONE
    , "NONE"
    )
  ,
    ( STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_WIENER
    , "WIENER"
    )
  ,
    ( STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_SGRPROJ
    , "SGRPROJ"
    )
  ,
    ( STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_SWITCHABLE
    , "SWITCHABLE"
    )
  ,
    ( STD_VIDEO_AV1_FRAME_RESTORATION_TYPE_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoAV1FrameRestorationType where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoAV1FrameRestorationType
      showTableStdVideoAV1FrameRestorationType
      conNameStdVideoAV1FrameRestorationType
      (\(StdVideoAV1FrameRestorationType x) -> x)
      (showsPrec 11)

instance Read StdVideoAV1FrameRestorationType where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoAV1FrameRestorationType
      showTableStdVideoAV1FrameRestorationType
      conNameStdVideoAV1FrameRestorationType
      StdVideoAV1FrameRestorationType

-- No documentation found for TopLevel "StdVideoAV1ColorPrimaries"
newtype StdVideoAV1ColorPrimaries = StdVideoAV1ColorPrimaries Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- Note that the zero instance does not produce a valid value, passing 'zero' to Vulkan will result in an error

-- No documentation found for Nested "StdVideoAV1ColorPrimaries" "STD_VIDEO_AV1_COLOR_PRIMARIES_BT_709"
pattern STD_VIDEO_AV1_COLOR_PRIMARIES_BT_709 = StdVideoAV1ColorPrimaries 1

-- No documentation found for Nested "StdVideoAV1ColorPrimaries" "STD_VIDEO_AV1_COLOR_PRIMARIES_UNSPECIFIED"
pattern STD_VIDEO_AV1_COLOR_PRIMARIES_UNSPECIFIED = StdVideoAV1ColorPrimaries 2

-- No documentation found for Nested "StdVideoAV1ColorPrimaries" "STD_VIDEO_AV1_COLOR_PRIMARIES_BT_470_M"
pattern STD_VIDEO_AV1_COLOR_PRIMARIES_BT_470_M = StdVideoAV1ColorPrimaries 4

-- No documentation found for Nested "StdVideoAV1ColorPrimaries" "STD_VIDEO_AV1_COLOR_PRIMARIES_BT_470_B_G"
pattern STD_VIDEO_AV1_COLOR_PRIMARIES_BT_470_B_G = StdVideoAV1ColorPrimaries 5

-- No documentation found for Nested "StdVideoAV1ColorPrimaries" "STD_VIDEO_AV1_COLOR_PRIMARIES_BT_601"
pattern STD_VIDEO_AV1_COLOR_PRIMARIES_BT_601 = StdVideoAV1ColorPrimaries 6

-- No documentation found for Nested "StdVideoAV1ColorPrimaries" "STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_240"
pattern STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_240 = StdVideoAV1ColorPrimaries 7

-- No documentation found for Nested "StdVideoAV1ColorPrimaries" "STD_VIDEO_AV1_COLOR_PRIMARIES_GENERIC_FILM"
pattern STD_VIDEO_AV1_COLOR_PRIMARIES_GENERIC_FILM = StdVideoAV1ColorPrimaries 8

-- No documentation found for Nested "StdVideoAV1ColorPrimaries" "STD_VIDEO_AV1_COLOR_PRIMARIES_BT_2020"
pattern STD_VIDEO_AV1_COLOR_PRIMARIES_BT_2020 = StdVideoAV1ColorPrimaries 9

-- No documentation found for Nested "StdVideoAV1ColorPrimaries" "STD_VIDEO_AV1_COLOR_PRIMARIES_XYZ"
pattern STD_VIDEO_AV1_COLOR_PRIMARIES_XYZ = StdVideoAV1ColorPrimaries 10

-- No documentation found for Nested "StdVideoAV1ColorPrimaries" "STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_431"
pattern STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_431 = StdVideoAV1ColorPrimaries 11

-- No documentation found for Nested "StdVideoAV1ColorPrimaries" "STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_432"
pattern STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_432 = StdVideoAV1ColorPrimaries 12

-- No documentation found for Nested "StdVideoAV1ColorPrimaries" "STD_VIDEO_AV1_COLOR_PRIMARIES_EBU_3213"
pattern STD_VIDEO_AV1_COLOR_PRIMARIES_EBU_3213 = StdVideoAV1ColorPrimaries 22

-- No documentation found for Nested "StdVideoAV1ColorPrimaries" "STD_VIDEO_AV1_COLOR_PRIMARIES_INVALID"
pattern STD_VIDEO_AV1_COLOR_PRIMARIES_INVALID = StdVideoAV1ColorPrimaries 2147483647

{-# COMPLETE
  STD_VIDEO_AV1_COLOR_PRIMARIES_BT_709
  , STD_VIDEO_AV1_COLOR_PRIMARIES_UNSPECIFIED
  , STD_VIDEO_AV1_COLOR_PRIMARIES_BT_470_M
  , STD_VIDEO_AV1_COLOR_PRIMARIES_BT_470_B_G
  , STD_VIDEO_AV1_COLOR_PRIMARIES_BT_601
  , STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_240
  , STD_VIDEO_AV1_COLOR_PRIMARIES_GENERIC_FILM
  , STD_VIDEO_AV1_COLOR_PRIMARIES_BT_2020
  , STD_VIDEO_AV1_COLOR_PRIMARIES_XYZ
  , STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_431
  , STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_432
  , STD_VIDEO_AV1_COLOR_PRIMARIES_EBU_3213
  , STD_VIDEO_AV1_COLOR_PRIMARIES_INVALID ::
    StdVideoAV1ColorPrimaries
  #-}

conNameStdVideoAV1ColorPrimaries :: String
conNameStdVideoAV1ColorPrimaries = "StdVideoAV1ColorPrimaries"

enumPrefixStdVideoAV1ColorPrimaries :: String
enumPrefixStdVideoAV1ColorPrimaries = "STD_VIDEO_AV1_COLOR_PRIMARIES_"

showTableStdVideoAV1ColorPrimaries :: [(StdVideoAV1ColorPrimaries, String)]
showTableStdVideoAV1ColorPrimaries =
  [
    ( STD_VIDEO_AV1_COLOR_PRIMARIES_BT_709
    , "BT_709"
    )
  ,
    ( STD_VIDEO_AV1_COLOR_PRIMARIES_UNSPECIFIED
    , "UNSPECIFIED"
    )
  ,
    ( STD_VIDEO_AV1_COLOR_PRIMARIES_BT_470_M
    , "BT_470_M"
    )
  ,
    ( STD_VIDEO_AV1_COLOR_PRIMARIES_BT_470_B_G
    , "BT_470_B_G"
    )
  ,
    ( STD_VIDEO_AV1_COLOR_PRIMARIES_BT_601
    , "BT_601"
    )
  ,
    ( STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_240
    , "SMPTE_240"
    )
  ,
    ( STD_VIDEO_AV1_COLOR_PRIMARIES_GENERIC_FILM
    , "GENERIC_FILM"
    )
  ,
    ( STD_VIDEO_AV1_COLOR_PRIMARIES_BT_2020
    , "BT_2020"
    )
  ,
    ( STD_VIDEO_AV1_COLOR_PRIMARIES_XYZ
    , "XYZ"
    )
  ,
    ( STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_431
    , "SMPTE_431"
    )
  ,
    ( STD_VIDEO_AV1_COLOR_PRIMARIES_SMPTE_432
    , "SMPTE_432"
    )
  ,
    ( STD_VIDEO_AV1_COLOR_PRIMARIES_EBU_3213
    , "EBU_3213"
    )
  ,
    ( STD_VIDEO_AV1_COLOR_PRIMARIES_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoAV1ColorPrimaries where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoAV1ColorPrimaries
      showTableStdVideoAV1ColorPrimaries
      conNameStdVideoAV1ColorPrimaries
      (\(StdVideoAV1ColorPrimaries x) -> x)
      (showsPrec 11)

instance Read StdVideoAV1ColorPrimaries where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoAV1ColorPrimaries
      showTableStdVideoAV1ColorPrimaries
      conNameStdVideoAV1ColorPrimaries
      StdVideoAV1ColorPrimaries

-- No documentation found for TopLevel "StdVideoAV1TransferCharacteristics"
newtype StdVideoAV1TransferCharacteristics = StdVideoAV1TransferCharacteristics Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_RESERVED_0"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_RESERVED_0 = StdVideoAV1TransferCharacteristics 0

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_709"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_709 = StdVideoAV1TransferCharacteristics 1

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_UNSPECIFIED"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_UNSPECIFIED = StdVideoAV1TransferCharacteristics 2

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_RESERVED_3"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_RESERVED_3 = StdVideoAV1TransferCharacteristics 3

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_470_M"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_470_M = StdVideoAV1TransferCharacteristics 4

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_470_B_G"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_470_B_G = StdVideoAV1TransferCharacteristics 5

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_601"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_601 = StdVideoAV1TransferCharacteristics 6

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_240"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_240 = StdVideoAV1TransferCharacteristics 7

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LINEAR"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LINEAR = StdVideoAV1TransferCharacteristics 8

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LOG_100"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LOG_100 = StdVideoAV1TransferCharacteristics 9

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LOG_100_SQRT10"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LOG_100_SQRT10 = StdVideoAV1TransferCharacteristics 10

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_IEC_61966"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_IEC_61966 = StdVideoAV1TransferCharacteristics 11

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_1361"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_1361 = StdVideoAV1TransferCharacteristics 12

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SRGB"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SRGB = StdVideoAV1TransferCharacteristics 13

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_2020_10_BIT"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_2020_10_BIT = StdVideoAV1TransferCharacteristics 14

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_2020_12_BIT"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_2020_12_BIT = StdVideoAV1TransferCharacteristics 15

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_2084"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_2084 = StdVideoAV1TransferCharacteristics 16

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_428"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_428 = StdVideoAV1TransferCharacteristics 17

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_HLG"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_HLG = StdVideoAV1TransferCharacteristics 18

-- No documentation found for Nested "StdVideoAV1TransferCharacteristics" "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_INVALID"
pattern STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_INVALID = StdVideoAV1TransferCharacteristics 2147483647

{-# COMPLETE
  STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_RESERVED_0
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_709
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_UNSPECIFIED
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_RESERVED_3
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_470_M
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_470_B_G
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_601
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_240
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LINEAR
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LOG_100
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LOG_100_SQRT10
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_IEC_61966
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_1361
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SRGB
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_2020_10_BIT
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_2020_12_BIT
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_2084
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_428
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_HLG
  , STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_INVALID ::
    StdVideoAV1TransferCharacteristics
  #-}

conNameStdVideoAV1TransferCharacteristics :: String
conNameStdVideoAV1TransferCharacteristics = "StdVideoAV1TransferCharacteristics"

enumPrefixStdVideoAV1TransferCharacteristics :: String
enumPrefixStdVideoAV1TransferCharacteristics = "STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_"

showTableStdVideoAV1TransferCharacteristics :: [(StdVideoAV1TransferCharacteristics, String)]
showTableStdVideoAV1TransferCharacteristics =
  [
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_RESERVED_0
    , "RESERVED_0"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_709
    , "BT_709"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_UNSPECIFIED
    , "UNSPECIFIED"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_RESERVED_3
    , "RESERVED_3"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_470_M
    , "BT_470_M"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_470_B_G
    , "BT_470_B_G"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_601
    , "BT_601"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_240
    , "SMPTE_240"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LINEAR
    , "LINEAR"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LOG_100
    , "LOG_100"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_LOG_100_SQRT10
    , "LOG_100_SQRT10"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_IEC_61966
    , "IEC_61966"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_1361
    , "BT_1361"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SRGB
    , "SRGB"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_2020_10_BIT
    , "BT_2020_10_BIT"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_BT_2020_12_BIT
    , "BT_2020_12_BIT"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_2084
    , "SMPTE_2084"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_SMPTE_428
    , "SMPTE_428"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_HLG
    , "HLG"
    )
  ,
    ( STD_VIDEO_AV1_TRANSFER_CHARACTERISTICS_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoAV1TransferCharacteristics where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoAV1TransferCharacteristics
      showTableStdVideoAV1TransferCharacteristics
      conNameStdVideoAV1TransferCharacteristics
      (\(StdVideoAV1TransferCharacteristics x) -> x)
      (showsPrec 11)

instance Read StdVideoAV1TransferCharacteristics where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoAV1TransferCharacteristics
      showTableStdVideoAV1TransferCharacteristics
      conNameStdVideoAV1TransferCharacteristics
      StdVideoAV1TransferCharacteristics

-- No documentation found for TopLevel "StdVideoAV1MatrixCoefficients"
newtype StdVideoAV1MatrixCoefficients = StdVideoAV1MatrixCoefficients Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoAV1MatrixCoefficients" "STD_VIDEO_AV1_MATRIX_COEFFICIENTS_IDENTITY"
pattern STD_VIDEO_AV1_MATRIX_COEFFICIENTS_IDENTITY = StdVideoAV1MatrixCoefficients 0

-- No documentation found for Nested "StdVideoAV1MatrixCoefficients" "STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_709"
pattern STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_709 = StdVideoAV1MatrixCoefficients 1

-- No documentation found for Nested "StdVideoAV1MatrixCoefficients" "STD_VIDEO_AV1_MATRIX_COEFFICIENTS_UNSPECIFIED"
pattern STD_VIDEO_AV1_MATRIX_COEFFICIENTS_UNSPECIFIED = StdVideoAV1MatrixCoefficients 2

-- No documentation found for Nested "StdVideoAV1MatrixCoefficients" "STD_VIDEO_AV1_MATRIX_COEFFICIENTS_RESERVED_3"
pattern STD_VIDEO_AV1_MATRIX_COEFFICIENTS_RESERVED_3 = StdVideoAV1MatrixCoefficients 3

-- No documentation found for Nested "StdVideoAV1MatrixCoefficients" "STD_VIDEO_AV1_MATRIX_COEFFICIENTS_FCC"
pattern STD_VIDEO_AV1_MATRIX_COEFFICIENTS_FCC = StdVideoAV1MatrixCoefficients 4

-- No documentation found for Nested "StdVideoAV1MatrixCoefficients" "STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_470_B_G"
pattern STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_470_B_G = StdVideoAV1MatrixCoefficients 5

-- No documentation found for Nested "StdVideoAV1MatrixCoefficients" "STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_601"
pattern STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_601 = StdVideoAV1MatrixCoefficients 6

-- No documentation found for Nested "StdVideoAV1MatrixCoefficients" "STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_240"
pattern STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_240 = StdVideoAV1MatrixCoefficients 7

-- No documentation found for Nested "StdVideoAV1MatrixCoefficients" "STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_YCGCO"
pattern STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_YCGCO = StdVideoAV1MatrixCoefficients 8

-- No documentation found for Nested "StdVideoAV1MatrixCoefficients" "STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_2020_NCL"
pattern STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_2020_NCL = StdVideoAV1MatrixCoefficients 9

-- No documentation found for Nested "StdVideoAV1MatrixCoefficients" "STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_2020_CL"
pattern STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_2020_CL = StdVideoAV1MatrixCoefficients 10

-- No documentation found for Nested "StdVideoAV1MatrixCoefficients" "STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_2085"
pattern STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_2085 = StdVideoAV1MatrixCoefficients 11

-- No documentation found for Nested "StdVideoAV1MatrixCoefficients" "STD_VIDEO_AV1_MATRIX_COEFFICIENTS_CHROMAT_NCL"
pattern STD_VIDEO_AV1_MATRIX_COEFFICIENTS_CHROMAT_NCL = StdVideoAV1MatrixCoefficients 12

-- No documentation found for Nested "StdVideoAV1MatrixCoefficients" "STD_VIDEO_AV1_MATRIX_COEFFICIENTS_CHROMAT_CL"
pattern STD_VIDEO_AV1_MATRIX_COEFFICIENTS_CHROMAT_CL = StdVideoAV1MatrixCoefficients 13

-- No documentation found for Nested "StdVideoAV1MatrixCoefficients" "STD_VIDEO_AV1_MATRIX_COEFFICIENTS_ICTCP"
pattern STD_VIDEO_AV1_MATRIX_COEFFICIENTS_ICTCP = StdVideoAV1MatrixCoefficients 14

-- No documentation found for Nested "StdVideoAV1MatrixCoefficients" "STD_VIDEO_AV1_MATRIX_COEFFICIENTS_INVALID"
pattern STD_VIDEO_AV1_MATRIX_COEFFICIENTS_INVALID = StdVideoAV1MatrixCoefficients 2147483647

{-# COMPLETE
  STD_VIDEO_AV1_MATRIX_COEFFICIENTS_IDENTITY
  , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_709
  , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_UNSPECIFIED
  , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_RESERVED_3
  , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_FCC
  , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_470_B_G
  , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_601
  , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_240
  , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_YCGCO
  , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_2020_NCL
  , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_2020_CL
  , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_2085
  , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_CHROMAT_NCL
  , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_CHROMAT_CL
  , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_ICTCP
  , STD_VIDEO_AV1_MATRIX_COEFFICIENTS_INVALID ::
    StdVideoAV1MatrixCoefficients
  #-}

conNameStdVideoAV1MatrixCoefficients :: String
conNameStdVideoAV1MatrixCoefficients = "StdVideoAV1MatrixCoefficients"

enumPrefixStdVideoAV1MatrixCoefficients :: String
enumPrefixStdVideoAV1MatrixCoefficients = "STD_VIDEO_AV1_MATRIX_COEFFICIENTS_"

showTableStdVideoAV1MatrixCoefficients :: [(StdVideoAV1MatrixCoefficients, String)]
showTableStdVideoAV1MatrixCoefficients =
  [
    ( STD_VIDEO_AV1_MATRIX_COEFFICIENTS_IDENTITY
    , "IDENTITY"
    )
  ,
    ( STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_709
    , "BT_709"
    )
  ,
    ( STD_VIDEO_AV1_MATRIX_COEFFICIENTS_UNSPECIFIED
    , "UNSPECIFIED"
    )
  ,
    ( STD_VIDEO_AV1_MATRIX_COEFFICIENTS_RESERVED_3
    , "RESERVED_3"
    )
  ,
    ( STD_VIDEO_AV1_MATRIX_COEFFICIENTS_FCC
    , "FCC"
    )
  ,
    ( STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_470_B_G
    , "BT_470_B_G"
    )
  ,
    ( STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_601
    , "BT_601"
    )
  ,
    ( STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_240
    , "SMPTE_240"
    )
  ,
    ( STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_YCGCO
    , "SMPTE_YCGCO"
    )
  ,
    ( STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_2020_NCL
    , "BT_2020_NCL"
    )
  ,
    ( STD_VIDEO_AV1_MATRIX_COEFFICIENTS_BT_2020_CL
    , "BT_2020_CL"
    )
  ,
    ( STD_VIDEO_AV1_MATRIX_COEFFICIENTS_SMPTE_2085
    , "SMPTE_2085"
    )
  ,
    ( STD_VIDEO_AV1_MATRIX_COEFFICIENTS_CHROMAT_NCL
    , "CHROMAT_NCL"
    )
  ,
    ( STD_VIDEO_AV1_MATRIX_COEFFICIENTS_CHROMAT_CL
    , "CHROMAT_CL"
    )
  ,
    ( STD_VIDEO_AV1_MATRIX_COEFFICIENTS_ICTCP
    , "ICTCP"
    )
  ,
    ( STD_VIDEO_AV1_MATRIX_COEFFICIENTS_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoAV1MatrixCoefficients where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoAV1MatrixCoefficients
      showTableStdVideoAV1MatrixCoefficients
      conNameStdVideoAV1MatrixCoefficients
      (\(StdVideoAV1MatrixCoefficients x) -> x)
      (showsPrec 11)

instance Read StdVideoAV1MatrixCoefficients where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoAV1MatrixCoefficients
      showTableStdVideoAV1MatrixCoefficients
      conNameStdVideoAV1MatrixCoefficients
      StdVideoAV1MatrixCoefficients

-- No documentation found for TopLevel "StdVideoAV1ChromaSamplePosition"
newtype StdVideoAV1ChromaSamplePosition = StdVideoAV1ChromaSamplePosition Int32
  deriving newtype (Eq, Ord, Storable, Zero)

-- No documentation found for Nested "StdVideoAV1ChromaSamplePosition" "STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_UNKNOWN"
pattern STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_UNKNOWN = StdVideoAV1ChromaSamplePosition 0

-- No documentation found for Nested "StdVideoAV1ChromaSamplePosition" "STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_VERTICAL"
pattern STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_VERTICAL = StdVideoAV1ChromaSamplePosition 1

-- No documentation found for Nested "StdVideoAV1ChromaSamplePosition" "STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_COLOCATED"
pattern STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_COLOCATED = StdVideoAV1ChromaSamplePosition 2

-- No documentation found for Nested "StdVideoAV1ChromaSamplePosition" "STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_RESERVED"
pattern STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_RESERVED = StdVideoAV1ChromaSamplePosition 3

-- No documentation found for Nested "StdVideoAV1ChromaSamplePosition" "STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_INVALID"
pattern STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_INVALID = StdVideoAV1ChromaSamplePosition 2147483647

{-# COMPLETE
  STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_UNKNOWN
  , STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_VERTICAL
  , STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_COLOCATED
  , STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_RESERVED
  , STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_INVALID ::
    StdVideoAV1ChromaSamplePosition
  #-}

conNameStdVideoAV1ChromaSamplePosition :: String
conNameStdVideoAV1ChromaSamplePosition = "StdVideoAV1ChromaSamplePosition"

enumPrefixStdVideoAV1ChromaSamplePosition :: String
enumPrefixStdVideoAV1ChromaSamplePosition = "STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_"

showTableStdVideoAV1ChromaSamplePosition :: [(StdVideoAV1ChromaSamplePosition, String)]
showTableStdVideoAV1ChromaSamplePosition =
  [
    ( STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_UNKNOWN
    , "UNKNOWN"
    )
  ,
    ( STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_VERTICAL
    , "VERTICAL"
    )
  ,
    ( STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_COLOCATED
    , "COLOCATED"
    )
  ,
    ( STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_RESERVED
    , "RESERVED"
    )
  ,
    ( STD_VIDEO_AV1_CHROMA_SAMPLE_POSITION_INVALID
    , "INVALID"
    )
  ]

instance Show StdVideoAV1ChromaSamplePosition where
  showsPrec =
    enumShowsPrec
      enumPrefixStdVideoAV1ChromaSamplePosition
      showTableStdVideoAV1ChromaSamplePosition
      conNameStdVideoAV1ChromaSamplePosition
      (\(StdVideoAV1ChromaSamplePosition x) -> x)
      (showsPrec 11)

instance Read StdVideoAV1ChromaSamplePosition where
  readPrec =
    enumReadPrec
      enumPrefixStdVideoAV1ChromaSamplePosition
      showTableStdVideoAV1ChromaSamplePosition
      conNameStdVideoAV1ChromaSamplePosition
      StdVideoAV1ChromaSamplePosition

type STD_VIDEO_AV1_NUM_REF_FRAMES = 8

-- No documentation found for TopLevel "STD_VIDEO_AV1_NUM_REF_FRAMES"
pattern STD_VIDEO_AV1_NUM_REF_FRAMES :: forall a . Integral a => a
pattern STD_VIDEO_AV1_NUM_REF_FRAMES = 8


type STD_VIDEO_AV1_REFS_PER_FRAME = 7

-- No documentation found for TopLevel "STD_VIDEO_AV1_REFS_PER_FRAME"
pattern STD_VIDEO_AV1_REFS_PER_FRAME :: forall a . Integral a => a
pattern STD_VIDEO_AV1_REFS_PER_FRAME = 7


type STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME = 8

-- No documentation found for TopLevel "STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME"
pattern STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME :: forall a . Integral a => a
pattern STD_VIDEO_AV1_TOTAL_REFS_PER_FRAME = 8


type STD_VIDEO_AV1_MAX_TILE_COLS = 64

-- No documentation found for TopLevel "STD_VIDEO_AV1_MAX_TILE_COLS"
pattern STD_VIDEO_AV1_MAX_TILE_COLS :: forall a . Integral a => a
pattern STD_VIDEO_AV1_MAX_TILE_COLS = 64


type STD_VIDEO_AV1_MAX_TILE_ROWS = 64

-- No documentation found for TopLevel "STD_VIDEO_AV1_MAX_TILE_ROWS"
pattern STD_VIDEO_AV1_MAX_TILE_ROWS :: forall a . Integral a => a
pattern STD_VIDEO_AV1_MAX_TILE_ROWS = 64


type STD_VIDEO_AV1_MAX_SEGMENTS = 8

-- No documentation found for TopLevel "STD_VIDEO_AV1_MAX_SEGMENTS"
pattern STD_VIDEO_AV1_MAX_SEGMENTS :: forall a . Integral a => a
pattern STD_VIDEO_AV1_MAX_SEGMENTS = 8


type STD_VIDEO_AV1_SEG_LVL_MAX = 8

-- No documentation found for TopLevel "STD_VIDEO_AV1_SEG_LVL_MAX"
pattern STD_VIDEO_AV1_SEG_LVL_MAX :: forall a . Integral a => a
pattern STD_VIDEO_AV1_SEG_LVL_MAX = 8


type STD_VIDEO_AV1_PRIMARY_REF_NONE = 7

-- No documentation found for TopLevel "STD_VIDEO_AV1_PRIMARY_REF_NONE"
pattern STD_VIDEO_AV1_PRIMARY_REF_NONE :: forall a . Integral a => a
pattern STD_VIDEO_AV1_PRIMARY_REF_NONE = 7


type STD_VIDEO_AV1_SELECT_INTEGER_MV = 2

-- No documentation found for TopLevel "STD_VIDEO_AV1_SELECT_INTEGER_MV"
pattern STD_VIDEO_AV1_SELECT_INTEGER_MV :: forall a . Integral a => a
pattern STD_VIDEO_AV1_SELECT_INTEGER_MV = 2


type STD_VIDEO_AV1_SELECT_SCREEN_CONTENT_TOOLS = 2

-- No documentation found for TopLevel "STD_VIDEO_AV1_SELECT_SCREEN_CONTENT_TOOLS"
pattern STD_VIDEO_AV1_SELECT_SCREEN_CONTENT_TOOLS :: forall a . Integral a => a
pattern STD_VIDEO_AV1_SELECT_SCREEN_CONTENT_TOOLS = 2


type STD_VIDEO_AV1_SKIP_MODE_FRAMES = 2

-- No documentation found for TopLevel "STD_VIDEO_AV1_SKIP_MODE_FRAMES"
pattern STD_VIDEO_AV1_SKIP_MODE_FRAMES :: forall a . Integral a => a
pattern STD_VIDEO_AV1_SKIP_MODE_FRAMES = 2


type STD_VIDEO_AV1_MAX_LOOP_FILTER_STRENGTHS = 4

-- No documentation found for TopLevel "STD_VIDEO_AV1_MAX_LOOP_FILTER_STRENGTHS"
pattern STD_VIDEO_AV1_MAX_LOOP_FILTER_STRENGTHS :: forall a . Integral a => a
pattern STD_VIDEO_AV1_MAX_LOOP_FILTER_STRENGTHS = 4


type STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS = 2

-- No documentation found for TopLevel "STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS"
pattern STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS :: forall a . Integral a => a
pattern STD_VIDEO_AV1_LOOP_FILTER_ADJUSTMENTS = 2


type STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS = 8

-- No documentation found for TopLevel "STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS"
pattern STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS :: forall a . Integral a => a
pattern STD_VIDEO_AV1_MAX_CDEF_FILTER_STRENGTHS = 8


type STD_VIDEO_AV1_MAX_NUM_PLANES = 3

-- No documentation found for TopLevel "STD_VIDEO_AV1_MAX_NUM_PLANES"
pattern STD_VIDEO_AV1_MAX_NUM_PLANES :: forall a . Integral a => a
pattern STD_VIDEO_AV1_MAX_NUM_PLANES = 3


type STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS = 6

-- No documentation found for TopLevel "STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS"
pattern STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS :: forall a . Integral a => a
pattern STD_VIDEO_AV1_GLOBAL_MOTION_PARAMS = 6


type STD_VIDEO_AV1_MAX_NUM_Y_POINTS = 14

-- No documentation found for TopLevel "STD_VIDEO_AV1_MAX_NUM_Y_POINTS"
pattern STD_VIDEO_AV1_MAX_NUM_Y_POINTS :: forall a . Integral a => a
pattern STD_VIDEO_AV1_MAX_NUM_Y_POINTS = 14


type STD_VIDEO_AV1_MAX_NUM_CB_POINTS = 10

-- No documentation found for TopLevel "STD_VIDEO_AV1_MAX_NUM_CB_POINTS"
pattern STD_VIDEO_AV1_MAX_NUM_CB_POINTS :: forall a . Integral a => a
pattern STD_VIDEO_AV1_MAX_NUM_CB_POINTS = 10


type STD_VIDEO_AV1_MAX_NUM_CR_POINTS = 10

-- No documentation found for TopLevel "STD_VIDEO_AV1_MAX_NUM_CR_POINTS"
pattern STD_VIDEO_AV1_MAX_NUM_CR_POINTS :: forall a . Integral a => a
pattern STD_VIDEO_AV1_MAX_NUM_CR_POINTS = 10


type STD_VIDEO_AV1_MAX_NUM_POS_LUMA = 24

-- No documentation found for TopLevel "STD_VIDEO_AV1_MAX_NUM_POS_LUMA"
pattern STD_VIDEO_AV1_MAX_NUM_POS_LUMA :: forall a . Integral a => a
pattern STD_VIDEO_AV1_MAX_NUM_POS_LUMA = 24


type STD_VIDEO_AV1_MAX_NUM_POS_CHROMA = 25

-- No documentation found for TopLevel "STD_VIDEO_AV1_MAX_NUM_POS_CHROMA"
pattern STD_VIDEO_AV1_MAX_NUM_POS_CHROMA :: forall a . Integral a => a
pattern STD_VIDEO_AV1_MAX_NUM_POS_CHROMA = 25

