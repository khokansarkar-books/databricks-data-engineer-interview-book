# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q75. How do you pass parameters and task values between tasks?
# Listing 1 of 2 for this question, as printed in the book.

# Task "check_rows" (notebook)
from pyspark.sql import functions as F
run_date = dbutils.widgets.get("run_date")         # job parameter
n = spark.table("prod.silver.orders").where(F.col("order_date") == run_date).count()
dbutils.jobs.taskValues.set(key="row_count", value=n)

# Later task "report" (notebook)
n = dbutils.jobs.taskValues.get(taskKey="check_rows", key="row_count", default=0)
