CREATE OR REFRESH MATERIALIZED VIEW IDENTIFIER(:games_table) AS

SELECT
  -- Game
  game.id                                    AS game_id,
  game.season                                AS season,
  game.gameType                              AS game_type,
  CAST(game.gameDate AS DATE)                AS game_date,
  CAST(game.startTimeUTC AS TIMESTAMP)       AS start_time_utc,
  game.easternUTCOffset                      AS eastern_utc_offset,
  game.venueUTCOffset                        AS venue_utc_offset,
  game.venueTimezone                         AS venue_timezone,
  game.venue.`default`                       AS venue_name,
  game.neutralSite                           AS is_neutral_site,
  game.gameState                             AS game_state,
  game.gameScheduleState                     AS game_schedule_state,
  game.period                                AS period,
  game.periodDescriptor.number               AS period_number,
  game.periodDescriptor.periodType           AS period_type,
  game.periodDescriptor.maxRegulationPeriods AS max_regulation_periods,
  game.gameOutcome.lastPeriodType            AS last_period_type,
  game.gameOutcome.otPeriods                 AS ot_periods,
  game.clock.timeRemaining                   AS clock_time_remaining,
  game.clock.secondsRemaining                AS clock_seconds_remaining,
  game.clock.running                         AS is_clock_running,
  game.clock.inIntermission                  AS is_in_intermission,

  -- Away team — ID plus per-game facts only
  game.awayTeam.id                           AS away_team_id,
  game.awayTeam.score                        AS away_team_score,
  game.awayTeam.sog                          AS away_team_shots_on_goal,

  -- Home team — ID plus per-game facts only
  game.homeTeam.id                           AS home_team_id,
  game.homeTeam.score                        AS home_team_score,
  game.homeTeam.sog                          AS home_team_shots_on_goal,

  -- Links
  game.gameCenterLink                        AS game_center_link,
  game.threeMinRecap                         AS three_min_recap,
  game.threeMinRecapFr                       AS three_min_recap_fr,
  game.condensedGame                         AS condensed_game,
  game.condensedGameFr                       AS condensed_game_fr,

  -- Special event
  game.specialEvent.parentId                 AS special_event_parent_id,
  game.specialEvent.name.`default`           AS special_event_name,
  game.specialEvent.lightLogoUrl.`default`   AS special_event_logo_url,

  ingestion_timestamp
FROM latest_games;
