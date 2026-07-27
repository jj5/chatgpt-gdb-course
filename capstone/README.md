# Capstone — Debugging a Defective Program

The program contains several intentional defects involving stack memory,
initialisation, array bounds, and concurrency.

## Rules

1. First reproduce symptoms without reading comments in `buggy.c`.
2. Use GDB to collect evidence before changing code.
3. Record each defect as: symptom, hypothesis, observation, root cause, fix.
4. Verify fixes with repeated runs and, optionally, sanitizers.

## Suggested commands

- `run`
- `backtrace full`
- `watch`
- `thread apply all backtrace`
- `set scheduler-locking step`
- `info registers`
- `x/32xb ADDRESS`

Do not treat the comments identifying intentional defects as the solution; the
course objective is to demonstrate each problem dynamically.
