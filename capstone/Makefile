.PHONY: all clean sanitize
all: build/buggy
build:
	mkdir -p build
build/buggy: buggy.c | build
	$(CC) -std=c17 -Wall -Wextra -O0 -g3 -fno-omit-frame-pointer -pthread -o $@ $<
sanitize: | build
	$(CC) -std=c17 -Wall -Wextra -O0 -g3 -fsanitize=address,undefined -pthread -o build/buggy-sanitized buggy.c
clean:
	rm -rf build core core.*
