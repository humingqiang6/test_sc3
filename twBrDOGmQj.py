# This file was generated with filtered DataFrame data
import pandas as pd

# Original DataFrame
original_data = {'Name': {0: 'Alice', 1: 'Bob', 2: 'Charlie', 3: 'Diana', 4: 'Eve', 5: 'Frank'}, 'Age': {0: 25, 1: 30, 2: 35, 3: 28, 4: 32, 5: 27}, 'City': {0: 'New York', 1: 'London', 2: 'Paris', 3: 'Tokyo', 4: 'Sydney', 5: 'Berlin'}, 'Salary': {0: 50000, 1: 60000, 2: 70000, 3: 55000, 4: 65000, 5: 58000}}

# Filtered DataFrame (Age > 28 and Salary > 55000)
filtered_data = {'Name': {1: 'Bob', 2: 'Charlie', 4: 'Eve'}, 'Age': {1: 30, 2: 35, 4: 32}, 'City': {1: 'London', 2: 'Paris', 4: 'Sydney'}, 'Salary': {1: 60000, 2: 70000, 4: 65000}}

# Convert back to DataFrames
original_df = pd.DataFrame(original_data)
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame saved in this file:")
print(filtered_df)
