-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q85. How does lineage work, and how do you use it for impact analysis?
-- Listing 1 of 1 for this question, as printed in the book.

-- Who reads prod.silver.customers.email? (last 90 days)
SELECT DISTINCT target_table_full_name, target_column_name,
       entity_type, entity_id, created_by
FROM system.access.column_lineage
WHERE source_table_full_name = 'prod.silver.customers'
  AND source_column_name = 'email'
  AND event_date >= current_date() - INTERVAL 90 DAYS;

-- Everything upstream of a gold table
SELECT DISTINCT source_table_full_name, entity_type
FROM system.access.table_lineage
WHERE target_table_full_name = 'prod.gold.daily_revenue';
