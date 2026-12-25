-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q46. Star schema vs wide denormalised tables on the lakehouse: when do you use each?
-- Listing 1 of 1 for this question, as printed in the book.

-- Gold star schema with informational constraints
CREATE TABLE prod.gold.dim_customer (
  customer_sk BIGINT GENERATED ALWAYS AS IDENTITY,
  customer_id BIGINT, name STRING, city STRING, segment STRING,
  CONSTRAINT pk_customer PRIMARY KEY (customer_sk) RELY);

CREATE TABLE prod.gold.fact_sales (
  sale_id BIGINT, customer_sk BIGINT, product_sk BIGINT, sale_date DATE, amount DECIMAL(12,2),
  CONSTRAINT fk_customer FOREIGN KEY (customer_sk) REFERENCES prod.gold.dim_customer)
CLUSTER BY (sale_date, customer_sk);
