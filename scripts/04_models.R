## Make Linear Models
library(ggplot2)
library(dplyr)
library(performance)
install.packages("DHARMa")
library(DHARMa)


####### Invasive vs Native Seedling Abundance Model ##########

glm_model_invs_pr <- glm(NativeSeedlings ~ invs_pr, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))


check_model(glm_model_invs_pr)
summary(glm_model_invs_pr)

ggplot(glm_model_invs_pr, aes(x = factor(invs_pr), y = NativeSeedlings)) +
  geom_boxplot(fill = "lightgrey", color = "black") +
  xlab("Invasive Plant Presence") +
  ylab("Native Seedling Abundance") +
  scale_x_discrete(labels = c("Absent", "Present")) +
  theme_classic()


####### Native Seedling vs Decline index ########

glm_model_DIA <- glm(NativeSeedlings ~ `Decline Index Average`, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))


check_model(glm_model_DIA)
summary(glm_model_DIA)

# Test model
sim_res_model <- simulateResiduals(fittedModel = glm_model_DIA)
testCategorical(sim_res_model, catPred = OFBN_dataclean$`Decline Index Average`)

###### Native vs CWD #######

glm_model_CWD <- glm(NativeSeedlings ~ CWD_sum, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))


summary(glm_model_CWD)

check_model(glm_model_CWD)


# sim_res_model_CDW <- simulateResiduals(fittedModel = glm_model_CWD)
# testQuantiles(sim_res_model_CWD, predictor = model.frame(glm_model_CWD)$CWD_sum)

### multiple predictor models ####

model_Invasive_CWD <- glm(NativeSeedlings ~ invs_pr + CWD_sum, data = OFBN_dataclean, family = Gamma(link = "log"))

model_Invasive_DIA <- glm(NativeSeedlings ~ invs_pr + `Decline Index Average`, data = OFBN_dataclean, family = Gamma(link = "log"))

model_Invasive_DIA_CWD <- glm(NativeSeedlings ~ invs_pr + `Decline Index Average` + CWD_sum, data = OFBN_dataclean, family = Gamma(link = "log"))

model_CWD_DIA <- glm(NativeSeedlings ~ CWD_sum + `Decline Index Average`, data = OFBN_dataclean, family = Gamma(link = "log"))



## AIC

AIC(glm_model_invs_pr, glm_model_DIA, glm_model_CWD, model_Invasive_DIA, model_Invasive_DIA_CWD, model_Invasive_CWD, model_CWD_DIA)


## Checks number of observations
nobs(glm_model_CWD)
nobs(glm_model_DIA)
nobs(glm_model_invs_pr)
nobs(model_Invasive_DIA)
nobs(model_Invasive_DIA_CWD)
nobs(model_Invasive_CWD)
nobs(model_CWD_DIA)
