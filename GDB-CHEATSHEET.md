# GDB cheat sheet

## Starting and controlling execution

```gdb
file ./program
run ARGUMENTS
start
starti
continue
kill
quit
```

## Breakpoints and watchpoints

```gdb
break main
break file.c:42
tbreak main
watch expression
rwatch expression
awatch expression
info breakpoints
delete N
```

## Stepping

```gdb
step
next
stepi
nexti
finish
until
```

## Inspecting state

```gdb
backtrace
backtrace full
frame N
info locals
info args
info registers
print expression
print/x expression
x/16xb address
x/8gx address
x/s address
x/i $pc
```

## Assembly and threads

```gdb
set disassembly-flavor intel
disassemble main
layout split
info threads
thread N
thread apply all bt full
```
