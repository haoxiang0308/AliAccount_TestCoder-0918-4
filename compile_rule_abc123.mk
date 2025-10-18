# Makefile to compile a C program
CC = gcc
CFLAGS = -Wall -g

# Default target
hello: hello.c
	$(CC) $(CFLAGS) -o hello hello.c

# Clean target to remove compiled files
clean:
	rm -f hello

# Phony targets
.PHONY: clean