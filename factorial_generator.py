import random
import string
import os

def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

def generate_random_filename():
    """Generate a random Python filename."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_factorial_function():
    """Save the factorial function to a randomly named Python file."""
    # Generate the function code as a string
    function_code = '''def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result'''

    # Generate a random filename
    random_filename = generate_random_filename()
    filepath = os.path.join("/workspace", random_filename)
    
    # Write the function code to the file
    with open(filepath, 'w') as file:
        file.write(function_code)
    
    print(f"Factorial function saved to {filepath}")
    return filepath

# Run the function to save it
if __name__ == "__main__":
    save_factorial_function()