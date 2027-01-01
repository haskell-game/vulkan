{-# LANGUAGE OverloadedLists #-}
{-# LANGUAGE OverloadedRecordDot #-}

-- | Encodes H.264 on the GPU, with the quality held constant.
module Recording.Encoder
  ( Encoder (..)
  , Source (..)
  , allocateEncoder
  , prepare
  , record
  , fetch
  ) where

import Control.Monad (unless)
import Control.Monad.IO.Class (MonadIO)
import Control.Monad.Trans.Resource (ResourceT, allocate)
import Data.Bits ((.|.))
import qualified Data.ByteString as B
import Data.Foldable (toList)
import Data.Int (Int32)
import Data.Vector (Vector)
import qualified Data.Vector as V
import Data.Word (Word32)
import Foreign.Marshal.Array (allocaArray, peekArray)
import Foreign.Ptr (Ptr, castPtr, plusPtr)
import qualified Video
import Vulkan.CStruct.Extends (SomeStruct (..), pattern (:&), pattern (::&))
import qualified Vulkan.Core10 as Vk
import qualified Vulkan.Core11 as Vk
import qualified Vulkan.Core13 as Vk
import Vulkan.Utils.Misc ((.&&.))
import qualified Vulkan.Video as Vk
import qualified Vulkan.Video.H264 as Std
import Vulkan.Zero (zero)
import qualified VulkanMemoryAllocator as AllocationCreateInfo (AllocationCreateInfo (..))
import qualified VulkanMemoryAllocator as VMA

import PingPong (PingPong, Slot)
import qualified PingPong
import Recording.H264 (Picture (..))
import qualified Recording.H264 as H264

data Encoder = Encoder
  { session :: Vk.VideoSessionKHR
  , parameters :: Vk.VideoSessionParametersKHR
  , headers :: [B.ByteString]
  -- ^ The sequence and picture parameter sets as NAL units.
  , coded :: Vk.Extent2D
  , references :: Vk.Image
  , referenceViews :: Vector Vk.ImageView
  , sources :: PingPong Source
  , outputs :: PingPong Output
  , queries :: Vk.QueryPool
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

allocateEncoder :: Vk.PhysicalDevice -> Vk.Device -> VMA.Allocator -> Word32 -> Word32 -> Vk.Extent2D -> ResourceT IO Encoder
allocateEncoder physical device allocator videoFamily drawFamily extent = do
  capabilities ::& _ :& h264 :& () <-
    Vk.getPhysicalDeviceVideoCapabilitiesKHR @_ @'[Vk.VideoEncodeCapabilitiesKHR, Vk.VideoEncodeH264CapabilitiesKHR] physical profile
  let Vk.Extent2D maxWidth maxHeight = capabilities.maxCodedExtent
  unless (coded.width <= maxWidth && coded.height <= maxHeight) $
    fail "the picture is too large for this encoder"

  session <-
    Video.allocateSession
      device
      allocator
      Vk.VideoSessionCreateInfoKHR
        { next = ()
        , queueFamilyIndex = videoFamily
        , flags = zero
        , videoProfile = SomeStruct profile
        , pictureFormat = Video.pictureFormat
        , maxCodedExtent = coded
        , referencePictureFormat = Video.pictureFormat
        , maxDpbSlots = H264.referenceSlots
        , maxActiveReferencePictures = 1
        , stdHeaderVersion = capabilities.stdHeaderVersion
        }
  (_, parameters) <- Vk.withVideoSessionParametersKHR device (parametersInfo session (canTransform8x8 h264)) Nothing allocate
  headers <- H264.splitUnits <$> encodedParameters device parameters

  (references, referenceViews) <-
    Video.allocatePictures device allocator (SomeStruct profile) coded H264.referenceSlots [] Vk.IMAGE_USAGE_VIDEO_ENCODE_DPB_BIT_KHR
  sources <- PingPong.twice $ allocateSource device allocator [videoFamily, drawFamily] coded
  let alignment = capabilities.minBitstreamBufferSizeAlignment
  outputs <- traverse (allocateOutput allocator alignment coded) queryIndices
  (_, queries) <- Vk.withQueryPool device queryPoolInfo Nothing allocate
  pure Encoder{..}
  where
    coded = H264.codedExtent extent
    queryIndices = PingPong.PingPong 0 1
    canTransform8x8 h264 = h264.stdSyntaxFlags .&&. Vk.VIDEO_ENCODE_H264_STD_TRANSFORM_8X8_MODE_FLAG_SET_BIT_KHR
    parametersInfo session transform8x8 =
      Vk.VideoSessionParametersCreateInfoKHR{next = (), flags = zero, videoSessionParametersTemplate = Vk.NULL_HANDLE, videoSession = session}
        ::& Vk.VideoEncodeH264SessionParametersCreateInfoKHR
          { maxStdSPSCount = 1
          , maxStdPPSCount = 1
          , parametersAddInfo =
              Just
                Vk.VideoEncodeH264SessionParametersAddInfoKHR
                  { stdSPSCount = 1
                  , stdPPSCount = 1
                  , stdSPSs = [H264.sequenceSet extent]
                  , stdPPSs = [H264.pictureSet transform8x8]
                  }
          }
          :& ()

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
  zero{Vk.queryType = Vk.QUERY_TYPE_VIDEO_ENCODE_FEEDBACK_KHR, Vk.queryCount = 2}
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

allocateSource :: Vk.Device -> VMA.Allocator -> Vector Word32 -> Vk.Extent2D -> ResourceT IO Source
allocateSource device allocator families (Vk.Extent2D width height) = do
  (_, (image, _, _)) <-
    VMA.withImage
      allocator
      ( zero
          { Vk.flags = Vk.IMAGE_CREATE_MUTABLE_FORMAT_BIT .|. Vk.IMAGE_CREATE_EXTENDED_USAGE_BIT
          , Vk.imageType = Vk.IMAGE_TYPE_2D
          , Vk.format = Video.pictureFormat
          , Vk.extent = Vk.Extent3D width height 1
          , Vk.mipLevels = 1
          , Vk.arrayLayers = 1
          , Vk.samples = Vk.SAMPLE_COUNT_1_BIT
          , Vk.tiling = Vk.IMAGE_TILING_OPTIMAL
          , Vk.usage = Vk.IMAGE_USAGE_VIDEO_ENCODE_SRC_BIT_KHR .|. Vk.IMAGE_USAGE_STORAGE_BIT
          , Vk.sharingMode = Vk.SHARING_MODE_CONCURRENT
          , Vk.queueFamilyIndices = families
          , Vk.initialLayout = Vk.IMAGE_LAYOUT_UNDEFINED
          }
          ::& Vk.VideoProfileListInfoKHR{profiles = [SomeStruct profile]}
            :& ()
      )
      zero{AllocationCreateInfo.usage = VMA.MEMORY_USAGE_GPU_ONLY}
      allocate
  let view format aspect usage =
        snd <$> Vk.withImageView device (viewInfo image format aspect ::& Vk.ImageViewUsageCreateInfo{usage} :& ()) Nothing allocate
  picture <- view Video.pictureFormat Vk.IMAGE_ASPECT_COLOR_BIT Vk.IMAGE_USAGE_VIDEO_ENCODE_SRC_BIT_KHR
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

allocateOutput :: VMA.Allocator -> Vk.DeviceSize -> Vk.Extent2D -> Word32 -> ResourceT IO Output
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
record encoder slot number commands = do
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
        { naluSliceEntries = [Vk.VideoEncodeH264NaluSliceInfoKHR{constantQp = quality, stdSliceHeader = H264.sliceHeader picture}]
        , stdPictureInfo = H264.pictureInfo picture reference
        , generatePrefixNalu = False
        }
        :& ()
  Vk.cmdPipelineBarrier2 commands zero{Vk.memoryBarriers = [afterEncode Vk.PIPELINE_STAGE_2_HOST_BIT Vk.ACCESS_2_HOST_READ_BIT]}
  where
    source = PingPong.current slot encoder.sources
    output = PingPong.current slot encoder.outputs
    picture = H264.pictureAt number
    reference = if picture.isKey then Nothing else Just (H264.pictureAt (number - 1))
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

-- | The quantizer, from 0 for the best quality to 51 for the smallest file.
quality :: Int32
quality = 28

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

-- | The encoded picture of the slot, once its commands are done.
fetch :: Vk.Device -> Encoder -> Slot -> IO B.ByteString
fetch device encoder slot = do
  [offset, size, status] <- allocaArray 3 \results -> do
    _ <- Vk.getQueryPoolResults device encoder.queries output.query 1 resultSize (castPtr results) resultSize Vk.QUERY_RESULT_WITH_STATUS_BIT_KHR
    peekArray @Int32 3 results
  unless (status == complete) . fail $ "a picture was not encoded, status " <> show status
  B.packCStringLen (output.mapped `plusPtr` fromIntegral offset, fromIntegral size)
  where
    output = PingPong.current slot encoder.outputs
    resultSize :: (Num a) => a
    resultSize = 12
    Vk.QueryResultStatusKHR complete = Vk.QUERY_RESULT_STATUS_COMPLETE_KHR
