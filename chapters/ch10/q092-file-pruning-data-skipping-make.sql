-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q92. What are file pruning and data skipping, and how do you make queries benefit?
-- Listing 1 of 1 for this question, as printed in the book.

-- Bad: function on the column hides the range
SELECT * FROM prod.sales.orders WHERE year(order_ts) = 2026 AND month(order_ts) = 11;

-- Good: a range on the column itself
SELECT * FROM prod.sales.orders
WHERE order_ts >= '2026-11-01' AND order_ts < '2026-12-01';
