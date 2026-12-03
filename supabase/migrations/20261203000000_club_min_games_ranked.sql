-- Per-club minimum number of played matches before a player is ranked on the
-- Elo leaderboard. Players below the threshold are listed as provisional.
-- Default 3 preserves the previous hardcoded behaviour (ELO_MIN_GAMES_RANKED).
-- Writes are covered by the existing owner-only clubs_update policy.
ALTER TABLE clubs
    ADD COLUMN IF NOT EXISTS min_games_ranked INTEGER NOT NULL DEFAULT 3
    CHECK (min_games_ranked BETWEEN 0 AND 100);
