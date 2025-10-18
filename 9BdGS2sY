# Makefile for C program compilation
CC = gcc
CFLAGS = -Wall -g

# Default target
all: program

# Compile the program
program: main.c
	$(CC) $(CFLAGS) -o program main.c

# Clean build artifacts
clean:
	rm -f program

# Phony targets
.PHONY: all clean