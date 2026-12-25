# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q17. Why avoid Python UDFs, and what do you use instead?
# Listing 1 of 2 for this question, as printed in the book.
# Fragment: uses df from the surrounding text.

from pyspark.sql import functions as F
import pandas as pd

# 1. Slow: row-by-row Python UDF
@F.udf("string")
def tier(amount):
    return "high" if amount and amount > 1000 else "low"

# 2. Better: vectorized pandas UDF
@F.pandas_udf("string")
def tier_vec(amount: pd.Series) -> pd.Series:
    return amount.gt(1000).map({True: "high", False: "low"})

# 3. Best: built-in expression, fully optimized
df = df.withColumn("tier", F.when(F.col("amount") > 1000, "high").otherwise("low"))
