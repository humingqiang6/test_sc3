# Filtered DataFrame saved to this file
import pandas as pd

# Data from filtered DataFrame
filtered_data = {'Name': ['Bob', 'Charlie', 'Frank', 'Grace'], 'Age': [30, 35, 40, 33], 'City': ['London', 'Paris', 'Berlin', 'Madrid'], 'Salary': [60000, 70000, 80000, 65000]}

# Convert to DataFrame
df_filtered = pd.DataFrame(filtered_data)
print('Filtered DataFrame:')
print(df_filtered)
