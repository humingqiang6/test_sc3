# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -O2

# Source directory
SRC_DIR = src

# Build directory
BUILD_DIR = build

# Test directory
TEST_DIR = test

# Executable name
TARGET = myapp

# Source files (adjust these based on your project)
SOURCES = $(wildcard $(SRC_DIR)/*.cpp)

# Object files
OBJECTS = $(SOURCES:$(SRC_DIR)/%.cpp=$(BUILD_DIR)/%.o)

# Test source files
TEST_SOURCES = $(wildcard $(TEST_DIR)/*.cpp)

# Test object files
TEST_OBJECTS = $(TEST_SOURCES:$(TEST_DIR)/%.cpp=$(BUILD_DIR)/%_test.o)

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $@

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.cpp
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
.PHONY: test
test: build_tests run_tests

.PHONY: build_tests
build_tests: $(TARGET) $(TEST_OBJECTS)
	@echo "Building tests..."
	@for test_file in $(TEST_SOURCES); do \
		test_name=$$(basename $$test_file .cpp); \
		$(CXX) $(CXXFLAGS) $$test_file $(OBJECTS) -o $(BUILD_DIR)/$$test_name; \
	done

$(BUILD_DIR)/%_test.o: $(TEST_DIR)/%.cpp
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

.PHONY: run_tests
run_tests:
	@echo "Running tests..."
	@for test_exec in $(BUILD_DIR)/*_test; do \
		if [ -f "$$test_exec" ] && [ -x "$$test_exec" ]; then \
			echo "Running $$test_exec..."; \
			$$test_exec || exit 1; \
		fi \
	done
	@echo "All tests passed!"

# Clean target
.PHONY: clean
clean:
	rm -rf $(BUILD_DIR)
	rm -f $(TARGET)
	@echo "Build directory cleaned."

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  all     - Build the project (default)"
	@echo "  build   - Build the project"
	@echo "  test    - Build and run tests"
	@echo "  clean   - Remove build artifacts"
	@echo "  help    - Show this help message"