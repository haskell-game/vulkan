{-# LANGUAGE OverloadedLists #-}

-- | Encodes H.264 on the GPU, with the quality held constant.
module Vulkan.Video.Utils.Encoder
  ( Config (..)
  , defaultConfig
  , Encoder (..)
  , Slot (..)
  , Source (..)
  , allocateEncoder
  , prepare
  , record
  , Packet (..)
  , fetch
  ) where

import Control.Monad (unless)
import Control.Monad.IO.Class (MonadIO, liftIO)
import Control.Monad.Trans.Resource (MonadResource, allocate)
import Data.Bits ((.&.), (.|.))
import Data.ByteString qualified as B
import Data.Foldable (toList)
import Data.Int (Int32)
import Data.Vector (Vector)
import Data.Vector qualified as V
import Data.Word (Word32)
import Foreign.Marshal.Array (allocaArray, peekArray)
import Foreign.Ptr (Ptr, castPtr, plusPtr)
import Vulkan.CStruct.Extends (SomeStruct (..), pattern (:&), pattern (::&))
import Vulkan.Core10 qualified as Vk
import Vulkan.Core11 qualified as Vk
import Vulkan.Core13 qualified as Vk
import Vulkan.Utils.Misc ((.&&.))
import Vulkan.Video qualified as Vk
import Vulkan.Video.H264 qualified as Std
import Vulkan.Video.Utils.Encoder.H264 (Picture (..))
import Vulkan.Video.Utils.Encoder.H264 qualified as H264
import Vulkan.Video.Utils.Session qualified as Session
import Vulkan.Zero (zero)
import VulkanMemoryAllocator qualified as AllocationCreateInfo (AllocationCreateInfo (..))
import VulkanMemoryAllocator qualified as VMA

data Config = Config
  { extent :: Vk.Extent2D
  -- ^ Odd sizes are rounded down, since two pixels share their color.
  , quality :: Int32
  -- ^ The quantizer, from 0 for the best quality to 51 for the smallest file.
  , keyInterval :: Int
  {- ^ Every so many pictures, one doesn't refer to others. Players can only jump
  to these.
  -}
  }

-- | Two seconds between the key pictures at 60 frames per second.
defaultConfig :: Vk.Extent2D -> Config
defaultConfig extent = Config{extent, quality = 28, keyInterval = 120}

data Encoder = Encoder
  { device :: Vk.Device
  , session :: Vk.VideoSessionKHR
  , parameters :: Vk.VideoSessionParametersKHR
  , sequenceSet :: B.ByteString
  , pictureSet :: B.ByteString
  , visible :: Vk.Extent2D
  , coded :: Vk.Extent2D
  -- ^ The visible part and its padding.
  , quantizer :: Int32
  , keyInterval :: Int
  , references :: Vk.Image
  , referenceViews :: Vector Vk.ImageView
  , slots :: Vector Slot
  , queries :: Vk.QueryPool
  }

-- | Lets one picture be encoded while the next one is prepared.
data Slot = Slot
  { source :: Source
  , output :: Output
  }

-- | The picture to encode, and the views to write its planes through.
data Source = Source
  { image :: Vk.Image
  , picture :: Vk.ImageView
  , luma :: Vk.ImageView
  , chroma :: Vk.ImageView
  }

data Output = Output
  { buffer :: Vk.Buffer
  , mapped :: Ptr ()
  , capacity :: Vk.DeviceSize
  , query :: Word32
  }

{- | An encoder for pictures written by shaders.

It fails if the device can't encode the pictures as configured.
-}
allocateEncoder
  :: (MonadResource m)
  => Vk.PhysicalDevice
  -> Vk.Device
  -> VMA.Allocator
  -> Word32
  -- ^ The family of the encode queue.
  -> [Word32]
  -- ^ The queue families that write the pictures.
  -> Config
  -> m Encoder
allocateEncoder physical device allocator encodeFamily drawFamilies config = do
  Support{level, quantizer, transform8x8, alignment, stdHeaderVersion} <- requireSupport physical coded config.quality
  requireFormat physical

  session <-
    Session.allocateSession
      device
      allocator
      Vk.VideoSessionCreateInfoKHR
        { next = ()
        , queueFamilyIndex = encodeFamily
        , flags = zero
        , videoProfile = SomeStruct profile
        , pictureFormat = Session.pictureFormat
        , maxCodedExtent = coded
        , referencePictureFormat = Session.pictureFormat
        , maxDpbSlots = H264.referenceSlots
        , maxActiveReferencePictures = 1
        , stdHeaderVersion
        }
  (_, parameters) <- Vk.withVideoSessionParametersKHR device (parametersInfo session level transform8x8) Nothing allocate
  (sequenceSet, pictureSet) <-
    H264.splitUnits <$> encodedParameters device parameters >>= \case
      [sequenceSet, pictureSet] -> pure (sequenceSet, pictureSet)
      units -> liftIO . fail $ "expected two parameter sets from the encoder, got " <> show (length units)

  (references, referenceViews) <-
    Session.allocatePictures device allocator (SomeStruct profile) coded H264.referenceSlots [encodeFamily] Vk.IMAGE_USAGE_VIDEO_ENCODE_DPB_BIT_KHR
  slots <- V.generateM slotCount \index ->
    Slot
      <$> allocateSource device allocator (encodeFamily : drawFamilies) coded
      <*> allocateOutput allocator alignment coded (fromIntegral index)
  (_, queries) <- Vk.withQueryPool device queryPoolInfo Nothing allocate
  pure Encoder{keyInterval = max 1 (min longestInterval config.keyInterval), ..}
  where
    visible = Vk.Extent2D (toEven config.extent.width) (toEven config.extent.height)
    toEven size = 2 * (size `div` 2)
    coded = H264.codedExtent visible
    longestInterval = 32768
    parametersInfo session level transform8x8 =
      Vk.VideoSessionParametersCreateInfoKHR{next = (), flags = zero, videoSessionParametersTemplate = Vk.NULL_HANDLE, videoSession = session}
        ::& Vk.VideoEncodeH264SessionParametersCreateInfoKHR
          { maxStdSPSCount = 1
          , maxStdPPSCount = 1
          , parametersAddInfo =
              Just
                Vk.VideoEncodeH264SessionParametersAddInfoKHR
                  { stdSPSCount = 1
                  , stdPPSCount = 1
                  , stdSPSs = [H264.sequenceSet level visible]
                  , stdPPSs = [H264.pictureSet transform8x8]
                  }
          }
          :& ()

-- | What the encoder offers for pictures of one size.
data Support = Support
  { level :: Std.StdVideoH264LevelIdc
  , quantizer :: Int32
  , transform8x8 :: Bool
  , alignment :: Vk.DeviceSize
  , stdHeaderVersion :: Vk.ExtensionProperties
  }

requireSupport :: (MonadIO m) => Vk.PhysicalDevice -> Vk.Extent2D -> Int32 -> m Support
requireSupport physical coded quality =
  Vk.getPhysicalDeviceVideoCapabilitiesKHR @_ @'[Vk.VideoEncodeCapabilitiesKHR, Vk.VideoEncodeH264CapabilitiesKHR] physical profile >>= \case
    capabilities ::& encode :& h264 :& () -> do
      let
        Vk.Extent2D minWidth minHeight = capabilities.minCodedExtent
        Vk.Extent2D maxWidth maxHeight = capabilities.maxCodedExtent
      requireThat (coded.width >= minWidth && coded.height >= minHeight) "the picture is too small for this encoder"
      requireThat (coded.width <= maxWidth && coded.height <= maxHeight) "the picture is too large for this encoder"
      requireThat (capabilities.maxDpbSlots >= H264.referenceSlots && h264.maxPPictureL0ReferenceCount >= 1) "the encoder can't refer to other pictures"
      requireThat (encode.rateControlModes .&&. Vk.VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR) "the encoder can't hold the quality constant"
      level <- case H264.levelFor coded of
        Just level | level <= h264.maxLevelIdc -> pure level
        _ -> liftIO $ fail "the encoder doesn't have a level for pictures of this size"
      pure
        Support
          { level
          , quantizer = max h264.minQp (min h264.maxQp quality)
          , transform8x8 = h264.stdSyntaxFlags .&&. Vk.VIDEO_ENCODE_H264_STD_TRANSFORM_8X8_MODE_FLAG_SET_BIT_KHR
          , alignment = capabilities.minBitstreamBufferSizeAlignment
          , stdHeaderVersion = capabilities.stdHeaderVersion
          }

requireThat :: (MonadIO m) => Bool -> String -> m ()
requireThat condition message = unless condition . liftIO $ fail message

-- | Not every encoder takes pictures that were written by a shader.
requireFormat :: (MonadIO m) => Vk.PhysicalDevice -> m ()
requireFormat physical = do
  (_, formats) <-
    Vk.getPhysicalDeviceVideoFormatPropertiesKHR @_ @'[] physical $
      Vk.PhysicalDeviceVideoFormatInfoKHR{next = (), imageUsage = sourceUsage}
        ::& Vk.VideoProfileListInfoKHR{profiles = [SomeStruct profile]}
          :& ()
  requireThat (V.any fits formats) "the encoder doesn't take pictures written by shaders"
  where
    fits properties =
      properties.format == Session.pictureFormat
        && properties.imageTiling == Vk.IMAGE_TILING_OPTIMAL
        && sourceFlags .&. properties.imageCreateFlags == sourceFlags

slotCount :: (Num a) => a
slotCount = 2

sourceUsage :: Vk.ImageUsageFlags
sourceUsage = Vk.IMAGE_USAGE_VIDEO_ENCODE_SRC_BIT_KHR .|. Vk.IMAGE_USAGE_STORAGE_BIT

-- | For the views of the separate planes.
sourceFlags :: Vk.ImageCreateFlags
sourceFlags = Vk.IMAGE_CREATE_MUTABLE_FORMAT_BIT .|. Vk.IMAGE_CREATE_EXTENDED_USAGE_BIT

baseProfile :: Vk.VideoProfileInfoKHR '[]
baseProfile =
  Vk.VideoProfileInfoKHR
    { next = ()
    , videoCodecOperation = Vk.VIDEO_CODEC_OPERATION_ENCODE_H264_BIT_KHR
    , chromaSubsampling = Vk.VIDEO_CHROMA_SUBSAMPLING_420_BIT_KHR
    , lumaBitDepth = Vk.VIDEO_COMPONENT_BIT_DEPTH_8_BIT_KHR
    , chromaBitDepth = Vk.VIDEO_COMPONENT_BIT_DEPTH_8_BIT_KHR
    }

h264Profile :: Vk.VideoEncodeH264ProfileInfoKHR
h264Profile = Vk.VideoEncodeH264ProfileInfoKHR{stdProfileIdc = Std.STD_VIDEO_H264_PROFILE_IDC_HIGH}

profile :: Vk.VideoProfileInfoKHR '[Vk.VideoEncodeH264ProfileInfoKHR]
profile = baseProfile ::& h264Profile :& ()

queryPoolInfo :: Vk.QueryPoolCreateInfo '[Vk.QueryPoolVideoEncodeFeedbackCreateInfoKHR, Vk.VideoProfileInfoKHR '[], Vk.VideoEncodeH264ProfileInfoKHR]
queryPoolInfo =
  zero{Vk.queryType = Vk.QUERY_TYPE_VIDEO_ENCODE_FEEDBACK_KHR, Vk.queryCount = slotCount}
    ::& Vk.QueryPoolVideoEncodeFeedbackCreateInfoKHR
      { encodeFeedbackFlags =
          Vk.VIDEO_ENCODE_FEEDBACK_BITSTREAM_BUFFER_OFFSET_BIT_KHR .|. Vk.VIDEO_ENCODE_FEEDBACK_BITSTREAM_BYTES_WRITTEN_BIT_KHR
      }
      :& baseProfile
      :& h264Profile
      :& ()

-- | The parameter sets the way the driver wants them, which can differ from ours.
encodedParameters :: (MonadIO m) => Vk.Device -> Vk.VideoSessionParametersKHR -> m B.ByteString
encodedParameters device parameters = do
  (_, _, bytes) <-
    Vk.getEncodedVideoSessionParametersKHR @_ @'[] device $
      Vk.VideoEncodeSessionParametersGetInfoKHR{next = (), videoSessionParameters = parameters}
        ::& Vk.VideoEncodeH264SessionParametersGetInfoKHR{writeStdSPS = True, writeStdPPS = True, stdSPSId = 0, stdPPSId = 0}
          :& ()
  pure bytes

allocateSource :: (MonadResource m) => Vk.Device -> VMA.Allocator -> [Word32] -> Vk.Extent2D -> m Source
allocateSource device allocator families (Vk.Extent2D width height) = do
  (_, (image, _, _)) <-
    VMA.withImage
      allocator
      ( Session.sharedBetween
          families
          zero
            { Vk.flags = sourceFlags
            , Vk.imageType = Vk.IMAGE_TYPE_2D
            , Vk.format = Session.pictureFormat
            , Vk.extent = Vk.Extent3D width height 1
            , Vk.mipLevels = 1
            , Vk.arrayLayers = 1
            , Vk.samples = Vk.SAMPLE_COUNT_1_BIT
            , Vk.tiling = Vk.IMAGE_TILING_OPTIMAL
            , Vk.usage = sourceUsage
            , Vk.initialLayout = Vk.IMAGE_LAYOUT_UNDEFINED
            }
          ::& Vk.VideoProfileListInfoKHR{profiles = [SomeStruct profile]}
            :& ()
      )
      zero{AllocationCreateInfo.usage = VMA.MEMORY_USAGE_GPU_ONLY}
      allocate
  let view format aspect usage =
        snd <$> Vk.withImageView device (viewInfo image format aspect ::& Vk.ImageViewUsageCreateInfo{usage} :& ()) Nothing allocate
  picture <- view Session.pictureFormat Vk.IMAGE_ASPECT_COLOR_BIT Vk.IMAGE_USAGE_VIDEO_ENCODE_SRC_BIT_KHR
  luma <- view Vk.FORMAT_R8_UNORM Vk.IMAGE_ASPECT_PLANE_0_BIT Vk.IMAGE_USAGE_STORAGE_BIT
  chroma <- view Vk.FORMAT_R8G8_UNORM Vk.IMAGE_ASPECT_PLANE_1_BIT Vk.IMAGE_USAGE_STORAGE_BIT
  pure Source{..}
  where
    viewInfo image format aspect =
      zero
        { Vk.image = image
        , Vk.viewType = Vk.IMAGE_VIEW_TYPE_2D
        , Vk.format = format
        , Vk.subresourceRange = Vk.ImageSubresourceRange aspect 0 1 0 1
        }

allocateOutput :: (MonadResource m) => VMA.Allocator -> Vk.DeviceSize -> Vk.Extent2D -> Word32 -> m Output
allocateOutput allocator alignment (Vk.Extent2D width height) query = do
  (_, (buffer, _, allocation)) <-
    VMA.withBuffer
      allocator
      ( zero{Vk.size = capacity, Vk.usage = Vk.BUFFER_USAGE_VIDEO_ENCODE_DST_BIT_KHR}
          ::& Vk.VideoProfileListInfoKHR{profiles = [SomeStruct profile]}
            :& ()
      )
      zero
        { AllocationCreateInfo.flags = VMA.ALLOCATION_CREATE_MAPPED_BIT
        , AllocationCreateInfo.usage = VMA.MEMORY_USAGE_GPU_TO_CPU
        , AllocationCreateInfo.requiredFlags = Vk.MEMORY_PROPERTY_HOST_VISIBLE_BIT .|. Vk.MEMORY_PROPERTY_HOST_COHERENT_BIT
        }
      allocate
  pure Output{buffer, mapped = allocation.mappedData, capacity, query}
  where
    capacity = (2 * fromIntegral width * fromIntegral height) `div` alignment * alignment

-- | Record the commands that have to run once, before any picture.
prepare :: (MonadIO m) => Encoder -> Vk.CommandBuffer -> m ()
prepare encoder commands = do
  Vk.cmdPipelineBarrier2 commands zero{Vk.imageMemoryBarriers = [SomeStruct toReferences]}
  Vk.cmdUseVideoCodingKHR commands begin Vk.VideoEndCodingInfoKHR{flags = zero}
    $ Vk.cmdControlVideoCodingKHR commands
    $ Vk.VideoCodingControlInfoKHR{next = (), flags = Vk.VIDEO_CODING_CONTROL_RESET_BIT_KHR .|. Vk.VIDEO_CODING_CONTROL_ENCODE_RATE_CONTROL_BIT_KHR}
      ::& constantQuality
        :& ()
  where
    begin =
      Vk.VideoBeginCodingInfoKHR
        { next = ()
        , flags = zero
        , videoSession = encoder.session
        , videoSessionParameters = encoder.parameters
        , referenceSlots = []
        }
    toReferences = layoutChange encoder.references H264.referenceSlots Vk.IMAGE_LAYOUT_UNDEFINED Vk.IMAGE_LAYOUT_VIDEO_ENCODE_DPB_KHR

constantQuality :: Vk.VideoEncodeRateControlInfoKHR
constantQuality =
  Vk.VideoEncodeRateControlInfoKHR
    { flags = zero
    , rateControlMode = Vk.VIDEO_ENCODE_RATE_CONTROL_MODE_DISABLED_BIT_KHR
    , layers = []
    , virtualBufferSizeInMs = 0
    , initialVirtualBufferSizeInMs = 0
    }

-- | Record the encoding of a picture from the slot's source, which is in @GENERAL@.
record :: (MonadIO m) => Encoder -> Slot -> Int -> Vk.CommandBuffer -> m ()
record encoder Slot{source, output} number commands = do
  Vk.cmdResetQueryPool commands encoder.queries output.query 1
  Vk.cmdPipelineBarrier2
    commands
    zero
      { Vk.memoryBarriers = [afterEncode Vk.PIPELINE_STAGE_2_VIDEO_ENCODE_BIT_KHR (Vk.ACCESS_2_VIDEO_ENCODE_READ_BIT_KHR .|. Vk.ACCESS_2_VIDEO_ENCODE_WRITE_BIT_KHR)]
      , Vk.imageMemoryBarriers = [SomeStruct (layoutChange source.image 1 Vk.IMAGE_LAYOUT_GENERAL Vk.IMAGE_LAYOUT_VIDEO_ENCODE_SRC_KHR)]
      }
  Vk.cmdUseVideoCodingKHR commands begin Vk.VideoEndCodingInfoKHR{flags = zero}
    $ Vk.cmdUseQuery commands encoder.queries output.query zero
    $ Vk.cmdEncodeVideoKHR commands
    $ Vk.VideoEncodeInfoKHR
      { next = ()
      , flags = zero
      , dstBuffer = output.buffer
      , dstBufferOffset = 0
      , dstBufferRange = output.capacity
      , srcPictureResource = resource encoder source.picture
      , setupReferenceSlot = Just (active encoder picture)
      , referenceSlots = V.fromList (active encoder <$> toList reference)
      , precedingExternallyEncodedBytes = 0
      }
      ::& Vk.VideoEncodeH264PictureInfoKHR
        { naluSliceEntries = [Vk.VideoEncodeH264NaluSliceInfoKHR{constantQp = encoder.quantizer, stdSliceHeader = H264.sliceHeader picture}]
        , stdPictureInfo = H264.pictureInfo picture reference
        , generatePrefixNalu = False
        }
        :& ()
  Vk.cmdPipelineBarrier2 commands zero{Vk.memoryBarriers = [afterEncode Vk.PIPELINE_STAGE_2_HOST_BIT Vk.ACCESS_2_HOST_READ_BIT]}
  where
    picture = H264.pictureAt encoder.keyInterval number
    reference = if picture.isKey then Nothing else Just (H264.pictureAt encoder.keyInterval (number - 1))
    begin =
      Vk.VideoBeginCodingInfoKHR
        { next = ()
        , flags = zero
        , videoSession = encoder.session
        , videoSessionParameters = encoder.parameters
        , referenceSlots = V.fromList (slotInfo encoder inactive picture : map (active encoder) (toList reference))
        }
        ::& constantQuality
          :& ()
    inactive = -1

active :: Encoder -> Picture -> SomeStruct Vk.VideoReferenceSlotInfoKHR
active encoder picture = slotInfo encoder picture.slot picture

slotInfo :: Encoder -> Int32 -> Picture -> SomeStruct Vk.VideoReferenceSlotInfoKHR
slotInfo encoder slotIndex picture =
  SomeStruct $
    Vk.VideoReferenceSlotInfoKHR
      { next = ()
      , slotIndex
      , pictureResource = Just (resource encoder (encoder.referenceViews V.! fromIntegral picture.slot))
      }
      ::& Vk.VideoEncodeH264DpbSlotInfoKHR{stdReferenceInfo = H264.referenceInfo picture}
        :& ()

resource :: Encoder -> Vk.ImageView -> Vk.VideoPictureResourceInfoKHR
resource encoder view =
  Vk.VideoPictureResourceInfoKHR
    { codedOffset = zero
    , codedExtent = encoder.coded
    , baseArrayLayer = 0
    , imageViewBinding = view
    }

afterEncode :: Vk.PipelineStageFlags2 -> Vk.AccessFlags2 -> Vk.MemoryBarrier2
afterEncode dstStageMask dstAccessMask =
  Vk.MemoryBarrier2
    { srcStageMask = Vk.PIPELINE_STAGE_2_VIDEO_ENCODE_BIT_KHR
    , srcAccessMask = Vk.ACCESS_2_VIDEO_ENCODE_WRITE_BIT_KHR
    , dstStageMask
    , dstAccessMask
    }

layoutChange :: Vk.Image -> Word32 -> Vk.ImageLayout -> Vk.ImageLayout -> Vk.ImageMemoryBarrier2 '[]
layoutChange image layers oldLayout newLayout =
  Vk.ImageMemoryBarrier2
    { next = ()
    , srcStageMask = Vk.PIPELINE_STAGE_2_VIDEO_ENCODE_BIT_KHR
    , srcAccessMask = zero
    , dstStageMask = Vk.PIPELINE_STAGE_2_VIDEO_ENCODE_BIT_KHR
    , dstAccessMask = Vk.ACCESS_2_VIDEO_ENCODE_READ_BIT_KHR .|. Vk.ACCESS_2_VIDEO_ENCODE_WRITE_BIT_KHR
    , oldLayout
    , newLayout
    , srcQueueFamilyIndex = Vk.QUEUE_FAMILY_IGNORED
    , dstQueueFamilyIndex = Vk.QUEUE_FAMILY_IGNORED
    , image
    , subresourceRange = Vk.ImageSubresourceRange Vk.IMAGE_ASPECT_COLOR_BIT 0 1 0 layers
    }

data Packet = Packet
  { isKey :: Bool
  , units :: [B.ByteString]
  -- ^ NAL units without start codes.
  }

-- | The picture encoded in the slot, once its commands are done.
fetch :: Encoder -> Slot -> Int -> IO Packet
fetch encoder Slot{output} number = do
  (offset, size) <- allocaArray 3 \results -> do
    _ <- Vk.getQueryPoolResults encoder.device encoder.queries output.query 1 resultSize (castPtr results) resultSize Vk.QUERY_RESULT_WITH_STATUS_BIT_KHR
    peekArray @Int32 3 results >>= \case
      [offset, size, status] | Vk.QueryResultStatusKHR status == Vk.QUERY_RESULT_STATUS_COMPLETE_KHR -> pure (offset, size)
      failed -> fail $ "a picture was not encoded, offset, size and status are " <> show failed
  bytes <- B.packCStringLen (output.mapped `plusPtr` fromIntegral offset, fromIntegral size)
  pure Packet{isKey = (H264.pictureAt encoder.keyInterval number).isKey, units = H264.splitUnits bytes}
  where
    resultSize :: (Num a) => a
    resultSize = 12
