set pagination off
set print pretty on
set disassembly-flavor intel
set history save on
set history filename ~/.gdb_history
set confirm off

# Handy aliases used throughout the course.
define regs
  info registers
end

define stack
  x/16gx $rsp
end

define around
  x/8i $pc-8
end

document regs
Show all general-purpose registers.
end

document stack
Show 16 eight-byte values from the current stack pointer.
end

document around
Disassemble instructions around the current program counter.
end
