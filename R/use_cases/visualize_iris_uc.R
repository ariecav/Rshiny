# R/use_cases/visualize_iris_uc.R

library(ggplot2)

create_iris_scatterplot <- function(data, x_var, y_var, color_var) {
  ggplot(data, aes_string(x = x_var, y = y_var, color = color_var)) +
    geom_point() +
    theme_minimal() +
    labs(
      title = paste("Scatterplot of Iris Dataset"),
      x = x_var,
      y = y_var
    )
}
