{-# LANGUAGE OverloadedLists #-}
{-# LANGUAGE OverloadedRecordDot #-}

{-| Decodes the pictures of a 'Reel' on the GPU.

Some devices decode right into the reference image. Others need the output to be
a separate image.
-}
module Video.Decoder
  ( Decoder (..)
  , Target (..)
  , allocateDecoder
  , record
  ) where

import Control.Monad (forM_, unless, when)
import Control.Monad.IO.Class (MonadIO, liftIO)
import Control.Monad.Trans.Resource (ResourceT, allocate)
import Data.Bits ((.|.))
import qualified Data.ByteString as B
import qualified Data.ByteString.Unsafe as B
import Data.Foldable (toList)
import Data.Int (Int32)
import Data.Maybe (fromMaybe)
import Data.Vector (Vector)
import qualified Data.Vector as V
import Data.Word (Word32)
import Foreign.Marshal.Utils (copyBytes)
import Foreign.Ptr (Ptr, castPtr, plusPtr)
import Vulkan.CStruct.Extends (SomeStruct (..), pattern (:&), pattern (::&))
import qualified Vulkan.Core10 as Vk
import qualified Vulkan.Core13 as Vk
import Vulkan.Utils.Misc ((.&&.))
import qualified Vulkan.Video as Vk
import qualified Vulkan.Video.H264Decode as Std
import qualified Vulkan.Video.Utils.Session as Session
import Vulkan.Zero (zero)
import qualified VulkanMemoryAllocator as VMA

import Video.Reel (Picture (..), Reel (..), Reference (..), codedExtent)

data Decoder = Decoder
  { session :: Vk.VideoSessionKHR
  , parameters :: Vk.VideoSessionParametersKHR
  , extent :: Vk.Extent2D
  , bitstream :: Vk.Buffer
  , chunks :: Vector Chunk
  , output :: Target
  -- ^ Holds the picture of each slot, in the target's layout between decodes.
  , separateReferences :: Maybe Target
  }

-- | An image with one layer per slot.
data Target = Target
  { image :: Vk.Image
  , views :: Vector Vk.ImageView
  , layout :: Vk.ImageLayout
  }

-- | The slices of a picture in the bitstream buffer.
data Chunk = Chunk
  { offset :: Vk.DeviceSize
  , size :: Vk.DeviceSize
  , sliceOffsets :: Vector Word32
  }

type Profile = Vk.VideoProfileInfoKHR '[Vk.VideoDecodeH264ProfileInfoKHR]

allocateDecoder
  :: Vk.PhysicalDevice
  -> Vk.Device
  -> VMA.Allocator
  -> Word32
  -- ^ Decode queue family.
  -> Word32
  -- ^ Family of the queue that reads the output.
  -> Reel
  -> ResourceT IO Decoder
allocateDecoder physical device allocator decodeFamily drawFamily reel = do
  capabilities ::& decodeCapabilities :& _ :& () <-
    Vk.getPhysicalDeviceVideoCapabilitiesKHR @_ @'[Vk.VideoDecodeCapabilitiesKHR, Vk.VideoDecodeH264CapabilitiesKHR] physical profile
  let
    Vk.Extent2D width height = extent
    Vk.Extent2D maxWidth maxHeight = capabilities.maxCodedExtent
    alignment = max capabilities.minBitstreamBufferOffsetAlignment capabilities.minBitstreamBufferSizeAlignment
  unless (width <= maxWidth && height <= maxHeight && slots <= capabilities.maxDpbSlots) $
    fail "the video is too large for this device"

  (bitstream, chunks) <- allocateBitstream allocator profile alignment reel.pictures
  let
    target families usage layout = do
      (image, views) <- Session.allocatePictures device allocator (SomeStruct profile) extent slots families usage
      pure Target{image, views, layout}
    shared = [decodeFamily, drawFamily]
    outputUsage = Vk.IMAGE_USAGE_VIDEO_DECODE_DST_BIT_KHR .|. Vk.IMAGE_USAGE_SAMPLED_BIT
    referenceUsage = Vk.IMAGE_USAGE_VIDEO_DECODE_DPB_BIT_KHR
    canCoincide = decodeCapabilities.flags .&&. Vk.VIDEO_DECODE_CAPABILITY_DPB_AND_OUTPUT_COINCIDE_BIT_KHR
  (output, separateReferences) <-
    if canCoincide
      then (,Nothing) <$> target shared (outputUsage .|. referenceUsage) Vk.IMAGE_LAYOUT_VIDEO_DECODE_DPB_KHR
      else
        (,)
          <$> target shared outputUsage Vk.IMAGE_LAYOUT_VIDEO_DECODE_DST_KHR
          <*> (Just <$> target [decodeFamily] referenceUsage Vk.IMAGE_LAYOUT_VIDEO_DECODE_DPB_KHR)

  session <-
    Session.allocateSession
      device
      allocator
      Vk.VideoSessionCreateInfoKHR
        { next = ()
        , queueFamilyIndex = decodeFamily
        , flags = zero
        , videoProfile = SomeStruct profile
        , pictureFormat = Session.pictureFormat
        , maxCodedExtent = extent
        , referencePictureFormat = Session.pictureFormat
        , maxDpbSlots = slots
        , maxActiveReferencePictures = fromIntegral (maximum [length picture.references | picture <- reel.pictures])
        , stdHeaderVersion = capabilities.stdHeaderVersion
        }
  (_, parameters) <-
    Vk.withVideoSessionParametersKHR
      device
      ( Vk.VideoSessionParametersCreateInfoKHR{next = (), flags = zero, videoSessionParametersTemplate = Vk.NULL_HANDLE, videoSession = session}
          ::& Vk.VideoDecodeH264SessionParametersCreateInfoKHR
            { maxStdSPSCount = 1
            , maxStdPPSCount = fromIntegral (length reel.pictureSets)
            , parametersAddInfo =
                Just
                  Vk.VideoDecodeH264SessionParametersAddInfoKHR
                    { stdSPSs = [reel.sequenceSet]
                    , stdPPSs = V.fromList reel.pictureSets
                    }
            }
            :& ()
      )
      Nothing
      allocate
  pure Decoder{..}
  where
    extent = codedExtent reel
    slots = fromIntegral reel.slots
    profile =
      Vk.VideoProfileInfoKHR
        { next = ()
        , videoCodecOperation = Vk.VIDEO_CODEC_OPERATION_DECODE_H264_BIT_KHR
        , chromaSubsampling = Vk.VIDEO_CHROMA_SUBSAMPLING_420_BIT_KHR
        , lumaBitDepth = Vk.VIDEO_COMPONENT_BIT_DEPTH_8_BIT_KHR
        , chromaBitDepth = Vk.VIDEO_COMPONENT_BIT_DEPTH_8_BIT_KHR
        }
        ::& Vk.VideoDecodeH264ProfileInfoKHR
          { stdProfileIdc = reel.sequenceSet.profile_idc
          , pictureLayout = Vk.VIDEO_DECODE_H264_PICTURE_LAYOUT_PROGRESSIVE_KHR
          }
          :& ()

allocateBitstream
  :: VMA.Allocator
  -> Profile
  -> Vk.DeviceSize
  -- ^ Alignment of each chunk.
  -> [Picture]
  -> ResourceT IO (Vk.Buffer, Vector Chunk)
allocateBitstream allocator profile alignment pictures = do
  (_, (buffer, _, allocation)) <-
    VMA.withBuffer
      allocator
      ( zero{Vk.size = last offsets, Vk.usage = Vk.BUFFER_USAGE_VIDEO_DECODE_SRC_BIT_KHR}
          ::& Vk.VideoProfileListInfoKHR{profiles = [SomeStruct profile]}
            :& ()
      )
      zero
        { VMA.flags = VMA.ALLOCATION_CREATE_MAPPED_BIT
        , VMA.usage = VMA.MEMORY_USAGE_CPU_TO_GPU
        , VMA.requiredFlags = Vk.MEMORY_PROPERTY_HOST_VISIBLE_BIT .|. Vk.MEMORY_PROPERTY_HOST_COHERENT_BIT
        }
      allocate
  liftIO $ forM_ (zip offsets coded) \(offset, bytes) ->
    writeBytes (allocation.mappedData `plusPtr` fromIntegral offset) bytes
  pure (buffer, V.fromList (zipWith3 chunk offsets sizes pictures))
  where
    startCode = "\0\0\1"
    coded = [B.concat [startCode <> slice | slice <- picture.slices] | picture <- pictures]
    sizes = map (aligned . fromIntegral . B.length) coded
    offsets = scanl (+) 0 sizes
    aligned size = (size + alignment - 1) `div` alignment * alignment
    chunk offset size picture =
      Chunk
        { offset
        , size
        , sliceOffsets =
            V.fromList . init $ scanl (+) 0 [fromIntegral (B.length startCode + B.length slice) | slice <- picture.slices]
        }

writeBytes :: Ptr () -> B.ByteString -> IO ()
writeBytes to bytes = B.unsafeUseAsCStringLen bytes \(from, size) -> copyBytes to (castPtr from) size

{- | Record the decoding of a picture.

Use a command buffer for each. Some devices only decode the first picture of a
command buffer properly (seen with RADV on Raphael).
-}
record :: (MonadIO m) => Decoder -> Picture -> Vk.CommandBuffer -> m ()
record decoder picture commands = do
  Vk.cmdPipelineBarrier2 commands (prepare decoder picture.self.slot)
  Vk.cmdUseVideoCodingKHR commands begin Vk.VideoEndCodingInfoKHR{flags = zero} do
    when (picture.index == 0) $
      Vk.cmdControlVideoCodingKHR commands Vk.VideoCodingControlInfoKHR{next = (), flags = Vk.VIDEO_CODING_CONTROL_RESET_BIT_KHR}
    Vk.cmdDecodeVideoKHR commands $
      Vk.VideoDecodeInfoKHR
        { next = ()
        , flags = zero
        , srcBuffer = decoder.bitstream
        , srcBufferOffset = offset
        , srcBufferRange = size
        , dstPictureResource = resource decoder decoder.output picture.self.slot
        , setupReferenceSlot = Just (active decoder picture.self)
        , referenceSlots = references
        }
        ::& Vk.VideoDecodeH264PictureInfoKHR{stdPictureInfo = picture.info, sliceOffsets}
          :& ()
  where
    Chunk{offset, size, sliceOffsets} = decoder.chunks V.! picture.index
    references = V.fromList (map (active decoder) picture.references)
    begin =
      Vk.VideoBeginCodingInfoKHR
        { next = ()
        , flags = zero
        , videoSession = decoder.session
        , videoSessionParameters = decoder.parameters
        , referenceSlots = V.cons (slotInfo decoder inactive picture.self) references
        }
    inactive = -1

active :: Decoder -> Reference -> SomeStruct Vk.VideoReferenceSlotInfoKHR
active decoder reference = slotInfo decoder (fromIntegral reference.slot) reference

slotInfo :: Decoder -> Int32 -> Reference -> SomeStruct Vk.VideoReferenceSlotInfoKHR
slotInfo decoder slotIndex reference =
  SomeStruct $
    Vk.VideoReferenceSlotInfoKHR
      { next = ()
      , slotIndex
      , pictureResource = Just (resource decoder (referenceTarget decoder) reference.slot)
      }
      ::& Vk.VideoDecodeH264DpbSlotInfoKHR
        { stdReferenceInfo =
            Std.StdVideoDecodeH264ReferenceInfo
              { flags = zero
              , frameNum = fromIntegral reference.frameNum
              , picOrderCnt = reference.order
              }
        }
        :& ()

referenceTarget :: Decoder -> Target
referenceTarget decoder = fromMaybe decoder.output decoder.separateReferences

resource :: Decoder -> Target -> Int -> Vk.VideoPictureResourceInfoKHR
resource decoder target slot =
  Vk.VideoPictureResourceInfoKHR
    { codedOffset = zero
    , codedExtent = decoder.extent
    , baseArrayLayer = 0
    , imageViewBinding = target.views V.! slot
    }

-- | Discard the old picture of the slot, and make the references readable.
prepare :: Decoder -> Int -> Vk.DependencyInfo '[]
prepare decoder slot =
  zero
    { Vk.memoryBarriers =
        [ Vk.MemoryBarrier2
            { srcStageMask = Vk.PIPELINE_STAGE_2_VIDEO_DECODE_BIT_KHR
            , srcAccessMask = Vk.ACCESS_2_VIDEO_DECODE_WRITE_BIT_KHR
            , dstStageMask = Vk.PIPELINE_STAGE_2_VIDEO_DECODE_BIT_KHR
            , dstAccessMask = Vk.ACCESS_2_VIDEO_DECODE_READ_BIT_KHR
            }
        ]
    , Vk.imageMemoryBarriers = V.fromList (map discard (decoder.output : toList decoder.separateReferences))
    }
  where
    discard target =
      SomeStruct
        Vk.ImageMemoryBarrier2
          { next = ()
          , srcStageMask = Vk.PIPELINE_STAGE_2_VIDEO_DECODE_BIT_KHR
          , srcAccessMask = Vk.ACCESS_2_VIDEO_DECODE_WRITE_BIT_KHR
          , dstStageMask = Vk.PIPELINE_STAGE_2_VIDEO_DECODE_BIT_KHR
          , dstAccessMask = Vk.ACCESS_2_VIDEO_DECODE_READ_BIT_KHR .|. Vk.ACCESS_2_VIDEO_DECODE_WRITE_BIT_KHR
          , oldLayout = Vk.IMAGE_LAYOUT_UNDEFINED
          , newLayout = target.layout
          , srcQueueFamilyIndex = Vk.QUEUE_FAMILY_IGNORED
          , dstQueueFamilyIndex = Vk.QUEUE_FAMILY_IGNORED
          , image = target.image
          , subresourceRange = Vk.ImageSubresourceRange Vk.IMAGE_ASPECT_COLOR_BIT 0 1 (fromIntegral slot) 1
          }
