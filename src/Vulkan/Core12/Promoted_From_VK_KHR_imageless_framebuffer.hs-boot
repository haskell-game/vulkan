{-# language CPP #-}
-- No documentation found for Chapter "Promoted_From_VK_KHR_imageless_framebuffer"
module Vulkan.Core12.Promoted_From_VK_KHR_imageless_framebuffer  ( FramebufferAttachmentImageInfo
                                                                 , FramebufferAttachmentsCreateInfo
                                                                 , PhysicalDeviceImagelessFramebufferFeatures
                                                                 , RenderPassAttachmentBeginInfo
                                                                 ) where

import Vulkan.CStruct (FromCStruct)
import Vulkan.CStruct (ToCStruct)
import Data.Kind (Type)
import {-# SOURCE #-} Vulkan.CStruct.Extends (Chain)
import {-# SOURCE #-} Vulkan.CStruct.Extends (Extendss)
import {-# SOURCE #-} Vulkan.CStruct.Extends (PeekChain)
import {-# SOURCE #-} Vulkan.CStruct.Extends (PokeChain)
type role FramebufferAttachmentImageInfo nominal
data FramebufferAttachmentImageInfo (es :: [Type])

instance ( Extendss FramebufferAttachmentImageInfo es
         , PokeChain es ) => ToCStruct (FramebufferAttachmentImageInfo es)
instance Show (Chain es) => Show (FramebufferAttachmentImageInfo es)

instance ( Extendss FramebufferAttachmentImageInfo es
         , PeekChain es ) => FromCStruct (FramebufferAttachmentImageInfo es)


data FramebufferAttachmentsCreateInfo

instance ToCStruct FramebufferAttachmentsCreateInfo
instance Show FramebufferAttachmentsCreateInfo

instance FromCStruct FramebufferAttachmentsCreateInfo


data PhysicalDeviceImagelessFramebufferFeatures

instance ToCStruct PhysicalDeviceImagelessFramebufferFeatures
instance Show PhysicalDeviceImagelessFramebufferFeatures

instance FromCStruct PhysicalDeviceImagelessFramebufferFeatures


data RenderPassAttachmentBeginInfo

instance ToCStruct RenderPassAttachmentBeginInfo
instance Show RenderPassAttachmentBeginInfo

instance FromCStruct RenderPassAttachmentBeginInfo

