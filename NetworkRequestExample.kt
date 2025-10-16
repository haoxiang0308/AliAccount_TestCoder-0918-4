import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求函数
suspend fun fetchDataFromNetwork(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 模拟返回的数据
        """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "id": "${UUID.randomUUID()}"
            }
        }
        """.trimIndent()
    }
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    val randomName = (1..10).map { chars.random() }.joinToString("")
    return "${randomName}.kt"
}

// 将数据保存到随机命名的.kt文件
suspend fun saveDataToRandomFile(data: String) {
    val fileName = generateRandomFileName()
    val file = File(fileName)
    
    withContext(Dispatchers.IO) {
        file.writeText("""
            // Generated at ${Date()}
            // Random network request result
            
            object NetworkResult {
                const val RESPONSE_DATA = ${data.replace("\n", "\\n")}
            }
        """.trimIndent())
        
        println("Data saved to file: $fileName")
    }
}

// 主函数
fun main() = runBlocking {
    try {
        println("Initiating network request...")
        val networkData = fetchDataFromNetwork()
        println("Network request completed!")
        println("Response: $networkData")
        
        println("\nSaving data to random .kt file...")
        saveDataToRandomFile(networkData)
        println("Data successfully saved!")
    } catch (e: Exception) {
        println("Error occurred: ${e.message}")
        e.printStackTrace()
    }
}