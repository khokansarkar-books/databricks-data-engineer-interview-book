# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q35. How does Auto Loader handle schema inference, schema evolution and the rescued data column?
# Listing 1 of 2 for this question, as printed in the book.

raw = (spark.readStream.format("cloudFiles")
  .option("cloudFiles.format", "json")
  .option("cloudFiles.schemaLocation", "/Volumes/prod/chk/orders/_schema")
  .option("cloudFiles.inferColumnTypes", "true")
  .option("cloudFiles.schemaHints", "amount DECIMAL(12,2), order_ts TIMESTAMP")
  .option("cloudFiles.schemaEvolutionMode", "addNewColumns")
  .load("/Volumes/prod/landing/orders/"))
