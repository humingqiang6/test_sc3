; x86汇编程序 - 使用寄存器计算和
section .data
    result_msg db 'The sum is: ', 0
    newline db 10, 0

section .bss
    result resb 10

section .text
    global _start

_start:
    ; 将值加载到寄存器中
    mov eax, 15      ; 第一个数
    mov ebx, 25      ; 第二个数
    
    ; 计算和
    add eax, ebx     ; eax = eax + ebx
    
    ; 将结果保存到内存
    mov [result], eax
    
    ; 退出程序
    mov eax, 1       ; sys_exit
    mov ebx, 0       ; exit status
    int 0x80