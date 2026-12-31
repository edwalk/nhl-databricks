CREATE OR REFRESH MATERIALIZED VIEW IDENTIFIER(:game_broadcasts_table) AS

SELECT
  game.id                  AS game_id,
  broadcast.id             AS broadcast_id,
  broadcast.sequenceNumber AS sequence_number,
  ingestion_timestamp
FROM latest_games
LATERAL VIEW explode(game.tvBroadcasts) b AS broadcast;
