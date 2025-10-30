#!/bin/bash

# Função para verificar se um número é par
is_even() {
    local number=$1
    
    # Verifica se o número é divisível por 2
    if [ $((number % 2)) -eq 0 ]; then
        return 0  # Verdadeiro (par)
    else
        return 1  # Falso (ímpar)
    fi
}

# Exemplo de uso:
# if is_even 4; then
#     echo "O número é par"
# else
#     echo "O número é ímpar"
# fi