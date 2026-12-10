<<<<<<< HEAD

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



#Algorithm 2 ()




#Algorithm 3 ()






=======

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



#Algorithm 3 ()






>>>>>>> acff4038d302462ec63c3f3d5714af26c80cd4c5
