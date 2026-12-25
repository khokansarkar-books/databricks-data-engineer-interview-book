-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q44. How do you deduplicate a streaming table vs a batch table?
-- Listing 1 of 2 for this question, as printed in the book.

CREATE OR REPLACE TABLE prod.silver.customers AS
SELECT * FROM prod.bronze.customers
QUALIFY ROW_NUMBER() OVER (PARTITION BY customer_id
                           ORDER BY updated_at DESC, _ingested_at DESC) = 1;
