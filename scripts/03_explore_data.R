## 03_explore_data

##useful sources for tidying data include:
#https://github.com/rstudio/cheatsheets/blob/main/data-import.pdf
#https://stat545.stat.ubc.ca/tutorials/tibble_join/
#https://www.washstat.org/seminars/2015/20150428_datascience_docs/data-wrangling-cheatsheet.pdf
#https://dplyr.tidyverse.org/reference/across.html

library(here)
library(readr)
library(dplyr)
library(data.table)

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
  rename(Common_Name = 'Common.Name')
TreeRegen <- TreeRegen |> 
  rename(Latin_Name = 'Latin.Name')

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
  summarise(NativeSeedlings = sum(Total_Seedlings)) |> 
  ungroup()

View(NativeSeedlings)

#determine plots with invasive species and match access point with plots

View(InvasivePlant)

invasive_presence3 = c() 
plot_list <- sort(unique(InvasivePlant$Plot))
year_list <-sort(unique(InvasivePlant$Year))
for (plot_num in plot_list) {
  for (year_num in year_list) {
    plot_year_data <- InvasivePlant[InvasivePlant$Plot==plot_num & InvasivePlant$Year == year_num,]
    if (nrow(plot_year_data)== 0) {next}
    if (any(plot_year_data[c("AccessPoint", "WalktoPlot", "InsidePlot")] == "Present", na.rm = TRUE)){
      invasive_presence3[paste(year_num, plot_num, sep = '_')] = "Present"
    } else {
      invasive_presence3[paste(year_num, plot_num, sep = '_')] = "Absent"  
    }
  }}

invasives <- data.table::rbindlist(invasive_presence3)



##TA wrote this; unsure if it works 
invasive_presence2 <-  InvasivePlant |> 
  mutate(invs_pr = case_when(if_any(AccessPoint == "Present",
                     WalktoPlot == "Present",
                     InsidePlot == "Present") ~ 1,
                     Observations == 	"No invasive species observed at access, along trail or in plot" ~ 0)) |> 
           distinct(Plot, Date, .keep_all = T)

## use this for clean dataset; returns column with invasive presences where TRUE = Present, FALSE = Absent
invasive_presence <- InvasivePlant |> 
  group_by(Plot, Year) |> 
    summarise(invs_pr = any(if_any(c(AccessPoint, WalktoPlot, InsidePlot), ~ .x == "Present"), na.rm = TRUE)) |>
      ungroup()


## decline index change from character to numeric

DeclineIndex_clean <- DeclineIndex |> 
  dplyr::select(Year, Plot, `Decline Index Average`) |> 
  mutate(Plot = as.numeric(Plot),
         Year = as.numeric(Year))

##column returns sum of Diameter of debris 

CWD_sum <- WoodyDebris |> 
  group_by(Plot, Year) |> 
  summarise(CWD_sum = sum(`Diameter Debris (cm)`)) |> 
  na.omit() |> 
  ungroup()
