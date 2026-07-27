# Lesson 12 — Core Dumps

Enable core dumps and perform post-mortem analysis.

```bash
ulimit -c unlimited
./build/crash
gdb ./build/crash core
```

On systems using systemd-coredump, try `coredumpctl gdb` instead.

## Exercise
Recover the terminating signal and backtrace without rerunning the program.
