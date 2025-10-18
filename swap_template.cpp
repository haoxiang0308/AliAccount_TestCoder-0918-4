#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::ostringstream oss;
    oss << "swap_result_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
bool save_swap_result(T& a, T& b, const std::string& prefix_a = "Value A: ", const std::string& prefix_b = "Value B: ") {
    // 首先交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 打开文件进行写入
    std::ofstream file(filename);
    if (!file.is_open()) {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
        return false;
    }
    
    // 写入交换后的值
    file << prefix_a << a << std::endl;
    file << prefix_b << b << std::endl;
    
    file.close();
    
    std::cout << "Values swapped and saved to: " << filename << std::endl;
    return true;
}

// 重载版本：不自动交换，只保存当前值到随机文件
template<typename T>
bool save_to_random_file(const T& a, const T& b, const std::string& prefix_a = "Value A: ", const std::string& prefix_b = "Value B: ") {
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 打开文件进行写入
    std::ofstream file(filename);
    if (!file.is_open()) {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
        return false;
    }
    
    // 写入当前值
    file << prefix_a << a << std::endl;
    file << prefix_b << b << std::endl;
    
    file.close();
    
    std::cout << "Values saved to: " << filename << std::endl;
    return true;
}

int main() {
    // 示例1：使用整数
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    save_swap_result(x, y);
    std::cout << "After swap in function - x: " << x << ", y: " << y << std::endl << std::endl;
    
    // 示例2：使用字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    save_swap_result(str1, str2);
    std::cout << "After swap in function - str1: " << str1 << ", str2: " << str2 << std::endl << std::endl;
    
    // 示例3：使用浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap - a: " << a << ", b: " << b << std::endl;
    save_swap_result(a, b);
    std::cout << "After swap in function - a: " << a << ", b: " << b << std::endl << std::endl;
    
    // 示例4：仅保存不交换
    int p = 100, q = 200;
    std::cout << "Values to save without swap - p: " << p << ", q: " << q << std::endl;
    save_to_random_file(p, q);
    
    return 0;
}