-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q19. Write a query for the latest record per key and a running total using window functions.
-- Listing 3 of 3 for this question, as printed in the book.

SELECT store_id, order_date, revenue,
       SUM(revenue) OVER (PARTITION BY store_id ORDER BY order_date
                          ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total,
       AVG(revenue) OVER (PARTITION BY store_id ORDER BY order_date
                          ROWS BETWEEN 6 PRECEDING AND CURRENT ROW)         AS avg_7d
FROM prod.sales.daily_store_revenue;
