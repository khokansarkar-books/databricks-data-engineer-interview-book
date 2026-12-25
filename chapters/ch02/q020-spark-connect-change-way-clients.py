# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q20. What is Spark Connect, and how does it change the way clients talk to compute?
# Listing 1 of 1 for this question, as printed in the book.

# Works on classic dedicated compute, fails on serverless / standard mode
rdd = spark.sparkContext.parallelize([1, 2, 3])        # no SparkContext

# Spark Connect-friendly equivalent
df = spark.createDataFrame([(1,), (2,), (3,)], "n INT")

# Each df.schema or df.columns call is a round trip to the server;
# avoid calling them inside loops
cols = df.columns
