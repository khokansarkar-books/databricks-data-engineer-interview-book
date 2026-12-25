# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q95. How do you fix out-of-memory errors on the driver vs the executors?
# Listing 1 of 1 for this question, as printed in the book.

# Bad: brings 200M rows to the driver
pdf = spark.table("prod.silver.events").toPandas()

# Good: aggregate in Spark, collect only the small result
summary = (spark.table("prod.silver.events")
             .groupBy("event_type").count()
             .toPandas())
