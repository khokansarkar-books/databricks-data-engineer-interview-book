# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q99. Which five tuning settings do you check first, and why?
# Listing 1 of 1 for this question, as printed in the book.

# A minimal, explicit starting point for a classic job (most are defaults already)
spark.conf.set("spark.sql.adaptive.enabled", "true")
spark.conf.set("spark.sql.shuffle.partitions", "auto")
spark.conf.set("spark.sql.autoBroadcastJoinThreshold", str(50 * 1024 * 1024))   # only if measured
