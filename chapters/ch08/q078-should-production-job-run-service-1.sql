-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q78. Why should a production job run as a service principal, and how do you set it up?
-- Listing 1 of 2 for this question, as printed in the book.

GRANT USE CATALOG ON CATALOG prod TO `sp-sales-pipelines`;
GRANT USE SCHEMA, SELECT ON SCHEMA prod.bronze TO `sp-sales-pipelines`;
GRANT USE SCHEMA, SELECT, MODIFY, CREATE TABLE ON SCHEMA prod.silver TO `sp-sales-pipelines`;
GRANT READ FILES ON EXTERNAL LOCATION landing_sales TO `sp-sales-pipelines`;
