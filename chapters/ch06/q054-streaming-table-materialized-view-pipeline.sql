-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q54. Streaming table vs materialized view in a pipeline: when do you use each?
-- Listing 1 of 1 for this question, as printed in the book.

CREATE OR REFRESH STREAMING TABLE silver_events
AS SELECT * FROM STREAM(bronze_events) WHERE event_type IS NOT NULL;

CREATE OR REFRESH MATERIALIZED VIEW gold_events_by_day
AS SELECT date(event_ts) AS d, event_type, count(*) AS events
   FROM silver_events GROUP BY ALL;
