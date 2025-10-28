#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>

std::string generateRandomFileName() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    std::string fileName = "";
    int length = 10; // Length of random filename
    
    for (int i = 0; i < length; ++i) {
        fileName += charset[dis(gen)];
    }
    
    fileName += ".txt"; // Add file extension
    return fileName;
}

int findMaxInArray(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::runtime_error("Array is empty");
    }
    
    int maxElement = arr[0];
    for (size_t i = 1; i < arr.size(); ++i) {
        if (arr[i] > maxElement) {
            maxElement = arr[i];
        }
    }
    
    return maxElement;
}

int main() {
    // Example array - you can modify this as needed
    std::vector<int> numbers = {3, 7, 2, 9, 1, 8, 4, 6, 5};
    
    try {
        int maxNumber = findMaxInArray(numbers);
        
        std::string fileName = generateRandomFileName();
        
        std::ofstream outFile(fileName);
        if (!outFile) {
            std::cerr << "Error: Could not open file " << fileName << " for writing." << std::endl;
            return 1;
        }
        
        outFile << maxNumber << std::endl;
        outFile.close();
        
        std::cout << "Maximum number " << maxNumber << " has been saved to file: " << fileName << std::endl;
        
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}