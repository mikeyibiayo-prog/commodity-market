SELECT
  EXTRACT(YEAR FROM Date) AS year,
  EXTRACT(MONTH FROM Date) AS month,
  AVG(Close) AS avg_gold_price,
  MAX(High) AS highest_gold_price,
  MIN(Low) AS lowest_gold_price,
  MAX(High) - MIN(Low) AS gold_volatility,
  AVG(Volume) AS avg_gold_volume
FROM `commodity-market-platform.commodity_market_analytics.raw_gold_market_data`
GROUP BY year, month
ORDER BY year, month;