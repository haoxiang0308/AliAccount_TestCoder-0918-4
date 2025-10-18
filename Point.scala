// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointApp extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 7.2)
  println(s"创建的坐标点: $point")
  
  // 生成随机文件名
  val randomFileName = s"point_data_${System.currentTimeMillis()}.txt"
  println(s"将坐标点保存到文件: $randomFileName")
  
  // 将坐标点信息写入随机命名的文件
  import java.io._
  val writer = new PrintWriter(new File(randomFileName))
  writer.write(point.toString)
  writer.close()
  
  println(s"坐标点已保存到文件: $randomFileName")
}