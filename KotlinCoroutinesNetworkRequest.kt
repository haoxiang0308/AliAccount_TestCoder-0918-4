/*
 * Kotlin协程网络请求示例
 * 
 * 该程序演示了如何：
 * 1. 使用Kotlin协程发起网络请求
 * 2. 将结果保存到随机命名的.kt文件中
 * 
 * 编译命令：
 * kotlinc -cp "kotlinx-coroutines-core.jar:ktor-client-core.jar:ktor-client-cio.jar" -include-runtime -d NetworkRequest.jar NetworkRequestExample.kt
 * 
 * 运行命令：
 * kotlin -cp "NetworkRequest.jar:kotlinx-coroutines-core.jar:ktor-client-core.jar:ktor-client-cio.jar" NetworkRequestExampleKt
 */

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
    val fileName = "NetworkResult_${random.nextInt(100000)}.kt"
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
        println("网络请求完成，结果长度: ${result.length} 字符")
        
        // 保存结果到随机命名的.kt文件
        saveResultToFile(result)
        
        println("操作完成！")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
    
    // 关闭HTTP客户端
    client.close()
}