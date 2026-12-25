-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q52. How do you design a gold table that serves BI dashboards, Genie and AI agents?
-- Listing 1 of 1 for this question, as printed in the book.

COMMENT ON TABLE prod.gold.fact_sales IS
  'One row per sales order line. Amounts in INR, excluding tax. Refreshed hourly.';
ALTER TABLE prod.gold.fact_sales ALTER COLUMN net_amount_inr
  COMMENT 'Line amount after discounts, before tax, in INR';

CREATE VIEW prod.gold.sales_metrics
WITH METRICS LANGUAGE YAML AS $$
version: 1.1
source: prod.gold.fact_sales
dimensions:
  - name: Order Month
    expr: date_trunc('MONTH', sale_date)
  - name: Region
    expr: region
measures:
  - name: Net Revenue
    expr: SUM(net_amount_inr)
  - name: Orders
    expr: COUNT(DISTINCT order_id)
$$;

SELECT `Region`, MEASURE(`Net Revenue`) FROM prod.gold.sales_metrics GROUP BY ALL;
