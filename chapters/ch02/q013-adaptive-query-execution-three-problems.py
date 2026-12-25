# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q13. What is Adaptive Query Execution, and which three problems does it fix at runtime?
# Listing 1 of 1 for this question, as printed in the book.

# AQE is on by default; these are the knobs people tune
spark.conf.get("spark.databricks.optimizer.adaptive.enabled")       # 'true'
spark.conf.set("spark.sql.shuffle.partitions", "auto")             # auto-optimized shuffle
spark.conf.get("spark.databricks.adaptive.autoBroadcastJoinThreshold")  # '30MB'
