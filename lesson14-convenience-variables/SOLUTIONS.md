# Solution notes — Lesson 14: Convenience Variables and GDB as a Calculator

These are checkpoints, not a single required transcript.

## Exercise 1

A successful session should show that the program was rebuilt, the correct executable was loaded, and each featured command produced output relevant to convenience variables and gdb as a calculator.

## Exercise 2

Your prediction should name a concrete line or instruction and cite evidence such as the selected frame, `$pc`, disassembly, a breakpoint location, or the semantics of the current command.

## Exercise 3

Useful paired views include `print value` and `print/x value`, source and `x/i $pc`, or a symbolic pointer and `x` at its numeric address.

## Exercise 4

The precise result depends on your variation. A good answer identifies the controlled change and distinguishes it from unrelated differences such as address-space layout randomisation.

## Exercise 5

A strong explanation says what problem the facility solves, when execution stops or what state is shown, and how the evidence guides the next debugging decision.

## Challenge

The change should be easy to reverse and should not depend on undefined environmental assumptions. Use `git diff` to verify that only the intended experiment changed.
