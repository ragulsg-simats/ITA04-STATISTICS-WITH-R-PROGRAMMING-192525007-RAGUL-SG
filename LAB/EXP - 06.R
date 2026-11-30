number_vector <- c(4, 8, 12, 16)
number_matrix <- matrix(1:12, nrow = 3, byrow = TRUE)
add_values <- function(x, y) x + y
example_list <- list(numbers = number_vector, values = number_matrix, add = add_values)
print(example_list)
print(example_list$numbers)
print(example_list$values)
print(example_list$add(7, 5))
