# Contributing to the course

## Chapter contract

Every lesson directory should contain:

- `README.md` — the chapter and guided walkthrough;
- `EXERCISES.md` — tasks that can be attempted without spoilers;
- `SOLUTIONS.md` — checkpoints and explanations;
- a small, deterministic example program;
- a Makefile with a clean debug build.

## Style

Use Australian English. Spell out a command on first use, then mention its abbreviation if useful. Distinguish commands entered in the shell from commands entered at the `(gdb)` prompt. Avoid hard-coded addresses in prose. Explain what evidence a command provides, not merely what to type.

## Git workflow

Create a branch for each lesson revision, keep examples buildable, run `make test` from the repository root, and make documentation changes in the same commit as the program changes they describe.
