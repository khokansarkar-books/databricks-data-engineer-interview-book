-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q33. Compare COPY INTO, Auto Loader and Lakeflow Connect. Which do you pick, and why?
-- Listing 1 of 1 for this question, as printed in the book.

-- COPY INTO: idempotent batch load
COPY INTO prod.bronze.invoices
FROM '/Volumes/prod/landing/invoices/'
FILEFORMAT = CSV
FORMAT_OPTIONS ('header' = 'true')
COPY_OPTIONS ('mergeSchema' = 'true');

-- Auto Loader inside a streaming table
CREATE OR REFRESH STREAMING TABLE prod.bronze.events
AS SELECT * FROM STREAM read_files('/Volumes/prod/landing/events/', format => 'json');
