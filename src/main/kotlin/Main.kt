import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

fun main() = runBlocking {
    // 创建HTTP客户端
    val client = HttpClient {
        expectSuccess = true
    }

    try {
        // 发起网络请求
        println("发起网络请求...")
        val response: HttpResponse = client.get("https://httpbin.org/get") {
            headers.append("User-Agent", "Kotlin-ktor-client")
        }
        
        val responseData = response.bodyAsText()
        println("请求成功，响应数据长度: ${'$'}{responseData.length}")
        
        // 生成随机文件名
        val randomFileName = "NetworkResponse_${'$'}{UUID.randomUUID()}.kt"
        val file = File(randomFileName)
        
        // 将响应数据保存到随机命名的.kt文件中
        file.writeText("""
            // 网络请求响应数据
            // 请求时间: ${'$'}{java.time.LocalDateTime.now()}
            
            fun getNetworkResponse(): String {
                return ${'$'}{responseData.replace("\"", "\\\"").lines().joinToString("\\n\" +\n    \"") { "\"$it\"" }}
            }
        """.trimIndent())
        
        println("响应数据已保存到文件: $randomFileName")
        println("文件路径: ${'$'}{file.absolutePath}")
        
    } catch (e: Exception) {
        println("网络请求失败: ${'$'}{e.message}")
        e.printStackTrace()
    } finally {
        client.close()
    }
}