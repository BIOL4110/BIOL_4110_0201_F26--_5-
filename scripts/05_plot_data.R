
 ### 05_plot_data ###

library(tidyverse)
library(broom)
library(ggplot2)


#create a plot for each hypothesis

#plot 1
ggplot(OFBN_dataclean, aes(x = factor(invs_in_plot), y = NativeSeedlings,fill=factor(invs_in_plot))) +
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




  install.packages("visreg")
  library(visreg)
  
  OFBN_dataclean$invs_in_plot <- factor(
    OFBN_dataclean$invs_in_plot,
    levels = c(0, 1),
    labels = c("Absent", "Present")
  )
  
  
  glmm_invs_plot <- glmmTMB(
    NativeSeedlings ~ invs_in_plot + Year + (1|Plot),
    data = OFBN_dataclean,
    family = Gamma(link = "log")
  )
  
  
  visreg(glmm_invs_plot, "invs_in_plot",
         scale = "response",
         gg = TRUE)
  
  
  visreg(glmm_DIA, "Decline Index Average",
         scale = "response",
         gg = TRUE)
  
