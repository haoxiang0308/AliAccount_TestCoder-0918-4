// F# program to process a list of numbers

open System

// Function to process a list of numbers
let processNumbers numbers =
    printfn "Original list: %A" numbers
    
    // Filter even numbers
    let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
    printfn "Even numbers: %A" evenNumbers
    
    // Filter odd numbers
    let oddNumbers = List.filter (fun x -> x % 2 <> 0) numbers
    printfn "Odd numbers: %A" oddNumbers
    
    // Square each number
    let squaredNumbers = List.map (fun x -> x * x) numbers
    printfn "Squared numbers: %A" squaredNumbers
    
    // Calculate sum
    let sum = List.sum numbers
    printfn "Sum of all numbers: %d" sum
    
    // Calculate average
    let average = 
        if List.length numbers > 0 then
            float (List.sum numbers) / float (List.length numbers)
        else
            0.0
    printfn "Average: %.2f" average
    
    // Find maximum and minimum
    let maxNum = List.max numbers
    let minNum = List.min numbers
    printfn "Maximum: %d, Minimum: %d" maxNum minNum

// Example usage
let sampleNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25]
processNumbers sampleNumbers

// Another example with negative numbers
printfn "\nProcessing another list with negative numbers:"
let negativeNumbers = [-5; -2; 0; 3; 7; -10; 15]
processNumbers negativeNumbers