-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q5. What is the Unity Catalog three-level namespace, and why did it replace the Hive metastore?
-- Listing 1 of 1 for this question, as printed in the book.

CREATE CATALOG IF NOT EXISTS dev;
CREATE SCHEMA  IF NOT EXISTS dev.sales;

CREATE TABLE dev.sales.orders (
  order_id    BIGINT,
  customer_id BIGINT,
  amount      DECIMAL(12,2),
  order_ts    TIMESTAMP
);

USE CATALOG dev;
USE SCHEMA sales;
SELECT * FROM orders;   -- resolves to dev.sales.orders
