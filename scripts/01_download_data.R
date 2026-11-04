# import datasets

library(here)

Woodydebris_data <- readr::read_csv(
  here::here("data", "raw", "OFBN_WoodyDebris_data.csv")
)

TreeRegen_data <- readr::read_csv(
  here::here("data", "raw", "OFBN_TreeRegeneration_data.csv"))

IndividualMatureTree_data <- readr::read_csv(
  here::here("data", "raw", "OFBN_IndividualMatureTree_data.csv"))

DeclineIndex_data <- readr::read_csv(
  here::here("data", "raw", "OFBN_DeclineIndex.csv"))

InvasivePlant_data <- readr::read_csv(
  here::here("data", "raw", "OFBN_Invasiveplant_data.csv"))

TreeSpecies_data <- readr::read_csv(
  here::here("data", "raw", "OFBN_TreeSpecies_data.csv"))


