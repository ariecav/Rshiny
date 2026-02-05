# R/presentation/mod_visualization.R

visualization_ui <- function(id) {
  ns <- NS(id)
  tagList(
    plotOutput(ns("plot"))
  )
}

visualization_server <- function(id, dataset, data, x_var, y_var, color_var) {
  moduleServer(
    id,
    function(input, output, session) {
      
      # Source the use cases
      source("R/use_cases/visualize_iris_uc.R")
      source("R/use_cases/visualize_mtcars_uc.R")
      source("R/use_cases/visualize_co2_uc.R") # Sourced CO2 use case
      
      output$plot <- renderPlot({
        req(dataset()) # Ensure dataset is not NULL
        
        if (dataset() == "Iris") {
          create_iris_scatterplot(data(), x_var(), y_var(), color_var())
        } else if (dataset() == "MTCars") {
          create_mtcars_scatterplot(data(), x_var(), y_var(), color_var())
        } else if (dataset() == "CO2") { # Added CO2 handling
          create_co2_scatterplot(data(), x_var(), y_var(), color_var())
        }
      })
    }
  )
}
