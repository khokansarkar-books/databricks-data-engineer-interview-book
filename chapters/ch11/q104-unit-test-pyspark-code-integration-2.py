# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q104. How do you unit-test PySpark code and integration-test a pipeline?
# Listing 2 of 2 for this question, as printed in the book.

# tests/unit/test_transform.py
from pyspark.testing import assertDataFrameEqual
from sales.transform import add_order_tier

def test_add_order_tier(spark):                      # 'spark' fixture from conftest.py
    src = spark.createDataFrame([(1, 1500.0), (2, 20.0)], "order_id INT, amount DOUBLE")
    expected = spark.createDataFrame([(1, 1500.0, "high"), (2, 20.0, "low")],
                                     "order_id INT, amount DOUBLE, tier STRING")
    assertDataFrameEqual(add_order_tier(src), expected)
