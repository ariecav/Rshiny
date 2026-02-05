# ui.R

library(shiny)

# Source the UI modules
source("R/presentation/mod_data_input.R")
source("R/presentation/mod_visualization.R")

# Define UI
fluidPage(
  titlePanel("Dataset Visualization (Clean Architecture)"),
  sidebarLayout(
    sidebarPanel(
      data_input_ui("data_input")
    ),
    mainPanel(
      visualization_ui("visualization")
    )
  )
)
