{-| Plays the H.264 video of an MP4 file on a tiny TV set.

"Video.Mp4" and "Video.H264" read the file, "Video.Reel" plans what to decode and
when, and "Video.Decoder" decodes it with @vulkan-video@. "Tv" draws the result.

"Player" has all of that in one place. "Windowed" shows it, and can record what the
window shows. "Offline" makes a recording without the window.
-}
module Main where

import qualified Data.ByteString as B
import Data.List (isPrefixOf)
import System.Environment (getArgs)
import System.Exit (die)

import qualified Offline
import qualified Video.Mp4 as Mp4
import Video.Reel (Reel)
import qualified Video.Reel as Reel
import qualified Windowed

main :: IO ()
main =
  getArgs >>= \case
    [path] -> Windowed.play Nothing =<< load path
    [path, "--live", copy] | copy /= path -> Windowed.play (Just copy) =<< load path
    [path, copy] | copy /= path, not ("-" `isPrefixOf` copy) -> Offline.render copy =<< load path
    _ -> die "usage: vk-tv FILE.mp4 [[--live] RECORDING.mp4]"

load :: FilePath -> IO Reel
load path = do
  file <- B.readFile path
  either die pure (Mp4.parse file >>= Reel.fromMovie)
