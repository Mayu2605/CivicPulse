SQL
-- Grain: One row per calendar date and subdivision.
CREATE OR REPLACE TABLE daily_summary AS
SELECT
    CAST(LOGGED_AT AS DATE) AS docket_date,
    SUBDIVISION,
    COUNT(*) AS total_dockets
FROM fact_dockets
GROUP BY
    CAST(LOGGED_AT AS DATE),
    SUBDIVISION;
