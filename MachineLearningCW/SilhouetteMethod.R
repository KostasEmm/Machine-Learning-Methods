
###################
library(cluster)

k_max <- 10 
sil_scores <- numeric(k_max)

set.seed(123)

for (k in 2:k_max) {
  kmeans_result <- kmeans(cleaned_data, centers = k, nstart = 25)
  sil_width <- silhouette(kmeans_result$cluster, dist(cleaned_data))
  sil_scores[k] <- mean(sil_width[, "sil_width"])
}

plot(2:k_max, sil_scores[2:k_max], type = "b", xlab = "Number of Clusters (k)", ylab = "Average Silhouette Width",
     main = "Silhouette Method for Optimal k ")
abline(v = which.max(sil_scores), col = "red")

####################

library(factoextra)

fviz_nbclust(cleaned_data, kmeans, method = 'silhouette')