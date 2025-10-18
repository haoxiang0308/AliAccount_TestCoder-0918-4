// Define a case class for a coordinate point
case class CoordinatePoint(x: Double, y: Double) {
  override def toString: String = s"CoordinatePoint(x=$x, y=$y)"
}

object CoordinatePointApp extends App {
  import java.io.PrintWriter
  import scala.io.Source
  import java.util.UUID

  // Create an instance of the coordinate point
  val point = CoordinatePoint(3.5, 7.2)
  
  // Generate a random filename using UUID
  val randomFileName = s"point_${UUID.randomUUID().toString}.txt"
  val filePath = s"/workspace/$randomFileName"
  
  // Write the coordinate point to the randomly named file
  val writer = new PrintWriter(filePath)
  writer.write(point.toString)
  writer.close()
  
  println(s"Coordinate point saved to file: $randomFileName")
  println(s"Content: ${point.toString}")
}