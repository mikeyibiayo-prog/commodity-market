CREATE OR REPLACE TABLE
`commodity-market-platform.commodity_market_analytics.commodity_dashboard_table` AS

WITH gold_kpi AS (
  SELECT
    'Gold' AS commodity,
    MIN(Date) AS start_date,
    MAX(Date) AS end_date,
    MIN(Close) AS lowest_price,
    MAX(Close) AS highest_price,
    AVG(Close) AS average_price,
    MAX(High) - MIN(Low) AS total_price_range,
    AVG(Volume) AS average_volume
  FROM `commodity-market-platform.commodity_market_analytics.raw_gold_market_data`
),

oil_kpi AS (
  SELECT
    'Oil' AS commodity,
    MIN(Date) AS start_date,
    MAX(Date) AS end_date,
    MIN(Price) AS lowest_price,
    MAX(Price) AS highest_price,
    AVG(Price) AS average_price,
    MAX(High) - MIN(Low) AS total_price_range,
    AVG(
      CASE
        WHEN Vol_ = '-' THEN NULL
        WHEN Vol_ LIKE '%K' THEN SAFE_CAST(REPLACE(Vol_, 'K', '') AS FLOAT64) * 1000
        WHEN Vol_ LIKE '%M' THEN SAFE_CAST(REPLACE(Vol_, 'M', '') AS FLOAT64) * 1000000
        ELSE SAFE_CAST(Vol_ AS FLOAT64)
      END
    ) AS average_volume
  FROM `commodity-market-platform.commodity_market_analytics.raw_oil_market_data`
)

SELECT * FROM gold_kpi
UNION ALL
SELECT * FROM oil_kpi;