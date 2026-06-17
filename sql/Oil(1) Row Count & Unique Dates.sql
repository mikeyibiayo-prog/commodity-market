SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT Date) AS unique_dates
FROM `commodity-market-platform.commodity_market_analytics.raw_oil_market_data`;