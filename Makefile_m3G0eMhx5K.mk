# Makefile for C program compilation
CC = gcc
CFLAGS = -Wall -g
TARGET = program
SOURCES = main.c

$(TARGET): $(SOURCES)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCES)

clean:
	rm -f $(TARGET)

.PHONY: clean
