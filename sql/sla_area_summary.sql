SQL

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

    SUM(CASE WHEN CLOSED_AT IS NULL THEN 1 ELSE 0 END) AS pending,

    SUM(CASE
        WHEN CLOSED_AT IS NOT NULL
         AND (
            (UPPER(TRIM(SUBDIVISION)) IN
             ('HINGNA', 'KAMPTEE', 'KAMPTI', 'BUTIBORI')
             OR UPPER(TRIM(CONS_CAT)) = 'AG')
            AND EPOCH(TRY_CAST(CLOSED_AT AS TIMESTAMP) -
                      TRY_CAST(LOGGED_AT AS TIMESTAMP)) / 3600 <= 24
         OR
            (UPPER(TRIM(SUBDIVISION)) NOT IN
             ('HINGNA', 'KAMPTEE', 'KAMPTI', 'BUTIBORI')
             AND UPPER(TRIM(CONS_CAT)) <> 'AG'
             AND EPOCH(TRY_CAST(CLOSED_AT AS TIMESTAMP) -
                       TRY_CAST(LOGGED_AT AS TIMESTAMP)) / 3600 <= 4
         )
        THEN 1 ELSE 0
    END) AS met_standard,

    SUM(CASE
        WHEN CLOSED_AT IS NOT NULL
         AND (
            (UPPER(TRIM(SUBDIVISION)) IN
             ('HINGNA', 'KAMPTEE', 'KAMPTI', 'BUTIBORI')
             OR UPPER(TRIM(CONS_CAT)) = 'AG')
            AND EPOCH(TRY_CAST(CLOSED_AT AS TIMESTAMP) -
                      TRY_CAST(LOGGED_AT AS TIMESTAMP)) / 3600 > 24
         OR
            (UPPER(TRIM(SUBDIVISION)) NOT IN
             ('HINGNA', 'KAMPTEE', 'KAMPTI', 'BUTIBORI')
             AND UPPER(TRIM(CONS_CAT)) <> 'AG'
             AND EPOCH(TRY_CAST(CLOSED_AT AS TIMESTAMP) -
                       TRY_CAST(LOGGED_AT AS TIMESTAMP)) / 3600 > 4
         )
        THEN 1 ELSE 0
    END) AS missed_standard

FROM fact_dockets
GROUP BY area
ORDER BY area;
