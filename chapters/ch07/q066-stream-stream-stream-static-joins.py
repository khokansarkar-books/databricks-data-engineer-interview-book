# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q66. Stream-stream vs stream-static joins: what are the rules?
# Listing 1 of 1 for this question, as printed in the book.

from pyspark.sql import functions as F

# Stream-static: enrich orders with the current customer record
orders    = spark.readStream.table("prod.silver.orders")
customers = spark.read.table("prod.silver.customers")          # re-read each batch
enriched  = orders.join(customers, "customer_id", "left")

# Stream-stream: payments must arrive within 30 minutes of the order
o = orders.withWatermark("order_ts", "1 hour").alias("o")
p = (spark.readStream.table("prod.silver.payments")
        .withWatermark("paid_ts", "1 hour").alias("p"))

paid = o.join(p, F.expr("""
    o.order_id = p.order_id AND
    p.paid_ts BETWEEN o.order_ts AND o.order_ts + INTERVAL 30 MINUTES"""),
    "leftOuter")                       # unpaid orders emitted once the window closes
