## Make Linear Models
library(ggplot2)
library(dplyr)


model1 <- lm(NativeSeedlings ~ invs_pr, data = OFBN_dataclean, na.action = na.omit)

summary(model1)

ggplot(model1, aes(x = factor(invs_pr), y = NativeSeedlings)) +
  geom_boxplot(fill = "lightgrey", color = "black") +
  xlab("Invasive Plant Presence") +
  ylab("Native Seedling Abundance") +
  scale_x_discrete(labels = c("Absent", "Present")) +
  theme_classic()

model2 <- lm(NativeSeedlings ~ `Decline Index Average`, data = OFBN_dataclean)

summary(model2)

model3 <- lm(NativeSeedlings ~ CWD_sum, data = OFBN_dataclean)

summary(model3)

AIC(model1, model2, model3)
