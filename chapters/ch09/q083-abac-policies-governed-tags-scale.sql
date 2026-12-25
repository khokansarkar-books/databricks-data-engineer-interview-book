-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q83. How do ABAC policies with governed tags scale beyond per-table rules?
-- Listing 1 of 1 for this question, as printed in the book.

-- 1. Tag columns (governed tag "pii" defined at account level)
ALTER TABLE prod.crm.customers ALTER COLUMN ssn   SET TAGS ('pii' = 'ssn');
ALTER TABLE prod.crm.customers ALTER COLUMN email SET TAGS ('pii' = 'email');

-- 2. Masking function
CREATE OR REPLACE FUNCTION prod.security.mask_ssn(v STRING)
RETURNS STRING RETURN concat('***-**-', right(v, 4));

-- 3. One policy for the whole catalog
CREATE OR REPLACE POLICY mask_ssn_everywhere
ON CATALOG prod
COMMENT 'Mask SSNs for everyone except HR admins'
COLUMN MASK prod.security.mask_ssn
TO `account users`
EXCEPT `hr_admins`
FOR TABLES
MATCH COLUMNS has_tag_value('pii', 'ssn') AS ssn_col
ON COLUMN ssn_col;
