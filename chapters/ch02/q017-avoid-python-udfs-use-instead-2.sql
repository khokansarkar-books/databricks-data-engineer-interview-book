-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q17. Why avoid Python UDFs, and what do you use instead?
-- Listing 2 of 2 for this question, as printed in the book.

CREATE OR REPLACE FUNCTION prod.finance.order_tier(amount DECIMAL(12,2))
RETURNS STRING
RETURN CASE WHEN amount > 1000 THEN 'high' ELSE 'low' END;

SELECT order_id, prod.finance.order_tier(amount) FROM prod.sales.orders;
