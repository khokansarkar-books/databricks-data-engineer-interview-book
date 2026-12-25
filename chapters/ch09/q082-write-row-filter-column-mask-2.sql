-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q82. Write a row filter and a column mask.
-- Listing 2 of 2 for this question, as printed in the book.

CREATE OR REPLACE FUNCTION prod.security.region_filter(row_region STRING)
RETURNS BOOLEAN
RETURN is_account_group_member('sales_admins')
    OR EXISTS (SELECT 1 FROM prod.security.region_access a
               WHERE a.region = row_region AND is_account_group_member(a.group_name));
