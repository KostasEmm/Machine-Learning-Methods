library(NbClust)

set.seed(26)

nb <- NbClust(data_transformed, distance = "euclidean", min.nc = 2, max.nc = 15, method = "kmeans", index = "all")

barplot(table(nb$Best.n[1,]),
        xlab = "Number of Clusters",
        ylab = "Number of Criteria",
        main = "Best Number of Clusters Recommended by different Indices")