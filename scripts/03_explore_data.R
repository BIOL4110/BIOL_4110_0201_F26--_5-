## 03_explore_data

library(here)
library(readr)
library(dplyr)
library(ggplot2)

# filter raw datasets for entries only from 2008 and 2014

WoodyDebris <- Woodydebris_data |> 
  filter(Year %in% c(2008, 2014))
  
TreeRegen <- TreeRegen_data |> 
  filter(Year %in% c(2008, 2014))

InvasivePlant <- InvasivePlant_data |> 
  filter(Year %in% c(2008, 2014))

DeclineIndex <- DeclineIndex_data |> 
  filter(Year %in% c(2008, 2014))

#remove repeated plot - year entries

woody_plots <- WoodyDebris |> 
  distinct(Plot, Year)
  
TreeRegen_plots <- TreeRegen |> 
  distinct(Plot, Year)

InvasivePlant_plots <- InvasivePlant |> 
  distinct(Plot, Year)
  
DeclineIndex_plots <- DeclineIndex |> 
  distinct(Plot, Year)

#coerce Year column to only return numeric values
DeclineIndex_plots <- DeclineIndex_plots |> 
  mutate(Year = as.numeric(Year))

#find matching plots and years across datasets

match_plot <- woody_plots |> 
  inner_join(TreeRegen_plots, by = c("Plot", "Year")) |> 
  inner_join(InvasivePlant_plots, by = c("Plot", "Year")) |> 
  inner_join(DeclineIndex_plots, by = c("Plot", "Year"))

match_plot |> 
  count(Year)


