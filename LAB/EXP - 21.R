if (!requireNamespace("nnet", quietly = TRUE)) stop("Install the nnet package first with install.packages('nnet').")
data(iris)
set.seed(42)
train_rows <- unlist(lapply(split(seq_len(nrow(iris)), iris$Species), function(rows) sample(rows, size = floor(0.8 * length(rows)))))
train_data <- iris[train_rows, ]
test_data <- iris[-train_rows, ]
iris_model <- nnet::multinom(Species ~ Petal.Length + Petal.Width, data = train_data, trace = FALSE)
predicted_species <- predict(iris_model, newdata = test_data, type = "class")
confusion_matrix <- table(Actual = test_data$Species, Predicted = predicted_species)
accuracy <- sum(diag(confusion_matrix)) / sum(confusion_matrix)
print(confusion_matrix)
cat("Accuracy:", round(accuracy, 4), "\n")
print(summary(iris_model))
