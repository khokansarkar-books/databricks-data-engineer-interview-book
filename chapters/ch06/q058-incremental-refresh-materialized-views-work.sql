-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q58. How does incremental refresh of materialized views work, and when does it fall back to a full recompute?
-- Listing 1 of 1 for this question, as printed in the book.

-- Help incremental refresh on source tables
ALTER TABLE prod.silver.transactions SET TBLPROPERTIES (
  delta.enableDeletionVectors = true,
  delta.enableRowTracking     = true,
  delta.enableChangeDataFeed  = true);

-- Which refresh type ran?
SELECT timestamp, details:planning_information AS plan
FROM event_log(TABLE(prod.gold.daily_revenue))
WHERE event_type = 'planning_information'
ORDER BY timestamp DESC LIMIT 5;
