lserver <- function(input, output,session) {
  
  
    df <- read.csv("Lung_Cancer.csv")
    colnames(df)[9] <- "Body_mass_index"
    
    
    observeEvent(input$go_main, {
      updateTabsetPanel(session, "pages",selected = "Analysis")
    }) 
    
    
    observeEvent(input$go_main2, {
      updateTabsetPanel(session, "pages", selected = "welcome")
    }) 
    
  
    output$texts <- renderPrint({
      
      val <- input$display_option
      
      if (val == "structure") {
        str(df)
        
        
        
      }
      
      else if (val== "summary") {
        summary(df)
      
      } 
      else if (val == "anova") {
        
        
        model <- aov(cholesterol_level ~smoking_status, data = df)
        summary(model)
        
        
        
        
        
        
        
       
      }
      
      
      })
    
    output$theplots<-renderPlot({
      
      val <- input$display_option
      
      if (val == "histogram") {
        histo1<-ggplot(df , aes(x=cholesterol_level)) +
          geom_histogram( binwidth = 12,color="black",fill="darkblue")+
          ggtitle( "Cholesterol_level Frequency")+
          theme(plot.title = element_text(color="darkgreen",size=16,face="bold"))
        
        histo1
      }
      
     else if(val== "boxplot"){
       
       par(bg="lightgray")
       boxplot(cholesterol_level~cancer_stage, data = df,
               main = "Cholesterol level by cancel stage",
               xlab = "cancel stage",
               ylab = "cholesterol level",
               col = "lightblue",
               border = "black")
       
     }
      
      else if(val == "line"){
        data1<-head(df,100)
        
        line1 <- ggplot(data1,aes(x = cholesterol_level, y = Body_mass_index)) +
          geom_line(color = "blue") +
          labs(title = "Cholesterol level by Body mass index")
        
        line1
      }
      
      
      
      else if(val == "scatter"){
        
        scatter1<-ggplot(head(df,200), aes(x = cholesterol_level, y = age)) +
          geom_point( size = 1,color = "darkred") +
          geom_smooth(method = "lm", col = "blue")+
          labs(title="Scatter plot of Age and cholesterol_level")
        
        scatter1
        
        
    }
      
      
     
      
      
    })
  output$plotnote<-renderUI({
    
    val <- input$display_option
    
    if(val=="structure"){
      
      HTML("<h2 style='color:darkgreen;'>Here is the structure of dataset with 890000 rows and 17 columns
           </h2>")
    }
    
    
    else if(val=="summary"){
      
      HTML("<h2 style='color:darkgreen;'>Here is the summary of our dataset with its quartiles,mean and<br/>
      
      maximum
           values in numeric columns and (length,class and mode) for categorical columns </h2>")
    }
    
    
    else if(val=="anova"){
      
      HTML("<h2 style='color:darkgreen;'>we can't directly say that the cholesterol level is the same for all smoking status<br/>
           
           since there no enough evidence</h2>")
    }
    
    
    else if(val=="histogram"){
      
      HTML("<h2 style='color:darkgreen;'>This histogram shows the number of people with different
           cholesterol levels</h2>")
    }
    
    else if(val=="boxplot"){
      
      HTML("<h2 style='color:darkgreen;'>These boxplots show how different cancer stages are distributed<br/>
           according to the cholesterol level</h2>")
    }
    
    else if(val=="scatter"){
      
      HTML("<h2 style='color:darkgreen'>This scatter plot shows the relationship between the age and the cholesterol level<br/>
           and from here you can't say that the cholesterol level is directly influenced<br/>
           by age since there are some points where there are weak correlations</h2>")
    }
    
    else {
      
      HTML("<h2 style='color:darkgreen;'>This line chart shows how the cholesterol level varies depending<br/>
           on the body mass index</h2>")
    }
    
    
    
  })
  
    }
 

shinyApp(ui=lui, server=lserver)