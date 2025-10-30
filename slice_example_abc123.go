package main

import "fmt"

func main() {
	// Crear un slice vacío
	mySlice := []int{}

	// Agregar elementos al slice usando append
	mySlice = append(mySlice, 1)
	mySlice = append(mySlice, 2, 3, 4)
	fmt.Println("Slice después de agregar elementos:", mySlice)

	// Agregar más elementos
	mySlice = append(mySlice, 5, 6, 7)
	fmt.Println("Slice después de agregar más elementos:", mySlice)
}