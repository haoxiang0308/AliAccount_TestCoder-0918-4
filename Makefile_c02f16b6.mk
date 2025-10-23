# Makefile with compile and clean targets

# Compiler
CC = gcc
# Compiler flags
CFLAGS = -Wall -g
# Target executable name
TARGET = program
# Source files
SOURCES = main.c
# Object files
OBJECTS = $(SOURCES:.c=.o)

# Default target
all: $(TARGET)

# Linking
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Compilation
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean build artifacts
clean:
	rm -f $(OBJECTS) $(TARGET)

# Clean and rebuild
rebuild: clean all

# Phony targets
.PHONY: all clean rebuild