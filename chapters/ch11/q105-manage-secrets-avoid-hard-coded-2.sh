# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q105. How do you manage secrets and avoid hard-coded credentials?
# Listing 2 of 2 for this question, as printed in the book.

# Grant a service principal read access to a scope (CLI)
databricks secrets put-acl partner-api sp-sales-pipelines READ
