{-# LANGUAGE OverloadedStrings #-}

module MyLib (loadData, someFunc) where

import System.Random(mkStdGen)
import qualified DataFrame as D

import DataFrame (DataFrame)

import System.Directory (withCurrentDirectory, listDirectory)

loadData :: Int -> IO DataFrame
loadData n = withCurrentDirectory "nfl-stats/data/" $ do
    files <- take n <$> listDirectory "."
    csvs <- traverse D.readCsv files
    -- Trying to find the colums that are meaningful
    -- It seems like there's a lot of text columns that might need to
    -- be parsed out
    let columns = 
          -- Player Idenity 
          [ "fantasy_player_id"
          , "fantasy_player_name"
          -- Game Identity
          , "game_date"
          , "game_id"
          , "location"
          -- Play Outcome
          , "yards_gained"
          , "rushing_yards"
          , "receiving_yards"
          , "passing_yards"
          , "touchdown"
          , "first_down"
          --  Advanced Metrics
          , "epa"
          , "air_epa"
          , "yac_epa"
          , "wpa"
          , "xyac_epa"
          , "xyac_fd"
          , "xyac_mean_yardage"
          , "xyac_median_yardage"
          , "xyac_success"
          -- Game Context
          , "down"
          , "ydstogo"
          , "yardline_100"
          , "qtr"
          , "score_differential"
          , "posteam"
          , "defteam"
          , "weather"
          , "wind"
          , "no_huddle"
          , "shotgun"
          -- Team / Opponent
          , "home_team"
          , "away_team"
          , "vegas_wp"
          , "spread_line"
          ]
    let merged = foldMap (D.select columns) csvs
    pure $ D.sample (mkStdGen 42) 0.01 merged

someFunc :: IO ()
someFunc = putStrLn "someFunc"