install.packages("ggplot2")
install.packages("gridExtra")

library(ggplot2)
library(gridExtra)

for (col_name in names(used_data)) {
  p <- ggplot(used_data, aes(x = .data[[col_name]])) +
    geom_histogram(bins = 30, fill = "skyblue", color = "black") +
    ggtitle(paste("Distribution of", col_name)) +
    theme_minimal()
  
  print(p)  # Print each plot
}

max_values <- apply(used_data, 2, max)
mean_values <- apply(used_data, 2, mean)
min_values <- apply(used_data, 2, min)

summary_table <- data.frame(Maximum = max_values, Average = mean_values, Minimum = min_values)

summary_table <- t(summary_table)

print(summary_table)
