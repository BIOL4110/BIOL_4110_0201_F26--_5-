# 04_models


## Make glmm Models
library(ggplot2)
library(dplyr)
library(performance)
install.packages("glmmTMB")
library(glmmTMB)
install.packages("see")
library(see)
#################################Invasive vs Native Seedling Abundance Model ##############################################################################################

## check if the levels of the logical operator are still the same after converting invasive in plot to a factor
if (is.logical(OFBN_dataclean$invs_in_plot)) {
  OFBN_dataclean$invs_in_plot <- factor(
    OFBN_dataclean$invs_in_plot,
    levels = c(FALSE, TRUE),
    labels = c("Absent", "Present"))
}

glmm_invs_plot <- glmmTMB(NativeSeedlings ~ invs_in_plot + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))


summary(glmm_invs_plot)

## ensure that model fit our data
# check_model(glmm_invs_plot)

## check if the levels of the logical operator are still the same after converting invasive walk to plot to a factor
if (is.logical(OFBN_dataclean$invs_walk)) {
  OFBN_dataclean$invs_walk <- factor(
    OFBN_dataclean$invs_walk,
    levels = c(FALSE, TRUE),
    labels = c("Absent", "Present"))
}

glmm_invs_walk <- glmmTMB(NativeSeedlings ~ invs_walk + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))


summary(glmm_invs_walk)

## ensure that model fit our data
# check_model(glmm_invs_walk)

################################# Native Seedling vs Decline index ########################################################################################################

glmm_DIA <- glmmTMB(NativeSeedlings ~ DIA + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

summary(glmm_DIA)

## ensure that model fit our data
#check_model(glmm_DIA)

######################################### Native vs CWD ###################################################################################################################

glmm_CWD <- glmmTMB(NativeSeedlings ~ CWD_sum + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

summary(glmm_CWD)

## ensure that model fit our data
# check_model(glmm_CWD)

################################### Null model with just year #############################################################################################################

glmm_year <- glmmTMB(NativeSeedlings ~ Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

summary(glmm_year)

## ensure that model fit our data
# check_model(glmm_year)

################################# Multiple predictor models ###############################################################################################################

glmm_model_Invasive_CWD <- glmmTMB(NativeSeedlings ~ invs_in_plot + CWD_sum + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

glmm_model_Invasive_DIA <- glmmTMB(NativeSeedlings ~ invs_in_plot + DIA + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

glmm_model_Invasive_DIA_CWD <- glmmTMB(NativeSeedlings ~ invs_in_plot + DIA + CWD_sum + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

glmm_model_CWD_DIA <- glmmTMB(NativeSeedlings ~ CWD_sum + DIA + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))


## ensure that model fit our data
# check_model(glmm_model_Invasive_CWD)
# check_model(glmm_model_Invasive_DIA)
# check_model(glmm_model_Invasive_DIA_CWD)
# check_model(glmm_model_CWD_DIA)


####################################### AIC ###############################################################################################################################

AIC(glmm_invs_plot, glmm_invs_walk, glmm_DIA, glmm_CWD, glmm_year, glmm_model_Invasive_CWD, glmm_model_Invasive_DIA, glmm_model_Invasive_DIA_CWD, glmm_model_CWD_DIA)


### Confidence Intervals ###

confint(glmm_invs_plot, method = "wald")
confint(glmm_invs_walk, method = "wald")
confint(glmm_DIA, method = "wald")
confint(glmm_CWD, method = "wald")
confint(glmm_year, method = "wald")


