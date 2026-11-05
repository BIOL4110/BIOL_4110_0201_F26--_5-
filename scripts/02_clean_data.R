#clean woody debris data

library(dplyr)

Woodydebris_clean <- Woodydebris_data |>
  select(Year, Plot, `Diameter Debris (cm)`)

View(Woodydebris_clean)

DeclineIndex_clean <- DeclineIndex |>
  dplyr::select(Year, Plot, `Decline Index Average`)

View(DeclineIndex_clean)