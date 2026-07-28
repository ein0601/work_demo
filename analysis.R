# Miniature data science project
# Exploring the iris dataset

# Load the built-in dataset
data("iris")

# Inspect the data
head(iris)
str(iris)
summary(iris)

# Number of observations by species
table(iris$Species)

# Calculate mean sepal length by species
aggregate(
  Sepal.Length ~ Species,
  data = iris,
  FUN = mean
)

# Create a scatter plot
plot(
  iris$Sepal.Length,
  iris$Petal.Length,
  xlab = "Sepal length",
  ylab = "Petal length",
  main = "Relationship Between Sepal and Petal Length",
  pch = 19
)

# Fit a linear regression model
model <- lm(Petal.Length ~ Sepal.Length, data = iris)

# Display model results
summary(model)