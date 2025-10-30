// Scala function to sum a list of numbers
def sumList(numbers: List[Int]): Int = {
  numbers.sum
}

// Example usage
val exampleList = List(1, 2, 3, 4, 5)
println(s"Sum of $exampleList is: ${sumList(exampleList)}")

// Alternative implementation using recursion
def sumListRecursive(numbers: List[Int]): Int = {
  numbers match {
    case Nil => 0
    case head :: tail => head + sumListRecursive(tail)
  }
}

// Using the recursive function
println(s"Sum of $exampleList using recursion: ${sumListRecursive(exampleList)}")