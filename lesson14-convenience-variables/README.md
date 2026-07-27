# Lesson 14: Convenience Variables and GDB as a Calculator

> **Focus:** Saving values, using built-in convenience variables, repeated examination, and command history.

## Learning objectives

By the end of this lesson, you should be able to:

- explain the purpose of the lesson’s main GDB facilities;
- build and load the supplied example with debug-friendly settings;
- use the featured commands without copying a complete transcript;
- inspect GDB’s output and state what evidence it provides;
- complete the exercises in [`EXERCISES.md`](EXERCISES.md).

## Prerequisites

Complete the preceding lessons, or be comfortable compiling a small Linux program and using a terminal. Work from the repository’s development container where possible.

## Build the example

```bash
cd lesson14-convenience-variables
make clean
make debug
```

If this lesson’s Makefile has only a default target, use `make` instead. Inspect the resulting file before debugging:

```bash
file build/program
```

## Start GDB

```bash
gdb -q ./build/program
```

Then load the shared course settings:

```gdb
source ../common/course.gdb
```

## Concept

This chapter is designed to be worked through at a terminal. Type the commands rather than merely reading them: GDB becomes familiar through repeated, deliberate use. The supplied program is intentionally small so you can account for each important state change.

Convenience variables belong to GDB rather than the inferior. Their names begin with `$` and are useful for preserving addresses and intermediate calculations.

GDB distinguishes the **debugger** from the **inferior**, which is GDB’s name for the program being debugged. Commands may affect GDB itself, the inferior, or both. Keep that distinction in mind when interpreting output.

## Commands introduced

- `set $saved = EXPR`
- `print $saved`
- `print $_`
- `print $pc`
- `show convenience`

Use `help COMMAND` and `apropos KEYWORD` whenever you need to discover related functionality. GDB accepts unambiguous abbreviations, but this course initially spells commands out so transcripts remain readable.

## Guided walkthrough

1. Enter `set $saved = EXPR` and describe what changes or what GDB reports.
2. Enter `print $saved` and describe what changes or what GDB reports.
3. Enter `print $_` and describe what changes or what GDB reports.
4. Enter `print $pc` and describe what changes or what GDB reports.
5. Enter `show convenience` and describe what changes or what GDB reports.

After every stop, answer these questions before continuing:

1. Why did execution stop here?
2. Which source line or instruction will execute next?
3. What evidence supports that conclusion?
4. Which command would reveal more context?

## Suggested session

```gdb
set pagination off
set confirm off
show language
info files
```

Now use the commands introduced above. Deliberately repeat commands with slightly different arguments and predict the output first. Prediction is an important debugging habit: discrepancies between expectation and observation expose faulty assumptions.

## Common mistakes

- Debugging an old executable after editing the source. Rebuild first.
- Compiling without useful debug information or with aggressive optimisation too early.
- Treating a displayed source line as though it has already executed; GDB usually stops before it.
- Confusing hexadecimal values, decimal values, and addresses.
- Continuing without recording why the previous stop occurred.

## Things to remember

- GDB is evidence-gathering machinery, not an oracle.
- A repeatable experiment is more useful than random command entry.
- Source information is a mapping onto machine execution and may be incomplete.
- `help`, `apropos`, and command completion are part of normal GDB use.

## Exercises and solutions

Work through [`EXERCISES.md`](EXERCISES.md) before opening [`SOLUTIONS.md`](SOLUTIONS.md). The solutions give methods and checkpoints rather than one exact transcript, because addresses and output can vary by compiler, architecture, and GDB version.

## Further reading

- Run `help` for every command introduced in this lesson.
- Search the installed manual with `info gdb`.
- Consult the repository’s [`GDB-CHEATSHEET.md`](../GDB-CHEATSHEET.md).

## Next lesson

Continue to the next numbered directory after you can perform the core workflow without referring to this page.
