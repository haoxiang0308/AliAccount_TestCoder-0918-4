package main

import (
	"fmt"
	"time"
)

func printNumber(num int) {
	fmt.Println(num)
}

func main() {
	// 使用WaitGroup等待所有协程完成
	for i := 1; i <= 10; i++ {
		go printNumber(i)
	}
	
	// 为了确保所有协程都有时间执行，我们等待一会儿
	time.Sleep(100 * time.Millisecond)
}