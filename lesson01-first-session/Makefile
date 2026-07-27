.PHONY: all debug optimized clean
all debug optimized: build/hello
build:
	mkdir -p build
build/hello: hello.asm | build
	nasm -f elf64 -g -F dwarf -o build/hello.o hello.asm
	ld -o $@ build/hello.o
clean:
	rm -rf build
