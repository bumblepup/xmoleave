module Main (main) where

import Graphics.X11.Xlib
import Graphics.X11.Xlib.Extras
import Foreign
import Foreign.C.Types
import Control.Monad
import XMonad.Prelude

main :: IO ()
main = do
  d <- openDisplay ""
  rw <- rootWindow d $ defaultScreen d
  a <- internAtom d "XMOLEAVE" False
  allocaXEvent $ \e -> do
    setEventType e clientMessage
    pokeByteOff e 32 rw
    pokeByteOff e 40 a
    pokeByteOff e 48 (16 :: CInt)
    sendEvent d rw False structureNotifyMask e
  sync d False

xmoleave :: Event -> X All
xmoleave (ClientMessageEvent _ _ _ _ _ typ _) = do
  a <- getAtom "XMOLEAVE"
  if typ /= a then return () else io (exitWith ExitSuccess)
  return $ All True
logoutHook _ = return $ All True
