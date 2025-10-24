package main

import (
	"fmt"
	"time"
)

func printNumbers() {
	for i := 1; i <= 10; i++ {
		fmt.Println(i)
		time.Sleep(100 * time.Millisecond) // 添加短暂延迟以观察并发效果
	}
}

func main() {
	// 启动一个goroutine来打印数字
	go printNumbers()

	// 等待一段时间以确保goroutine完成
	time.Sleep(2 * time.Second)
}