-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q39. How do you ingest semi-structured JSON, and when do you use the VARIANT type?
-- Listing 1 of 1 for this question, as printed in the book.

-- Bronze: keep the whole payload as VARIANT
CREATE OR REFRESH STREAMING TABLE prod.bronze.api_events
AS SELECT parse_json(value::string) AS payload, current_timestamp() AS _ingested_at
FROM STREAM read_kafka(bootstrapServers => 'broker1:9093', subscribe => 'api.events');

-- Query any field without a schema
SELECT payload:event_type::string            AS event_type,
       payload:customer.id::bigint           AS customer_id,
       payload:items[0].sku::string          AS first_sku
FROM prod.bronze.api_events;

-- Arrays: one row per element
SELECT e.payload:order_id::bigint AS order_id, i.value:sku::string AS sku
FROM prod.bronze.api_events e,
     LATERAL variant_explode(e.payload:items) AS i;
