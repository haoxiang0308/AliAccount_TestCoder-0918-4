#include "hello.h"
#include <iostream>

int main() {
    std::cout << "Running tests..." << std::endl;
    
    // Simple test
    std::string msg = Hello::getMessage();
    if (msg == "Hello from the Hello class!") {
        std::cout << "Test passed!" << std::endl;
        return 0;
    } else {
        std::cout << "Test failed!" << std::endl;
        return 1;
    }
}