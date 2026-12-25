-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q30. Deep clone vs shallow clone: what is each used for?
-- Listing 1 of 1 for this question, as printed in the book.

-- Nightly incremental backup to another catalog (or region)
CREATE OR REPLACE TABLE backup.sales.orders DEEP CLONE prod.sales.orders;

-- Safe test copy for a schema change, created in seconds
CREATE TABLE dev.sandbox.orders_test SHALLOW CLONE prod.sales.orders;
ALTER TABLE dev.sandbox.orders_test ADD COLUMN channel STRING;   -- source unaffected

-- Clone as of a past version, for example before a bad load
CREATE TABLE dev.sandbox.orders_before_bug
  SHALLOW CLONE prod.sales.orders VERSION AS OF 118;
