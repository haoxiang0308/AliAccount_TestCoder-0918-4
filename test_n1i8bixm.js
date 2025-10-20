const { expect } = require('chai'); // Using chai for assertions
const { addNumbers, isEven } = require('./sampleFunction');

describe('Sample Function Tests', function() {
    describe('addNumbers function', function() {
        it('should add two positive numbers correctly', function() {
            const result = addNumbers(2, 3);
            expect(result).to.equal(5);
        });

        it('should add two negative numbers correctly', function() {
            const result = addNumbers(-2, -3);
            expect(result).to.equal(-5);
        });

        it('should add a positive and negative number correctly', function() {
            const result = addNumbers(5, -3);
            expect(result).to.equal(2);
        });

        it('should throw an error when first argument is not a number', function() {
            expect(() => addNumbers('not a number', 5)).to.throw(Error);
        });

        it('should throw an error when second argument is not a number', function() {
            expect(() => addNumbers(5, 'not a number')).to.throw(Error);
        });
    });

    describe('isEven function', function() {
        it('should return true for even numbers', function() {
            const result = isEven(4);
            expect(result).to.be.true;
        });

        it('should return false for odd numbers', function() {
            const result = isEven(5);
            expect(result).to.be.false;
        });

        it('should return true for zero', function() {
            const result = isEven(0);
            expect(result).to.be.true;
        });

        it('should throw an error when argument is not a number', function() {
            expect(() => isEven('not a number')).to.throw(Error);
        });
    });
});