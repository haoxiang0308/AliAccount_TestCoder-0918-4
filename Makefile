# Makefile for compilation and cleanup

CC = gcc
CFLAGS = -Wall -g
TARGET = program
SOURCES = $(wildcard *.c)
OBJECTS = $(SOURCES:.c=.o)

# Default target
all: $(TARGET)

# Compilation target
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Object compilation
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)

# Very clean target (includes cleaning dependencies)
cleanall: clean
	rm -f *.d

# Run target
run: $(TARGET)
	./$(TARGET)

# Help target
help:
	@echo "Available targets:"
	@echo "  all     - Build the program (default)"
	@echo "  clean   - Remove object files and executable"
	@echo "  cleanall - Remove all build artifacts including dependencies"
	@echo "  run     - Build and run the program"
	@echo "  help    - Show this help message"

.PHONY: all clean cleanall run help