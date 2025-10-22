// F# program to process a list of numbers
open System

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average (List.map float numbers)
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    let positiveCount = List.filter (fun x -> x > 0) numbers |> List.length
    
    (sum, average, max, min, squared, positiveCount)

// Example list of numbers
let numbers = [1; 2; 3; 4; 5; -2; 8; -1; 10]

// Process the numbers
let (sum, avg, maxVal, minVal, squaredList, posCount) = processNumbers numbers

// Print results
printfn "Original list: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" avg
printfn "Maximum: %d" maxVal
printfn "Minimum: %d" minVal
printfn "Squared list: %A" squaredList
printfn "Count of positive numbers: %d" posCount

// Save results to a file with a random name
let random = Random()
let randomFileName = sprintf "results_%d.txt" (random.Next(10000, 99999))
let content = sprintf "Original list: %A\nSum: %d\nAverage: %.2f\nMaximum: %d\nMinimum: %d\nSquared list: %A\nPositive count: %d" 
                    numbers sum avg maxVal minVal squaredList posCount

System.IO.File.WriteAllText(randomFileName, content)
printfn "Results saved to: %s" randomFileName