# R/use_cases/visualize_mtcars_uc.R

library(ggplot2)

create_mtcars_scatterplot <- function(data, x_var, y_var, color_var) {
  # The color variable in mtcars is numeric, so we need to treat it as a factor for discrete colors
  data[[color_var]] <- as.factor(data[[color_var]])
  
  ggplot(data, aes_string(x = x_var, y = y_var, color = color_var)) +
    geom_point() +
    theme_minimal() +
    labs(
      title = paste("Scatterplot of MTCars Dataset"),
      x = x_var,
      y = y_var
    )
}
