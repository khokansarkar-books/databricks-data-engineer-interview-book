# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q53. What are Lakeflow Spark Declarative Pipelines (formerly DLT), and how does declarative differ from imperative?
# Listing 1 of 1 for this question, as printed in the book.

from pyspark import pipelines as dp
from pyspark.sql import functions as F

@dp.table(comment="Raw orders from the landing volume")
def bronze_orders():
    return (spark.readStream.format("cloudFiles")
              .option("cloudFiles.format", "json")
              .load("/Volumes/prod/landing/orders/"))

@dp.table
@dp.expect_or_drop("valid_id", "order_id IS NOT NULL")
def silver_orders():
    return spark.readStream.table("bronze_orders").withColumn("amount", F.col("amount").cast("decimal(12,2)"))

@dp.materialized_view
def gold_daily_revenue():
    return spark.read.table("silver_orders").groupBy("order_date").agg(F.sum("amount").alias("revenue"))
