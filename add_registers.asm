section .data
    num1 dd 10          ; 第一个数
    num2 dd 20          ; 第二个数
    result dd 0         ; 存储结果

section .text
    global _start

_start:
    ; 将num1加载到eax寄存器
    mov eax, [num1]
    
    ; 将num2加载到ebx寄存器
    mov ebx, [num2]
    
    ; 将eax和ebx相加，结果存储在eax中
    add eax, ebx
    
    ; 将结果存储到result变量中
    mov [result], eax

    ; 程序退出
    mov ebx, 0          ; 退出码
    mov eax, 1          ; sys_exit系统调用号
    int 0x80            ; 调用内核