value <- 36
factors <- if (value > 0) which(value %% seq_len(value) == 0) else integer(0)
cat("Factors of", value, ":", factors, "\n")
set.seed(42)
random_integers <- sample(-50:50, size = 10, replace = TRUE)
print(random_integers)
for (number in 1:100) {
  if (number %% 15 == 0) {
    cat("FizzBuzz\n")
  } else if (number %% 3 == 0) {
    cat("Fizz\n")
  } else if (number %% 5 == 0) {
    cat("Buzz\n")
  } else {
    cat(number, "\n")
  }
}
