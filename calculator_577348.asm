; x86汇编程序：使用寄存器计算和
section .data
    result db 0          ; 存储结果的变量

section .text
    global _start

_start:
    ; 将数值加载到寄存器中
    mov eax, 10          ; 第一个数存入EAX寄存器
    mov ebx, 20          ; 第二个数存入EBX寄存器
    mov ecx, 30          ; 第三个数存入ECX寄存器
    
    ; 计算和
    add eax, ebx         ; EAX = EAX + EBX (10 + 20 = 30)
    add eax, ecx         ; EAX = EAX + ECX (30 + 30 = 60)
    
    ; 将结果存储到内存
    mov [result], al     ; 将结果的低8位存储到result变量
    
    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    mov ebx, 0          ; 退出状态码
    int 0x80            ; 调用系统中断