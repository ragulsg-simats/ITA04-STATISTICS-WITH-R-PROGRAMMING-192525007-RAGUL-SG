if (!requireNamespace("reshape2", quietly = TRUE)) stop("Install the reshape2 package first with install.packages('reshape2').")
library(reshape2)
data(ChickWeight)
chick_sorted <- ChickWeight[order(ChickWeight$Diet, ChickWeight$Time, ChickWeight$weight), ]
print(head(chick_sorted, 12))
weight_long <- melt(ChickWeight, id.vars = c("Chick", "Time", "Diet"), measure.vars = "weight")
print(head(weight_long))
weight_by_diet <- dcast(weight_long, Time ~ Diet, value.var = "value", fun.aggregate = mean)
print(weight_by_diet)
