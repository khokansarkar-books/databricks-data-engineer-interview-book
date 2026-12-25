-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q29. Managed vs external tables in Unity Catalog: differences and how to convert.
-- Listing 1 of 1 for this question, as printed in the book.

-- Convert an external Delta table to managed (Runtime 17.3 LTS+ or serverless)
ALTER TABLE prod.sales.orders SET MANAGED;

-- If Iceberg reads (UniForm) are enabled on it
ALTER TABLE prod.sales.orders SET MANAGED TRUNCATE UNIFORM HISTORY;

-- Roll back within the retention window
ALTER TABLE prod.sales.orders UNSET MANAGED;
