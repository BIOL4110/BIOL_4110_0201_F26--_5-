## Make Linear Models
library(ggplot2)
library(dplyr)
library(performance)
# install.packages("DHARMa")
library(DHARMa)
install.packages("glmmTMB")
library(glmmTMB)

#################################Invasive vs Native Seedling Abundance Model ##########################################################

glmm_invs_plot <- glmmTMB(NativeSeedlings ~ invs_in_plot + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

glmm_invs_walk <- glmmTMB(NativeSeedlings ~ invs_walk + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

summary(glmm_invs_plot)

summary(glmm_invs_walk)


################################# Native Seedling vs Decline index ####################################################################

glmm_DIA <- glmmTMB(NativeSeedlings ~ `Decline Index Average` + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

summary(glmm_DIA)

# check_model(glmm_DIA)

######################################### Native vs CWD ###############################################################################

glmm_CWD <- glmmTMB(NativeSeedlings ~ CWD_sum + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

summary(glmm_CWD)


# check_model(glmm_CWD)

################################### Null model with just year #########################################################################

glmm_year <- glmmTMB(NativeSeedlings ~ Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

summary(glmm_year)

# check_model(glmm_year)

################################# Multiple predictor models ###########################################################################

glmm_model_Invasive_CWD <- glmmTMB(NativeSeedlings ~ invs_in_plot + CWD_sum + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

glmm_model_Invasive_DIA <- glmmTMB(NativeSeedlings ~ invs_in_plot + `Decline Index Average` + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

glmm_model_Invasive_DIA_CWD <- glmmTMB(NativeSeedlings ~ invs_in_plot + `Decline Index Average` + CWD_sum + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

glmm_model_CWD_DIA <- glmmTMB(NativeSeedlings ~ CWD_sum + `Decline Index Average` + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

# check_model(glmm_model_Invasive_CWD)
# check_model(glmm_model_Invasive_DIA)
# check_model(glmm_model_Invasive_DIA_CWD)
# check_model(glmm_model_CWD_DIA)

# OFBN_dataclean$Plot <- factor(OFBN_dataclean$Plot)

####################################### AIC ##################################################################

AIC(glmm_invs_plot, glmm_invs_walk, glmm_DIA, glmm_CWD, glmm_year, glmm_model_Invasive_CWD, glmm_model_Invasive_DIA, glmm_model_Invasive_DIA_CWD, glmm_model_CWD_DIA)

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
