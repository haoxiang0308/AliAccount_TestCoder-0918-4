package main

import (
	"fmt"
	"sync"
)

func main() {
	var wg sync.WaitGroup
	
	// Set the number of goroutines to run
	n := 10
	
	// Create a channel to control the order of printing
	ch := make(chan int, n)
	
	// Start a goroutine to send numbers to the channel
	go func() {
		for i := 1; i <= n; i++ {
			ch <- i
		}
		close(ch)
	}()
	
	// WaitGroup to wait for all goroutines to finish
	wg.Add(n)
	
	// Start goroutines to print the numbers
	for i := 0; i < n; i++ {
		go func() {
			defer wg.Done()
			for num := range ch {
				fmt.Println(num)
			}
		}()
	}
	
	// Wait for all goroutines to finish
	wg.Wait()
}