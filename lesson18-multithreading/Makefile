CC ?= gcc
CFLAGS_DEBUG := -std=c17 -Wall -Wextra -Wpedantic -O0 -g3 -fno-omit-frame-pointer
CFLAGS_OPT := -std=c17 -Wall -Wextra -Wpedantic -O2 -g3
TARGET ?= threads
SRC ?= main.c
LDLIBS := -pthread

.PHONY: all debug optimized clean
all: debug
debug: build/$(TARGET)
optimized: build/$(TARGET)-optimized
build:
	mkdir -p build
build/$(TARGET): $(SRC) | build
	$(CC) $(CFLAGS_DEBUG) $(LDFLAGS) -o $@ $^ $(LDLIBS)
build/$(TARGET)-optimized: $(SRC) | build
	$(CC) $(CFLAGS_OPT) $(LDFLAGS) -o $@ $^ $(LDLIBS)
clean:
	rm -rf build core core.*
