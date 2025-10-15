open System
open System.IO

// Function to generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let randomString = 
        [|1..10|] 
        |> Array.map (fun _ -> chars.[random.Next(chars.Length)])
        |> System.String
    sprintf "%s%s" randomString extension

// Function to process a list of numbers
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Square each number as an example processing
    |> List.filter (fun x -> x > 10)  // Keep only numbers greater than 10
    |> List.sort  // Sort the results

// Original list of numbers to process
let originalNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let processedNumbers = processNumbers originalNumbers

// Generate a random filename
let fileName = generateRandomFileName ".txt"

// Create content to save
let fileContent = 
    sprintf "Original numbers: %A\nProcessed numbers: %A" 
            originalNumbers 
            processedNumbers

// Save to file
File.WriteAllText(fileName, fileContent)

printfn "Original numbers: %A" originalNumbers
printfn "Processed numbers: %A" processedNumbers
printfn "Results saved to file: %s" fileName