# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q44. How do you deduplicate a streaming table vs a batch table?
# Listing 2 of 2 for this question, as printed in the book.

deduped = (spark.readStream.table("prod.bronze.clicks")
  .withWatermark("event_ts", "2 hours")
  .dropDuplicatesWithinWatermark(["event_id"]))
