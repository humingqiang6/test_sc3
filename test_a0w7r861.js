const { expect } = require('chai');
const { addNumbers, capitalize } = require('./utils');

describe('Utility Functions', () => {
  describe('addNumbers', () => {
    it('should add two positive numbers correctly', () => {
      const result = addNumbers(2, 3);
      expect(result).to.equal(5);
    });

    it('should add two negative numbers correctly', () => {
      const result = addNumbers(-2, -3);
      expect(result).to.equal(-5);
    });

    it('should add a positive and negative number correctly', () => {
      const result = addNumbers(5, -3);
      expect(result).to.equal(2);
    });

    it('should throw an error if first argument is not a number', () => {
      expect(() => addNumbers('2', 3)).to.throw('Both arguments must be numbers');
    });

    it('should throw an error if second argument is not a number', () => {
      expect(() => addNumbers(2, '3')).to.throw('Both arguments must be numbers');
    });

    it('should handle decimal numbers correctly', () => {
      const result = addNumbers(2.5, 3.7);
      expect(result).to.equal(6.2);
    });
  });

  describe('capitalize', () => {
    it('should capitalize the first letter of a string', () => {
      const result = capitalize('hello');
      expect(result).to.equal('Hello');
    });

    it('should not change a string that is already capitalized', () => {
      const result = capitalize('Hello');
      expect(result).to.equal('Hello');
    });

    it('should handle single character strings', () => {
      const result = capitalize('a');
      expect(result).to.equal('A');
    });

    it('should throw an error if argument is not a string', () => {
      expect(() => capitalize(123)).to.throw('Argument must be a string');
    });

    it('should handle empty strings', () => {
      const result = capitalize('');
      expect(result).to.equal('');
    });
  });
});