; x86汇编程序 - 使用寄存器计算和
; 文件名: calc_sum_j95smmCFI8.asm

section .data
    ; 定义一些要相加的数字
    num1 dd 15
    num2 dd 25
    num3 dd 35
    num4 dd 45

section .bss
    result resd 1

section .text
    global _start

_start:
    ; 使用多个寄存器来计算和
    mov eax, [num1]     ; 将num1加载到eax寄存器
    mov ebx, [num2]     ; 将num2加载到ebx寄存器
    mov ecx, [num3]     ; 将num3加载到ecx寄存器
    mov edx, [num4]     ; 将num4加载到edx寄存器
    
    ; 计算和
    add eax, ebx        ; eax = eax + ebx
    add eax, ecx        ; eax = eax + ecx  
    add eax, edx        ; eax = eax + edx
    ; 最终结果存储在eax寄存器中
    
    ; 将结果保存到内存
    mov [result], eax   ; 将最终和存储到result变量
    
    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    mov ebx, 0          ; 退出状态
    int 0x80            ; 调用内核