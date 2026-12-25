# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q28. What is Change Data Feed, and how do you use it downstream?
# Listing 2 of 2 for this question, as printed in the book.

# Streaming: continuous incremental consumption
changes = (spark.readStream
             .option("readChangeFeed", "true")
             .table("prod.silver.customers"))
