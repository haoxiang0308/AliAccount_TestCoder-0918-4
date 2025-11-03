# Makefile to compile a C program
CC = gcc
CFLAGS = -Wall -g

# Default target
all: hello

# Rule to compile hello.c into hello executable
hello: hello.c
	$(CC) $(CFLAGS) -o hello hello.c

# Clean build artifacts
clean:
	rm -f hello

.PHONY: all clean