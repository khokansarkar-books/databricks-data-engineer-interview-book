-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q81. How do privileges inherit, and how do GRANT, REVOKE and DENY interact?
-- Listing 1 of 1 for this question, as printed in the book.

-- Typical grants, to groups not people
GRANT USE CATALOG ON CATALOG prod TO `analysts`;
GRANT USE SCHEMA, SELECT ON SCHEMA prod.sales TO `analysts`;      -- all tables, now and future
GRANT MODIFY ON TABLE prod.sales.targets TO `sales_planners`;

-- Removes only this direct grant
REVOKE SELECT ON TABLE prod.sales.orders FROM `analysts`;          -- schema-level SELECT still applies!

SHOW GRANTS ON SCHEMA prod.sales;
