import pandas as pd
import random
import string
import os

def create_sample_dataframe():
    """Create a sample DataFrame for demonstration."""
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
        'Age': [25, 30, 35, 28, 32, 27],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
    }
    df = pd.DataFrame(data)
    return df

def filter_dataframe(df):
    """Filter the DataFrame based on certain conditions."""
    # Filter for people older than 28 and with salary greater than 55000
    filtered_df = df[(df['Age'] > 28) & (df['Salary'] > 55000)]
    return filtered_df

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_letters
    random_name = ''.join(random.choice(letters) for i in range(10))
    return random_name + extension

def main():
    # Create a sample DataFrame
    df = create_sample_dataframe()
    print("Original DataFrame:")
    print(df)
    print("\n")
    
    # Filter the DataFrame
    filtered_df = filter_dataframe(df)
    print("Filtered DataFrame (Age > 28 and Salary > 55000):")
    print(filtered_df)
    print("\n")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving filtered DataFrame to: {random_filename}")
    
    # Create content to save to the random file
    file_content = f'''# This file was generated with filtered DataFrame data
import pandas as pd

# Original DataFrame
original_data = {df.to_dict()}

# Filtered DataFrame (Age > 28 and Salary > 55000)
filtered_data = {filtered_df.to_dict()}

# Convert back to DataFrames
original_df = pd.DataFrame(original_data)
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame saved in this file:")
print(filtered_df)
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(file_content)
    
    print(f"Successfully saved filtered DataFrame to {random_filename}")
    
    # Verify the file was created
    if os.path.exists(random_filename):
        print(f"File {random_filename} successfully created!")
    else:
        print(f"Error: File {random_filename} was not created!")

if __name__ == "__main__":
    main()