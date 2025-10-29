# Load a CSV file and print summary statistics

# Load the CSV file
# Note: You'll need to specify the correct path to your CSV file
csv_file <- read.csv("your_file.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(csv_file))

# Print structure of the data
print("Data Structure:")
print(str(csv_file))

# Print first few rows
print("First 6 rows:")
print(head(csv_file))

# Print dimensions of the dataset
print(paste("Dataset dimensions:", dim(csv_file)[1], "rows and", dim(csv_file)[2], "columns"))