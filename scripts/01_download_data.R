# import datasets

library(here)

chond_data <- read.csv( here::here("data", "raw", "chond-data.csv")) 
head(chond_data)

parity_data <- readxl::read_excel(
  here::here("data", "raw", "parity_data.xlsx"))


