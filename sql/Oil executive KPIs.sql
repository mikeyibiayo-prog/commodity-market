SELECT
  MIN(Date) AS start_date,
  MAX(Date) AS end_date,
  MIN(Price) AS lowest_oil_price,
  MAX(Price) AS highest_oil_price,
  AVG(Price) AS average_oil_price,
  MAX(High) - MIN(Low) AS total_oil_range,

  AVG(
    CASE
      WHEN Vol_ LIKE '%K' THEN SAFE_CAST(REPLACE(Vol_, 'K', '') AS FLOAT64) * 1000
      WHEN Vol_ LIKE '%M' THEN SAFE_CAST(REPLACE(Vol_, 'M', '') AS FLOAT64) * 1000000
      ELSE SAFE_CAST(Vol_ AS FLOAT64)
    END
  ) AS average_oil_volume

FROM `commodity-market-platform.commodity_market_analytics.raw_oil_market_data`;