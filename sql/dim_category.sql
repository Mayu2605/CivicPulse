SQL
-- Grain: One row per distinct standardized consumer category.
CREATE OR REPLACE TABLE dim_category AS
SELECT DISTINCT
    CONS_CAT AS consumer_category
FROM dockets
WHERE CONS_CAT IS NOT NULL;
