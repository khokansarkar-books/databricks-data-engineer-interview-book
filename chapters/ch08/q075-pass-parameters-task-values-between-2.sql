-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q75. How do you pass parameters and task values between tasks?
-- Listing 2 of 2 for this question, as printed in the book.

-- SQL task using a job parameter
INSERT INTO prod.gold.daily_sales
REPLACE WHERE sale_date = :run_date
SELECT * FROM prod.silver.sales WHERE sale_date = :run_date;
