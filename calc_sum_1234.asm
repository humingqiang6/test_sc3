; x86汇编程序 - 使用寄存器计算和
section .text
    global _start

_start:
    ; 使用寄存器进行加法运算
    mov eax, 5       ; 将5加载到eax寄存器
    mov ebx, 10      ; 将10加载到ebx寄存器
    mov ecx, 15      ; 将15加载到ecx寄存器
    
    ; 计算eax + ebx + ecx
    add eax, ebx     ; eax = eax + ebx = 5 + 10 = 15
    add eax, ecx     ; eax = eax + ecx = 15 + 15 = 30
    
    ; 结果现在在eax寄存器中 (30)
    
    ; 将结果保存到内存位置
    mov [sum_result], eax
    
    ; 退出程序
    mov eax, 1       ; 系统调用号 (sys_exit)
    xor ebx, ebx     ; 退出状态码
    int 0x80         ; 调用内核

section .data
    sum_result dd 0  ; 定义一个双字数据项来保存结果