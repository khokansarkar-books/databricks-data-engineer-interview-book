-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q82. Write a row filter and a column mask.
-- Listing 1 of 2 for this question, as printed in the book.

-- Row filter: admins see all rows; regional teams see their region
CREATE OR REPLACE FUNCTION prod.security.region_filter(region STRING)
RETURNS BOOLEAN
RETURN is_account_group_member('sales_admins')
    OR (region = 'IN' AND is_account_group_member('sales_india'))
    OR (region = 'US' AND is_account_group_member('sales_us'));

ALTER TABLE prod.sales.orders SET ROW FILTER prod.security.region_filter ON (region);

-- Column mask: only HR sees full phone numbers
CREATE OR REPLACE FUNCTION prod.security.mask_phone(phone STRING)
RETURNS STRING
RETURN CASE WHEN is_account_group_member('hr') THEN phone
            ELSE concat('******', right(phone, 4)) END;

ALTER TABLE prod.hr.employees ALTER COLUMN phone SET MASK prod.security.mask_phone;
