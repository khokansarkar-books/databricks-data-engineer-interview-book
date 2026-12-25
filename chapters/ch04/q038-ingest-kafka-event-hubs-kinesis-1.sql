-- Databricks Data Engineer Interview Guide (January 2027 edition)
-- Q38. How do you ingest from Kafka, Event Hubs or Kinesis?
-- Listing 1 of 2 for this question, as printed in the book.

-- Declarative: raw events into a streaming table
CREATE OR REFRESH STREAMING TABLE prod.bronze.clicks
AS SELECT key::string AS key, value::string AS payload,
          topic, partition, offset, timestamp AS kafka_ts,
          current_timestamp() AS _ingested_at
FROM STREAM read_kafka(
  bootstrapServers => 'broker1:9093',
  subscribe        => 'web.clicks',
  startingOffsets  => 'earliest');
