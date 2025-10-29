const { expect } = require('chai');
const { addNumbers, multiplyNumbers } = require('./calculate');

describe('Calculate Functions Test Suite', function() {
  describe('addNumbers function', function() {
    it('should correctly add two positive numbers', function() {
      const result = addNumbers(2, 3);
      expect(result).to.equal(5);
    });

    it('should correctly add two negative numbers', function() {
      const result = addNumbers(-2, -3);
      expect(result).to.equal(-5);
    });

    it('should correctly add a positive and negative number', function() {
      const result = addNumbers(5, -3);
      expect(result).to.equal(2);
    });

    it('should throw an error when first argument is not a number', function() {
      expect(() => addNumbers('not a number', 5)).to.throw('Both arguments must be numbers');
    });

    it('should throw an error when second argument is not a number', function() {
      expect(() => addNumbers(5, null)).to.throw('Both arguments must be numbers');
    });
  });

  describe('multiplyNumbers function', function() {
    it('should correctly multiply two positive numbers', function() {
      const result = multiplyNumbers(3, 4);
      expect(result).to.equal(12);
    });

    it('should correctly multiply two negative numbers', function() {
      const result = multiplyNumbers(-3, -4);
      expect(result).to.equal(12);
    });

    it('should correctly multiply a positive and negative number', function() {
      const result = multiplyNumbers(5, -3);
      expect(result).to.equal(-15);
    });

    it('should throw an error when one argument is not a number', function() {
      expect(() => multiplyNumbers(5, 'not a number')).to.throw('Both arguments must be numbers');
    });
  });
});