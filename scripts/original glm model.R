#glm_model_invs_pr <- glm(NativeSeedlings ~ invs_pr, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))

#glm_model_DIA <- glm(NativeSeedlings ~ `Decline Index Average`, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))

# Test model
#sim_res_model <- simulateResiduals(fittedModel = glm_model_DIA)
#testCategorical(sim_res_model, catPred = OFBN_dataclean$`Decline Index Average`)

# glm_model_CWD <- glm(NativeSeedlings ~ CWD_sum + Year, data = OFBN_dataclean, na.action = na.omit, family = Gamma(link = "log"))

# sim_res_model_CDW <- simulateResiduals(fittedModel = glm_model_CWD)
# testQuantiles(sim_res_model_CWD, predictor = model.frame(glm_model_CWD)$CWD_sum)

# model_Invasive_CWD <- glm(NativeSeedlings ~ invs_pr + CWD_sum + Year, data = OFBN_dataclean, family = Gamma(link = "log"))

# summary(model_Invasive_CWD)
# check_model(model_Invasive_CWD)

# model_Invasive_DIA <- glm(NativeSeedlings ~ invs_pr + `Decline Index Average`, data = OFBN_dataclean, family = Gamma(link = "log"))

# model_Invasive_DIA_CWD <- glm(NativeSeedlings ~ invs_pr + `Decline Index Average` + CWD_sum, data = OFBN_dataclean, family = Gamma(link = "log"))

# model_CWD_DIA <- glm(NativeSeedlings ~ CWD_sum + `Decline Index Average`, data = OFBN_dataclean, family = Gamma(link = "log"))





#OFBN_dataclean$invs_in_plot <- factor(
#OFBN_dataclean$invs_in_plot,
#levels = c(FALSE, TRUE),
#labels = c("Absent", "Present"))

#if (is.logical(OFBN_dataclean$invs_in_plot)) {
# OFBN_dataclean$invs_in_plot <- factor(
#  OFBN_dataclean$invs_in_plot,
# levels = c(FALSE, TRUE),
#labels = c("Absent", "Present"))
#}

#glmm_invs_plot <- glmmTMB(
# NativeSeedlings ~ invs_in_plot + Year + (1|Plot),
#data = OFBN_dataclean,
#family = Gamma(link = "log"))