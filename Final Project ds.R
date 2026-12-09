
# Our Final project Data Science
# Data analysis for house sales data


#Data frame and data settings

df <- read.csv("House_Price.csv")
View(df)
str(df)
head(df)
summary(df)


#Data Cleaning

# Youssef Afify's part
duplicated(df)

sum(duplicated(df))

which(duplicated(df))

clean_df <- df[!duplicated(df),]

sum(duplicated(df))

sum(is.na(df))


# Mina's part


box2 <- boxplot(clean_df$Bedrooms, plot = FALSE)
out2 <- which(clean_df$Bedrooms %in% box2$out)

box3 <- boxplot(clean_df$Bathrooms, plot = FALSE)
out3 <- which(clean_df$Bathrooms %in% box3$out)

box4 <- boxplot(clean_df$Living_Area, plot = FALSE)
out4 <- which(clean_df$Living_Area %in% box4$out)

box5 <- boxplot(clean_df$Land_Area, plot = FALSE)
out5 <- which(clean_df$Land_Area %in% box5$out)

box6 <- boxplot(clean_df$Floors, plot = FALSE)
out6 <- which(clean_df$Floors %in% box6$out)

box7 <- boxplot(clean_df$Condition, plot = FALSE)
out7 <- which(clean_df$Condition %in% box7$out)

box8 <- boxplot(clean_df$Year_Built, plot = FALSE)
out8 <- which(clean_df$Year_Built %in% box8$out)

before <- nrow(clean_df)

out <- unique(c(out2, out3, out4,
                out5, out6, out7, out8))

clean_df <- clean_df[-out, ]

after <- nrow(clean_df)

print(before)
print(after)

cat("Rows Removed:", before - after)


# Data visualization

#Youssef Hossam's part





# Youssef Hesham's part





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

Kmean_clustering <- kmeans(clean_df , centers = 100)
Kmean_clustering

#Algorithm 2 ()




#Algorithm 3 ()


#GUI