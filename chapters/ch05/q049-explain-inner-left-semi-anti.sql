-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q49. Explain inner, left, semi, anti and cross joins with a lakehouse example. When do you add a broadcast hint?
-- Listing 1 of 1 for this question, as printed in the book.

-- Data quality: orphan orders
SELECT o.* FROM prod.silver.orders o
LEFT ANTI JOIN prod.silver.customers c ON o.customer_id = c.customer_id;

-- Force broadcast of a small dimension
SELECT /*+ BROADCAST(s) */ o.order_id, s.store_name
FROM prod.silver.orders o JOIN prod.silver.stores s ON o.store_id = s.store_id;
