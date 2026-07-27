# Lesson 19 — Remote Debugging

Terminal 1:

```bash
gdbserver localhost:2345 ./build/remote
```

Terminal 2:

```bash
gdb ./build/remote
(gdb) target remote localhost:2345
(gdb) continue
```

## Exercise
Set a breakpoint after connecting, inspect registers, then detach cleanly.
