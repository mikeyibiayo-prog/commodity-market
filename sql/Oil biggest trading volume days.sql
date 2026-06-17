SELECT
  Date,
  Price,
  Vol_,
  CASE
    WHEN Vol_ LIKE '%K' THEN SAFE_CAST(REPLACE(Vol_, 'K', '') AS FLOAT64) * 1000
    WHEN Vol_ LIKE '%M' THEN SAFE_CAST(REPLACE(Vol_, 'M', '') AS FLOAT64) * 1000000
    ELSE SAFE_CAST(Vol_ AS FLOAT64)
  END AS volume_number
FROM `commodity-market-platform.commodity_market_analytics.raw_oil_market_data`
ORDER BY volume_number DESC
LIMIT 10;