library(ggplot2)
# fviz_nbclust not available for this Version of R so building function
install.packages("factoextra")
library(factoextra)

#################
wss <- numeric(10)

for (k in 1:10) {
  set.seed(25)
  kmeans_result <- kmeans(cleaned_data, centers = k, nstart = 25)
  wss[k] <- kmeans_result$tot.withinss
}

#Create a data frame for plotting
k_values <- 1:10
elbow_data <- data.frame(k_values, wss)

#Plotting the elbow curve
ggplot(elbow_data, aes(x = k_values, y = wss)) +
  geom_point() +
  geom_line() +
  labs(title = "Elbow Method for optimal k",
       x= "Number of clusters k",
       y = "Total WSS") +
  theme_minimal()
##################

fviz_nbclust(cleaned_data, kmeans, method = 'wss')