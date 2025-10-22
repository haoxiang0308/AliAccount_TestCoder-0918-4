section .text
    global _start
    global add_numbers

; Function to add two numbers
; Takes two integer parameters in EAX and EBX registers
; Returns the sum in EAX register
add_numbers:
    add eax, ebx    ; Add EBX to EAX
    ret             ; Return with result in EAX

; Main entry point for the program
_start:
    ; Example: add 5 and 7
    mov eax, 5      ; Load first number into EAX
    mov ebx, 7      ; Load second number into EBX
    call add_numbers ; Call the add function
    
    ; Exit the program with the result in EAX
    ; Using Linux system call for exit
    mov ebx, eax    ; Move result to EBX for exit code
    mov eax, 1      ; sys_exit system call number
    int 0x80        ; Call kernel