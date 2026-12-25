-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q45. Implement SCD Type 1 and Type 2 on Databricks. Which features help?
-- Listing 1 of 2 for this question, as printed in the book.

CREATE OR REFRESH STREAMING TABLE prod.silver.customers_history;

CREATE FLOW customers_scd2 AS AUTO CDC INTO prod.silver.customers_history
FROM STREAM(prod.bronze.customer_cdc)
KEYS (customer_id)
APPLY AS DELETE WHEN op = 'D'
SEQUENCE BY change_ts
COLUMNS * EXCEPT (op, _ingested_at)
STORED AS SCD TYPE 2
TRACK HISTORY ON (city, segment);   -- other columns change without a new version
