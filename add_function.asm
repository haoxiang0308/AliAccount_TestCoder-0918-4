section .text
    global add_numbers

; Function to add two numbers
; Parameters: 
;   rdi - first number (64-bit integer)
;   rsi - second number (64-bit integer)
; Returns:
;   rax - sum of the two numbers
add_numbers:
    mov rax, rdi    ; Move first number to rax
    add rax, rsi    ; Add second number to rax
    ret             ; Return the result in rax