-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q86. What are system tables? Give three queries a data engineer runs on them.
-- Listing 1 of 3 for this question, as printed in the book.

SELECT usage_metadata.job_id, SUM(usage_quantity) AS dbus
FROM system.billing.usage
WHERE usage_date >= date_trunc('MONTH', current_date())
  AND usage_metadata.job_id IS NOT NULL
GROUP BY ALL ORDER BY dbus DESC LIMIT 10;
