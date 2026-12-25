-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q4. How is Databricks billed (DBUs), and what drives the cost of a data engineering workload?
-- Listing 1 of 1 for this question, as printed in the book.

SELECT
  u.usage_metadata.job_id            AS job_id,
  u.sku_name,
  SUM(u.usage_quantity)              AS dbus,
  SUM(u.usage_quantity * p.pricing.default) AS list_cost_usd
FROM system.billing.usage u
JOIN system.billing.list_prices p
  ON  u.sku_name = p.sku_name
  AND u.usage_start_time >= p.price_start_time
  AND (p.price_end_time IS NULL OR u.usage_start_time < p.price_end_time)
WHERE u.usage_date >= current_date() - INTERVAL 30 DAYS
  AND u.usage_metadata.job_id IS NOT NULL
GROUP BY ALL
ORDER BY list_cost_usd DESC
LIMIT 20;
