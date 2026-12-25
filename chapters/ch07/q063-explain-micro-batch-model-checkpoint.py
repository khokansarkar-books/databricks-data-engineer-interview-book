# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q63. Explain the micro-batch model. What does a checkpoint store?
# Listing 1 of 1 for this question, as printed in the book.

(spark.readStream.table("prod.bronze.orders")
   .filter("amount > 0")
   .writeStream
   .option("checkpointLocation", "/Volumes/prod/chk/orders_silver")   # one per query
   .trigger(processingTime="1 minute")
   .toTable("prod.silver.orders"))
