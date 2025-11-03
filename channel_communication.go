package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func producer(ch chan<- string, id int) {
	// Simulate some work
	time.Sleep(time.Duration(id) * time.Second)
	
	// Send data through the channel
	message := fmt.Sprintf("Producer %d finished at %s", id, time.Now().Format("15:04:05"))
	ch <- message
}

func consumer(ch <-chan string, results chan<- string) {
	// Receive data from the channel
	data := <-ch
	
	// Process the received data
	result := fmt.Sprintf("Received: %s | Processed at: %s", data, time.Now().Format("15:04:05"))
	
	// Send the processed result to another channel
	results <- result
}

func generateRandomFileName() string {
	rand.Seed(time.Now().UnixNano())
	
	// Create a random string for the filename
	chars := "abcdefghijklmnopqrstuvwxyz0123456789"
	length := 10
	
	result := make([]byte, length)
	for i := 0; i < length; i++ {
		result[i] = chars[rand.Intn(len(chars))]
	}
	
	return fmt.Sprintf("output_%s.txt", string(result))
}

func main() {
	// Create channels for communication between goroutines
	dataChannel := make(chan string)
	resultChannel := make(chan string)
	
	// Start multiple producer goroutines
	for i := 1; i <= 3; i++ {
		go producer(dataChannel, i)
	}
	
	// Start consumer goroutines to process the data
	for i := 1; i <= 3; i++ {
		go consumer(dataChannel, resultChannel)
	}
	
	// Collect results from all consumers
	results := make([]string, 3)
	for i := 0; i < 3; i++ {
		results[i] = <-resultChannel
	}
	
	// Generate a random filename
	filename := generateRandomFileName()
	fmt.Printf("Saving results to file: %s\n", filename)
	
	// Write results to the file
	file, err := os.Create(filename)
	if err != nil {
		fmt.Printf("Error creating file: %v\n", err)
		return
	}
	defer file.Close()
	
	for _, result := range results {
		_, err := file.WriteString(result + "\n")
		if err != nil {
			fmt.Printf("Error writing to file: %v\n", err)
			return
		}
	}
	
	fmt.Println("Results saved to file successfully!")
	fmt.Println("\nContents that were saved:")
	for _, result := range results {
		fmt.Println(result)
	}
}