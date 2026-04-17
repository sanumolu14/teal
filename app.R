
#install.packages("teal")
#install.packages("teal.modules.general")
#install.packages("shiny")

install.packages("teal", repos = "https://cloud.r-project.org")
install.packages("shiny", repos = "https://cloud.r-project.org")

library(teal)
library(shiny)

packageVersion("teal")
find("teal")
library(teal.modules.general)

# Create teal data object
td <- teal_data(
  IRIS = iris,
  MTCARS = mtcars
)

# Build app
app <- teal(
  data = td,
  modules = modules(
    tm_data_table("IRIS"),
    tm_data_table("MTCARS")
  ),
  header = "My first teal app",
  footer = "This is a test."
)

# Run app
shinyApp(app$ui, app$server)