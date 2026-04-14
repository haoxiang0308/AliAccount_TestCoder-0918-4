// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double)

object Main extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 7.2)
  
  // 生成随机文件名
  val randomName = java.util.UUID.randomUUID().toString
  val fileName = s"point_$randomName.txt"
  
  // 将坐标点信息写入文件
  val writer = new java.io.PrintWriter(fileName)
  try {
    writer.write(s"Point(x=${point.x}, y=${point.y})")
    println(s"坐标点已保存到文件: $fileName")
  } finally {
    writer.close()
  }
}
