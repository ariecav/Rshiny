# R/use_cases/visualize_co2_uc.R

library(ggplot2)

create_co2_scatterplot <- function(data, x_var, y_var, color_var) {
  # Ensure the color variable is treated as a factor for discrete colors
  data[[color_var]] <- as.factor(data[[color_var]])
  
  ggplot(data, aes_string(x = x_var, y = y_var, color = color_var)) +
    geom_point() +
    theme_minimal() +
    labs(
      title = paste("Scatterplot of CO2 Dataset"),
      x = x_var,
      y = y_var
    )
}
