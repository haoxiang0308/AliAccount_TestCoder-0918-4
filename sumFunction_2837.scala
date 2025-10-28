object NumberSummer {
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }

  // Example usage
  def main(args: Array[String]): Unit = {
    val exampleList = List(1, 2, 3, 4, 5)
    val result = sumList(exampleList)
    println(s"Sum of $exampleList is $result")
  }
}