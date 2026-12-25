-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q79. How do you backfill two years of history with a job?
-- Listing 1 of 2 for this question, as printed in the book.

-- The daily SQL task, written so any date can be re-run safely
INSERT INTO prod.gold.daily_sales
REPLACE WHERE sale_date = :run_date
SELECT sale_date, store_id, SUM(amount) AS revenue
FROM prod.silver.sales
WHERE sale_date = :run_date
GROUP BY ALL;
