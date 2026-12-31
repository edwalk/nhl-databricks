CREATE OR REFRESH MATERIALIZED VIEW IDENTIFIER(:assists_table) AS

SELECT
  goal_id,
  game_id,
  assist_index + 1     AS assist_number,
  assist.playerId      AS player_id,
  assist.name.`default` AS player_name,
  assist.assistsToDate AS assists_to_date,
  ingestion_timestamp
FROM latest_goals
LATERAL VIEW posexplode(goal.assists) a AS assist_index, assist;
