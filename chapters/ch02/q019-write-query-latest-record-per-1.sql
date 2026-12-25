-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q19. Write a query for the latest record per key and a running total using window functions.
-- Listing 1 of 3 for this question, as printed in the book.

SELECT *
FROM prod.crm.customer_updates
QUALIFY ROW_NUMBER() OVER (
          PARTITION BY customer_id
          ORDER BY updated_at DESC, _ingested_at DESC   -- tie-breaker
        ) = 1;
