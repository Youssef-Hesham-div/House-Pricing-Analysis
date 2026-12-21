# House Price Data Science Project 🏠

An end-to-end data science and machine learning project written in **R** to analyze, clean, visualize, cluster, mine association rules from, and classify house sales data. The project also includes an interactive **Shiny** web application for exploring plots and predicting house price tiers in real time.

---

## Table of Contents

* [Project Overview](#project-overview)
* [Dataset](#dataset)
* [Pipeline & Methodology](#pipeline--methodology)
  * [1. Data Loading & Inspection](#1-data-loading--inspection)
  * [2. Data Cleaning](#2-data-cleaning)
  * [3. Exploratory Data Analysis (EDA) & Visualization](#3-exploratory-data-analysis-eda--visualization)
  * [4. Algorithm 1: K-Means Clustering](#4-algorithm-1-k-means-clustering)
  * [5. Algorithm 2: Apriori Association Rule Mining](#5-algorithm-2-apriori-association-rule-mining)
  * [6. Algorithm 3: Decision Tree Classification](#6-algorithm-3-decision-tree-classification)
  * [7. Interactive Shiny GUI](#7-interactive-shiny-gui)
* [Dependencies & Installation](#dependencies--installation)
* [How to Run](#how-to-run)

---

## Project Overview

The goal of this project is to understand the key drivers behind house prices and build interpretable models that group similar properties, uncover feature-to-price patterns, and classify homes into **Low**, **Medium**, and **High** price tiers.

All analysis, modeling, and the interactive dashboard live in a single reproducible R script: `Final Project ds.R`.

---

## Dataset

* **Raw input file:** `House_Price.csv`
* **Cleaned output file:** `Cleaned_House_Price.csv` (exported after deduplication and outlier removal with `row.names = FALSE`)

Key features used across the pipeline:

* `Price` — Target sale price of the property
* `Bedrooms` — Number of bedrooms
* `Bathrooms` — Number of bathrooms
* `Living_Area` — Interior living area
* `Land_Area` — Total lot/land area
* `Floors` — Number of floors
* `Condition` — Property condition rating
* `Year_Built` — Year the house was constructed

---

## Pipeline & Methodology

### 1. Data Loading & Inspection

Loads `House_Price.csv` into `df` and inspects its structure, headers, and descriptive statistics using `View(df)`, `head(df)`, and `summary(df)`.

### 2. Data Cleaning

* **Deduplication & Missing Values Check**
  * Loads `dplyr` and detects duplicate rows with `duplicated(df)`, counts them with `sum(duplicated(df))`, and locates their indices with `which(duplicated(df))`.
  * Removes exact duplicates using `clean_df <- distinct(df)` and verifies zero remaining duplicates with `sum(duplicated(clean_df))`.
  * Audits missing values before and after deduplication using `sum(is.na(...))`.
* **Outlier Removal (Tukey $1.5 \times \text{IQR}$ Rule)**
  * Plots a $3 \times 3$ grid of boxplots for `Bedrooms`, `Bathrooms`, `Living_Area`, `Land_Area`, `Floors`, `Condition`, and `Year_Built`.
  * Collects the union of outlier row indices across all 7 features (`unique(c(out1, ..., out7))`) and removes them from `clean_df`.
  * Logs row counts before and after removal, prints the total rows removed, and saves the result to `Cleaned_House_Price.csv`.

### 3. Exploratory Data Analysis & Visualization

* **Univariate & Grouped Analysis**
  * Histogram of `Price` (`hist()`) to examine distribution shape and skewness.
  * Side-by-side boxplot of `Price` across `interaction(Bedrooms, Condition)` with rotated labels (`las = 2`).
* **Bivariate & Feature-Engineered Analysis**
  * Standalone scatter plot of `Living_Area` vs. `Price`.
  * A $3 \times 2$ grid of scatter plots comparing `Bedrooms`, `Bathrooms`, `Living_Area`, `Floors`, `Condition`, and engineered house age (`2026 - Year_Built`) against `Price`.
  * Aggregated `dplyr` pipeline computing mean `Price` per construction age (`period = 2026 - Year_Built`), visualized as a chronological bar chart (`barplot()`).

### 4. Algorithm 1: K-Means Clustering

* Selects 6 numeric features: `Price`, `Living_Area`, `Land_Area`, `Bedrooms`, `Bathrooms`, and `Year_Built`.
* Standardizes all features with `scale()` (mean $= 0$, standard deviation $= 1$) so large-scale variables like `Price` and `Land_Area` do not dominate Euclidean distance.
* Runs the **Elbow Method** for $k \in \{1, \dots, 10\}$ using total within-cluster sum of squares (`tot.withinss`), prints the `elbow_method` vector to the console, and plots it (`type = "b"`).
* Fits the final model with `centers = 3` and `nstart = 25` random restarts to avoid poor local minima.
* Inspects cluster centroids (`$centers`) and sizes (`$size`), and projects the 3 clusters onto `Living_Area` vs. `Price`.

### 5. Algorithm 2: Apriori Association Rule Mining

* Reloads `Cleaned_House_Price.csv` and uses the `arules` package.
* Discretizes continuous variables using `cut(..., breaks = 3, include.lowest = TRUE)`:
  * `Price`: `Low`, `Medium`, `High`
  * `Living_Area`: `Small`, `Medium`, `Large`
  * `Land_Area`: `Small`, `Medium`, `Large`
  * `Year_Built`: `Old`, `Middle`, `New`
* Converts discrete features (`Bedrooms`, `Bathrooms`, `Floors`, `Condition`) to factors, removes `NA`s with `na.omit()`, and coerces the dataset into a `transactions` object.
* Mines frequent itemsets (`supp = 0.05`, `minlen = 2`) and association rules targeting price tiers (`supp = 0.05`, `conf = 0.60`, `minlen = 2`, `rhs = c("Price=Low", "Price=Medium", "Price=High")`).
* Filters positively correlated rules (`lift > 1`) and displays top-10 rules sorted by confidence and lift.
* Plots both relative and absolute item frequency charts (`itemFrequencyPlot(..., topN = 10)`).

### 6. Algorithm 3: Decision Tree Classification

* Uses `rpart` and `rpart.plot`.
* Creates balanced 3-class target labels (`Price_class`: `Low`, `Medium`, `High`) using the $33.3\text{rd}$ and $66.7\text{th}$ percentiles (`quantile(clean_df$Price, probs = c(1/3, 2/3))`).
* Splits data into **80% training / 20% testing** with `set.seed(123)` for reproducibility.
* Trains a classification tree (`rpart(Price_class ~ ., data = train_data, minsplit = 2)`) and visualizes it with `rpart.plot(tree)`.
* Evaluates predictions on the test set with `type = "class"` and a confusion matrix (`table(Actual, Predicted)`).
* Demonstrates single-house inference on a sample property (`Bedrooms = 2`, `Bathrooms = 3`, `Living_Area = 1920`, `Land_Area = 5230`, `Floors = 2`, `Condition = 2`, `Year_Built = 2008`).

### 7. Interactive Shiny GUI

Built with **Shiny** using `fluidPage()` and `sidebarLayout()`, launched via `shinyApp(ui = ui, server = server)`:

* **Sidebar Controls:**
  * `selectInput("plot_choice", ...)` to toggle between 5 plots: *Price Histogram*, *Living Area vs Price*, *Elbow Method*, *K-Means Clusters*, and *Decision Tree*.
  * Seven `numericInput()` fields matching the sample house attributes for custom property prediction.
  * `actionButton("pred_btn", "Predict")` to trigger inference on demand.
* **Main Panel Outputs:**
  * `plotOutput("my_plot")` — Dynamically renders the chosen visualization.
  * `textOutput("pred_out")` — Displays the predicted class extracted from the `rpart` probability matrix via `colnames(res)[which.max(res)]`.
  * `verbatimTextOutput("summary_out")` — Prints `summary(clean_df)`.

---

## Dependencies & Installation

Install the required R packages before running the script:

```r
install.packages(c(
  "dplyr",
  "arules",
  "rpart",
  "rpart.plot",
  "shiny"
))
```

---

## How to Run

1. Place `House_Price.csv` in the same working directory as `Final Project ds.R`.
2. Open `Final Project ds.R` in **RStudio** (or run it from the R console).
3. Run the entire script from top to bottom so that `clean_df`, `elbow_method`, `cluster_df`, `Kmean_clustering`, and `tree` are created in your environment.
4. At the end of the script, `shinyApp(ui = ui, server = server)` will automatically launch the **House Price App** in your browser or RStudio Viewer.

---

