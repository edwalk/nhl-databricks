CREATE OR REFRESH MATERIALIZED VIEW IDENTIFIER(:teams_table) AS

WITH all_teams AS (
  SELECT game.awayTeam AS team, ingestion_timestamp FROM latest_games
  UNION ALL
  SELECT game.homeTeam AS team, ingestion_timestamp FROM latest_games
)

SELECT
  team.id             AS team_id,
  team.name.`default` AS team_name,
  team.name.`fr`      AS team_name_fr,
  team.abbrev         AS team_abbrev,
  team.logo           AS team_logo_url,
  ingestion_timestamp
FROM all_teams
QUALIFY ROW_NUMBER() OVER (PARTITION BY team.id ORDER BY ingestion_timestamp DESC) = 1;
