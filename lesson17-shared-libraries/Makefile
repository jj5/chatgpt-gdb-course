.PHONY: all debug optimized clean
all debug: build/app
optimized: build/app-optimized
build:
	mkdir -p build
build/libmathlesson.so: mathlib.c | build
	$(CC) -std=c17 -Wall -Wextra -O0 -g3 -fPIC -shared -o $@ $<
build/app: main.c build/libmathlesson.so
	$(CC) -std=c17 -Wall -Wextra -O0 -g3 -o $@ main.c -Lbuild -lmathlesson -Wl,-rpath,'$$ORIGIN'
build/app-optimized: main.c mathlib.c | build
	$(CC) -std=c17 -Wall -Wextra -O2 -g3 -fPIC -shared -o build/libmathlesson.so mathlib.c
	$(CC) -std=c17 -Wall -Wextra -O2 -g3 -o $@ main.c -Lbuild -lmathlesson -Wl,-rpath,'$$ORIGIN'
clean:
	rm -rf build
