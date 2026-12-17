

# Our Final project Data Science
# Data analysis for house sales data


#Data frame and data settings
df <- read.csv("House_Price.csv")
View(df)
head(df)
summary(df)



#Data Cleaning

# Youssef Afify's part
duplicated(df)

sum(duplicated(df))

which(duplicated(df))

clean_df <- df[!duplicated(df),]

sum(duplicated(clean_df))

sum(is.na(df))

#na.omit(clean_df)
sum(is.na(clean_df))


# Mina's part

par(mfrow=c(3,3))
box1 <- boxplot(clean_df$Bedrooms)
out1 <- which(clean_df$Bedrooms %in% box1$out)

box2 <- boxplot(clean_df$Bathrooms)
out2 <- which(clean_df$Bathrooms %in% box2$out)

box3 <- boxplot(clean_df$Living_Area)
out3 <- which(clean_df$Living_Area %in% box3$out)

box4 <- boxplot(clean_df$Land_Area)
out4 <- which(clean_df$Land_Area %in% box4$out)

box5 <- boxplot(clean_df$Floors)
out5 <- which(clean_df$Floors %in% box5$out)

box6 <- boxplot(clean_df$Condition)
out6 <- which(clean_df$Condition %in% box6$out)

box7 <- boxplot(clean_df$Year_Built)
out7 <- which(clean_df$Year_Built %in% box7$out)

before <- nrow(clean_df)

out <- unique(c(out1, out2, out3, out4,
                out5, out6, out7))

clean_df <- clean_df[-out, ]

after <- nrow(clean_df)

print(before)
print(after)

cat("Rows Removed:", before - after)

write.csv(clean_df, file = "Cleaned_House_Price.csv", row.names = FALSE)

# Data visualization

#Youssef Hossam's part
hist(
  clean_df$Price,
  col ="blue",
  main="Price frequency",
  xlab = "Prices",
  ylab="frequency"
)

boxplot(
  as.numeric(Price) ~ interaction(Bedrooms, Condition),
  data = clean_df,
  main = "House Prices by Bedrooms and Condition",
  xlab = "Bedrooms.Condition",
  ylab = "Price",
  col = "blue",
  las = 2
)

# Youssef Hesham's part

plot( x = clean_df$Living_Area , y = clean_df$Price ,
     main = "Living Area vs. Price" , xlab = "Living Area",
     ylab = "Price" , col="red"
)


par(mfrow=c(3,2))
plot( x = clean_df$Bedrooms , y = clean_df$Price ,
      main = "Bedrooms vs. Price" , xlab = "Bedrooms",
      ylab = "Price" , col="blue"
)
plot( x = clean_df$Bathrooms , y = clean_df$Price ,
      main = "Bathrooms vs. Price" , xlab = "Bathrooms",
      ylab = "Price" , col="skyblue"
)
plot( x = clean_df$Living_Area , y = clean_df$Price ,
      main = "Living Area vs. Price" , xlab = "Living Area",
      ylab = "Price" , col="green"
)
plot( x = clean_df$Floors , y = clean_df$Price ,
      main = "Floors vs. Price" , xlab = "Floors",
      ylab = "Price" , col="yellow"
)
plot( x = clean_df$Condition , y = clean_df$Price ,
      main = "Condition vs. Price" , xlab = "Living Area",
      ylab = "Price" , col="orange"
)
plot( x = 2026 - clean_df$Year_Built , y = clean_df$Price ,
      main = "Construction Period vs. Price" , xlab = "Construciton period",
      ylab = "Price" , col="red"
)



library(dplyr)
  summary_df <- clean_df %>%
  mutate(period = 2026 - Year_Built) %>%
  group_by(period) %>%
  summarise(mean_price = mean(Price, na.rm = TRUE)) %>%
  arrange(period)

barplot(height = summary_df$mean_price,
        name =  summary_df$period,
        col = "skyblue" ,
        main = "Prices Vary by Construction period" ,
        xlab = "Construction period" ,
        ylab = "Price"
        )


# Algorithm 1 (K-Means)
# Yahya's Part

scaled_name = c("Price", "Living_Area", "Land_Area", "Bedrooms", "Bathrooms", "Year_Built")
cluster_df = clean_df[,scaled_name]
scaled_df = scale(cluster_df)

elbow_method = c()
for(k in 1:10){
  km = kmeans(scaled_df, centers = k)
  elbow_method[k] = km$tot.withinss
}
plot(1:10, elbow_method, type = "b",
     xlab = "Number of clusters (k)",
     ylab = "Total within-cluster",
     main = "Elbow Method"
)

Kmean_clustering = kmeans(scaled_df , centers = 3 , nstart=25)
Kmean_clustering
Kmean_clustering$centers
Kmean_clustering$size

plot(cluster_df$Living_Area, cluster_df$Price,
     col = c("blue" , "red" , "green")[Kmean_clustering$cluster],
     pch = 19,
     xlab = "Living Area",
     ylab = "Price",
     main = "K-Means Clusters: Price vs Living Area"
)

#Algorithm 2 (Apriori) Herr Youssef Nashed
cleaned_df_for_alg <- read.csv("Cleaned_House_Price.csv")

library(arules)

data_for_rules <- cleaned_df_for_alg

data_for_rules$Price <- cut(data_for_rules$Price, breaks=3, labels=c("Low", "Medium", "High"), include.lowest=TRUE)

data_for_rules$Living_Area <- cut(data_for_rules$Living_Area, breaks=3, labels=c("Small", "Medium", "Large"), include.lowest=TRUE)

data_for_rules$Land_Area <- cut(data_for_rules$Land_Area, breaks=3, labels=c("Small", "Medium", "Large"), include.lowest=TRUE)

data_for_rules$Year_Built <- cut(data_for_rules$Year_Built, breaks=3, labels=c("Old", "Middle", "New"), include.lowest=TRUE)

data_for_rules$Bedrooms <- as.factor(data_for_rules$Bedrooms)
data_for_rules$Bathrooms <- as.factor(data_for_rules$Bathrooms)
data_for_rules$Floors <- as.factor(data_for_rules$Floors)
data_for_rules$Condition <- as.factor(data_for_rules$Condition)

data_for_rules <- na.omit(data_for_rules)

house_transactions <- as(data_for_rules, "transactions")

print(house_transactions)

class(house_transactions)

inspect(house_transactions[1:5])

house_itemsets <- apriori(house_transactions, parameter=list(supp=0.05, minlen=2, target="frequent itemsets"))

inspect(head(sort(house_itemsets, by="support", decreasing=TRUE), n=10))

house_rules <- apriori(house_transactions, parameter=list(supp=0.05, conf=0.60, minlen=2), appearance=list(rhs=c("Price=Low", "Price=Medium", "Price=High"), default="lhs"))

print(house_rules)

inspect(head(sort(house_rules, by="confidence", decreasing=TRUE), n=10))

positive_rules <- subset(house_rules, subset=lift > 1)

inspect(head(sort(positive_rules, by="lift", decreasing=TRUE), n=10))

itemFrequencyPlot(house_transactions, topN=10, type="relative")

itemFrequencyPlot(house_transactions, topN=10, type="absolute")


#Algorithm 3 (Decision Tree) Yamen Mohamed
library(rpart)
library(rpart.plot)

cutoffs<-quantile(clean_df$Price, probs= c(1/3,2/3) )

clean_df$Price_class<- cut(clean_df$Price, breaks =c(-Inf,cutoffs,Inf),
                           labels =c("Low","Medium","High"),
                           include.lowest = TRUE)

tree_data<-clean_df[,-c(1)]
set.seed(123)
training<-sample(1:nrow(tree_data)
                 ,0.8*nrow(tree_data))

train_data<-tree_data[training,]
test_data<-tree_data[-training,]


tree<-rpart(Price_class~. ,data=train_data, minsplit=2)
rpart.plot(tree)
prediction<-data.frame(Bedrooms=2, Bathrooms=3, Living_Area=1920
                       ,Land_Area=5230, Floors=2, Condition=2, Year_Built=2008)

predict(tree,newdata=prediction)
test_pred<-predict(tree, newdata=test_data ,type="class")

confusion_matrix<-table(Actual=test_data$Price_class, Predicted=test_pred)
confusion_matrix

accuracy<-(305+126+347)/(305+180+60+70+126+48+51+159+347)*100
paste0(accuracy,"%")




#GUI
library(shiny)

ui <- fluidPage(
  titlePanel("House Price App"),
  
  sidebarLayout(
    sidebarPanel(
      selectInput("plot_choice", "Choose Plot:",
                  choices = c("Price Histogram",
                              "Bedrooms vs Price",
                              "Living Area vs Price",
                              "Elbow Method",
                              "K-Means Clusters",
                              "Decision Tree")),
      
      hr(),
      h4("Predict House Price Class"),
      numericInput("bed", "Bedrooms", value = 2),
      numericInput("bath", "Bathrooms", value = 3),
      numericInput("living", "Living Area", value = 1920),
      numericInput("land", "Land Area", value = 5230),
      numericInput("floors", "Floors", value = 2),
      numericInput("cond", "Condition", value = 2),
      numericInput("year", "Year Built", value = 2008),
      actionButton("pred_btn", "Predict")
    ),
    
    mainPanel(
      plotOutput("my_plot"),
      br(),
      textOutput("pred_out"),
      br(),
      verbatimTextOutput("summary_out")
    )
  )
)

server <- function(input, output) {
  
  output$my_plot <- renderPlot({
    if (input$plot_choice == "Price Histogram") {
      hist(clean_df$Price, col = "blue", main = "Price frequency", xlab = "Prices")
    } else if (input$plot_choice == "Bedrooms vs Price") {
      plot(clean_df$Bedrooms, clean_df$Price, main = "Bedrooms vs. Price", xlab = "Bedrooms", ylab = "Price", col = "blue")
    } else if (input$plot_choice == "Living Area vs Price") {
      plot(clean_df$Living_Area, clean_df$Price, main = "Living Area vs. Price", xlab = "Living Area", ylab = "Price", col = "red")
    } else if (input$plot_choice == "Elbow Method") {
      plot(1:10, elbow_method, type = "b", xlab = "Number of clusters (k)", ylab = "Total within-cluster", main = "Elbow Method")
    } else if (input$plot_choice == "K-Means Clusters") {
      plot(cluster_df$Living_Area, cluster_df$Price, col = c("blue", "red", "green")[Kmean_clustering$cluster], pch = 19, xlab = "Living Area", ylab = "Price", main = "K-Means Clusters: Price vs Living Area")
    } else if (input$plot_choice == "Decision Tree") {
      rpart.plot(tree)
    }
  })
  
  output$summary_out <- renderPrint({
    summary(clean_df)
  })
  
  observeEvent(input$pred_btn, {
    new_data <- data.frame(
      Bedrooms = input$bed,
      Bathrooms = input$bath,
      Living_Area = input$living,
      Land_Area = input$land,
      Floors = input$floors,
      Condition = input$cond,
      Year_Built = input$year
    )
    res <- predict(tree, newdata = new_data)
    output$pred_out <- renderText({
      paste("Prediction:", colnames(res)[which.max(res)])
    })
  })
}

shinyApp(ui = ui, server = server)



