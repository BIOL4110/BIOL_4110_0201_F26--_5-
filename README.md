# BIOL_4110_0201_F26--_5-
Group 5 projects

## Project Overview

This project will investigate the influence of invasive plants, forest decline, and woody debris on native tree seedling abundance in Ontario Forests. 

This project uses Ontario Forest Biomonitoring Network data from 2008 and 2014.

### Data Source & Citation

Data was obtained from the Ontario Ministry of the Environment, Conservation and Parks Ontario Forest Biomonitoring Network (OFBN).

Government of Ontario, Ministry of the Environment, Conservation and Parks. (n.d.). Ontario Forest Biomonitoring Network [Data set]. Ontario Data Catalogue. Retrieved November 3, 2026, from https://data.ontario.ca/dataset/ontario-forest-biomonitoring-network

Files used: 
- OFBN_WoodyDebris_data.csv
- OFBN_TreeRegeneration_data.csv
- OFBN_DeclineIndex.csv
- OFBN_Invasiveplant_data.csv
- OFBN_TreeSpecies_data.csv

### Data Licence

The source data are licensed under the Open Government Licence - Ontario
Contains information licensed under the Open Government Licence - Ontario

We acknowledge the Ontario Ministry of the Environment, Conservation and Parks Ontario Forest Biomonitoring Network program as the source of these data. 

#Obtaining the raw data#

Visit github repository: 
https://github.com/BIOL4110/BIOL_4110_0201_F26--_5-/tree/main/data/raw

### Order of Scrips

1. 01_download_data.R
2. 02_clean_data.R
3. 03_explore_data.R
4. 04_join_data.R
5. 05_plot_data.R
6. data_dictionary.R

### Required R packages and versions

This project uses the R package renv to manage packages and ensure reproducibility. 
For more information view: https://rstudio.github.io/renv/articles/renv.html

The renv.lock file records package names and versions used in this project. 
To recreate our project environment, open BIOL_4110_Group_5_Project.Rproj and run: renv::restore()

Package citations can be found in docs/package_citations.bib

"broom_1.0.13"
"DHARMa_0.5.1"
"dplyr_1.2.1"
"ggplot2_4.0.3"
"here_1.0.2"
"performance_0.19.0"
"readr_2.2.0"
"tidyverse_2.0.0" 
"data.table"



