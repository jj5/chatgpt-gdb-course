# Lesson 1 — Your First Debugging Session

## Objectives

Build an x86-64 assembly program with DWARF debug information, start GDB, run it,
and use GDB's built-in help.

```bash
make
gdb ./build/hello
```

Try:

```gdb
help
help run
starti
info files
run
quit
```

## Exercises

1. Use `starti` and identify the first instruction.
2. Run the program again without restarting GDB.
3. Find the address of `_start` with `info address _start`.
