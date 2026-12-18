{-# LANGUAGE DataKinds #-}
{-# LANGUAGE FlexibleInstances #-}
{-# LANGUAGE GADTs #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE RankNTypes #-}

-- Typeclasses, GADTs, rank-n types, guards, do notation and comprehensions.
module Main (main, Palette(..), render) where

import Control.Monad (unless)
import Data.Foldable (traverse_)
import Data.List (intercalate)
import Data.Text (Text)

import qualified Data.Text as Text

data Mode = Dark | Light

data Token a where
    ColorToken :: Text -> Text -> Token Text
    NumberToken :: Text -> Int -> Token Int

tokenName :: Token Text -> Text
tokenName (ColorToken name _) = name

tokenValue :: Token Text -> Text
tokenValue (ColorToken _ value) = value

class Renderable a where
    render :: a -> Text

instance Renderable (Token Text) where
    render token = tokenName token <> ": " <> tokenValue token

instance Renderable (Token Int) where
    render (NumberToken name value) =
        name <> ": " <> Text.pack (show value)

newtype Palette = Palette { unPalette :: [Token Text] }
    deriving (Show)

describeMode :: Mode -> Text
describeMode mode = case mode of
    Dark -> "dark theme"
    Light -> "light theme"

validHex :: Text -> Bool
validHex value
    | Text.length value /= 7 = False
    | Text.head value /= '#' = False
    | otherwise = Text.all (`elem` ("0123456789abcdefABCDEF" :: String)) (Text.tail value)

withPalette :: (forall a. Show a => a -> Text) -> [Text]
withPalette renderValue =
    [renderValue ("accent" :: Text), renderValue (42 :: Int)]

main :: IO ()
main = do
    let tokens = [
        ColorToken "background" "#11131B",
        ColorToken "foreground" "#F8F8F2",
        ColorToken "accent" "#7DD3FC"
    ]

    selected = filter (validHex . tokenValue) tokens
    summary = intercalate ", " (map (Text.unpack . tokenName) selected)

    unless (null selected) $ do
        putStrLn (Text.unpack (describeMode Dark))
        traverse_ (putStrLn . Text.unpack . render) selected
        putStrLn summary
