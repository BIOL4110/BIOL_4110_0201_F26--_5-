## Make Linear Models
library(ggplot2)
library(dplyr)
library(performance)
install.packages("DHARMa")
library(DHARMa)

### Make all have the same number of observations

model_data <- OFBN_dataclean |>
  filter(
    !is.na(NativeSeedlings),
    !is.na(invs_pr),
    !is.na(`Decline Index Average`),
    !is.na(CWD_sum))


####### Invasive vs Native Seedling Abundance Model ##########

glm_model1 <- glm(NativeSeedlings ~ invs_pr, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))

# model with ingnoring nas so all have same number of observations
glm_model1.2 <- glm(NativeSeedlings ~ invs_pr, data = model_data, na.action = na.omit, family = Gamma(link = "log"))

check_model(glm_model1.2)
summary(glm_model1)

ggplot(glm_model1, aes(x = factor(invs_pr), y = NativeSeedlings)) +
  geom_boxplot(fill = "lightgrey", color = "black") +
  xlab("Invasive Plant Presence") +
  ylab("Native Seedling Abundance") +
  scale_x_discrete(labels = c("Absent", "Present")) +
  theme_classic()


####### Native Seedling vs Decline index ########

glm_model2 <- glm(NativeSeedlings ~ `Decline Index Average`, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))

## 
glm_model2.2 <- glm(NativeSeedlings ~ `Decline Index Average`, data = model_data, na.action = na.omit, family = Gamma(link = "log"))

check_model(glm_model2)
summary(glm_model2)

# Test model
sim_res_model3 <- simulateResiduals(fittedModel = glm_model3)
testCategorical(sim_res_model3, catPred = OFBN_dataclean$CWD_sum)

###### Native vs CWD #######

glm_model3 <- glm(NativeSeedlings ~ CWD_sum, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))

##
glm_model3.2 <- glm(NativeSeedlings ~ CWD_sum, data = model_data, na.action = na.omit, family = Gamma(link = "log"))

summary(glm_model3.2)
check_model(glm_model3)


sim_res_model3 <- simulateResiduals(fittedModel = glm_model3)
testQuantiles(sim_res_model3, predictor = model.frame(glm_model3)$CWD_sum)

### multiple predictor models ####

model_Invasive_CWD <- glm(NativeSeedlings ~ invs_pr + CWD_sum, data = OFBN_dataclean, family = Gamma(link = "log"))

model_Invasive_DIA <- glm(NativeSeedlings ~ invs_pr + `Decline Index Average`, data = OFBN_dataclean, family = Gamma(link = "log"))

model_Invasive_DIA_CWD <- glm(NativeSeedlings ~ invs_pr + `Decline Index Average` + CWD_sum, data = OFBN_dataclean, family = Gamma(link = "log"))

model_CWD_DIA <- glm(NativeSeedlings ~ CWD_sum + `Decline Index Average`, data = OFBN_dataclean, family = Gamma(link = "log"))

##### data with same number of observations

model_Invasive_CWD <- glm(NativeSeedlings ~ invs_pr + CWD_sum, data = model_data, family = Gamma(link = "log"))

model_Invasive_DIA <- glm(NativeSeedlings ~ invs_pr + `Decline Index Average`, data = model_data, family = Gamma(link = "log"))

model_Invasive_DIA_CWD <- glm(NativeSeedlings ~ invs_pr + `Decline Index Average` + CWD_sum, data = model_data, family = Gamma(link = "log"))

model_CWD_DIA <- glm(NativeSeedlings ~ CWD_sum + `Decline Index Average`, data = model_data, family = Gamma(link = "log"))


## AIC

AIC(glm_model1, glm_model2, glm_model3, model_Invasive_DIA, model_Invasive_DIA_CWD, model_Invasive_CWD, model_CWD_DIA)

## AIC with all the same number of observations

AIC(glm_model1.2, glm_model2.2, glm_model3.2, model_Invasive_DIA, model_Invasive_DIA_CWD, model_Invasive_CWD, model_CWD_DIA)

