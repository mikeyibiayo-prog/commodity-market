SELECT
  COUNTIF(Date IS NULL) AS missing_date,
  COUNTIF(Close IS NULL) AS missing_close_price
FROM `commodity-market-platform.commodity_market_analytics.raw_gold_market_data`;