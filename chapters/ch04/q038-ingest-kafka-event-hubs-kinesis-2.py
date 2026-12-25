# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q38. How do you ingest from Kafka, Event Hubs or Kinesis?
# Listing 2 of 2 for this question, as printed in the book.

# Imperative: same idea with Structured Streaming
raw = (spark.readStream.format("kafka")
  .option("kafka.bootstrap.servers", "broker1:9093")
  .option("subscribe", "web.clicks")
  .option("startingOffsets", "earliest")
  .option("maxOffsetsPerTrigger", 500000)        # cap batch size
  .load())
