#!/bin/bash

# Função para verificar se um número é par
is_even() {
    local number=$1
    
    # Verifica se o número é divisível por 2
    if [ $((number % 2)) -eq 0 ]; then
        echo "true"
        return 0
    else
        echo "false"
        return 1
    fi
}

# Exemplo de uso (opcional):
# if [ $# -eq 1 ]; then
#     result=$(is_even $1)
#     if [ "$result" = "true" ]; then
#         echo "O número $1 é par"
#     else
#         echo "O número $1 é ímpar"
#     fi
# fi