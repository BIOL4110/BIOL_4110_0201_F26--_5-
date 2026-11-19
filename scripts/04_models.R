## Make Linear Models
library(ggplot2)
library(dplyr)
library(performance)
install.packages("DHARMa")
library(DHARMa)


####### Invasive vs Native Seedling Abundance Model ##########

#glm_model_invs_pr <- glm(NativeSeedlings ~ invs_pr, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))

glmm_invs_plot <- glmmTMB(NativeSeedlings ~ invs_in_plot + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

glmm_invs_walk <- glmmTMB(NativeSeedlings ~ invs_walk + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

summary(glmm_invs_plot)

summary(glmm_invs_walk)

#check_model(glm_model_invs_pr)
#summary(glm_model_invs_pr)


####### Native Seedling vs Decline index ########

#glm_model_DIA <- glm(NativeSeedlings ~ `Decline Index Average`, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))

glmm_DIA <- glmmTMB(NativeSeedlings ~ `Decline Index Average` + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

summary(glmm_DIA)

check_model(glm_model_DIA)
summary(glm_model_DIA)

# Test model
sim_res_model <- simulateResiduals(fittedModel = glm_model_DIA)
testCategorical(sim_res_model, catPred = OFBN_dataclean$`Decline Index Average`)

###### Native vs CWD #######

# glm_model_CWD <- glm(NativeSeedlings ~ CWD_sum + Year, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))

glmm_CWD <- glmmTMB(NativeSeedlings ~ CWD_sum + Year + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

summary(glmm_CWD)

# summary(glm_model_CWD)

# check_model(glm_model_CWD)

## add null model with just year

glmm_year <- glmmTMB(NativeSeedlings ~ Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

summary(glmm_year)

# sim_res_model_CDW <- simulateResiduals(fittedModel = glm_model_CWD)
# testQuantiles(sim_res_model_CWD, predictor = model.frame(glm_model_CWD)$CWD_sum)

### multiple predictor models ####

# model_Invasive_CWD <- glm(NativeSeedlings ~ invs_pr + CWD_sum + Year, data = OFBN_dataclean, family = Gamma(link = "log"))

# summary(model_Invasive_CWD)
# check_model(model_Invasive_CWD)

glmm_model_Invasive_CWD <- glmmTMB(NativeSeedlings ~ invs_in_plot + CWD_sum + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))


# model_Invasive_DIA <- glm(NativeSeedlings ~ invs_pr + `Decline Index Average`, data = OFBN_dataclean, family = Gamma(link = "log"))

glmm_model_Invasive_DIA <- glmmTMB(NativeSeedlings ~ invs_in_plot + `Decline Index Average` + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))


# model_Invasive_DIA_CWD <- glm(NativeSeedlings ~ invs_pr + `Decline Index Average` + CWD_sum, data = OFBN_dataclean, family = Gamma(link = "log"))

glmm_model_Invasive_DIA_CWD <- glmmTMB(NativeSeedlings ~ invs_in_plot + `Decline Index Average` + CWD_sum + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))


# model_CWD_DIA <- glm(NativeSeedlings ~ CWD_sum + `Decline Index Average`, data = OFBN_dataclean, family = Gamma(link = "log"))

glmm_model_CWD_DIA <- glmmTMB(NativeSeedlings ~ CWD_sum + `Decline Index Average` + Year + (Plot|1), data = OFBN_dataclean, family = Gamma(link = "log"))

# OFBN_dataclean$Plot <- factor(OFBN_dataclean$Plot)

glmm_model_Invasive_DIA_CWD <- glmmTMB(NativeSeedlings ~ invs_in_plot + `Decline Index Average` + CWD_sum + Year + (1|Plot), data = OFBN_dataclean, family = Gamma(link = "log"))

summary(mod)

check_model(mod)

## AIC

AIC(glmm_invs_pr, glm_model_DIA, glm_model_CWD, model_Invasive_DIA, model_Invasive_DIA_CWD, model_Invasive_CWD, model_CWD_DIA)


