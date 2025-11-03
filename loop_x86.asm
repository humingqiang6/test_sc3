section .data
    msg db 'Iteration: ', 0
    num db '0', 10, 0  ; Caracter para el número y salto de línea

section .text
    global _start

_start:
    mov ecx, 5          ; Número de iteraciones

loop_start:
    cmp ecx, 0          ; Comparar contador con 0
    je loop_end         ; Salir del bucle si ecx es 0

    ; Imprimir mensaje
    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout
    mov edx, 10         ; longitud del mensaje
    int 0x80            ; llamada al sistema

    ; Convertir el contador a carácter
    mov eax, ecx
    add eax, '0'        ; Convertir a ASCII
    mov [num], al       ; Guardar en num

    ; Imprimir número
    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout
    mov ecx, num        ; dirección del número
    mov edx, 2          ; longitud del número + salto de línea
    int 0x80            ; llamada al sistema

    dec ecx             ; Decrementar contador
    jmp loop_start      ; Saltar al inicio del bucle

loop_end:
    ; Salir del programa
    mov eax, 1          ; sys_exit
    xor ebx, ebx        ; código de salida 0
    int 0x80            ; llamada al sistema