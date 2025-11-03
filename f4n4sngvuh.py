import numpy as np

def matrix_multiplication():
    """
    Performs matrix multiplication using NumPy
    """
    # Create two random matrices
    matrix_a = np.random.rand(3, 4)  # 3x4 matrix
    matrix_b = np.random.rand(4, 2)  # 4x2 matrix
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    
    print("\nResult of A * B (3x2):")
    print(result)
    
    return result

if __name__ == "__main__":
    print("Performing matrix multiplication using NumPy...")
    result_matrix = matrix_multiplication()