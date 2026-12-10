# My First EDA Project
print("Hello, R Programming!")
#install.packages("ggplot2")
library(ggplot2)
# Import the dataset
data <- read.csv("mental_health_extended.csv")
# Display first 6 rows
head(data)
# Check dataset structure
str(data)
# Display column names
names(data)
# Display first 6 rows
head(data)
# Display all column names
names(data)
# Check missing values in each column
colSums(is.na(data))
# Check duplicate records
sum(duplicated(data))
# Descriptive statistics
summary(data$Age)
summary(data$Sleep_Hours)
summary(data$Stress_Level)

# Age Distribution Histogram

ggplot(data, aes(x = Age)) +
  geom_histogram(binwidth = 1, fill = "skyblue",
                 color = "black") +
  labs(
    title = "Age Distribution",
    x = "Age (Years)",
    y = "Number of People"
  ) +
  theme_minimal()

# Sleep Distribution Histogram

ggplot(data, aes(x = Sleep_Hours)) +
  geom_histogram(binwidth = 0.5, fill = "lightgreen",
                 color = "black") +
  labs(
    title = "Sleep Hours Distribution",
    x = "Sleep Hours",
    y = "Number of People"
  ) +
  theme_minimal()

# Stress Level Distribution

ggplot(data, aes(x = factor(Stress_Level))) +
  geom_bar(fill = "salmon", color = "black") +
  labs(
    title = "Stress Level Distribution",
    x = "Stress Level",
    y = "Number of People"
  ) +
  theme_minimal()
