open System
open System.IO

// Function to process a list of numbers (example: calculate squares and filter even numbers)
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Square each number
    |> List.filter (fun x -> x % 2 = 0)  // Keep only even squares

// Example list of numbers to process
let originalNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let processedNumbers = processNumbers originalNumbers

// Generate a random filename
let random = Random()
let randomFileName = sprintf "output_%d.txt" (random.Next(10000, 99999))

// Save the processed numbers to the file
let content = sprintf "Original numbers: %A\nProcessed numbers (squares that are even): %A" originalNumbers processedNumbers
File.WriteAllText(randomFileName, content)

printfn "Original numbers: %A" originalNumbers
printfn "Processed numbers (squares that are even): %A" processedNumbers
printfn "Results saved to: %s" randomFileName