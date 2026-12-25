SQL
-- Grain: One row per unique valid consumer docket.
CREATE OR REPLACE TABLE fact_dockets AS
SELECT DISTINCT
    DOCKET_NO,
    LOGGED_AT,
    CLOSED_AT,
    NATURE,
    SUBDIVISION,
    STATUS,
    MODE,
    CONSUMER_NAME,
    CONTACT,
    FEEDER,
    CONS_CAT
FROM dockets
WHERE DOCKET_NO IS NOT NULL
  AND UPPER(NATURE) <> 'TEST';
