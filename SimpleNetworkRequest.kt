import kotlinx.coroutines.*
import java.io.File
import java.net.URI
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.http.HttpResponse
import java.time.Duration
import java.util.*

// 使用Java内置的HttpClient发起网络请求
suspend fun makeNetworkRequest(): String = withContext(Dispatchers.IO) {
    val client = HttpClient.newBuilder()
        .connectTimeout(Duration.ofSeconds(10))
        .build()
    
    val request = HttpRequest.newBuilder()
        .uri(URI("https://httpbin.org/get"))
        .timeout(Duration.ofSeconds(30))
        .header("User-Agent", "Kotlin-Coroutine-Client")
        .GET()
        .build()
    
    try {
        val response = client.send(request, HttpResponse.BodyHandlers.ofString())
        response.body()
    } catch (e: Exception) {
        "网络请求失败: ${e.message}"
    }
}

fun main() = runBlocking {
    println("开始发起网络请求...")
    
    // 使用协程发起网络请求
    val response = async { makeNetworkRequest() }
    val responseData = response.await()
    
    println("请求完成，响应数据长度: ${responseData.length}")
    
    // 生成随机文件名
    val randomFileName = "NetworkResponse_${UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    
    // 将响应数据保存到随机命名的.kt文件中
    file.writeText("""
        // 网络请求响应数据
        // 请求时间: ${java.time.LocalDateTime.now()}
        // 响应长度: ${responseData.length}
        
        fun getNetworkResponse(): String {
            return ${responseData.replace("\"", "\\\"").lines().joinToString("\\n\" +\n    \"") { "\"$it\"" }}
        }
    """.trimIndent())
    
    println("响应数据已保存到文件: $randomFileName")
    println("文件路径: ${file.absolutePath}")
}