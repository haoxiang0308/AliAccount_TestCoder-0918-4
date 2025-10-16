; x86汇编程序 - 使用寄存器计算和
section .data
    ; 数据段（如果需要）

section .text
    global _start

_start:
    ; 将两个数字加载到寄存器中
    mov eax, 15      ; 将15加载到EAX寄存器
    mov ebx, 25      ; 将25加载到EBX寄存器
    
    ; 计算和
    add eax, ebx     ; EAX = EAX + EBX (15 + 25 = 40)
    
    ; 将结果保存到另一个寄存器
    mov ecx, eax     ; 将结果40保存到ECX寄存器
    
    ; 程序退出
    mov eax, 1       ; 系统调用号 (sys_exit)
    int 0x80         ; 调用内核