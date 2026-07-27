# Learning GDB from First Principles

A hands-on, 20-lesson course for learning GDB on Debian, with an emphasis on
x86-64 Linux, C, assembly, processes, shared libraries, threads, and post-mortem
debugging.

## Quick start

### With VS Code Dev Containers

1. Open this directory in VS Code.
2. Run **Dev Containers: Reopen in Container**.
3. In the container terminal:

```bash
make
make test
```

### With Docker Compose

```bash
docker compose build
docker compose run --rm dev
make
```

### Directly on Debian

```bash
sudo apt install build-essential gdb gdbserver nasm make binutils libc6-dbg
make
```

## Repository layout

- `lesson01-*` through `lesson20-*`: lesson notes, source, exercises, and builds.
- `common/`: shared GDB configuration.
- `scripts/`: helper scripts.
- `capstone/`: final debugging project.

## Typical lesson workflow

```bash
cd lesson01-first-session
make
gdb ./build/hello
```

Inside GDB:

```gdb
source ../common/course.gdb
start
```

Each lesson README contains objectives, commands, a walkthrough, and exercises.
Solutions are intentionally brief so that the repository remains useful as a
practice environment rather than merely an answer key.

## Build modes

Most C lessons provide:

```bash
make debug      # -O0 -g3, easiest to debug
make optimized  # -O2 -g3, for realistic debugging
make clean
```

## Safety note

Several examples deliberately crash, corrupt memory, or contain races. Run them
only in the supplied container or another disposable development environment.
