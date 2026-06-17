SELECT
  MIN(Date) AS start_date,
  MAX(Date) AS end_date,
  MIN(Close) AS lowest_gold_price,
  MAX(Close) AS highest_gold_price,
  AVG(Close) AS average_gold_price,
  MAX(High) - MIN(Low) AS total_gold_range,
  AVG(Volume) AS average_gold_volume
FROM `commodity-market-platform.commodity_market_analytics.raw_gold_market_data`;