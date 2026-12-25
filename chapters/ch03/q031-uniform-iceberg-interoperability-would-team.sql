-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q31. What is UniForm / Iceberg interoperability, and why would a team turn it on?
-- Listing 1 of 1 for this question, as printed in the book.

CREATE TABLE prod.gold.daily_revenue (
  order_date DATE, region STRING, revenue DECIMAL(18,2))
TBLPROPERTIES (
  'delta.enableIcebergCompatV2' = 'true',
  'delta.universalFormat.enabledFormats' = 'iceberg');
