# Calculate the overall mean of the cleaned_scaled_data
overall_mean <- colMeans(used_data)

# Calculate Total Sum of Squares (TSS)
TSS <- sum(sapply(names(used_data), function(v) {
  sum((used_data[[v]] - overall_mean[v])^2)
}))

# Retrieve Within-cluster Sum of Squares (WSS) from the kmeans result
WSS <- kc$tot.withinss

# Calculate Between-cluster Sum of Squares (BSS)
BSS <- TSS - WSS

# Print the results
cat("Total Sum of Squares (TSS):", TSS, "\n")
cat("Within-cluster Sum of Squares (WSS):", WSS, "\n")
cat("Between-cluster Sum of Squares (BSS):", BSS, "\n")