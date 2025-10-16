import java.io.File
import java.util.*

// 生成随机文件名
fun generateRandomFileName(): String {
    val chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    val randomName = (1..10).map { chars.random() }.joinToString("")
    return "${randomName}.kt"
}

// 将数据保存到随机命名的.kt文件
fun saveDataToRandomFile(data: String) {
    val fileName = generateRandomFileName()
    val file = File(fileName)
    
    file.writeText("""
        // Generated at ${Date()}
        // Random network request result
        
        object NetworkResult {
            const val RESPONSE_DATA = "${data.replace("\"", "\\\"")}"
        }
    """.trimIndent())
    
    println("Data saved to file: $fileName")
}

// 主函数
fun main() {
    try {
        println("Simulating network request...")
        // 模拟网络请求返回的数据
        val networkData = "{ \"status\": \"success\", \"message\": \"Hello from network request!\", \"timestamp\": \"${System.currentTimeMillis()}\", \"id\": \"${UUID.randomUUID()}\" }"
        println("Network request completed!")
        println("Response: $networkData")
        
        println("\nSaving data to random .kt file...")
        saveDataToRandomFile(networkData)
        println("Data successfully saved!")
        
        // 显示生成的文件
        println("\nListing all .kt files in current directory:")
        File(".").listFiles { file -> file.extension == "kt" }?.forEach { file ->
            println("- ${file.name}")
        }
    } catch (e: Exception) {
        println("Error occurred: ${e.message}")
        e.printStackTrace()
    }
}