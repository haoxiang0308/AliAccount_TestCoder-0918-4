#!/bin/bash

echo "演示：使用Kotlin协程发起网络请求并保存到随机命名的.kt文件"

# 检查Java是否已安装
if ! command -v java &> /dev/null; then
    echo "错误：Java未安装"
    exit 1
fi

echo "Java已安装，版本信息："
java -version

# 创建一个演示脚本，展示Kotlin协程网络请求的代码结构
cat > /workspace/KotlinCoroutineNetworkRequestDemo.kt << 'EOF'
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
EOF

echo ""
echo "已创建Kotlin协程网络请求示例代码："
echo "文件: /workspace/KotlinCoroutineNetworkRequestDemo.kt"
echo ""
echo "代码内容："
echo "----------------------------------------"
cat /workspace/KotlinCoroutineNetworkRequestDemo.kt
echo "----------------------------------------"
echo ""

echo "该示例代码展示了："
echo "1. 如何使用Kotlin协程发起网络请求"
echo "2. 使用withContext(Dispatchers.IO)进行异步网络操作"
echo "3. 如何将网络响应数据保存到随机命名的.kt文件中"
echo "4. 包含错误处理机制"

echo ""
echo "要实际运行此代码，需要："
echo "1. 安装Kotlin编译器"
echo "2. 添加kotlinx-coroutines-core依赖"
echo "3. 编译并运行Kotlin文件"

echo ""
echo "演示完成！"