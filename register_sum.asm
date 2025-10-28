; x86汇编程序 - 使用寄存器计算多个数的和
section .data
    ; 数据段（如果需要）

section .bss
    ; 未初始化数据段

section .text
    global _start

_start:
    ; 初始化多个寄存器并计算它们的和
    mov eax, 10      ; 第一个数
    mov ebx, 20      ; 第二个数
    mov ecx, 30      ; 第三个数
    mov edx, 40      ; 第四个数
    
    ; 将所有寄存器的值相加到eax中
    add eax, ebx     ; eax = eax + ebx (10 + 20 = 30)
    add eax, ecx     ; eax = eax + ecx (30 + 30 = 60)
    add eax, edx     ; eax = eax + edx (60 + 40 = 100)
    
    ; 结果现在存储在eax寄存器中 (100)
    
    ; 将结果保存到内存位置（可选）
    push eax         ; 保存结果到栈中
    
    ; 退出程序
    mov eax, 1       ; sys_exit
    mov ebx, 0       ; exit status
    int 0x80