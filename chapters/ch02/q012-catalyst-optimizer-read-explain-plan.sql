-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q12. What does the Catalyst optimizer do, and how do you read an EXPLAIN plan?
-- Listing 1 of 1 for this question, as printed in the book.

EXPLAIN FORMATTED
SELECT c.region, SUM(o.amount)
FROM prod.sales.orders o
JOIN prod.sales.customers c ON o.customer_id = c.customer_id
WHERE o.order_date >= '2026-10-01'
GROUP BY c.region;
