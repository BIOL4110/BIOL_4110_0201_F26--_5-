## 03_explore_data

library(here)
library(readr)
library(dplyr)

# filter raw datasets to only include entries from 2008 and 2014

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
  mutate(Plot = as.numeric(Plot),
    Year = as.numeric(Year))

#find matching plots and years across datasets

match_plot <- woody_plots |> 
  inner_join(TreeRegen_plots, by = c("Plot", "Year")) |> 
  inner_join(InvasivePlant_plots, by = c("Plot", "Year")) |> 
  inner_join(DeclineIndex_plots, by = c("Plot", "Year"))

match_plot |> 
  count(Year)

View(TreeRegen)

#rename column name 

TreeRegen <- TreeRegen |> 
  rename(Common_Name = 'Common Name')
TreeRegen <- TreeRegen |> 
  rename(Latin_Name = 'Latin Name')

#list all tree species names by common and Latin name, removes NA values
Trees <- TreeRegen |> 
  distinct(Common_Name, Latin_Name) |>
  na.omit()
View(Trees)

#determined native status of trees returned by the list using The Tree Atlas and compiled into new dataset: TreeSpecies_data 

View(TreeSpecies_data)

#select Species ID and Native status
NativeStatus <- TreeSpecies_data |> 
  select(TreeSpecies_ID, Native)  
  #na.omit()

#add native status to regeneration data by matching species ID
TreeRegenStatus <- TreeRegen |> 
left_join(NativeStatus, by = "TreeSpecies_ID")
View(TreeRegenStatus)

#multiple NA values present, return dead and unknown trees


#calculate total seedling abundance
#sum native seedlings for each plot in each year

NativeSeedlings <- TreeRegenStatus |> 
  filter(Native == "YES") |> 
  group_by(Plot, Year) |> 
  summarise(NativeSeedlings = sum(Total_Seedlings))
#ungroup()

View(NativeSeedlings)

#determine plots with invasive species and match access point with plots

View(InvasivePlant)

select(Plot, AccessPoint)
x_join