# Makefile for compilation and cleanup

# Compiler
CC = gcc

# Compiler flags
CFLAGS = -Wall -Wextra -std=c99

# Source files
SOURCES = $(wildcard *.c)

# Object files
OBJECTS = $(SOURCES:.c=.o)

# Executable name
TARGET = program

# Default target
all: $(TARGET)

# Link object files to create executable
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Compile source files to object files
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean target - removes object files and executable
clean:
	rm -f $(OBJECTS) $(TARGET)

# Clean all - removes object files, executable, and dependencies
clean-all: clean
	rm -f *.d

# Print help message
help:
	@echo "Available targets:"
	@echo "  all       - Compile the program (default)"
	@echo "  clean     - Remove object files and executable"
	@echo "  clean-all - Remove object files, executable, and dependency files"
	@echo "  help      - Show this help message"

.PHONY: all clean clean-all help