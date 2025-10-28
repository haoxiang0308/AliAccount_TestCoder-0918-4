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
    std::uniform_int_distribution<> dis(10000, 99999);
    
    std::ostringstream oss;
    oss << "swap_result_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void save_swap_result(T& a, T& b, const std::string& prefix = "") {
    // 先交换值
    T original_a = a;
    T original_b = b;
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 保存结果到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swap Result File\n";
        file << "================\n";
        file << "Original values: a = " << original_a << ", b = " << original_b << "\n";
        file << "After swap: a = " << a << ", b = " << b << "\n";
        if (!prefix.empty()) {
            file << "Prefix: " << prefix << "\n";
        }
        file.close();
        std::cout << "Results saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

// 重载版本：不修改原值，仅保存当前值的交换结果
template<typename T>
void save_swap_result_to_file(const T& a, const T& b) {
    T temp_a = a;
    T temp_b = b;
    
    // 交换临时值
    swap_values(temp_a, temp_b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 保存结果到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swap Result File\n";
        file << "================\n";
        file << "Original values: a = " << a << ", b = " << b << "\n";
        file << "Swapped values: a = " << temp_a << ", b = " << temp_b << "\n";
        file.close();
        std::cout << "Results saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

int main() {
    // 示例1：使用整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    save_swap_result_to_file(x, y);
    std::cout << "After calling save_swap_result_to_file: x = " << x << ", y = " << y << std::endl;
    
    std::cout << std::endl;
    
    // 示例2：使用浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    save_swap_result_to_file(a, b);
    std::cout << "After calling save_swap_result_to_file: a = " << a << ", b = " << b << std::endl;
    
    std::cout << std::endl;
    
    // 示例3：使用字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    save_swap_result_to_file(str1, str2);
    std::cout << "After calling save_swap_result_to_file: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}