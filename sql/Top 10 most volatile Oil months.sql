SELECT
  EXTRACT(YEAR FROM Date) AS year,
  EXTRACT(MONTH FROM Date) AS month,
  MAX(High) - MIN(Low) AS oil_volatility
FROM `commodity-market-platform.commodity_market_analytics.raw_oil_market_data`
GROUP BY year, month
ORDER BY oil_volatility DESC
LIMIT 10;