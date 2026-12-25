# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q104. How do you unit-test PySpark code and integration-test a pipeline?
# Listing 1 of 2 for this question, as printed in the book.

# src/sales/transform.py
from pyspark.sql import DataFrame, functions as F

def add_order_tier(df: DataFrame) -> DataFrame:
    return df.withColumn("tier", F.when(F.col("amount") > 1000, "high").otherwise("low"))
