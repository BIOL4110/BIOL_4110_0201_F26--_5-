
    ## Clean All Data ##

#additional sources used
#https://stat.ethz.ch/R-manual/R-devel/library/base/html/any.html
#https://stat.ethz.ch/R-manual/R-devel/library/base/html/all.html

library(dplyr)

#clean woody debris data
WoodyDebris_clean <- Woodydebris_data |>
  select(Year, Plot, `Diameter Debris (cm)`) |>
  filter(Year %in% c(2008, 2014)) |> 
  mutate(Year = as.integer(Year), Plot = trimws(as.character(Plot)))|>
  group_by(Year, Plot) |>
  summarise(
    Mean_Debris_Diameter_cm = mean(`Diameter Debris (cm)`, na.rm = TRUE),
    .groups = "drop")

View(WoodyDebris_clean)

#clean treeRegan data
TreeRegen_clean <- TreeRegen_data |>
  select(Year, Plot, Total_Seedlings) |>
  filter(Year %in% c(2008, 2014)) |>
  mutate(Year = as.integer(Year), Plot = trimws(as.character(Plot))) |>
  group_by(Year, Plot) |>
  summarise(
    NativeSeedlings = sum(Total_Seedlings),
    .groups = "drop")

View(TreeRegen_clean)

#clean Invasive Plant data 
InvasivePlant_clean <- InvasivePlant_data |>
  select(Year, Plot, InsidePlot) |>
  filter(Year %in% c(2008, 2014)) |>
  mutate(Year = as.integer(Year), Plot = trimws(as.character(Plot))) |>
  group_by(Year, Plot) |>
  summarise(
    invs_pr = any(InsidePlot %in% "Present"),
    all_absent = all(InsidePlot %in% "Absent"),
    .groups = "drop") |>
  filter(invs_pr | all_absent) |>
  select(Year, Plot, invs_pr)

View(InvasivePlant_clean)

#clean decline index data
DeclineIndex_clean <- DeclineIndex_data |>
  select(Year, Plot, `Decline Index Average`) |>
  filter(Year %in% c(2008, 2014)) |>
  mutate(Year = as.integer(Year), Plot = trimws(as.character(Plot))) |> 
  distinct() |>
  arrange(Year, Plot)

View(DeclineIndex_clean)



