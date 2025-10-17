import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

// 创建HTTP客户端
val client = HttpClient {
    expectSuccess = true
}

// 发起真实的网络请求
suspend fun performNetworkRequest(): String {
    return try {
        val response: HttpResponse = client.get("https://httpbin.org/get") {
            headers.append("User-Agent", "Kotlin Coroutine Client")
        }
        response.bodyAsText()
    } catch (e: Exception) {
        "网络请求失败: ${e.message}"
    }
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val random = Random()
    val fileName = "NetworkResult_${random.nextInt(10000)}.kt"
    return fileName
}

// 将内容保存到随机命名的.kt文件中
suspend fun saveResultToFile(content: String) {
    val fileName = generateRandomFileName()
    val filePath = "/workspace/$fileName"
    
    withContext(Dispatchers.IO) {
        val file = File(filePath)
        file.writeText(content)
        println("结果已保存到文件: $filePath")
    }
}

fun main() = runBlocking {
    println("开始发起网络请求...")
    
    try {
        // 执行网络请求
        val result = performNetworkRequest()
        println("网络请求完成，结果: $result")
        
        // 保存结果到随机命名的.kt文件
        saveResultToFile(result)
        
        println("操作完成！")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}