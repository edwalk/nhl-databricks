-- One row per goal, from the latest version of each game.
-- goals.sql and assists.sql both read it, so goal_id is defined only here.
CREATE TEMPORARY VIEW latest_goals AS

SELECT
  concat(game.id, '-', goal_index + 1) AS goal_id,
  game.id                              AS game_id,
  goal_index,
  goal,
  ingestion_timestamp
FROM latest_games
LATERAL VIEW posexplode(game.goals) g AS goal_index, goal;
