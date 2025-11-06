# setting working directory

setwd("~/Documents/MachineLearningCW")
getwd()

#install libraries 
install.packages("readxl")
install.packages("dplyr")
install.packages("knitr")
install.packages("tidyr")
install.packages("ggplot2")
install.packages("ggfortify")
install.packages("factoextra")
install.packages("cluster")
install.packages("cluster.stats")

library(readxl)
library(dplyr)
library(ggplot2)
library(ggfortify)
library(knitr)
library(tidyr)
#load dataset
my_data <- read_excel("Whitewine_v6.xlsx")

#select the variables I'll be working with
used_data = select(my_data,c(1:11))
View(used_data)

#calculate the minimum, maximum and average for each variable
summary_table <- used_data %>%
  summarise(across(everything(), list(
    min = min,
    max = max,
    mean = mean
  ), .names = "{.col}_{.fn}"))
View(summary_table)

#distribution of variables 
plot_histograms <- function(data_frame) {
  variable_names <- names(data_frame)
  for (variable in variable_names) {
    p <- ggplot(data_frame, aes(x = !!sym(variable))) +
      geom_histogram(bins = 30, fill = "skyblue", color = "black") +
      ggtitle(paste("Distribution of", variable)) +
      xlab(variable) +
      ylab("Frequency")
    print(p)
  }
}

# Call the function to plot histograms
plot_histograms(used_data)

#MAHALANOBIS DISTANCE

cov_matrix <-cov(used_data)                                 #Calculate the covariance matrix (describes the covariance between each pair of the data dimensions)
means <- colMeans(used_data)                                #Calculate the mean of each column (the mean of each column, to be used for calculating mahalanobis distance)

mahalanobis_distance <- function(x, means, cov_matrix){     #Function to calculate the mahalanobis distance for an observation 'x'
  x <- matrix(x, nrow = 1)                                  #To ensure x is a 1-row matrix
  means <- matrix(means, nrow = 1)                          # To ensure means is a 1-row matrix
  as.numeric((x - means) %*% solve(cov_matrix) %*% t(x - means))
}

distances <- apply(used_data, 1, mahalanobis_distance, means, cov_matrix) #Apply function to each row
threshold <- quantile(distances, 0.95)                      #Setting up threshold to proceed with elimination
outliers <- used_data[which(distances > threshold), ]       #Identifying outliers
print(outliers)                                             #Output the outliers

cleaned_data <- used_data[which(distances <= threshold), ]  #create a new table with the outliers removed
plot_histograms(cleaned_data)                               #plot histograms to see the data with outliers removed






#compare summary tables for used_data and cleaned data
#calculate the minimum, maximum and average for each variable
summary_table_for_used_data <- used_data %>%
  summarise(across(everything(), list(
    min = min,
    max = max,
    mean = mean
  ), .names = "{.col}_{.fn}"))
summary_table_for_cleaned_data <- cleaned_data %>%
  summarise(across(everything(), list(
    min = min,
    max = max,
    mean = mean
  ), .names = "{.col}_{.fn}"))

View(summary_table_for_used_data)
View(summary_table_for_cleaned_data)

#SCALING DATA
scaled_data <- scale(cleaned_data[, 1:11]) #perform z-score normalization

#DETERMINING THE NUMBER OF CLUSTERS (NBclust, Elbow, Gap statistics and silhouette methods)

#NBclust

set.seed(34)
clusterNo <- NbClust(scaled_data,distance = "euclidean", min.nc=2, max.nc = 10, method = "kmeans",index = "all")



#Elbow method
#fviz_nbclust(scaled_data, kmeans, method= "wss") + 
#geom_vline(xintercept = nb_clusters, linetype = 2, color = "red") #geom_vline will add the vertical line at the number of clusters suggested by NbClust

k =2:10
set.seed(12)
WSS=sapply(k,function(k){kmeans(scaled_data,centers = k)$tot.withinss})
plot(k,WSS,type="l",xlab="Number of k",ylab="Within sum of squares")


#Gap Statistics
set.seed(123)
gap_stat <- clusGap(scaled_data, FUN = kmeans, nstart = 25, K.max = 15, B = 50)
print(gap_stat)
fviz_gap_stat(gap_stat)
#nstart: set number of random sets for the initial centroids
#B: number of Monte Carlo (bootstrap) samples

#Silhouette Method
sil <- silhouette(kmeans(scaled_data, centers= nb_clusters)$cluster, dist(scaled_data))
fviz_silhouette(sil)

silhouette_widths <- data.frame(
  k = integer(0),
  silhouette_width = numeric(0)
)

#Setting up a loop to test different number of clusters
for (k in 2:15){
  set.seed(123)
  km.res <- kmeans(scaled_data, centers = k, nstart = 25, iter.max = 50)
  ss <- silhouette(km.res$cluster, dist(scaled_data))
  avg_sil_width <- mean(ss[, 'sil_width'])
  silhouette_widths <- rbind(silhouette_widths, data.frame(k, silhouette_width = avg_sil_width))
}

#Find the number of clusters with the maximum average silhouette width
optimal_cluster <- silhouette_widths[which.max(silhouette_widths$silhouette_width), "k"]

#Plot silhouette width by number of clusters
ggplot(silhouette_widths, aes(x = k, y = silhouette_width)) + 
  geom_line() + 
  geom_point() + 
  scale_x_continuous(breaks = 2:15) +
  theme_minimal() +
  ggtitle("Silhouette Width by Number of Clusters")

#Visualise the silhouette plot for the optimal number of clusters
km.res <- kmeans(scaled_data, centers = optimal_cluster, nstart = 25)
ss <- silhouette(km.res$cluster, dist(scaled_data))
fviz_silhouette(ss) + ggtitle(paste("Silhouette Analysis k=", optimal_cluster))

#K-MEANS

optimal_k <- 2
kc <- kmeans(cleaned_data, 2)
fviz_cluster(kc, data = scaled_data)
kc









