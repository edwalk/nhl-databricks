CREATE OR REFRESH MATERIALIZED VIEW IDENTIFIER(:broadcasts_table) AS

WITH exploded AS (
  SELECT broadcast, ingestion_timestamp
  FROM latest_games
  LATERAL VIEW explode(game.tvBroadcasts) b AS broadcast
)

SELECT
  broadcast.id             AS broadcast_id,
  broadcast.network        AS network,
  broadcast.market         AS market,
  broadcast.countryCode    AS country_code,
  broadcast.languageCode   AS language_code,
  broadcast.parentId       AS parent_broadcast_id,
  broadcast.logoUrls.light AS logo_url_light,
  broadcast.logoUrls.dark  AS logo_url_dark,
  ingestion_timestamp
FROM exploded
QUALIFY ROW_NUMBER() OVER (PARTITION BY broadcast.id ORDER BY ingestion_timestamp DESC) = 1;
