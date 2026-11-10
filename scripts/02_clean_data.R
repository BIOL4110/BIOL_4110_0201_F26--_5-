#clean woody debris data

library(dplyr)

Woodydebris_clean <- Woodydebris_data |>
  select(Year, Plot, `Diameter Debris (cm)`)

View(Woodydebris_clean)

DeclineIndex_clean <- DeclineIndex |>
  dplyr::select(Year, Plot, `Decline Index Average`)

View(DeclineIndex_clean)

##already grouped by plot, year, and variable

invasive_presence

CWD_sum

NativeSeedlings

OFBN_dataclean <- NativeSeedlings |> 
  full_join(Woodydebris_clean) |> 
  full_join(DeclineIndex_clean) |> 
  full_join(invasive_presence) |> 
  full_join(CWD_sum) 
  