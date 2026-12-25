# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q19. Write a query for the latest record per key and a running total using window functions.
# Listing 2 of 3 for this question, as printed in the book.

from pyspark.sql import functions as F, Window

w = Window.partitionBy("customer_id").orderBy(F.col("updated_at").desc(),
                                              F.col("_ingested_at").desc())
latest = (spark.table("prod.crm.customer_updates")
            .withColumn("rn", F.row_number().over(w))
            .filter("rn = 1").drop("rn"))
