-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q21. What is Delta Lake, and what does the transaction log contain?
-- Listing 1 of 1 for this question, as printed in the book.

DESCRIBE HISTORY prod.sales.orders;          -- one row per commit
DESCRIBE DETAIL  prod.sales.orders;          -- location, files, size, features
