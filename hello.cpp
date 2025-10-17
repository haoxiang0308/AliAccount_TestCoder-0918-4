#include "hello.h"
#include <iostream>

void Hello::greet() {
    std::cout << getMessage() << std::endl;
}

std::string Hello::getMessage() {
    return "Hello from the Hello class!";
}