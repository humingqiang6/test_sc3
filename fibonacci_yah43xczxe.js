/**
 * Generates the Fibonacci sequence up to n terms
 * @param {number} n - Number of terms to generate
 * @returns {number[]} - Array containing the Fibonacci sequence
 */
function fibonacciSequence(n) {
    if (n <= 0) {
        return [];
    } else if (n === 1) {
        return [0];
    } else if (n === 2) {
        return [0, 1];
    }
    
    const sequence = [0, 1];
    
    for (let i = 2; i < n; i++) {
        const nextTerm = sequence[i - 1] + sequence[i - 2];
        sequence.push(nextTerm);
    }
    
    return sequence;
}

// Example usage:
console.log('Fibonacci sequence for 10 terms:');
console.log(fibonacciSequence(10));

// Export the function if using in a module system
if (typeof module !== 'undefined' && module.exports) {
    module.exports = { fibonacciSequence };
}