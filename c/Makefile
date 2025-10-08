# Makefile for compiling C project, output .exe in /bin

# Compiler and flags
CC = gcc
CFLAGS = -Wall -O2 -Iinclude

# Directories
SRC_DIRS = src apps
BIN_DIR = ./bin


# Source files
SRCS = $(foreach dir,$(SRC_DIRS),$(wildcard $(dir)/*.c))


# Output executable
TARGET = $(BIN_DIR)/matrix-inversion.exe


# Default target
all: $(BIN_DIR) $(TARGET)


$(BIN_DIR):
	mkdir -p $(BIN_DIR)


$(TARGET): $(SRCS)
	$(CC) $(CFLAGS) -o $@ $^




clean:
	rm -f $(TARGET)

.PHONY: all clean