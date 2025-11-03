// F# program to process a list of numbers
open System

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Function to calculate the sum of the list
let sum = List.sum numbers

// Function to calculate the average of the list
let average = List.average (List.map float numbers)

// Function to find the maximum value
let max = List.max numbers

// Function to find the minimum value
let min = List.min numbers

// Function to square each number in the list
let squaredNumbers = List.map (fun x -> x * x) numbers

// Display results
printfn "Original list: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Maximum: %d" max
printfn "Minimum: %d" min
printfn "Squared numbers: %A" squaredNumbers

// Create a summary string
let summary = sprintf "Original list: %A\nSum: %d\nAverage: %.2f\nMaximum: %d\nMinimum: %d\nSquared numbers: %A" 
                    numbers sum average max min squaredNumbers

// Save results to a file with a random name
let random = Random()
let fileName = sprintf "results_%d.txt" (random.Next(10000, 99999))
System.IO.File.WriteAllText(fileName, summary)

printfn "Results saved to file: %s" fileName