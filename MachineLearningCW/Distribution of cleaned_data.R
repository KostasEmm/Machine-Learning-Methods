install.packages("ggplot2")
install.packages("gridExtra")

library(ggplot2)
library(gridExtra)

for (col_name in names(cleaned_data)) {
  p <- ggplot(cleaned_data, aes(x = .data[[col_name]])) +
    geom_histogram(bins = 30, fill = "skyblue", color = "black") +
    ggtitle(paste("Distribution of", col_name)) +
    theme_minimal()
  
  print(p)  # Print each plot
}