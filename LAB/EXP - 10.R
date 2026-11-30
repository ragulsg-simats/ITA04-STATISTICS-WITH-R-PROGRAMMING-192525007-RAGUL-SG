exam_data <- data.frame(
  name = c("Anika", "Bala", "Chitra", "Deepak", "Farah"),
  score = c(88, 72, 95, 61, 79),
  attempts = c(1, 2, 1, 3, 2),
  qualify = c(TRUE, TRUE, TRUE, FALSE, TRUE)
)
print(exam_data)
print(exam_data[exam_data$qualify, ])
print(exam_data[, c("name", "score")])
exam_data$grade <- ifelse(exam_data$score >= 90, "A", ifelse(exam_data$score >= 75, "B", "C"))
new_student <- data.frame(name = "Gita", score = 84, attempts = 1, qualify = TRUE, grade = "B")
exam_data <- rbind(exam_data, new_student)
exam_data$rank <- rank(-exam_data$score, ties.method = "min")
exam_data <- exam_data[order(-exam_data$score), ]
print(exam_data)
write.csv(exam_data, "exam_data.csv", row.names = FALSE)
