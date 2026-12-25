-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q26. Partitioning, Z-ORDER and liquid clustering: which do you use today, and why?
-- Listing 1 of 1 for this question, as printed in the book.
-- Fragment: (...) stands for the column list.

-- Choose keys yourself
CREATE TABLE prod.sales.orders (...) CLUSTER BY (order_date, customer_id);

-- Or let Databricks choose (UC managed tables, predictive optimization on)
ALTER TABLE prod.sales.orders CLUSTER BY AUTO;

-- Convert a partitioned table (Runtime 18.1+)
ALTER TABLE prod.sales.events
  REPLACE PARTITIONED BY WITH CLUSTER BY (event_date, user_id);

-- Cluster existing and new data
OPTIMIZE prod.sales.orders;          -- incremental
OPTIMIZE prod.sales.orders FULL;     -- recluster everything after a key change
