# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q40. How do you make ingestion idempotent and exactly-once?
# Listing 1 of 2 for this question, as printed in the book.

def upsert(batch_df, batch_id):
    (batch_df.dropDuplicates(["event_id"])
       .write.format("delta")
       .option("txnAppId", "clicks_to_silver")   # stable ID for this stream
       .option("txnVersion", batch_id)           # Delta skips a batch it has seen
       .mode("append")
       .saveAsTable("prod.silver.clicks"))

(spark.readStream.table("prod.bronze.clicks")
   .writeStream.foreachBatch(upsert)
   .option("checkpointLocation", "/Volumes/prod/chk/clicks_silver")
   .trigger(availableNow=True).start())
