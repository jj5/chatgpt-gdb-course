.PHONY: all debug optimized clean
all debug: build/challenge-debug build/challenge-stripped
optimized: build/challenge-stripped
build:
	mkdir -p build
build/challenge-debug: main.c | build
	$(CC) -std=c17 -Wall -Wextra -O0 -g3 -fno-omit-frame-pointer -o $@ $<
build/challenge-stripped: main.c | build
	$(CC) -std=c17 -Wall -Wextra -O2 -o $@ $<
	strip $@
clean:
	rm -rf build
