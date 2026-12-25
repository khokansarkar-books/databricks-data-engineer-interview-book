# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q50. How do you handle a skewed join?
# Listing 1 of 1 for this question, as printed in the book.
# Fragment: uses customers, orders from the surrounding text.

from pyspark.sql import functions as F

N = 16                                            # salt buckets
big   = orders.withColumn("salt", (F.rand() * N).cast("int"))
small = (customers.withColumn("salt", F.explode(F.sequence(F.lit(0), F.lit(N - 1)))))

joined = big.join(small, ["customer_id", "salt"]).drop("salt")
