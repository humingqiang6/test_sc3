# Filter Even Numbers Function

This JavaScript function filters even numbers from an array and saves them to a randomly named JSON file.

## Function Description

The `filterAndSaveEvenNumbers` function:
- Takes an array of numbers as input
- Filters out the even numbers (numbers divisible by 2)
- Saves the even numbers to a randomly named JSON file
- Returns the name of the created file

## Usage

```javascript
const { filterAndSaveEvenNumbers } = require('./filter_even_numbers.js');

// Example usage
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const savedFileName = filterAndSaveEvenNumbers(numbers);
// This will create a file like "even_numbers_123456.json" containing [2, 4, 6, 8, 10, 12, 14]
```

## Parameters

- `array` (number[]): The input array of numbers to filter
- `directory` (string, optional): The directory to save the file in (default is "./")

## Returns

- `string`: The name of the file where even numbers were saved

## Example

When running the example in the file:
- Input: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
- Output file: even_numbers_689069.json (or similar random name)
- Content: [2, 4, 6, 8, 10, 12, 14]