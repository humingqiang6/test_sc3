; x86汇编程序 - 使用寄存器计算和
section .data
    ; 定义一些要相加的数字
    num1 dd 10
    num2 dd 20
    num3 dd 30
    result_msg db "The sum is: ", 0
    newline db 10, 0

section .bss
    result resd 1
    buffer resb 10      ; 用于存储数字转换后的字符串

section .text
    global _start

_start:
    ; 将数字加载到寄存器中并计算和
    mov eax, [num1]     ; 将num1加载到eax寄存器
    add eax, [num2]     ; 将num2加到eax寄存器
    add eax, [num3]     ; 将num3加到eax寄存器
    mov [result], eax   ; 将结果存储到内存中
    
    ; 将结果转换为字符串并输出（简化版本，仅展示寄存器计算）
    ; 实际上我们可以直接使用寄存器中的值进行后续操作
    
    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    mov ebx, 0          ; 退出状态
    int 0x80            ; 调用内核