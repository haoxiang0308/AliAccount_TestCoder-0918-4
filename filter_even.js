/**
 * Filters even numbers from an array and saves them to a randomly named file
 * @param {number[]} inputArray - The array of numbers to filter
 * @param {string} [fileExtension='.json'] - Optional file extension (default is .json)
 * @returns {object} Object containing the filename and the filtered even numbers
 */
function filterEvenNumbersAndSave(inputArray, fileExtension = '.json') {
    // Validate input
    if (!Array.isArray(inputArray)) {
        throw new Error('Input must be an array');
    }
    
    // Filter even numbers from the array
    const evenNumbers = inputArray.filter(num => {
        return typeof num === 'number' && num % 2 === 0;
    });
    
    // Generate a random filename
    const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 1000000)}.${fileExtension.replace('.', '')}`;
    
    // Convert the array to JSON string
    const jsonString = JSON.stringify(evenNumbers, null, 2);
    
    // Write to file using Node.js fs module
    const fs = require('fs');
    fs.writeFileSync(randomFileName, jsonString);
    
    console.log(`Even numbers filtered and saved to ${randomFileName}`);
    console.log('Filtered even numbers:', evenNumbers);
    
    return {
        fileName: randomFileName,
        evenNumbers: evenNumbers
    };
}

// Example usage (uncomment to run when this file is executed directly):
// const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
// filterEvenNumbersAndSave(numbers);

// Export the function for use in other modules
module.exports = { filterEvenNumbersAndSave };