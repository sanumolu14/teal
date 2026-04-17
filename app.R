
#install.packages("teal")
#install.packages("teal.modules.general")
#install.packages("shiny")

# remove.packages("teal")   # optional if broken
# install.packages("teal", repos = "https://cloud.r-project.org")
# install.packages("shiny", repos = "https://cloud.r-project.org")

library(teal)
library(shiny)


# 
# packageVersion("teal")
# find("teal")
library(teal.modules.general)

td <- teal_data(
      IRIS = iris,
      MTCARS = mtcars
   )

# Create teal data object
app <- teal::init(
        data = teal_data(IRIS = iris, MTCARS = mtcars),
        modules = example_module(
          label = "Example Module!"
        ),
        filter = teal_slices(
          teal_slice(dataname = "IRIS", varname = "Species", selected = "setosa"),
          teal_slice(dataname = "IRIS", varname = "Sepal.Length")
        ),
        header = "My first teal app",
        footer = "This is a test."
)

# Run app
shinyApp(app$ui, app$server)

??teal::init

??teal_data
