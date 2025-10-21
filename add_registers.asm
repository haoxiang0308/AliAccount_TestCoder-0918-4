section .data
    num1 dd 15          ; 第一个数字
    num2 dd 25          ; 第二个数字
    result_msg db "The sum is: ", 0
    result_val db 0, 0, 0, 0, 0, 0, 0, 0, 0, 0  ; 用于存储结果字符串的缓冲区

section .text
    global _start

_start:
    ; 将两个数字加载到寄存器中
    mov eax, [num1]     ; 将num1加载到EAX寄存器
    mov ebx, [num2]     ; 将num2加载到EBX寄存器
    
    ; 计算和
    add eax, ebx        ; EAX = EAX + EBX
    
    ; 将结果存储到内存（可选）
    mov [num1], eax     ; 将结果存储回num1位置
    
    ; 退出程序
    mov ebx, 0          ; 退出状态
    mov eax, 1          ; sys_exit系统调用号
    int 0x80            ; 调用内核