-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q25. Schema enforcement vs schema evolution: how do you add a column safely?
-- Listing 2 of 2 for this question, as printed in the book.

-- MERGE that can add new source columns
MERGE WITH SCHEMA EVOLUTION INTO prod.silver.orders t
USING updates s ON t.order_id = s.order_id
WHEN MATCHED THEN UPDATE SET *
WHEN NOT MATCHED THEN INSERT *;

-- Enable rename and drop support
ALTER TABLE prod.silver.orders SET TBLPROPERTIES (
  'delta.columnMapping.mode' = 'name');
