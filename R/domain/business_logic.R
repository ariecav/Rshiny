# R/domain/business_logic.R

get_numeric_column_names <- function(data) {
  return(names(data)[sapply(data, is.numeric)])
}
