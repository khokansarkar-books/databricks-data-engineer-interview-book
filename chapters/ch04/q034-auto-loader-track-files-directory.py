# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q34. How does Auto Loader track files? Directory listing vs file notification mode.
# Listing 1 of 1 for this question, as printed in the book.

events = (spark.readStream
  .format("cloudFiles")
  .option("cloudFiles.format", "json")
  .option("cloudFiles.useManagedFileEvents", "true")   # external location has file events on
  .option("cloudFiles.schemaLocation", "/Volumes/prod/chk/events/_schema")
  .load("s3://landing-bucket/events/"))

(events.writeStream
   .option("checkpointLocation", "/Volumes/prod/chk/events")
   .trigger(availableNow=True)
   .toTable("prod.bronze.events"))
