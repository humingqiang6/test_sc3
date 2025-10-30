# Makefile for C program compilation
CC = gcc
CFLAGS = -Wall -g
TARGET = program
SOURCE = main.c

$(TARGET): $(SOURCE)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCE)

clean:
	rm -f $(TARGET)

.PHONY: clean