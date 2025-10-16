// Test script to use the filterEvenNumbersAndSave function from the module
const { filterEvenNumbersAndSave } = require('./filter_even.js');

// Example usage with different arrays
const numbers1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const numbers2 = [15, 22, 33, 44, 55, 66, 77, 88, 99, 100];

console.log("Testing with first array:", numbers1);
const result1 = filterEvenNumbersAndSave(numbers1);

console.log("\nTesting with second array:", numbers2);
const result2 = filterEvenNumbersAndSave(numbers2, '.json');

console.log("\nResults:");
console.log("First file created:", result1.fileName);
console.log("Even numbers in first file:", result1.evenNumbers);
console.log("Second file created:", result2.fileName);
console.log("Even numbers in second file:", result2.evenNumbers);