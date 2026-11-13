

  ### 04_join_data ###

#source used 
#https://dplyr.tidyverse.org/reference/mutate-joins.html

library(dplyr)

Forest_clean <- TreeRegen_clean |>
  left_join(WoodyDebris_clean, by = c("Year", "Plot")) |>
  left_join(CWD_sum, by = c("Year", "Plot")) |> 
  left_join(DeclineIndex_clean, by = c("Year", "Plot"),
            relationship = "one-to-one") |>
  left_join(InvasivePlant_clean, by = c("Year", "Plot")) |>
  arrange(Year, Plot)

View(Forest_clean)