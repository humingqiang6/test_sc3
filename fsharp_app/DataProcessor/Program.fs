open System
open System.IO

// Function that uses pipeline to process data
let processDataPipeline data =
    data
    |> List.map (fun x -> x * 2)                    // Double each element
    |> List.filter (fun x -> x > 10)               // Keep only elements greater than 10
    |> List.sort                                     // Sort the list
    |> List.rev                                      // Reverse the order
    |> List.take 5                                   // Take only first 5 elements
    |> List.map (fun x -> sprintf "Value: %d" x)    // Convert to string

// Example usage
let sampleData = [1; 3; 5; 7; 9; 11; 13; 15; 17; 19]
let processedData = processDataPipeline sampleData

// Generate random filename
let generateRandomFileName ext =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let fileName = 
        [1..10] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> System.String
    sprintf "%s%s" fileName ext

// Save to file with random name
let randomFileName = generateRandomFileName ".txt"
let filePath = Path.Combine(Environment.CurrentDirectory, randomFileName)
File.WriteAllLines(filePath, processedData)

printfn "Data processed and saved to: %s" filePath
printfn "Processed data: %A" processedData

[<EntryPoint>]
let main argv =
    0 // Return an integer exit code
