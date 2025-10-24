const { expect } = require('chai');
const { add, multiply } = require('./mathUtils');

describe('Math Utility Functions', function() {
    describe('add function', function() {
        it('should add two positive numbers correctly', function() {
            const result = add(2, 3);
            expect(result).to.equal(5);
        });

        it('should add negative numbers correctly', function() {
            const result = add(-2, -3);
            expect(result).to.equal(-5);
        });

        it('should add positive and negative numbers correctly', function() {
            const result = add(5, -3);
            expect(result).to.equal(2);
        });

        it('should handle zero correctly', function() {
            const result = add(0, 5);
            expect(result).to.equal(5);
        });
    });

    describe('multiply function', function() {
        it('should multiply two positive numbers correctly', function() {
            const result = multiply(3, 4);
            expect(result).to.equal(12);
        });

        it('should multiply negative numbers correctly', function() {
            const result = multiply(-3, 4);
            expect(result).to.equal(-12);
        });

        it('should multiply two negative numbers correctly', function() {
            const result = multiply(-3, -4);
            expect(result).to.equal(12);
        });

        it('should handle zero multiplication correctly', function() {
            const result = multiply(5, 0);
            expect(result).to.equal(0);
        });
    });
});