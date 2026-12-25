-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q32. The small-file problem: causes, detection and fixes.
-- Listing 1 of 2 for this question, as printed in the book.

DESCRIBE DETAIL prod.bronze.events;
-- numFiles = 480000, sizeInBytes = 96 GB  ->  average 200 KB per file: a problem
