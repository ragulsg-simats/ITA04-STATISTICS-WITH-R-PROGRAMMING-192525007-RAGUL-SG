if (file.exists("advertising.csv")) {
  advertising <- read.csv("advertising.csv", stringsAsFactors = FALSE)
  if (!all(c("Spend", "Sales") %in% names(advertising))) stop("advertising.csv must contain Spend and Sales columns.")
} else {
  advertising <- data.frame(
    Spend = c(15, 18, 22, 25, 28, 32, 35, 39, 42, 46, 50, 54, 58, 63, 68),
    Sales = c(12, 14, 17, 18, 21, 22, 25, 27, 29, 32, 34, 35, 39, 41, 44)
  )
}
advertising_model <- lm(Sales ~ Spend, data = advertising)
advertising$Predicted_Sales <- predict(advertising_model, newdata = advertising)
print(summary(advertising_model))
print(advertising)
plot(advertising$Spend, advertising$Sales, pch = 19, xlab = "Spend", ylab = "Sales", main = "Sales by Advertising Spend")
ord <- order(advertising$Spend)
lines(advertising$Spend[ord], advertising$Predicted_Sales[ord], col = "red", lwd = 2)
