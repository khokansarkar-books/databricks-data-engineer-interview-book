-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q41. How do you handle late, duplicate and malformed files?
-- Listing 1 of 1 for this question, as printed in the book.

-- Silver with quality rules and a quarantine table
CREATE OR REFRESH STREAMING TABLE prod.silver.orders (
  CONSTRAINT has_id     EXPECT (order_id IS NOT NULL)        ON VIOLATION DROP ROW,
  CONSTRAINT clean_row  EXPECT (_rescued_data IS NULL)
)
AS SELECT * FROM STREAM prod.bronze.orders;

CREATE OR REFRESH STREAMING TABLE prod.quarantine.orders
AS SELECT * FROM STREAM prod.bronze.orders
WHERE order_id IS NULL OR _rescued_data IS NOT NULL;
