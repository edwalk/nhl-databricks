CREATE OR REFRESH MATERIALIZED VIEW IDENTIFIER(:goals_table) AS

SELECT
  goal_id,
  game_id,
  t.team_id                               AS team_id,

  -- Goal
  goal_index + 1                             AS goal_number,
  goal.period                                AS goal_period,
  goal.periodDescriptor.periodType           AS goal_period_type,
  goal.timeInPeriod                          AS goal_time_in_period,
  goal.strength                              AS goal_strength,
  goal.goalModifier                          AS goal_modifier,
  goal.awayScore                             AS away_score_after_goal,
  goal.homeScore                             AS home_score_after_goal,
  goal.goalInGame                            AS goal_in_game,

  -- Scorer
  goal.playerId                              AS scorer_id,
  goal.name.`default`                        AS scorer_name,
  goal.firstName.`default`                   AS scorer_first_name,
  goal.lastName.`default`                    AS scorer_last_name,
  goal.goalsToDate                           AS scorer_goals_to_date,
  goal.mugshot                               AS scorer_mugshot,

  -- Goal clips
  goal.highlightClip                         AS highlight_clip_id,
  goal.highlightClipFr                       AS highlight_clip_id_fr,
  goal.highlightClipSharingUrl               AS highlight_clip_url,
  goal.highlightClipSharingUrlFr             AS highlight_clip_url_fr,
  goal.discreteClip                          AS discrete_clip_id,
  goal.discreteClipFr                        AS discrete_clip_id_fr,

  latest_goals.ingestion_timestamp
FROM latest_goals
JOIN IDENTIFIER(:teams_table) t ON goal.teamAbbrev = t.team_abbrev;
