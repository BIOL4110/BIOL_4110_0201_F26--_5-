# BIOL_4110_0201_F26--_5-
Group 5 project - Avery Clandfield, Jakob Ducharme, Keira Stanley, Savanna Spitale, Alecsa Villneuve

## Project Overview

This project will investigate the influence of invasive plants, forest decline, and woody debris on native tree seedling abundance in Ontario Forests. 

This project uses Ontario Forest Biomonitoring Network data from 2008 and 2014.

### Data Source & Citation

Data was obtained from the Ontario Ministry of the Environment, Conservation and Parks Ontario Forest Biomonitoring Network (OFBN).

Government of Ontario, Ministry of the Environment, Conservation and Parks. (n.d.). Ontario Forest Biomonitoring Network [Data set]. Ontario Data Catalogue. Retrieved November 3, 2026, from https://data.ontario.ca/dataset/ontario-forest-biomonitoring-network

### Data Licence

The source data are licensed under the Open Government Licence - Ontario
Contains information licensed under the Open Government Licence - Ontario

We acknowledge the Ontario Ministry of the Environment, Conservation and Parks Ontario Forest Biomonitoring Network program as the source of these data. 

### Obtaining the raw data

Raw CSV files used in this project can be obtained in data/raw 

https://github.com/BIOL4110/BIOL_4110_0201_F26--_5-/tree/main/data/raw

Files used: 
- OFBN_WoodyDebris_data.csv
- OFBN_TreeRegeneration_data.csv
- OFBN_DeclineIndex.csv
- OFBN_Invasiveplant_data.csv
- OFBN_TreeSpecies_data.csv

Alternatively, the original Excel files can be obtained from the Ontario Forest Biomonitoring Network dataset on the Ontario Data Catalogue
but must be converted to CSV before running scripts. 

### Required R packages and versions

This project uses the R package renv to manage packages and ensure reproducibility. 
For more information view: https://rstudio.github.io/renv/articles/renv.html

The renv.lock file will install the required package and versions used in this project. 
To recreate our project environment, open BIOL_4110_Group_5_Project.Rproj and run: renv::restore() in the R console

Packages used: `dplyr`, `ggplot2`, `glmmTMB`, `here`, `performance`, `readr`, `renv`, `see`, `visreg`

Package citations can also be found in docs/package_citations.bib 

Once the required packages have been installed, scripts can be run in the following order:

### Order of Scripts

1. 01_download_data.R
2. 02_clean_data.R 
3. 04_models.R  
4. 05_plot_data.R

The final research report can be found [here](https://github.com/BIOL4110/BIOL_4110_0201_F26--_5-/tree/main/BIOL 4110 Final Report.pdf)
