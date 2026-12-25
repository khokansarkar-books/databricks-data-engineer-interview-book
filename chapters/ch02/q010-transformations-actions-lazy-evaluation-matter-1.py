# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q10. Transformations vs actions: what is lazy evaluation, and why does it matter?
# Listing 1 of 2 for this question, as printed in the book.

df = spark.read.table("prod.sales.orders")        # whole table, in theory
big = df.filter("country = 'IN'").select("order_id", "amount")
big.count()   # optimizer pushes the filter into the scan and reads 2 columns
