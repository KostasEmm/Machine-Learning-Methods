library(cluster)

set.seed(123)
optimal_k <-2
kmeans_result <- kmeans(cleaned_data, centers = optimal_k, nstart = 25)

#Calculate Silhouette Information
sil_info <- silhouette(kmeans_result$cluster, dist(cleaned_data))

#Plot the Silhouette Scores

plot(sil_info, col = 1:optimal_k, border = NA,
     main = paste("Silhouette Plot for k = ", optimal_k))

#Calculate the average Silhouette Width
avg_sil_width <- mean(sil_info[, "sil_width"])
cat("Average Silhouette Width: ", avg_sil_width, "\n")