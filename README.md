# test_sc3

# DataFrame Filter and Save Script

This project contains a Python script that demonstrates filtering a DataFrame using Pandas and saving the filtered result to a randomly named .py file.

## What the script does:

1. Creates a sample DataFrame with columns: Name, Age, City, and Salary
2. Filters the DataFrame to show only entries where Age > 29
3. Generates a random filename (10 characters long)
4. Saves the filtered DataFrame as JSON data to the randomly named .py file
5. Includes code comments in the generated file for clarity

## Files:

- `filter_script.py`: Main script that performs the filtering and saving operation
- Randomly generated .py files: Contain the filtered DataFrame data in JSON format

## How to run:

```bash
python filter_script.py
```

The script will output the original and filtered DataFrames to the console and create a new randomly named .py file with the filtered data.