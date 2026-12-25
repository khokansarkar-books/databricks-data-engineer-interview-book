-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q89. How do you handle PII: tagging, masking and right-to-be-forgotten deletes?
-- Listing 1 of 1 for this question, as printed in the book.

-- 1. Delete the subject everywhere (driven by a list of PII tables from tags)
DELETE FROM prod.bronze.crm_contacts WHERE customer_id IN (SELECT customer_id FROM prod.privacy.erasure_requests WHERE status = 'approved');
DELETE FROM prod.silver.customers   WHERE customer_id IN (SELECT customer_id FROM prod.privacy.erasure_requests WHERE status = 'approved');

-- 2. Physically rewrite files that only had rows soft-deleted by deletion vectors
REORG TABLE prod.silver.customers APPLY (PURGE);

-- 3. After the retention window, remove old files so time travel can't bring it back
VACUUM prod.silver.customers;
