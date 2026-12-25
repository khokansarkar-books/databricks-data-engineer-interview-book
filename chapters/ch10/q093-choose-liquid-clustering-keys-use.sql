-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q93. How do you choose liquid clustering keys, and when do you use automatic liquid clustering?
-- Listing 1 of 1 for this question, as printed in the book.

-- Find which columns heavy queries filter on (one practical approach)
SELECT statement_text, read_bytes, total_duration_ms
FROM system.query.history
WHERE statement_text ILIKE '%prod.sales.orders%'
  AND start_time >= current_date() - INTERVAL 14 DAYS
ORDER BY read_bytes DESC LIMIT 50;

-- Set keys manually
ALTER TABLE prod.sales.orders CLUSTER BY (order_date, customer_id);
OPTIMIZE prod.sales.orders;            -- cluster new and unclustered data

-- Or let Databricks choose and evolve them
ALTER TABLE prod.sales.orders CLUSTER BY AUTO;
