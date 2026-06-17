SELECT
  COUNTIF(Date IS NULL) AS missing_date,
  COUNTIF(Price IS NULL) AS missing_price
FROM `commodity-market-platform.commodity_market_analytics.raw_oil_market_data`;