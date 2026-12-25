-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q28. What is Change Data Feed, and how do you use it downstream?
-- Listing 1 of 2 for this question, as printed in the book.

ALTER TABLE prod.silver.customers
  SET TBLPROPERTIES (delta.enableChangeDataFeed = true);

-- Batch: everything that changed between two versions
SELECT customer_id, city, _change_type, _commit_version, _commit_timestamp
FROM table_changes('prod.silver.customers', 205, 210)
WHERE _change_type IN ('insert', 'update_postimage', 'delete');
