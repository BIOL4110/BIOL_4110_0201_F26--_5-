
 ### 05_plot_data ###

library(tidyverse)
library(broom)


 ### WOODY DEBRIS AND NATIVE SEEDLINGS ###

# Fit the model
fit_debris <- lm(NativeSeedlings ~ Mean_Debris_Diameter_cm,
                 data = Forest_clean)

# Get fitted values and model summaries
prediction_debris <- augment(fit_debris)

tidy(fit_debris, conf.int = TRUE)
glance(fit_debris) |> select(r.squared)

# Plot observed counts and the fitted line
prediction_debris |>
  ggplot(aes(x = Mean_Debris_Diameter_cm, y = NativeSeedlings)) +
  geom_point() +
  geom_line(aes(y = .fitted), color = "darkgreen") +
  labs(
    x = "Mean woody debris diameter (cm)",
    y = "Native seedling count"
  ) +
  theme_grey()

  ### FOREST DECLINE AND NATIVE SEEDLINGS ###

# Fit the model
fit_decline <- lm(NativeSeedlings ~ `Decline Index Average`,
                  data = Forest_clean)

# Get fitted values and model summaries
prediction_decline <- augment(fit_decline)

tidy(fit_decline, conf.int = TRUE)
glance(fit_decline) |> select(r.squared)

# Plot observed counts and the fitted line
prediction_decline |>
  ggplot(aes(x = `Decline Index Average`, y = NativeSeedlings)) +
  geom_point() +
  geom_line(aes(y = .fitted), color = "darkgreen") +
  labs(
    x = "Average decline index",
    y = "Native seedling count"
  ) +
  theme_grey()