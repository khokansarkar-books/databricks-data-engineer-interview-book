-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q91. How do you spot skew, spill and heavy shuffle in the Spark UI?
-- Listing 1 of 1 for this question, as printed in the book.

-- On SQL warehouses or serverless, find the heaviest recent queries
SELECT statement_id, executed_by, total_duration_ms,
       read_bytes, spilled_local_bytes, shuffle_read_bytes
FROM system.query.history
WHERE start_time >= current_date() - INTERVAL 1 DAY
ORDER BY total_duration_ms DESC LIMIT 20;
