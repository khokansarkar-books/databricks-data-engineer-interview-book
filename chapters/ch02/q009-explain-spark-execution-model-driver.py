# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q9. Explain the Spark execution model: driver, executors, jobs, stages and tasks.
# Listing 1 of 1 for this question, as printed in the book.

orders = spark.read.table("prod.sales.orders")          # nothing runs yet
daily  = (orders.filter("amount > 0")                     # narrow
                .groupBy("order_date").sum("amount"))     # wide: shuffle
daily.write.mode("overwrite").saveAsTable("prod.sales.daily")  # action -> job
