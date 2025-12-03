library(shiny)
library(ggplot2)
library(dplyr)
library(DT)

ui <- fluidPage(
  titlePanel("Star Wars"),
  h1("Star Wars Characters"),
  sidebarLayout(
    sidebarPanel(
      sliderInput(inputId = "Taille",
                  label = "Taille des personnages",
                  min = 0,
                  max = 250,
                  value = 30),
      
      selectInput(inputId = "gender",
                  label = "Genre",
                  choices = c("feminine","masculine"),
                  selected = "feminine"
    )
    ),
    mainPanel(
      textOutput(outputId = "textstarwars"),
      plotOutput(outputId = "StarWarsPlot"),
      DT::DTOutput(outputId = "tableau")
    )
  )
)



server <- function(input, output) {
  
  
  output$StarWarsPlot <- renderPlot({
    starwars |> 
      filter(height > input$Taille & gender == input$gender) |>
      ggplot(aes(x = height)) +
      geom_histogram(
        binwidth = 10, 
        fill = "pink", 
        color = "white") +
    labs(title=paste("Genre choisi :", input$gender))
  })
  
  output$textstarwars <- renderText ({
    nombre_lignes <- starwars |>
      filter(height > input$Taille & gender == input$gender) |>
      nrow() 
    
    paste("Nb lignes :", nombre_lignes)
  })
  
  output$tableau <- DT::renderDT({
    starwars |>
      filter(height > input$Taille & gender == input$gender)
  })
}




#Run the application
shinyApp(ui = ui, server = server)