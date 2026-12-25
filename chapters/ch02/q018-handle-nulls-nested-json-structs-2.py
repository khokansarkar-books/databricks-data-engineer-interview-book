# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q18. How do you handle nulls, nested JSON (structs, arrays, explode) and schema inference in PySpark?
# Listing 2 of 2 for this question, as printed in the book.

from pyspark.sql import functions as F

schema = """order_id BIGINT,
            customer STRUCT<id: BIGINT, city: STRING>,
            items ARRAY<STRUCT<sku: STRING, qty: INT>>"""

raw = spark.read.schema(schema).json("/Volumes/prod/raw/orders/")

lines = (raw
  .select("order_id",
          F.col("customer.id").alias("customer_id"),
          F.col("customer.city").alias("city"),
          F.explode_outer("items").alias("item"))
  .select("*", "item.sku", F.coalesce("item.qty", F.lit(0)).alias("qty"))
  .drop("item"))
