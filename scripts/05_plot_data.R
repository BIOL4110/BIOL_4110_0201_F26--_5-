
 ### 05_plot_data ###

library(tidyverse)
library(broom)
library(ggplot2)


#create a plot for each hypothesis

#plot 1
ggplot(glm_model_invs_pr, aes(x = factor(invs_pr), y = NativeSeedlings,fill=factor(invs_pr))) +
  geom_boxplot(color = "black") +
  labs(x = "Invasive Plant Presence",
    y = "Native Seedling Abundance",
    fill = "Invasive Presence")+
  scale_x_discrete(labels = c("Absent", "Present")) +
  scale_fill_manual(
    values = c("lightgrey", "darkgreen"),
    labels = c("Absent", "Present")
  ) +
  scale_color_manual(
    values = c("grey40", "darkgreen")
  ) +
  theme_classic()

#plot 2
ggplot(glm_model_DIA,aes(x=`Decline Index Average`, y=NativeSeedlings))+
  geom_point()+
  geom_smooth(method="lm", color="darkgreen")+
  xlab("Decline Index Average")+
  ylab("Native Seedling Abundance")+
  theme_classic()
#plot 3
  ggplot(glm_model_CWD,aes(x=CWD_sum, y=NativeSeedlings))+
    geom_point()+
    geom_smooth(method="lm", color="darkgreen")+
  xlab("Mean Woody Debris Diameter (cm)")+
    ylab("Native Seedling Abundance")+
    theme_classic()





