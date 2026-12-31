-- One row per game: the most recently ingested version of each.
-- Temporary, so it exists only inside the pipeline; shared by the silver MVs
-- that need one row per latest game.
CREATE TEMPORARY VIEW latest_games AS

WITH games AS (
  SELECT
    explode(games) AS game,
    ingestion_timestamp
  FROM IDENTIFIER(:source_table)
)

SELECT
  *
FROM games
QUALIFY ROW_NUMBER() OVER (PARTITION BY game.id ORDER BY ingestion_timestamp DESC) = 1;
