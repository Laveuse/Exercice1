#### Formation R Shiny - Exercice 1 corrigé ####

library(shiny)

# Section UI ---------
ui <- fluidPage(

    # Titre de l'application
    titlePanel("Old Faithful Geyser Waiting Time"),

    # Sidebar avec un slider pour le nombre de bins
    sidebarLayout(
      mainPanel(
        plotOutput("distPlot")
      ),
        sidebarPanel(
            sliderInput("bins",
                        "Number of bins:",
                        min = 5,
                        max = 50,
                        value = 30)
        )

        # Show a plot of the generated distribution
        
    )
)

# Section serveur ---------
server <- function(input, output) {

    output$distPlot <- renderPlot({
        
      # Générer les bins
        x    <- faithful[, 2]
        bins <- seq(min(x), max(x), length.out = input$bins + 1)

        # Créer l'histogramme avec le nombre de bins spécifié
        hist(x, breaks = bins, col = '#34b27d', border = 'black',
             xlab = 'Waiting time to next eruption (in mins)',
             main = 'Histogram of waiting times')
    })
}

# Rouler l'application ---------
shinyApp(ui = ui, server = server)
