section .data
    hello db 'Hello', 10  ; 10 is the newline character

section .text
    global _start

_start:
    ; write system call
    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout
    mov ecx, hello      ; message to write
    mov edx, 6          ; number of bytes to write (5 for 'Hello' + 1 for newline)
    int 0x80            ; call kernel

    ; exit system call
    mov eax, 1          ; sys_exit
    mov ebx, 0          ; exit status
    int 0x80            ; call kernel