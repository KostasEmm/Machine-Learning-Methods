install.packages("tidyverse")
install.packages("ggplot2")
install.packages("dplyr")
install.packages("cluster")
install.packages("factoextra")


library(tidyverse)
library(ggplot2)
library(dplyr)
library(cluster)
library(factoextra)

#Calculate eigenvalues and eigenvectors 
eigen_results <- eigen(cov_matrix)

#EigenValues
eigenvalues <- eigen_results$values

#EigenVectors
eigenvectors <- eigen_results$vectors

print("Eigenvalues: ")
print(eigenvalues)
print("Eigenvectors: ")
print(eigenvectors)


pca_data = prcomp(cleaned_data, center = TRUE, scale = TRUE)
summary(pca_data)

#Create a new table with the selected PCs as input variables
data_transformed = as.data.frame(-pca_data$x[,1:7])
head(data_transformed)