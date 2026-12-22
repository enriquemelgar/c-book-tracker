CC ?= cc
FORMATTER ?= $(shell command -v clang-format 2>/dev/null || xcrun --find clang-format 2>/dev/null)

PROGRAM := book-tracker
DEBUG_DIR := build/debug
SANITIZE_DIR := build/sanitize
DEBUG_BIN := $(DEBUG_DIR)/$(PROGRAM)
SANITIZE_BIN := $(SANITIZE_DIR)/$(PROGRAM)

SOURCES := $(wildcard src/*.c)
HEADERS := $(wildcard include/*.h)
CPPFLAGS := -Iinclude
WARNING_FLAGS := -Wall -Wextra -Wpedantic -Wconversion -Wshadow -Wstrict-prototypes
CFLAGS := -std=c17 $(WARNING_FLAGS) -g3 -O0
SANITIZE_FLAGS := -fsanitize=address,undefined -fno-omit-frame-pointer

.PHONY: all run check format format-check sanitize clean

all: $(DEBUG_BIN)

$(DEBUG_BIN): $(SOURCES) $(HEADERS) Makefile
	@mkdir -p $(DEBUG_DIR)
	$(CC) $(CPPFLAGS) $(CFLAGS) $(SOURCES) -o $@

$(SANITIZE_BIN): $(SOURCES) $(HEADERS) Makefile
	@mkdir -p $(SANITIZE_DIR)
	$(CC) $(CPPFLAGS) $(CFLAGS) $(SANITIZE_FLAGS) $(SOURCES) -o $@

run: $(DEBUG_BIN)
	./$(DEBUG_BIN)

check: format-check all

format:
	@test -n "$(FORMATTER)" || { echo "clang-format was not found"; exit 1; }
	$(FORMATTER) -i $(SOURCES) $(HEADERS)

format-check:
	@test -n "$(FORMATTER)" || { echo "clang-format was not found"; exit 1; }
	$(FORMATTER) --dry-run --Werror $(SOURCES) $(HEADERS)

sanitize: $(SANITIZE_BIN)
	./$(SANITIZE_BIN)

clean:
	rm -rf build
