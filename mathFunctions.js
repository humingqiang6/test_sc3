/**
 * A simple math utility function that adds two numbers
 * @param {number} a - First number
 * @param {number} b - Second number
 * @returns {number} Sum of a and b
 */
function addNumbers(a, b) {
    return a + b;
}

/**
 * A function that checks if a number is even
 * @param {number} num - Number to check
 * @returns {boolean} True if the number is even, false otherwise
 */
function isEven(num) {
    return num % 2 === 0;
}

module.exports = {
    addNumbers,
    isEven
};