package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func producer(ch chan int, count int) {
	defer close(ch) // Fecha o canal quando a função termina
	for i := 1; i <= count; i++ {
		ch <- i // Envia o valor i para o canal
		time.Sleep(time.Millisecond * 500) // Espera meio segundo
	}
}

func consumer(ch chan int, results chan string) {
	defer close(results) // Fecha o canal de resultados quando a função termina
	var data []int
	for value := range ch { // Lê todos os valores do canal
		data = append(data, value)
	}
	
	// Gera um nome de arquivo aleatório
	rand.Seed(time.Now().UnixNano())
	filename := fmt.Sprintf("output_%d.txt", rand.Intn(10000))
	
	// Converte os dados para string
	content := fmt.Sprintf("Dados recebidos: %v\nQuantidade: %d\n", data, len(data))
	
	// Salva no arquivo
	err := os.WriteFile(filename, []byte(content), 0644)
	if err != nil {
		results <- fmt.Sprintf("Erro ao escrever arquivo: %v", err)
		return
	}
	
	results <- fmt.Sprintf("Dados salvos com sucesso no arquivo: %s", filename)
}

func main() {
	// Cria canais
	ch := make(chan int)
	results := make(chan string)
	
	// Inicia as goroutines
	go producer(ch, 5)
	go consumer(ch, results)
	
	// Espera o resultado
	result := <-results
	fmt.Println(result)
}