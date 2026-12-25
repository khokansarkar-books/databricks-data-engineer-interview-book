-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q84. Storage credentials, external locations and volumes: how do they fit together?
-- Listing 1 of 1 for this question, as printed in the book.

-- Admin: one credential and location for the landing bucket
CREATE EXTERNAL LOCATION landing_sales
URL 's3://acme-landing/sales/'
WITH (STORAGE CREDENTIAL acme_landing_role);

GRANT READ FILES, CREATE EXTERNAL VOLUME ON EXTERNAL LOCATION landing_sales TO `sales_engineers`;

-- Engineer: a volume over part of that path
CREATE EXTERNAL VOLUME prod.sales.raw_files
LOCATION 's3://acme-landing/sales/raw/';
GRANT READ VOLUME ON VOLUME prod.sales.raw_files TO `sales_engineers`;

-- Use it
SELECT * FROM read_files('/Volumes/prod/sales/raw_files/2026/11/', format => 'json');
