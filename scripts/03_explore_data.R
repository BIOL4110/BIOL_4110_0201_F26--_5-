## 03_explore_data

library(here)
library(readr)
library(dplyr)
library(ggplot2)

## import dataset

chond_data <- read.csv( here::here("data", "raw", "chond-data.csv")) 


# lists all 20 ray species for our project

ray_species <- c("Leucoraja_naevus", 
                 "Leucoraja_erinacea",
                 "Leucoraja_ocellata", 
                 "Amblyraja_radiata",  
                 "Raja_miraletus", 
                 "Raja_montagui",  
                 "Raja_microocellata", 
                 "Raja_brachyura",  
                 "Raja_asterias", 
                 "Raja_clavata",  
                 "Beringraja_binoculata",  
                 "Torpedo_californica",  
                 "Torpedo_marmorata", 
                 "Torpedo_torpedo", 
                 "Rhinobatos_productus", 
                 "Aetobatus_flagellum", 
                 "Myliobatis_californicus", 
                 "Manta_birostris", 
                 "Dasyatis_americana", 
                 "Pteroplatytrygon_violacea" 
  
)

## create ray dataset
ray_data <- chond_data |> 
  filter(species %in% ray_species) |> 
  select("id",
           "species",
           "maxwt_all",
           "log_wt",
           "rmax",
           "t_median",
           "t_med_corr",
           "invtemp",
           "invtemp_scaled",
           "depth_median",
           "depth_scaled"
    )
print(ray_data)
View(ray_data)
