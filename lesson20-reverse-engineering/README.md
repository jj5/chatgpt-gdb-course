# Lesson 20 — Reverse Engineering a Stripped Executable

Compare `challenge-debug` and `challenge-stripped`.

Use `info files`, `starti`, `disassemble`, `x/s`, `find`, register inspection,
and breakpoints on imported functions such as `strcmp`.

## Exercise
Without reading `main.c`, determine the accepted command-line argument. Then
change a register while paused so that a rejected argument is accepted for that
single run.
