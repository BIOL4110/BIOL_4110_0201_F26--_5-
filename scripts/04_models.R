## Make Linear Models
library(ggplot2)
library(dplyr)
library(performance)
install.packages("DHARMa")
library(DHARMa)

####### Invasive vs Native Seedling Abundance Model ##########

glm_model <- glm(NativeSeedlings ~ invs_pr, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))

check_model(glm_model)
summary(glm_model)

ggplot(glm_model, aes(x = factor(invs_pr), y = NativeSeedlings)) +
  geom_boxplot(fill = "lightgrey", color = "black") +
  xlab("Invasive Plant Presence") +
  ylab("Native Seedling Abundance") +
  scale_x_discrete(labels = c("Absent", "Present")) +
  theme_classic()


####### Native Seedling vs Decline index ########

glm_model2 <- glm(NativeSeedlings ~ `Decline Index Average`, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))

check_model(glm_model2)
summary(glm_model2)


sim_res_model3 <- simulateResiduals(fittedModel = glm_model3)
testCategorical(sim_res_model3, catPred = OFBN_dataclean$CWD_sum)

###### Native vs CWD #######

glm_model3 <- glm(NativeSeedlings ~ CWD_sum, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))

summary(glm_model3)
check_model(glm_model3)


sim_res_model3 <- simulateResiduals(fittedModel = glm_model3)
testQuantiles(sim_res_model3, predictor = model.frame(glm_model3)$CWD_sum)

## AIC

AIC(glm_model, glm_model2, glm_model3)


