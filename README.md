# test_sc3

# Filter Even Numbers Function

This project contains a JavaScript function that filters even numbers from an array and saves them to a randomly named file.

## Function: `filterEvenNumbersAndSave`

Filters even numbers from an array and saves them to a randomly named JSON file.

### Parameters:
- `array` (number[]): The input array of numbers
- `directory` (string, optional): The directory to save the file in (default: "/workspace")

### Returns:
- `string`: The name of the file that was created

### Example:
```javascript
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const savedFileName = filterEvenNumbersAndSave(numbers);
// This will create a file like "even_numbers_123456.json" containing [2, 4, 6, 8, 10, 12, 14]
```

The function creates a JSON file with a random name in the format `even_numbers_[random_number].json` containing the filtered even numbers.