## 03_explore_data

##useful sources for tidying data include:
#https://github.com/rstudio/cheatsheets/blob/main/data-import.pdf
#https://stat545.stat.ubc.ca/tutorials/tibble_join/
#https://www.washstat.org/seminars/2015/20150428_datascience_docs/data-wrangling-cheatsheet.pdf
#https://dplyr.tidyverse.org/reference/across.html

#other sources used 
# as.integer(): https://stat.ethz.ch/R-manual/R-devel/library/base/html/integer.html
# as.character(): https://stat.ethz.ch/R-manual/R-devel/library/base/html/character.html
# trimws(): https://stat.ethz.ch/R-manual/R-devel/library/base/html/trimws.html
#-> we need to use these to ensure that all years and plots are in the same format to join together final plot

library(dplyr)
library(tidyverse)
library(broom)
library(ggplot2)

#clean woody debris data
WoodyDebris_clean <- Woodydebris_data |>
  select(Year, Plot, `Diameter Debris (cm)`) |>
  filter(Year %in% c(2008, 2014)) |>
  mutate(Year = as.integer(Year), Plot = trimws(as.character(Plot))) |>
  group_by(Year, Plot) |>
  summarise(
    Mean_Debris_Diameter_cm = mean(`Diameter Debris (cm)`, na.rm = TRUE),
    .groups = "drop")

View(WoodyDebris_clean)

#clean treeRegan data
TreeRegen_clean <- TreeRegen_data |>
  select(Year, Plot, Total_Seedlings) |>
  filter(Year %in% c(2008, 2014)) |>
  mutate(Year = as.integer(Year), Plot = trimws(as.character(Plot))) |>
  group_by(Year, Plot) |>
  summarise(
    NativeSeedlings = sum(Total_Seedlings),
    .groups = "drop")

View(TreeRegen_clean)

#clean Invasive Plant data 
InvasivePlant_clean <- InvasivePlant_data |>
  select(Year, Plot, InsidePlot) |>
  filter(Year %in% c(2008, 2014)) |>
  mutate(Year = as.integer(Year), Plot = trimws(as.character(Plot))) |>
  group_by(Year, Plot) |>
  summarise(
    invs_pr = any(InsidePlot %in% "Present"),
    all_absent = all(InsidePlot %in% "Absent"),
    .groups = "drop") |>
  filter(invs_pr | all_absent) |>
  select(Year, Plot, invs_pr)

View(InvasivePlant_clean)

#clean decline index data
DeclineIndex_clean <- DeclineIndex_data |>
  select(Year, Plot, `Decline Index Average`) |>
  filter(Year %in% c(2008, 2014)) |>
  mutate(Year = as.integer(Year), Plot = trimws(as.character(Plot))) |>
  distinct() |>
  arrange(Year, Plot)

View(DeclineIndex_clean)

##column returns sum of Diameter of debris 

CWD_sum <- WoodyDebris |> 
  group_by(Plot, Year) |> 
  summarise(CWD_sum = sum(`Diameter Debris (cm)`, na.rm =  TRUE),
            .groups = "drop")

View(CWD_sum)


#### glm models - didn't end up using used glmmTMB package instead

glm_model_invs_pr <- glm(NativeSeedlings ~ invs_in_plot, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))

glm_model_DIA <- glm(NativeSeedlings ~ DIA, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))

glm_model_CWD <- glm(NativeSeedlings ~ CWD_sum + Year, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))

model_Invasive_CWD <- glm(NativeSeedlings ~ invs_in_plot + CWD_sum + Year, data = OFBN_dataclean, family = Gamma(link = "log"))

model_Invasive_DIA <- glm(NativeSeedlings ~ invs_in_plot + DIA, data = OFBN_dataclean, family = Gamma(link = "log"))

model_Invasive_DIA_CWD <- glm(NativeSeedlings ~ invs_in_plot + DIA + CWD_sum, data = OFBN_dataclean, family = Gamma(link = "log"))

model_CWD_DIA <- glm(NativeSeedlings ~ CWD_sum + DIA, data = OFBN_dataclean, family = Gamma(link = "log"))

# make plots using glm models

#create a plot for each hypothesis for glm models we didn't end up using

# Native VS Invasive in Plot

ggplot(glm_model_invs_pr, aes(x = factor(invs_in_plot), y = NativeSeedlings,fill=factor(invs_in_plot))) +
  geom_boxplot(color = "black") +
  labs(x = "Invasive Plant Presence",
       y = "Native Seedling Abundance",
       fill = "Invasive Presence")+
  scale_x_discrete(labels = c("Absent", "Present")) +
  scale_fill_manual(
    values = c("lightgrey", "darkgreen"),
    labels = c("Absent", "Present")) +
  scale_color_manual(
    values = c("grey40", "darkgreen")) +
  theme_classic()

# Native VS Decline Index Average

ggplot(glm_model_DIA,aes(x=DIA, y=NativeSeedlings))+
  geom_point()+
  geom_smooth(method="lm", color="darkgreen")+
  xlab("Decline Index Average")+
  ylab("Native Seedling Abundance")+
  theme_classic()

# Native VS Woody Debris

ggplot(glm_model_CWD,aes(x=CWD_sum, y=NativeSeedlings))+
  geom_point()+
  geom_smooth(method="lm", color="darkgreen")+
  xlab("Mean Woody Debris Diameter (cm)")+
  ylab("Native Seedling Abundance")+
  theme_classic()


## check if the levels of the logical operator are still the same after converting invasive walk to plot to a factor
if (is.logical(OFBN_dataclean$invs_walk)) {
  OFBN_dataclean$invs_walk <- factor(
    OFBN_dataclean$invs_walk,
    levels = c(FALSE, TRUE),
    labels = c("Absent", "Present"))
}

glmm_invs_walk <- glmmTMB(NativeSeedlings ~ invs_walk + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))


summary(glmm_invs_walk)


# invasive walk plot

invs_walk_vis <- visreg(
  glmm_invs_walk, "invs_walk",
  scale = "response",
  plot = FALSE,
  predict = list(re.form = NA))


ggplot(invs_walk_vis$fit, aes(x = invs_walk)) +
  geom_jitter(
    data = model.frame(glmm_invs_walk),
    aes(y = NativeSeedlings),
    width = 0.15,
    height = 0,
    alpha = 0.4,
    size = 1.4) +
  geom_errorbar(
    aes(ymin = visreg_lwr, ymax = visreg_upr),
    color = "darkgreen",
    width = 0.15,
    linewidth = 1) +
  geom_point(
    aes(y = visreg_fit),
    color = "darkgreen",
    size = 3) +
  labs(x = "Invasive Plant Presence Walk To Plot",
       y = "Native Tree Seedling Abundance") +
  scale_y_log10()+
  theme_classic(base_size = 16)

