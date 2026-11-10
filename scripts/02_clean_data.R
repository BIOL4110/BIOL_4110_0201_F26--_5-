#clean woody debris data

library(dplyr)


DeclineIndex_clean <- DeclineIndex |>
  dplyr::select(Year, Plot, `Decline Index Average`)

View(DeclineIndex_clean)

##already grouped by plot, year, and variable

invasive_presence

CWD_sum

NativeSeedlings

OFBN_dataclean <- NativeSeedlings |> 
  full_join(DeclineIndex_clean) |> 
  full_join(invasive_presence) |> 
  full_join(CWD_sum) 
OFBN_dataclean  
