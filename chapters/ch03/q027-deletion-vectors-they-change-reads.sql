-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q27. What are deletion vectors, and how do they change reads and writes?
-- Listing 1 of 1 for this question, as printed in the book.

ALTER TABLE prod.silver.customers
  SET TBLPROPERTIES ('delta.enableDeletionVectors' = true);

-- Physically purge soft-deleted rows, for example after a GDPR delete
REORG TABLE prod.silver.customers APPLY (PURGE);
VACUUM prod.silver.customers;
