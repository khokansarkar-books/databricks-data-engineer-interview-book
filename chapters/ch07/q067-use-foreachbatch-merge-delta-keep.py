# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q67. How do you use foreachBatch to MERGE into Delta and keep it idempotent?
# Listing 1 of 1 for this question, as printed in the book.

from delta.tables import DeltaTable
from pyspark.sql import functions as F, Window

def upsert_customers(batch_df, batch_id):
    w = Window.partitionBy("customer_id").orderBy(F.col("change_ts").desc())
    latest = (batch_df.withColumn("rn", F.row_number().over(w))
                      .filter("rn = 1").drop("rn"))

    (DeltaTable.forName(batch_df.sparkSession, "prod.silver.customers").alias("t")
       .merge(latest.alias("s"), "t.customer_id = s.customer_id")
       .whenMatchedUpdateAll(condition="s.change_ts > t.change_ts")
       .whenNotMatchedInsertAll()
       .execute())

(spark.readStream.table("prod.bronze.customer_changes")
   .writeStream
   .foreachBatch(upsert_customers)
   .option("checkpointLocation", "/Volumes/prod/chk/customers_merge")
   .trigger(availableNow=True)
   .start())
