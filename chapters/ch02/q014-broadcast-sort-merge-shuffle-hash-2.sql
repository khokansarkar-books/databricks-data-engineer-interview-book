-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q14. Broadcast, sort-merge and shuffle hash joins: when is each chosen?
-- Listing 2 of 2 for this question, as printed in the book.

SELECT /*+ SHUFFLE_HASH(c) */ *
FROM prod.sales.orders o JOIN prod.sales.customers c USING (customer_id);
