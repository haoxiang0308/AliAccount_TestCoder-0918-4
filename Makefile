# Define variables
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
SRCDIR = src
OBJDIR = obj
BINDIR = bin
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)
TARGET = $(BINDIR)/my_program

# Default target
all: build

# Build target
build: $(TARGET)

$(TARGET): $(OBJECTS) | $(BINDIR)
	$(CXX) $(OBJECTS) -o $@
	@echo "Linking complete!"

$(OBJDIR)/%.o: $(SRCDIR)/%.cpp | $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@
	@echo "Compiled $<"

$(BINDIR) $(OBJDIR):
	mkdir -p $@

# Test target (example)
test: build
	@echo "Running tests..."
	# Add your test commands here, e.g., ./$(TARGET) --test
	# For now, just run the built program
	./$(TARGET)

# Clean target
clean:
	rm -rf $(OBJDIR) $(BINDIR)
	@echo "Clean complete!"

.PHONY: all build test clean