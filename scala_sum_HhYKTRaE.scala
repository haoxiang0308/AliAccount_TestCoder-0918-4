object SumFunction {
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }

  // Alternative implementation using fold
  def sumListFold(numbers: List[Int]): Int = {
    numbers.foldLeft(0)(_ + _)
  }

  // Example usage
  def main(args: Array[String]): Unit = {
    val numbers = List(1, 2, 3, 4, 5)
    println(s"Sum of $numbers is ${sumList(numbers)}")
  }
}