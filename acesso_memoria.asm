; Exemplo de acesso à memória em Assembly x86
; Este programa demonstra como armazenar e ler dados da memória

section .data
    ; Dados inicializados
    valor1      dd  42          ; Define uma variável com valor 42
    mensagem    db  'Hello, World!', 0  ; String terminada em zero
    array       dd  1, 2, 3, 4, 5      ; Array de 5 inteiros

section .bss
    ; Área de dados não inicializados
    buffer      resb 100        ; Reserva 100 bytes
    variavel    resd 1          ; Reserva espaço para 1 dword (4 bytes)

section .text
    global _start

_start:
    ; Exemplo 1: Armazenar um valor diretamente na memória
    mov dword [variavel], 100   ; Armazena o valor 100 na variável 'variavel'

    ; Exemplo 2: Carregar valor de uma variável para registrador
    mov eax, [valor1]           ; Carrega o valor de 'valor1' para eax

    ; Exemplo 3: Armazenar valor de registrador na memória
    mov [buffer], eax           ; Armazena o conteúdo de eax no início do buffer

    ; Exemplo 4: Acessar elementos de array
    mov ebx, [array]            ; Carrega o primeiro elemento do array (1)
    mov ecx, [array + 4]        ; Carrega o segundo elemento do array (2) - offset de 4 bytes
    mov edx, [array + 8]        ; Carrega o terceiro elemento do array (3) - offset de 8 bytes

    ; Exemplo 5: Modificar valor na memória
    add dword [array], 10       ; Adiciona 10 ao primeiro elemento do array

    ; Exemplo 6: Usando registradores como ponteiros
    mov esi, array              ; ESI aponta para o início do array
    mov edi, buffer             ; EDI aponta para o buffer
    mov eax, [esi]              ; Lê valor do array
    mov [edi], eax              ; Escreve no buffer

    ; Fim do programa - saída com código 0
    mov eax, 1      ; sys_exit
    xor ebx, ebx    ; código de saída 0
    int 0x80