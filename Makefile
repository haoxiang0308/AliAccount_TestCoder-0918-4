# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++11 -g

# Source files
SOURCES = main.cpp hello.cpp
SOURCES_TEST = test_hello.cpp hello.cpp

# Object files
OBJECTS = $(SOURCES:.cpp=.o)
OBJECTS_TEST = $(SOURCES_TEST:.cpp=.o)

# Executables
TARGET = hello_app
TARGET_TEST = test_hello

# Directories
BUILD_DIR = build

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(TARGET)
	@echo "Build completed successfully!"

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

# Compile source files to object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
.PHONY: test
test: $(TARGET_TEST)
	@echo "Running tests..."
	./$(TARGET_TEST)

$(TARGET_TEST): $(OBJECTS_TEST)
	$(CXX) $(OBJECTS_TEST) -o $(TARGET_TEST)

# Clean target
.PHONY: clean
clean:
	rm -f $(OBJECTS) $(OBJECTS_TEST) $(TARGET) $(TARGET_TEST)
	@echo "Clean completed!"

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  build - Compile the application"
	@echo "  test  - Run the tests"
	@echo "  clean - Remove generated files"
	@echo "  all   - Build the application (default)"
	@echo "  help  - Show this help message"