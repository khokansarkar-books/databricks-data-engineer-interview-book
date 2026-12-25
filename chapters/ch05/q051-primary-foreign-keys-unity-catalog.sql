-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q51. Primary and foreign keys in Unity Catalog: enforced or informational, and why define them?
-- Listing 1 of 1 for this question, as printed in the book.

ALTER TABLE prod.gold.dim_product
  ADD CONSTRAINT pk_product PRIMARY KEY (product_sk) RELY;

ALTER TABLE prod.gold.fact_sales
  ADD CONSTRAINT fk_product FOREIGN KEY (product_sk)
  REFERENCES prod.gold.dim_product (product_sk);

-- Your pipeline must guarantee the PK really is unique
SELECT product_sk, count(*) FROM prod.gold.dim_product
GROUP BY product_sk HAVING count(*) > 1;      -- should return nothing
