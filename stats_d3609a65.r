# Load a CSV file and print summary statistics
# This script reads a CSV file and displays summary statistics

# Load the CSV file (replace 'data.csv' with your actual file name)
# For this example, we'll assume the CSV file is named 'data.csv' in the current directory
csv_file <- "data.csv"

# Read the CSV file into a data frame
data <- read.csv(csv_file, header = TRUE, stringsAsFactors = FALSE)

# Print the first few rows of the data
cat("First 6 rows of the dataset:\n")
print(head(data))

# Print basic summary statistics
cat("\nSummary statistics:\n")
print(summary(data))

# Print structure of the data
cat("\nData structure:\n")
str(data)

# Print dimensions of the data
cat("\nDimensions of the dataset (rows, columns):\n")
print(dim(data))

# Print column names
cat("\nColumn names:\n")
print(names(data))