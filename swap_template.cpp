#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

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
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    time_t now = time(0);
    char* time_str = ctime(&now);
    // 移除时间字符串中的非法字符（如冒号）
    std::string time_str_clean = time_str;
    for (auto& c : time_str_clean) {
        if (c == ' ' || c == '\n') c = '_';
        else if (c == ':') c = '-';
    }
    
    return "swap_data_" + std::to_string(dis(gen)) + "_" + time_str_clean + extension;
}

// 将两个值保存到随机命名的文件中
template<typename T>
void saveToRandomFile(const T& a, const T& b, const std::string& variableNameA = "a", const std::string& variableNameB = "b") {
    std::string fileName = generateRandomFileName(".txt");
    
    std::ofstream file(fileName);
    if (file.is_open()) {
        file << "Variable " << variableNameA << ": " << a << std::endl;
        file << "Variable " << variableNameB << ": " << b << std::endl;
        file.close();
        std::cout << "Data saved to file: " << fileName << std::endl;
    } else {
        std::cerr << "Could not open file for writing: " << fileName << std::endl;
    }
}

int main() {
    // 示例：交换整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    swap(x, y);
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;
    saveToRandomFile(x, y, "x", "y");
    
    // 示例：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "\nBefore swap: a = " << a << ", b = " << b << std::endl;
    swap(a, b);
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl;
    saveToRandomFile(a, b, "a", "b");
    
    // 示例：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "\nBefore swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    swap(str1, str2);
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    saveToRandomFile(str1, str2, "str1", "str2");
    
    return 0;
}