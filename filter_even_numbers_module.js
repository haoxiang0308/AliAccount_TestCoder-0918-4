// Function to filter even numbers from an array and save to a randomly named file
const fs = require('fs');
const path = require('path');

/**
 * Filters even numbers from an array and saves them to a randomly named JSON file
 * @param {number[]} inputArray - The input array of numbers to filter
 * @param {string} [prefix='even_numbers'] - Optional prefix for the generated filename
 * @returns {object} Object containing the filtered even numbers, filename and filepath
 */
function filterEvenNumbersAndSave(inputArray, prefix = 'even_numbers') {
    // Validate input
    if (!Array.isArray(inputArray)) {
        throw new Error('Input must be an array');
    }

    // Filter even numbers from the array
    const evenNumbers = inputArray.filter(num => typeof num === 'number' && num % 2 === 0);
    
    // Generate a random filename
    const randomFileName = `${prefix}_${Math.floor(Math.random() * 1000000)}.json`;
    const filePath = path.join(__dirname, randomFileName);
    
    // Save the even numbers to the file
    try {
        fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
        console.log(`Even numbers saved to: ${filePath}`);
        return {
            evenNumbers: evenNumbers,
            fileName: randomFileName,
            filePath: filePath
        };
    } catch (error) {
        console.error('Error saving file:', error);
        throw error;
    }
}

// Export the function for use in other modules
module.exports = { filterEvenNumbersAndSave };

// If running this file directly, execute an example
if (require.main === module) {
    const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16];
    const result = filterEvenNumbersAndSave(testArray);

    console.log('Original array:', testArray);
    console.log('Filtered even numbers:', result.evenNumbers);
}