#include <iostream>
#include "hello.h"

int main() {
    std::cout << "Hello, World!" << std::endl;
    Hello::greet();
    return 0;
}