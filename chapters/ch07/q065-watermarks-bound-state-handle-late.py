# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q65. How do watermarks bound state and handle late data?
# Listing 1 of 1 for this question, as printed in the book.

from pyspark.sql import functions as F

clicks_per_5min = (spark.readStream.table("prod.bronze.clicks")
  .withWatermark("event_ts", "10 minutes")
  .groupBy(F.window("event_ts", "5 minutes"), "page")
  .count())

(clicks_per_5min.writeStream
   .outputMode("append")              # each window written once, when final
   .option("checkpointLocation", "/Volumes/prod/chk/clicks_5min")
   .toTable("prod.gold.clicks_per_5min"))
