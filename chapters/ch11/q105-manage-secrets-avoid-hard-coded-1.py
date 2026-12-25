# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q105. How do you manage secrets and avoid hard-coded credentials?
# Listing 1 of 2 for this question, as printed in the book.

# Reading a secret at run time
api_key = dbutils.secrets.get(scope="partner-api", key="token")

# Using a UC connection instead of a password for a database
df = (spark.read.format("sqlserver")
        .option("connection", "erp_sqlserver")     # credentials held by the connection
        .option("dbtable", "dbo.orders")
        .load())
