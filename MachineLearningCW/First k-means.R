library(ggplot2)

set.seed(24)

kc <- kmeans(cleaned_data, centers = 3, nstart = 25)

print(kc$size)
print(kc$centers)

#to visualise the clusters
cleaned_data$cluster <- as.factor(kc$cluster)

ggplot(cleaned_data, aes(x = cleaned_data[,1], y = cleaned_data[,2], colour = cluster)) +
  geom_point(alpha = 0.5) + 
  labs(title = "Cluster Visualisation",
       x = colnames(cleaned_data)[1],
       y = colnames(cleaned_data)[2]) +
  scale_color_brewer(palette = "Set2") +
  theme_minimal()

#Remove the cluster column
cleaned_data$cluster <- NULL
