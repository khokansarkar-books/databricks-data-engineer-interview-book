-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q40. How do you make ingestion idempotent and exactly-once?
-- Listing 2 of 2 for this question, as printed in the book.

-- Idempotent batch rerun of one day
INSERT INTO prod.gold.daily_sales
REPLACE WHERE sale_date = '2026-11-22'
SELECT * FROM prod.silver.sales WHERE sale_date = '2026-11-22';
