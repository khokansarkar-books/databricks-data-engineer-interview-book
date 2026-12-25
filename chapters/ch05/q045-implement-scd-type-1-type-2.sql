-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q45. Implement SCD Type 1 and Type 2 on Databricks. Which features help?
-- Listing 2 of 2 for this question, as printed in the book.

MERGE INTO prod.silver.dim_customer t
USING (
  -- rows that close an old version AND insert a new one appear twice
  SELECT s.customer_id AS merge_key, s.* FROM staged_changes s
  UNION ALL
  SELECT NULL AS merge_key, s.* FROM staged_changes s
  JOIN prod.silver.dim_customer t
    ON s.customer_id = t.customer_id AND t.is_current AND s.city <> t.city
) s
ON t.customer_id = s.merge_key AND t.is_current
WHEN MATCHED AND t.city <> s.city THEN
  UPDATE SET is_current = false, end_date = s.change_ts
WHEN NOT MATCHED THEN
  INSERT (customer_id, city, start_date, end_date, is_current)
  VALUES (s.customer_id, s.city, s.change_ts, NULL, true);
