const fs = require('fs');
const { filterEvenNumbers } = require('./filter_even.js');

const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const evenNumbers = filterEvenNumbers(numbers);

const randomFileName = `output_${Math.floor(Math.random() * 1000000)}.json`;
fs.writeFileSync(randomFileName, JSON.stringify(evenNumbers, null, 2));
console.log(`Results saved to ${randomFileName}`);