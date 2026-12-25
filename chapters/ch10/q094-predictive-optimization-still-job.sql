-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q94. What does predictive optimization do, and what is still your job?
-- Listing 1 of 1 for this question, as printed in the book.

-- Enable or disable per catalog, schema or table (inherits from the account by default)
ALTER CATALOG prod ENABLE PREDICTIVE OPTIMIZATION;
ALTER TABLE prod.sandbox.scratch DISABLE PREDICTIVE OPTIMIZATION;

-- What did it run, and what did it cost?
SELECT table_name, operation_type, operation_status, usage_quantity, start_time
FROM system.storage.predictive_optimization_operations_history
WHERE catalog_name = 'prod'
  AND start_time >= current_date() - INTERVAL 7 DAYS
ORDER BY start_time DESC;
