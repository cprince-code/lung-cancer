library(shiny)
library(readxl)
library(tidyverse)
library(ggplot2)

# Pre-load data and perform initial processing
raw_data <- read.csv("Lung_Cancer.csv")
colnames(raw_data)[9] <- "Body_mass_index"

lui <- fluidPage(
  
  tags$head(
    tags$style(HTML("
      .selectize-dropdown .option:hover {
      
        background-color: darkgrey;
        cursor: pointer;
      }
      
      
      
    .nav-tabs { display: none; }
    
    body{
    background-image:url('lung.png'); 
    background-repeat: no-repeat;
  background-size:cover;
  background-position: center 100px;
  padding-top: 10px;'
  
    }
  
  body::before {
        content: '';
        position: fixed;
        top: 0; left: 0;
        width: 100%; height: 100%;
        background-color: rgba(255, 255, 255, 0.5); 
        z-index: -1; /* keeps it behind all content 
      }
     
    
      
    ")),
    tags$script(HTML("
      $(document).on('mouseenter', '.selectize-dropdown .option', function() {
        var val = $(this).attr('data-value');
        var val1 = $(this).attr('data-value')
        Shiny.setInputValue('display_option', val);
        
      });
    "))
    
    
  ),
  
  
  
  
  
  
  
  titlePanel("Lung Cancer Dataset Analysis"),
  
  tabsetPanel(id = "pages",
              
              tabPanel("welcome",
                       fluidRow(
                         column(12,
                                h2(HTML("Welcome to the <b style='color:darkblue'>Lung Cancer Data Explorer</b>")),
                                p(HTML("<p style='font-size:20px'>In this app, you will explore the structure and 
                                  summary of the Lung Cancer dataset. 
                                  You can visualize cholesterol distribution, 
                                  age relationships, BMI effects, and 
                                  perform ANOVA tests.</p>")),
                                br(),
                                actionButton("go_main", "Go to Analysis Page", 
                                             style='border-radius:30px;
                                             background-color:#4D77EE;
                                             color:white;'),
                               
                               )
                       ),
                       ),
              
              
              tabPanel("Analysis",fluidRow(
                
                
                actionButton("go_main2", "Previous Page", 
                             
                             style="margin-top:3cm;margin-left:0cm;
                             background-color:#4D77EE;
                            color:white;
                            border-radius:30px;
                             
                          position:fixed;"),  
                
                
              ),
                       
                      
                       
              
              sidebarLayout(
                sidebarPanel(
                  selectInput("display_option", "Select Display Option:",
                              choices = c("Dataset Structure" = "structure",
                                          "Dataset Summary" = "summary",
                                          "Cholesterol Histogram" = "histogram",
                                          "Age vs Cholesterol" = "scatter",
                                          "Cholesterol vs BMI" = "line",
                                          "Cholesterol by Cancer Stage" = "boxplot",
                                          "ANOVA Results" = "anova"),
                              selected = "structure"),
                  
                    
                    
                  ),
                mainPanel(
                  
                  verbatimTextOutput("texts"),
                  plotOutput("theplots"),
                  uiOutput("plotnote")
                )
                ),
                
              
              
          
            
  ) 
  )

)
              
  
  
