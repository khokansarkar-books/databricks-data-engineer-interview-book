# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q14. Broadcast, sort-merge and shuffle hash joins: when is each chosen?
# Listing 1 of 2 for this question, as printed in the book.

from pyspark.sql.functions import broadcast

fact = spark.table("prod.sales.orders")
dim  = spark.table("prod.sales.stores")          # 5,000 rows
fact.join(broadcast(dim), "store_id")             # force broadcast
