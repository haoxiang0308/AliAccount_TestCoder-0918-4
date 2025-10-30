package main

import "fmt"

func main() {
	// Crear un slice vacío
	mySlice := []int{}

	// Agregar elementos al slice
	mySlice = append(mySlice, 1)
	mySlice = append(mySlice, 2)
	mySlice = append(mySlice, 3)

	// Mostrar el slice
	fmt.Println("Slice después de agregar elementos:", mySlice)

	// Agregar múltiples elementos de una vez
	mySlice = append(mySlice, 4, 5, 6)
	fmt.Println("Slice después de agregar más elementos:", mySlice)

	// Crear otro slice y agregarlo al original
	otherSlice := []int{7, 8, 9}
	mySlice = append(mySlice, otherSlice...)
	fmt.Println("Slice después de agregar otro slice:", mySlice)
}