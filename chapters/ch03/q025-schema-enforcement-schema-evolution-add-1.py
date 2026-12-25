# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q25. Schema enforcement vs schema evolution: how do you add a column safely?
# Listing 1 of 2 for this question, as printed in the book.
# Fragment: uses new_df from the surrounding text.

# Append with evolution for one write only
(new_df.write
   .option("mergeSchema", "true")
   .mode("append")
   .saveAsTable("prod.silver.orders"))
