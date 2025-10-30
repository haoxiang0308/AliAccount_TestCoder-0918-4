object NumberSummer {
  // Function to sum a list of numbers
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }
  
  // Alternative implementation using fold
  def sumListWithFold(numbers: List[Int]): Int = {
    numbers.foldLeft(0)(_ + _)
  }
  
  // Generic version that works with any numeric type
  def sumListGeneric[T](numbers: List[T])(implicit numeric: Numeric[T]): T = {
    numbers.foldLeft(numeric.zero)(numeric.plus)
  }
  
  def main(args: Array[String]): Unit = {
    val exampleList = List(1, 2, 3, 4, 5)
    println(s"Sum of $exampleList is: ${sumList(exampleList)}")
    
    val exampleList2 = List(10, 20, 30)
    println(s"Sum of $exampleList2 is: ${sumListWithFold(exampleList2)}")
    
    val exampleDoubleList = List(1.5, 2.5, 3.0)
    println(s"Sum of $exampleDoubleList is: ${sumListGeneric(exampleDoubleList)}")
  }
}