-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q88. How do you isolate dev, test and prod with catalogs and workspace bindings?
-- Listing 1 of 1 for this question, as printed in the book.

-- Make the prod catalog available only to bound workspaces
ALTER CATALOG prod SET ISOLATION MODE ISOLATED;
-- then bind the prod workspace (UI, API or Terraform), optionally read-only for others

-- Developers can read, not write, prod gold for comparisons
GRANT USE CATALOG ON CATALOG prod TO `data_engineers`;
GRANT USE SCHEMA, SELECT ON SCHEMA prod.gold TO `data_engineers`;
