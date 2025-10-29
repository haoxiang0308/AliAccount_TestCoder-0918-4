section .data
    hello db 'Hello', 0xA  ; String with newline character
    hello_len equ $ - hello ; Length of the string

section .text
    global _start

_start:
    ; Write system call
    mov eax, 4          ; sys_write system call number
    mov ebx, 1          ; file descriptor (stdout)
    mov ecx, hello      ; pointer to the string
    mov edx, hello_len  ; length of the string
    int 0x80            ; call kernel

    ; Exit system call
    mov eax, 1          ; sys_exit system call number
    xor ebx, ebx        ; exit status 0
    int 0x80            ; call kernel