#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, 999999);
    
    std::ostringstream oss;
    oss << "swap_output_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到文件
template<typename T>
void saveSwapToFile(T& a, T& b, const std::string& filename) {
    // 先交换值
    swap(a, b);
    
    // 保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "a = " << a << "\n";
        file << "b = " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

// 重载版本：如果不想立即交换，只保存当前值然后交换
template<typename T>
void saveSwapToFileWithoutImmediateSwap(T a, T b, const std::string& filename) {
    // 保存交换后的值到文件（在文件中体现交换）
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Original values:\n";
        file << "a = " << a << "\n";
        file << "b = " << b << "\n";
        
        // 交换值
        swap(a, b);
        
        file << "\nAfter swap:\n";
        file << "a = " << a << "\n";
        file << "b = " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

int main() {
    // 示例：交换整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    
    std::string filename1 = generateRandomFileName(".txt");
    saveSwapToFileWithoutImmediateSwap(x, y, filename1);
    std::cout << "After function call: x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 示例：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    
    std::string filename2 = generateRandomFileName(".txt");
    saveSwapToFileWithoutImmediateSwap(a, b, filename2);
    std::cout << "After function call: a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 示例：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    std::string filename3 = generateRandomFileName(".txt");
    saveSwapToFileWithoutImmediateSwap(str1, str2, filename3);
    std::cout << "After function call: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}