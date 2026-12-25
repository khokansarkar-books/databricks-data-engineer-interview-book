-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q87. Delta Sharing: open sharing vs Databricks-to-Databricks sharing.
-- Listing 1 of 1 for this question, as printed in the book.

-- Provider
CREATE SHARE sales_partner_share;
ALTER SHARE sales_partner_share ADD TABLE prod.gold.partner_daily_sales
  WITH HISTORY;                                    -- lets recipients stream or time travel
CREATE RECIPIENT acme_retail USING ID 'aws:us-east-1:<their-metastore-id>';
GRANT SELECT ON SHARE sales_partner_share TO RECIPIENT acme_retail;

-- Recipient (Databricks)
CREATE CATALOG partner_data USING SHARE provider_org.sales_partner_share;
SELECT * FROM partner_data.gold.partner_daily_sales;
