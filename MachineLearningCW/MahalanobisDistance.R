install.packages("MASS")
install.packages("corpcor")
library(MASS)
library(corpcor)

#Scale data to ensure all variables contribute the same in the calculation of the Mahalanobis distance 
scaled_data <- scale(used_data)

#Convert scaled_data from matrix to data frame to avoid issues assigning the new columns
scaled_data <-as.data.frame(scaled_data)

#Calculate mean and covariance matrix
mean_vector <- colMeans(scaled_data)
cov_matrix <- cov(scaled_data)

#Calculate the Mahalanobis distance for each observation
scaled_data$Mahalanobis <- mahalanobis(scaled_data, center = mean_vector, cov = cov_matrix)

#Determine the threshold for outlier definition
threshold <- qchisq(0.99, df = ncol(scaled_data) - 1)

#Identify the outliers 
scaled_data$outlier <- scaled_data$Mahalanobis > threshold

print(head(scaled_data))
summary(scaled_data$outlier)

#Remove Outliers
cleaned_data <- scaled_data[!scaled_data$outlier, ]

#Remove the Mahalanobis and outlier column from dataset
cleaned_data$Mahalanobis <- NULL
cleaned_data$outlier <- NULL

print(head(cleaned_data))
summary(cleaned_data)