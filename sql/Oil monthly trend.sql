SELECT
  EXTRACT(YEAR FROM Date) AS year,
  EXTRACT(MONTH FROM Date) AS month,
  AVG(Price) AS avg_oil_price,
  MAX(High) AS highest_oil_price,
  MIN(Low) AS lowest_oil_price,
  MAX(High) - MIN(Low) AS oil_volatility,

  AVG(
    CASE
      WHEN Vol_ = '-' THEN NULL
      WHEN Vol_ LIKE '%K' THEN SAFE_CAST(REPLACE(Vol_, 'K', '') AS FLOAT64) * 1000
      WHEN Vol_ LIKE '%M' THEN SAFE_CAST(REPLACE(Vol_, 'M', '') AS FLOAT64) * 1000000
      ELSE SAFE_CAST(Vol_ AS FLOAT64)
    END
  ) AS avg_oil_volume

FROM `commodity-market-platform.commodity_market_analytics.raw_oil_market_data`
GROUP BY year, month
ORDER BY year, month;