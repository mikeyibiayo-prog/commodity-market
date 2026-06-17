SELECT
  EXTRACT(YEAR FROM Date) AS year,
  EXTRACT(MONTH FROM Date) AS month,
  MAX(High) - MIN(Low) AS gold_volatility
FROM `commodity-market-platform.commodity_market_analytics.raw_gold_market_data`
GROUP BY year, month
ORDER BY gold_volatility DESC
LIMIT 10;