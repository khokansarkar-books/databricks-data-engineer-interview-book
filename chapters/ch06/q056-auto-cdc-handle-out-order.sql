-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q56. How does AUTO CDC handle out-of-order events and SCD Type 2?
-- Listing 1 of 1 for this question, as printed in the book.

CREATE OR REFRESH STREAMING TABLE silver_customers;

CREATE FLOW customers_cdc AS AUTO CDC INTO silver_customers
FROM STREAM(bronze_customer_cdc)
KEYS (customer_id)
APPLY AS DELETE WHEN op = 'DELETE'
SEQUENCE BY STRUCT(change_ts, change_seq)      -- tie-breaker for equal timestamps
COLUMNS * EXCEPT (op, change_seq, _ingested_at)
STORED AS SCD TYPE 2
TRACK HISTORY ON * EXCEPT (last_login_ts);     -- logins don't create new versions
