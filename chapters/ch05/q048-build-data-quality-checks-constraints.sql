-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q48. How do you build data quality checks (constraints, expectations, quarantine tables)?
-- Listing 1 of 1 for this question, as printed in the book.

-- Hard rules on the table
ALTER TABLE prod.silver.payments ALTER COLUMN payment_id SET NOT NULL;
ALTER TABLE prod.silver.payments ADD CONSTRAINT positive_amount CHECK (amount > 0);

-- Row rules in a pipeline
CREATE OR REFRESH STREAMING TABLE prod.silver.payments_clean (
  CONSTRAINT valid_key      EXPECT (payment_id IS NOT NULL) ON VIOLATION DROP ROW,
  CONSTRAINT valid_currency EXPECT (currency IN ('INR','USD','EUR')) ON VIOLATION FAIL UPDATE,
  CONSTRAINT has_email      EXPECT (email IS NOT NULL)
)
AS SELECT * FROM STREAM prod.bronze.payments;
