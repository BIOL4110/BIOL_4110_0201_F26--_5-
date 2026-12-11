
 ### 05_plot_data ###

################################ visreg Plots ##################################

install.packages("visreg")  
library(visreg)

## Invasive

invs_vis <- visreg(
  glmm_invs_plot, "invs_in_plot",
  scale = "response",
  plot = FALSE,
  predict = list(re.form = NA))

ggplot(invs_vis$fit, aes(x = invs_in_plot)) +
  geom_jitter(
    data = model.frame(glmm_invs_plot),
    aes(y = NativeSeedlings),
    width = 0.15,
    height = 0,
    alpha = 0.4,
    size = 1.4) +
  geom_errorbar(
    aes(ymin = visreg_lwr, ymax = visreg_upr),
    color = "darkgreen",
    width = 0.15,
    linewidth = 1) +
  geom_point(
    aes(y = visreg_fit),
    color = "darkgreen",
    size = 3) +
  labs(x = "Invasive Plant Presence",
       y = "Native Tree Seedling Abundance") +
 scale_y_log10()+
  theme_classic(base_size = 16)
  

invs_walk_vis <- visreg(
  glmm_invs_walk, "invs_walk",
  scale = "response",
  plot = FALSE,
  predict = list(re.form = NA))


ggplot(invs_walk_vis$fit, aes(x = invs_walk)) +
  geom_jitter(
    data = model.frame(glmm_invs_walk),
    aes(y = NativeSeedlings),
    width = 0.15,
    height = 0,
    alpha = 0.4,
    size = 1.4) +
  geom_errorbar(
    aes(ymin = visreg_lwr, ymax = visreg_upr),
    color = "darkgreen",
    width = 0.15,
    linewidth = 1) +
  geom_point(
    aes(y = visreg_fit),
    color = "darkgreen",
    size = 3) +
  labs(x = "Invasive Plant Presence Walk To Plot",
       y = "Native Tree Seedling Abundance") +
  scale_y_log10()+
  theme_classic(base_size = 16)


## Decline Index Average


DIA_vis <- visreg(glmm_DIA, "DIA",
                  scale = "response",
                  plot = FALSE,
                  predict = list(re.form = NA))

ggplot(DIA_vis$fit, aes(x = DIA)) +
  geom_ribbon(
    aes(ymin = visreg_lwr, ymax = visreg_upr),
    fill = "darkgreen",
    alpha = 0.15) +
  geom_point(
    data = model.frame(glmm_DIA),
    aes(y = NativeSeedlings),
    alpha = 0.4,
    size = 1.3) +
  geom_line(
    aes(y = visreg_fit),
    color = "darkgreen",
    linewidth = 1) +
  labs(x = "Average Decline Index (%)",
       y = "Native Tree Seedling Abundance") +
  scale_y_log10()+
  theme_classic(base_size = 16)


## Woody Debris

CWD_vis <- visreg(glmm_CWD, "CWD_sum", scale = "response", plot = FALSE, predict = list(re.form = NA))

ggplot(CWD_vis$fit, aes(x = CWD_sum)) +
  geom_ribbon(
    aes(ymin = visreg_lwr, ymax = visreg_upr),
    fill = "darkgreen",
    alpha = 0.15) +
  geom_point(
    data = model.frame(glmm_CWD),
    aes(y = NativeSeedlings),
    alpha = 0.4,
    size = 1.5) +
  geom_line(
    aes(y = visreg_fit),
    color = "darkgreen",
    linewidth = 1) +
  labs(x = "Total Woody Debris Diameter (cm)",
       y = "Native Tree Seedling Abundance") +
  scale_y_log10()+
  theme_classic(base_size = 16)


## Baseline Model

Year_vis <- visreg(
  glmm_year, "Year",
  scale = "response",
  predict = list(re.form = NA),
  nn = 2,
  plot = FALSE)

ggplot(Year_vis$fit, aes(x = factor(Year))) +
  geom_jitter(
    data = model.frame(glmm_year),
    aes(y = NativeSeedlings),
    width = 0.15,
    height = 0,
    alpha = 0.4,
    size = 1.5) +
  geom_errorbar(
    aes(ymin = visreg_lwr, ymax = visreg_upr),
    color = "darkgreen",
    width = 0.15,
    linewidth = 1) +
  geom_point(
    aes(y = visreg_fit),
    color = "darkgreen",
    size = 3) +
  labs(x = "Year",
       y = "Native Tree Seedling Abundance") +
  scale_y_log10() +
  theme_classic(base_size = 16)
