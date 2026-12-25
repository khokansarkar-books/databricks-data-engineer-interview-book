# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q64. Output modes and triggers: processingTime, availableNow and real-time mode.
# Listing 1 of 1 for this question, as printed in the book.
# Fragment: uses df from the surrounding text.

# Scheduled streaming: run hourly from a Lakeflow Job, stop when caught up
(df.writeStream
   .option("checkpointLocation", "/Volumes/prod/chk/sales")
   .trigger(availableNow=True)
   .toTable("prod.silver.sales"))
