install.packages("readxl")

library(readxl)

my_data <- read_excel("Whitewine_v6.xlsx")

used_data <- my_data[,1:11]

quality_table <- my_data[,12]

