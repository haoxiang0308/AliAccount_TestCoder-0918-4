import kotlinx.coroutines.*
import java.io.File
import java.util.*
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.time.Duration

// 使用Java HttpClient发起真实的网络请求
suspend fun fetchData(): String {
    return withContext(Dispatchers.IO) {
        try {
            val client = HttpClient.newHttpClient()
            val request = HttpRequest.newBuilder()
                .uri(URI("https://httpbin.org/get?demo=true"))
                .timeout(Duration.ofSeconds(10))
                .header("Accept", "application/json")
                .GET()
                .build()
            
            val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
            response.body()
        } catch (e: Exception) {
            // 如果网络请求失败，返回错误信息
            """
            {
                "status": "error",
                "message": "${e.message}",
                "timestamp": "${System.currentTimeMillis()}",
                "id": "${UUID.randomUUID()}"
            }
            """.trimIndent()
        }
    }
}

// 保存数据到随机命名的.kt文件
fun saveToRandomKtFile(data: String) {
    val randomFileName = "NetworkResponse_${System.currentTimeMillis()}_${(1000..9999).random()}.kt"
    val file = File("/workspace/$randomFileName")
    file.writeText(data)
    println("网络请求响应已保存到: $randomFileName")
    return randomFileName
}

fun main() = runBlocking {
    println("正在发起网络请求...")
    
    // 发起网络请求获取数据
    val networkData = fetchData()
    
    println("网络请求完成，收到数据:")
    println(networkData)
    
    // 保存数据到随机命名的.kt文件
    saveToRandomKtFile(networkData)
    
    println("程序执行完成")
}
