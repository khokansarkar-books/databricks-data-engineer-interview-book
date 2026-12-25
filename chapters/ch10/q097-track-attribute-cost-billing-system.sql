-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q97. How do you track and attribute cost with billing system tables and tags?
-- Listing 1 of 1 for this question, as printed in the book.

-- Monthly cost by team tag and product
SELECT date_trunc('MONTH', u.usage_date)          AS month,
       u.custom_tags['team']                      AS team,
       u.billing_origin_product                   AS product,
       ROUND(SUM(u.usage_quantity * p.pricing.default), 2) AS list_cost_usd
FROM system.billing.usage u
JOIN system.billing.list_prices p
  ON u.sku_name = p.sku_name
 AND u.usage_start_time >= p.price_start_time
 AND (p.price_end_time IS NULL OR u.usage_start_time < p.price_end_time)
WHERE u.usage_date >= add_months(current_date(), -3)
GROUP BY ALL
ORDER BY month DESC, list_cost_usd DESC;
