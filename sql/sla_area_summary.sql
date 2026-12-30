-- Table: sla_area_summary
-- Grain: one row per service area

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

    COUNT(*) AS total_dockets,

    SUM(CASE
        WHEN UPPER(TRIM(SUBDIVISION)) IN
             ('HINGNA', 'KAMPTEE', 'KAMPTI', 'BUTIBORI')
             OR UPPER(TRIM(CONS_CAT)) = 'AG'
        THEN CASE
            WHEN EPOCH(
                TRY_CAST(CLOSED_AT AS TIMESTAMP) -
                TRY_CAST(LOGGED_AT AS TIMESTAMP)
            ) / 3600 <= 24 THEN 1 ELSE 0
        END
        ELSE CASE
            WHEN EPOCH(
                TRY_CAST(CLOSED_AT AS TIMESTAMP) -
                TRY_CAST(LOGGED_AT AS TIMESTAMP)
            ) / 3600 <= 4 THEN 1 ELSE 0
        END
    END) AS met_standard,

    SUM(CASE
        WHEN UPPER(TRIM(SUBDIVISION)) IN
             ('HINGNA', 'KAMPTEE', 'KAMPTI', 'BUTIBORI')
             OR UPPER(TRIM(CONS_CAT)) = 'AG'
        THEN CASE
            WHEN EPOCH(
                TRY_CAST(CLOSED_AT AS TIMESTAMP) -
                TRY_CAST(LOGGED_AT AS TIMESTAMP)
            ) / 3600 > 24 OR CLOSED_AT IS NULL THEN 1 ELSE 0
        END
        ELSE CASE
            WHEN EPOCH(
                TRY_CAST(CLOSED_AT AS TIMESTAMP) -
                TRY_CAST(LOGGED_AT AS TIMESTAMP)
            ) / 3600 > 4 OR CLOSED_AT IS NULL THEN 1 ELSE 0
        END
    END) AS missed_standard

FROM fact_dockets
GROUP BY area
ORDER BY area;
