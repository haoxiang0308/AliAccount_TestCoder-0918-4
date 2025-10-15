// Import the function from the other file
const fs = require('fs');
const path = require('path');

// Define the function directly since we're running this as a standalone
/**
 * Filters even numbers from an array and saves them to a randomly named file
 * @param {number[]} array - The input array of numbers
 * @param {string} [directory="/workspace"] - The directory to save the file in
 * @returns {string} The name of the file where the even numbers were saved
 */
function filterAndSaveEvenNumbers(array, directory = "/workspace") {
    // Filter even numbers from the array
    const evenNumbers = array.filter(num => num % 2 === 0);
    
    // Generate a random filename
    const randomName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
    const filePath = `${directory}/${randomName}`;
    
    // Convert the array to JSON string
    const jsonString = JSON.stringify(evenNumbers);
    
    // Write the JSON string to the file
    fs.writeFileSync(filePath, jsonString);
    
    console.log(`Even numbers filtered and saved to: ${filePath}`);
    console.log(`Filtered even numbers: [${evenNumbers.join(', ')}]`);
    
    return filePath;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const savedFilePath = filterAndSaveEvenNumbers(numbers);

console.log(`\nFile contents:`);
const fileContents = fs.readFileSync(savedFilePath, 'utf8');
console.log(fileContents);