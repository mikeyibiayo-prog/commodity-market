SELECT
  MIN(Date) AS earliest_date,
  MAX(Date) AS latest_date
FROM `commodity-market-platform.commodity_market_analytics.raw_gold_market_data`;