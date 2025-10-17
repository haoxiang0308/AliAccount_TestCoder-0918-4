const { calculateSum } = require('./calculateSum');

// Mocha test suite for the calculateSum function
describe('calculateSum function', function() {
    // Test case 1: Adding positive numbers
    it('should return the sum of two positive numbers', function() {
        const result = calculateSum(2, 3);
        const expected = 5;
        if (result !== expected) {
            throw new Error(`Expected ${expected}, but got ${result}`);
        }
    });

    // Test case 2: Adding negative numbers
    it('should return the sum of two negative numbers', function() {
        const result = calculateSum(-2, -3);
        const expected = -5;
        if (result !== expected) {
            throw new Error(`Expected ${expected}, but got ${result}`);
        }
    });

    // Test case 3: Adding a positive and a negative number
    it('should return the sum of a positive and a negative number', function() {
        const result = calculateSum(5, -3);
        const expected = 2;
        if (result !== expected) {
            throw new Error(`Expected ${expected}, but got ${result}`);
        }
    });

    // Test case 4: Adding zero
    it('should return the same number when adding zero', function() {
        const result = calculateSum(7, 0);
        const expected = 7;
        if (result !== expected) {
            throw new Error(`Expected ${expected}, but got ${result}`);
        }
    });
});