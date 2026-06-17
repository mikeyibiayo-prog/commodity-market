SELECT
  Date,
  Close,
  Volume
FROM `commodity-market-platform.commodity_market_analytics.raw_gold_market_data`
ORDER BY Volume DESC
LIMIT 10;