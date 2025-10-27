; x86汇编程序 - 使用寄存器进行数学运算
section .data
    ; 数据段（如果需要）

section .bss
    ; 未初始化数据段
    result_space resb 4  ; 预留4字节空间存储结果

section .text
    global _start

_start:
    ; 使用通用寄存器进行计算
    mov eax, 5           ; 将值5载入EAX
    mov ebx, 15          ; 将值15载入EBX
    mov ecx, 25          ; 将值25载入ECX
    mov edx, 35          ; 将值35载入EDX
    
    ; 计算 EAX + EBX + ECX + EDX
    add eax, ebx         ; EAX = EAX + EBX = 5 + 15 = 20
    add eax, ecx         ; EAX = EAX + ECX = 20 + 25 = 45
    add eax, edx         ; EAX = EAX + EDX = 45 + 35 = 80
    
    ; 保存计算结果到内存
    mov [result_space], eax
    
    ; 使用其他寄存器进行不同的计算
    mov esi, 100         ; 将值100载入ESI
    mov edi, 50          ; 将值50载入EDI
    sub esi, edi         ; ESI = ESI - EDI = 100 - 50 = 50
    
    ; 使用乘法
    mov eax, 6           ; 将值6载入EAX
    mov ebx, 7           ; 将值7载入EBX
    imul eax, ebx        ; EAX = EAX * EBX = 6 * 7 = 42
    
    ; 最终结果现在在EAX中
    ; 程序退出
    mov eax, 1           ; sys_exit系统调用号
    mov ebx, 0           ; 退出状态码
    int 0x80             ; 调用内核