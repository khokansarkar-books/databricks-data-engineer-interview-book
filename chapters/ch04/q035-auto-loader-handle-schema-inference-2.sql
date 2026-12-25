-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q35. How does Auto Loader handle schema inference, schema evolution and the rescued data column?
-- Listing 2 of 2 for this question, as printed in the book.

SELECT count(*) AS rows_with_rescued_data
FROM prod.bronze.orders
WHERE _rescued_data IS NOT NULL
  AND _ingested_at >= current_date();
