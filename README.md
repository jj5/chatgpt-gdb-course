# Learning GDB from First Principles

A hands-on, book-style course for learning the GNU Debugger on x86-64 Debian Linux. The repository combines twenty chapters with runnable C and NASM examples, exercises, solution notes, shared debugger configuration, and a capstone investigation.

## Start here

1. Read [`COURSE.md`](COURSE.md).
2. Open the repository in the supplied VS Code Dev Container, or build the Docker Compose development environment.
3. Run `make` and `make test`.
4. Begin with [`lesson01-first-session`](lesson01-first-session/README.md).

## Development container

```bash
code .
```

Choose **Dev Containers: Reopen in Container**, then run:

```bash
make
make test
```

Directly on Debian, install the dependencies with:

```bash
sudo apt install build-essential gdb gdbserver nasm make binutils libc6-dbg
```

## Lesson layout

Each numbered lesson contains:

- `README.md` — full lesson text and walkthrough;
- `EXERCISES.md` — practical work;
- `SOLUTIONS.md` — solution notes;
- source files and a Makefile.

The [`GDB-CHEATSHEET.md`](GDB-CHEATSHEET.md) is a compact command reference. [`CONTRIBUTING.md`](CONTRIBUTING.md) defines the chapter format and authoring conventions.

## Typical workflow

```bash
cd lesson01-first-session
make
gdb -q ./build/hello
```

Inside GDB:

```gdb
source ../common/course.gdb
starti
```

Several examples deliberately crash or contain races. Run them only in the supplied container or another disposable development environment.
