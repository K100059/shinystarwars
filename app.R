library(shiny)
library(dplyr)
library(ggplot2)

ui <- fluidPage(

    titlePanel("Starwars"),
    h1("Star Wars Characters"),

    sidebarLayout(
        sidebarPanel(
            sliderInput("taille",
                        "Height of characters :",
                        min = 0,
                        max = 250,
                        value = 100)
        ),

        mainPanel(
           plotOutput("StarwarsPlot")
        )
    )
)

# Define server logic required to draw a histogram
server <- function(input, output) {

    output$StarwarsPlot <- renderPlot({
      starwars |> 
        filter(height > input$taille) |>
        ggplot(aes(x = height)) +
        geom_histogram(
          binwidth = 10, 
          fill = "darkgray", 
          color = "white"
        )
    })
}

# Run the application 
shinyApp(ui = ui, server = server)
