# Databricks Data Engineer Interview Guide (January 2027 edition)
# Q10. Transformations vs actions: what is lazy evaluation, and why does it matter?
# Listing 2 of 2 for this question, as printed in the book.
# Fragment: uses expensive_transform, raw from the surrounding text.

clean = expensive_transform(raw)
print(clean.count())          # job 1: runs the whole transform
clean.write.saveAsTable("t")  # job 2: runs the whole transform again
