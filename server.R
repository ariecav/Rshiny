# server.R

library(shiny)

# Source the necessary files
source("R/adapters/data_repositories.R")
source("R/domain/business_logic.R")
source("R/presentation/mod_data_input.R")
source("R/presentation/mod_visualization.R")

function(input, output, session) {
  
  # Get reactive inputs from the data input module
  data_inputs <- data_input_server("data_input")
  
  # A reactive expression to hold the currently selected dataset
  current_data <- reactive({
    req(data_inputs$dataset()) # Ensure dataset is not NULL
    if (data_inputs$dataset() == "Iris") {
      get_iris_data()
    } else if (data_inputs$dataset() == "MTCars") {
      get_mtcars_data()
    } else if (data_inputs$dataset() == "CO2") { # Added CO2 handling
      get_co2_data()
    }
  })
  
  # Call the visualization module server
  visualization_server(
    "visualization",
    dataset = data_inputs$dataset,
    data = current_data,
    x_var = data_inputs$x_var,
    y_var = data_inputs$y_var,
    color_var = data_inputs$color_var
  )
  
}
