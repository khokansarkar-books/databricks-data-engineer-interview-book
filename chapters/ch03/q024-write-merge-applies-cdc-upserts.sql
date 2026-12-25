-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q24. Write a MERGE that applies CDC upserts and deletes. What makes MERGE slow?
-- Listing 1 of 1 for this question, as printed in the book.

MERGE INTO prod.silver.customers AS t
USING (
  SELECT * FROM prod.bronze.customer_cdc
  WHERE _ingested_at > :last_run_ts
  QUALIFY ROW_NUMBER() OVER (PARTITION BY customer_id
                             ORDER BY change_ts DESC, change_seq DESC) = 1
) AS s
ON t.customer_id = s.customer_id
WHEN MATCHED AND s.op = 'D' THEN DELETE
WHEN MATCHED AND s.change_ts > t.change_ts THEN UPDATE SET *
WHEN NOT MATCHED AND s.op <> 'D' THEN INSERT *
WHEN NOT MATCHED BY SOURCE AND t.is_test_account THEN DELETE;   -- optional clean-up
