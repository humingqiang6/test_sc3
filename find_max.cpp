#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

std::string generateRandomFileName() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::string result = "output_";
    
    // Use current time as seed
    std::srand(static_cast<unsigned int>(std::time(nullptr)));
    
    // Generate 10 random characters
    for (int i = 0; i < 10; ++i) {
        result += charset[std::rand() % charset.length()];
    }
    
    result += ".txt";
    return result;
}

int findMax(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::runtime_error("Array is empty");
    }
    
    int max_val = arr[0];
    for (size_t i = 1; i < arr.size(); ++i) {
        if (arr[i] > max_val) {
            max_val = arr[i];
        }
    }
    
    return max_val;
}

int main() {
    // Example array - you can modify this as needed
    std::vector<int> numbers = {3, 7, 2, 9, 1, 8, 5, 6, 4};
    
    try {
        int max_value = findMax(numbers);
        
        std::string filename = generateRandomFileName();
        
        std::ofstream file(filename);
        if (!file.is_open()) {
            std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
            return 1;
        }
        
        file << "Maximum value in the array: " << max_value << std::endl;
        file << "Array: ";
        for (size_t i = 0; i < numbers.size(); ++i) {
            file << numbers[i];
            if (i < numbers.size() - 1) file << " ";
        }
        file << std::endl;
        
        file.close();
        
        std::cout << "Maximum value " << max_value << " has been saved to file: " << filename << std::endl;
        
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}