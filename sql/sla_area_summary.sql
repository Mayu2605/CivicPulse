-- Area-wise SLA summary
-- Grain: one row per service area

WITH base AS (
    SELECT
        CASE
            WHEN UPPER(TRIM(SUBDIVISION)) IN
                 ('HINGNA', 'KAMPTEE', 'KAMPTI', 'BUTIBORI')
                 OR UPPER(TRIM(CONS_CAT)) = 'AG'
            THEN 'Rural'
            WHEN SUBDIVISION IS NULL OR TRIM(SUBDIVISION) = ''
            THEN 'Unallocated'
            ELSE 'Urban'
        END AS area,

        CASE
            WHEN UPPER(TRIM(SUBDIVISION)) IN
                 ('HINGNA', 'KAMPTEE', 'KAMPTI', 'BUTIBORI')
                 OR UPPER(TRIM(CONS_CAT)) = 'AG'
            THEN 24
            ELSE 4
        END AS standard_hours,

        EPOCH(
            TRY_CAST(CLOSED_AT AS TIMESTAMP) -
            TRY_CAST(LOGGED_AT AS TIMESTAMP)
        ) / 3600 AS hours_taken,

        CLOSED_AT
    FROM fact_dockets
)

SELECT
    area,
    COUNT(*) AS total_dockets,
    SUM(CASE WHEN CLOSED_AT IS NULL THEN 1 ELSE 0 END) AS pending,
    SUM(CASE
        WHEN CLOSED_AT IS NOT NULL
         AND hours_taken <= standard_hours
        THEN 1 ELSE 0
    END) AS met_standard,
    SUM(CASE
        WHEN CLOSED_AT IS NOT NULL
         AND hours_taken > standard_hours
        THEN 1 ELSE 0
    END) AS missed_standard
FROM base
GROUP BY area
ORDER BY area;
