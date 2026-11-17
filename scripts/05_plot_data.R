
 ### 05_plot_data ###

library(tidyverse)
library(broom)
library(ggplot2)


#create a plot for each hypothesis

#plot 1
ggplot(glm_model_invs_pr, aes(x = factor(invs_pr), y = NativeSeedlings)) +
  geom_boxplot(fill = "lightgrey", color = "black") +
  xlab("Invasive Plant Presence") +
  ylab("Native Seedling Abundance") +
  scale_x_discrete(labels = c("Absent", "Present")) +
  theme_classic()

#plot 2
ggplot(glm_model_DIA,aes(x=))
#plot 3

#AIC values




