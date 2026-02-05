# R/presentation/mod_data_input.R

data_input_ui <- function(id) {
  ns <- NS(id)
  tagList(
    selectInput(ns("dataset"), "Choose a dataset:",
                choices = c("Iris", "MTCars", "CO2")), # Added CO2 here
    selectInput(ns("x_var"), "X-axis variable:", choices = NULL),
    selectInput(ns("y_var"), "Y-axis variable:", choices = NULL),
    selectInput(ns("color_var"), "Color by:", choices = NULL)
  )
}

data_input_server <- function(id) {
  moduleServer(
    id,
    function(input, output, session) {
      
      observeEvent(input$dataset, {
        if (input$dataset == "Iris") {
          updateSelectInput(session, "x_var", choices = names(iris)[1:4], selected = "Sepal.Length")
          updateSelectInput(session, "y_var", choices = names(iris)[1:4], selected = "Sepal.Width")
          updateSelectInput(session, "color_var", choices = "Species", selected = "Species")
        } else if (input$dataset == "MTCars") {
          # For mtcars, let's offer some numeric and a categorical variable for color
          numeric_vars <- names(mtcars)[sapply(mtcars, is.numeric)]
          # Let's provide some common categorical variables for color if they exist
          categorical_vars <- c("cyl", "vs", "am", "gear", "carb")
          
          updateSelectInput(session, "x_var", choices = numeric_vars, selected = "mpg")
          updateSelectInput(session, "y_var", choices = numeric_vars, selected = "wt")
          updateSelectInput(session, "color_var", choices = categorical_vars, selected = "cyl")
        } else if (input$dataset == "CO2") { # Added CO2 handling
          # For CO2, let's offer some numeric and categorical variables
          co2_data <- CO2 # Temporarily load to inspect
          numeric_vars <- names(co2_data)[sapply(co2_data, is.numeric)]
          categorical_vars <- names(co2_data)[sapply(co2_data, is.factor)]
          
          updateSelectInput(session, "x_var", choices = numeric_vars, selected = "conc")
          updateSelectInput(session, "y_var", choices = numeric_vars, selected = "uptake")
          updateSelectInput(session, "color_var", choices = categorical_vars, selected = "Treatment")
        }
      })
      
      return(
        list(
          dataset = reactive({ input$dataset }),
          x_var = reactive({ input$x_var }),
          y_var = reactive({ input$y_var }),
          color_var = reactive({ input$color_var })
        )
      )
    }
  )
}
