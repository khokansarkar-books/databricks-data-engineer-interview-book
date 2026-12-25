-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q8. Walk me through the medallion architecture. Must it always be three layers?
-- Listing 1 of 1 for this question, as printed in the book.

-- Bronze: raw files, incremental
CREATE OR REFRESH STREAMING TABLE bronze_orders
AS SELECT *, _metadata.file_path AS source_file, current_timestamp() AS _ingested_at
FROM STREAM read_files('/Volumes/prod/raw/orders/', format => 'json');

-- Silver: typed, validated, deduplicated
CREATE OR REFRESH STREAMING TABLE silver_orders (
  CONSTRAINT valid_amount EXPECT (amount >= 0) ON VIOLATION DROP ROW
)
AS SELECT DISTINCT CAST(order_id AS BIGINT) AS order_id,
          CAST(amount AS DECIMAL(12,2))     AS amount,
          CAST(order_ts AS TIMESTAMP)       AS order_ts
FROM STREAM bronze_orders;

-- Gold: business aggregate
CREATE OR REFRESH MATERIALIZED VIEW gold_daily_revenue
AS SELECT date(order_ts) AS order_date, SUM(amount) AS revenue
FROM silver_orders GROUP BY ALL;
