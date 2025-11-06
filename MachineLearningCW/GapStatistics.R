#####################################
install.packages("cluster")
library(cluster)

set.seed(123)

gap_stat <- clusGap(cleaned_data, FUNcluster = kmeans , K.max = 10, B = 50)

print(gap_stat)
plot(gap_stat, main = "Gap Statistics Plot")
####################################

library(factoextra)

fviz_nbclust(cleaned_data, kmeans, method = 'gap_stat')

