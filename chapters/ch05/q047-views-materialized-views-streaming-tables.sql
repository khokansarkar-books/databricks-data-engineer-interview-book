-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q47. Views, materialized views, streaming tables and tables in the gold layer: how do you choose?
-- Listing 1 of 1 for this question, as printed in the book.

CREATE OR REPLACE VIEW prod.gold.v_active_customers AS
SELECT * FROM prod.silver.customers WHERE status = 'active';

CREATE OR REPLACE MATERIALIZED VIEW prod.gold.daily_revenue
SCHEDULE EVERY 1 HOUR
AS SELECT sale_date, region, SUM(amount) AS revenue
   FROM prod.silver.sales GROUP BY ALL;
