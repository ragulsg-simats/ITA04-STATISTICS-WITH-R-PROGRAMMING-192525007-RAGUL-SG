data(USArrests)
print(summary(USArrests))
rape_state <- rownames(USArrests)[which.max(USArrests$Rape)]
max_murder_state <- rownames(USArrests)[which.max(USArrests$Murder)]
min_murder_state <- rownames(USArrests)[which.min(USArrests$Murder)]
cat("Largest rape rate:", rape_state, USArrests[rape_state, "Rape"], "\n")
cat("Maximum murder rate:", max_murder_state, USArrests[max_murder_state, "Murder"], "\n")
cat("Minimum murder rate:", min_murder_state, USArrests[min_murder_state, "Murder"], "\n")
print(cor(USArrests))
cat("States above median assault rate:\n")
print(USArrests[USArrests$Assault > median(USArrests$Assault), "Assault", drop = FALSE])
murder_cutoff <- quantile(USArrests$Murder, 0.25)
cat("States in the bottom 25% for murder rate:\n")
print(USArrests[USArrests$Murder <= murder_cutoff, "Murder", drop = FALSE])
par(mfrow = c(2, 2))
hist(USArrests$Murder, main = "Murder Rates", xlab = "Murder")
plot(density(USArrests$Assault), main = "Assault Rate Density", xlab = "Assault")
plot(USArrests$Murder, USArrests$Assault, xlab = "Murder", ylab = "Assault", main = "Murder vs Assault")
barplot(sort(USArrests$Rape, decreasing = TRUE)[1:10], las = 2, main = "Top 10 Rape Rates", ylab = "Rape")
