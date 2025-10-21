#include <iostream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <fstream>

int findMax(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::runtime_error("Array is empty");
    }
    
    int max = arr[0];
    for (size_t i = 1; i < arr.size(); ++i) {
        if (arr[i] > max) {
            max = arr[i];
        }
    }
    return max;
}

std::string generateRandomName() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    std::string name = "output_";
    for (int i = 0; i < 8; ++i) {
        name += charset[dis(gen)];
    }
    name += ".txt";
    
    return name;
}

int main() {
    // Example array
    std::vector<int> numbers = {3, 7, 2, 9, 1, 8, 5, 4, 6};
    
    std::cout << "Array: ";
    for (int num : numbers) {
        std::cout << num << " ";
    }
    std::cout << std::endl;
    
    try {
        int maxVal = findMax(numbers);
        std::cout << "Maximum value in the array: " << maxVal << std::endl;
        
        // Generate random filename
        std::string filename = generateRandomName();
        
        // Write result to file
        std::ofstream outFile(filename);
        if (outFile.is_open()) {
            outFile << "Array: ";
            for (int num : numbers) {
                outFile << num << " ";
            }
            outFile << std::endl;
            outFile << "Maximum value in the array: " << maxVal << std::endl;
            outFile.close();
            
            std::cout << "Result saved to file: " << filename << std::endl;
        } else {
            std::cerr << "Unable to open file: " << filename << std::endl;
            return 1;
        }
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}