install.packages("plotly")
library(plotly)

library(shiny)

data=read.csv("C:\\Users\\ASUS\\Documents\\2nd Yr 1st Sem\\Data Mining\\Assignment 2\\Data set - 1\\student.csv")

ui <- fluidPage(
  
  titlePanel("Plotly Dashboard"),
  
  sidebarLayout(
    sidebarPanel(
      selectInput("plot_type", "Select Plot Type:",
                  choices = c("Bar Chart","Scatter Plot", "Pie Chart", "Histogram",
                              "Box Plot", "3D Scatter Plot"))
    ),
    
    mainPanel(
      plotlyOutput("plot")
    )
  )
)




server <- function(input, output) {
  
  output$plot <- renderPlotly({

    plot <- switch(input$plot_type,
                   "Bar Chart" = {
                     plot_ly(data = data,y=~absences,type = "bar")
                   },
                   "Scatter Plot" = {
                     plot_ly(data = data, x = ~G1, y = ~G3, type = "scatter", mode = "markers")
                   },
                   "Pie Chart" = {
                     plot_ly(data = data, labels = ~guardian, type = "pie")
                   },
                   "Histogram" = {
                     plot_ly(data = data, x = ~G3, type = "histogram")
                   },
                   "Box Plot" = {
                     plot_ly(data = data, x=~studytime, y = ~G3, type = "box")
                   },
                   "3D Scatter Plot" = {
                     plot_ly(data = data, x = ~failures, y = ~ absences, z = ~G3, type = "scatter3d", mode = "markers")
                   },
    )
    
    plot
  })
}



shinyApp(ui = ui, server = server)

