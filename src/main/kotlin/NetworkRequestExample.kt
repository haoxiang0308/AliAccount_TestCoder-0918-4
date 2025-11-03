import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchNetworkData(): String {
    delay(1000) // 模拟网络延迟
    return "Sample network response data"
}

// 保存数据到随机命名的.kt文件
fun saveToRandomKtFile(content: String) {
    val randomName = "GeneratedFile_${UUID.randomUUID()}.kt"
    val file = File(randomName)
    file.writeText(content)
    println("Data saved to: $randomName")
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    // 使用协程发起网络请求
    val result = withContext(Dispatchers.IO) {
        fetchNetworkData()
    }
    
    println("收到响应: $result")
    
    // 创建Kotlin文件内容
    val fileContent = """
        // Generated file with network response
        fun getNetworkResponse(): String {
            return "$result"
        }
        
        fun main() {
            println("Network response: ${'$'}{getNetworkResponse()}")
        }
    """.trimIndent()
    
    // 保存到随机命名的.kt文件
    saveToRandomKtFile(fileContent)
    
    println("完成!")
}