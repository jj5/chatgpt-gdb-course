global _start
section .rodata
message: db "Hello from lesson 1", 10
message_len: equ $ - message
section .text
_start:
    mov eax, 1
    mov edi, 1
    lea rsi, [rel message]
    mov edx, message_len
    syscall
    mov eax, 60
    xor edi, edi
    syscall
