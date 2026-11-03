# import datasets

library(here)

Woodydebris_data <- readxl::read_excel(
  here::here("data", "raw", "OFBN_WoodyDebris_data.xlsx"), sheet = "WoodyDebris")

TreeRegen_data <- readxl::read_excel(
  here::here("data", "raw", "OFBN_TreeRegeneration_data.xlsx"), sheet = "Regen_Data")

IndividualMatureTree_data <- readxl::read_excel(
  here::here("data", "raw", "OFBN_IndividualMatureTree_data.xlsx"), sheet = "MatureTree")

DeclineIndex_data <- readxl::read_excel(
  here::here("data", "raw", "OFBN_DeclineIndex.xlsx"), sheet = "DI Plot-Year Averages")

InvasivePlant_data <- readxl::read_excel(
  here::here("data", "raw", "OFBN_Invasiveplant_data.xlsx"), sheet = "Invasive_Presences")


