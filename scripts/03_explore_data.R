## 03_explore_data

##useful sources for tidying data include:
#https://github.com/rstudio/cheatsheets/blob/main/data-import.pdf
#https://stat545.stat.ubc.ca/tutorials/tibble_join/
#https://www.washstat.org/seminars/2015/20150428_datascience_docs/data-wrangling-cheatsheet.pdf
#https://dplyr.tidyverse.org/reference/across.html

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
  filter(Year %in% c(2008, 2014)) |> 
  mutate(Plot = as.numeric(Plot),
         Year = as.numeric(Year))

#remove repeated plot - year entries

woody_plots <- WoodyDebris |> 
  distinct(Plot, Year)
  
TreeRegen_plots <- TreeRegen |> 
  distinct(Plot, Year)

InvasivePlant_plots <- InvasivePlant |> 
  distinct(Plot, Year)
  
DeclineIndex_plots <- DeclineIndex |> 
  distinct(Plot, Year)

#find matching plots and years across datasets

match_plot <- woody_plots |> 
  inner_join(TreeRegen_plots, by = c("Plot", "Year")) |> 
  inner_join(InvasivePlant_plots, by = c("Plot", "Year")) |> 
  inner_join(DeclineIndex_plots, by = c("Plot", "Year"))

match_plot |> 
  count(Year)

##Wanted to determine what tree species we were working with
#rename column name 

TreeRegen <- TreeRegen |> 
  rename(Common_Name = 'Common Name',
        Latin_Name = 'Latin Name')

#list all tree species names by common and Latin name, removes NA values
Trees <- TreeRegen |> 
  distinct(Common_Name, Latin_Name) |>
  na.omit()

#determined native status of trees returned by the list using The Tree Atlas and compiled into new dataset: TreeSpecies_data 
View(TreeSpecies_data)

#select Species ID and Native status
NativeStatus <- TreeSpecies_data |> 
select(TreeSpecies_ID, Native)  

#add native status to regeneration data by matching species ID
TreeRegenStatus <- TreeRegen |> 
left_join(NativeStatus, by = "TreeSpecies_ID")

#multiple NA values present, return dead and unknown trees


#calculate total seedling abundance
#sum native seedlings for each plot in each year

NativeSeedlings <- TreeRegenStatus |> 
  filter(Native == "YES") |> 
  group_by(Plot, Year) |> 
  summarise(NativeSeedlings = sum(Total_Seedlings), .groups = "drop") 

#determine plots with invasive species and match access point with plots

## returns column with invasive presences where TRUE = Present, FALSE = Absent
#invasive_presence <- InvasivePlant |> 
 # group_by(Plot, Year) |> 
  #summarise(invs_pr = any(if_any(
   # c(AccessPoint, WalktoPlot, InsidePlot), ~ .x == "Present"
  #), na.rm = TRUE), .groups = "drop") 

##use this instead if you are only interested in observations Inside plot
##TA had originally suggested AccessPoint, WalktoPlot, and Inside plot but this would change our results
## returns column with invasive presences where TRUE = Present, FALSE = Absent
invasive_plot <- InvasivePlant |> 
  group_by(Plot, Year) |> 
  summarise(invs_in_plot = any(InsidePlot == "Present", na.rm = TRUE) == TRUE, 
    .groups = "drop")

View(invasive_plot)

## decline index change from character to numeric

DeclineIndex_clean <- DeclineIndex |> 
  dplyr::select(Year, Plot, `Decline Index Average`) |> 
  mutate(Plot = as.numeric(Plot),
         Year = as.numeric(Year)) |> 
  filter(Plot != "2")


## column returns invasice presence in walk to plot
invasive_walk <- InvasivePlant |> 
  group_by(Plot, Year) |> 
  summarise(invs_walk = any(WalktoPlot == "Present", na.rm = TRUE) == TRUE, 
            .groups = "drop")

##column returns sum of Diameter of debris 
CWD_sum <- WoodyDebris |> 
  group_by(Plot, Year) |> 
  summarise(CWD_sum = sum(`Diameter Debris (cm)`, na.rm = TRUE),
            .groups = "drop") |> 
  filter(Plot != "2")

## Standardize data

match_plot$Plot <- as.character(match_plot$Plot)
NativeSeedlings$Plot <- as.character(NativeSeedlings$Plot)
DeclineIndex_clean$Plot <- as.character(DeclineIndex_clean$Plot)
invasive_plot$Plot <- as.character(invasive_plot$Plot)
CWD_sum$Plot <- as.character(CWD_sum$Plot)
invasive_walk$Plot <- as.character(invasive_walk$Plot)

#merge into one complete clean dataset
#if using only inside plot observations change "invasive_presence" to "invasive_plot"
OFBN_dataclean <- match_plot |> 
left_join(NativeSeedlings, by = c("Plot", "Year")) |> 
left_join(DeclineIndex_clean, by = c("Plot", "Year")) |> 
left_join(CWD_sum, by = c("Plot", "Year")) |> 
  left_join(invasive_walk, by = c("Plot", "Year")) |> 
left_join(invasive_plot, by = c("Plot", "Year"))
View(OFBN_dataclean)
