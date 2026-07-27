# Course map

Work through the lessons in order. Each directory contains a chapter, exercises, solution notes, source code, and a Makefile.

| Lesson | Chapter | Main focus |
|---:|---|---|
| 01 | [Your First GDB Session](lesson01-first-session/README.md) | Starting GDB, loading an executable, running it, getting help, and leaving safely |
| 02 | [Breakpoints](lesson02-breakpoints/README.md) | Stopping at functions, source lines, addresses, and temporary breakpoints |
| 03 | [Stepping Through Execution](lesson03-stepping/README.md) | Source-level and instruction-level stepping, continuing, finishing, and running until a line |
| 04 | [Registers and Machine State](lesson04-registers/README.md) | Inspecting general-purpose registers, the instruction pointer, stack pointer, and flags |
| 05 | [Examining Memory](lesson05-memory/README.md) | Using the x command, format and unit specifiers, addresses, strings, arrays, and endianness |
| 06 | [Disassembly](lesson06-disassembly/README.md) | Reading compiler output, choosing Intel syntax, mixing source and assembly, and following control flow |
| 07 | [Stack Frames and Backtraces](lesson07-stack-frames/README.md) | Understanding calls, return addresses, frame selection, and unwinding |
| 08 | [Variables, Arguments, and Types](lesson08-variables/README.md) | Inspecting locals, parameters, global variables, arrays, structures, and type information |
| 09 | [Watchpoints](lesson09-watchpoints/README.md) | Stopping when data is written, read, or accessed and understanding hardware limits |
| 10 | [Conditional Breakpoints and Command Lists](lesson10-conditional-breakpoints/README.md) | Filtering stops, skipping early hits, and automating actions at breakpoints |
| 11 | [Diagnosing Segmentation Faults](lesson11-segmentation-faults/README.md) | Interpreting SIGSEGV, checking pointers, reconstructing the call path, and identifying the first invalid operation |
| 12 | [Core Dumps and Post-mortem Debugging](lesson12-core-dumps/README.md) | Enabling core files, opening them, matching executables, and recovering crash context |
| 13 | [Expressions and Changing State](lesson13-expressions/README.md) | Evaluating C expressions, assigning variables, calling functions, and testing hypotheses |
| 14 | [Convenience Variables and GDB as a Calculator](lesson14-convenience-variables/README.md) | Saving values, using built-in convenience variables, repeated examination, and command history |
| 15 | [Text User Interface Mode](lesson15-tui/README.md) | Using source, assembly, register, and split layouts efficiently in a terminal |
| 16 | [Pretty Printing and GDB Python](lesson16-pretty-printing/README.md) | Improving complex data display and introducing Python-based debugger extensions |
| 17 | [Shared Libraries and the Dynamic Loader](lesson17-shared-libraries/README.md) | Following code across shared objects, pending breakpoints, symbol loading, and PLT/GOT boundaries |
| 18 | [Multithreaded Programs](lesson18-multithreading/README.md) | Listing and switching threads, stopping policies, all-thread backtraces, and race investigation |
| 19 | [Remote Debugging with gdbserver](lesson19-remote-debugging/README.md) | Separating debugger and inferior, connecting to gdbserver, symbols, and remote execution |
| 20 | [Debugging Without Source or Symbols](lesson20-reverse-engineering/README.md) | Finding entry points, navigating stripped binaries, identifying functions, and reasoning from ABI conventions |

## Suggested pace

A normal lesson takes one or two focused sessions. Commit completed exercise notes before moving on. Revisit earlier examples with later techniques; this deliberate repetition is part of the course design.
