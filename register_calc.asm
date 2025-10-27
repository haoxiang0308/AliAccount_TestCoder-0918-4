; x86汇编程序 - 使用寄存器进行计算
section .data
    msg db 'Calculation completed', 0

section .bss
    output resb 4        ; 预留4字节用于输出结果

section .text
    global _start

_start:
    ; 初始化寄存器
    mov eax, 100         ; 将100放入EAX寄存器
    mov ebx, 50          ; 将50放入EBX寄存器
    mov ecx, 25          ; 将25放入ECX寄存器
    mov edx, 15          ; 将15放入EDX寄存器
    
    ; 执行一系列计算
    add eax, ebx         ; EAX = EAX + EBX = 100 + 50 = 150
    sub eax, ecx         ; EAX = EAX - ECX = 150 - 25 = 125
    imul eax, edx        ; EAX = EAX * EDX = 125 * 15 = 1875
    
    ; 将最终结果保存到预留内存中
    mov [output], eax    ; 保存最终计算结果
    
    ; 也可以使用其他寄存器进行计算
    mov esi, 10          ; 将10放入ESI寄存器
    mov edi, 20          ; 将20放入EDI寄存器
    add esi, edi         ; ESI = ESI + EDI = 10 + 20 = 30
    
    ; 系统调用退出
    mov eax, 1           ; sys_exit
    mov ebx, 0           ; 退出状态
    int 0x80             ; 调用内核