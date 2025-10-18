# 使用Kotlin协程发起网络请求并保存到随机命名的.kt文件

## 项目结构

```
/workspace/
├── build.gradle.kts
├── settings.gradle.kts
├── gradle.properties
└── src/main/kotlin/Main.kt
```

## 代码实现

### 1. build.gradle.kts
```kotlin
plugins {
    kotlin("jvm") version "1.8.0"
    application
}

repositories {
    mavenCentral()
}

dependencies {
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.6.4")
    implementation("io.ktor:ktor-client-core:2.3.0")
    implementation("io.ktor:ktor-client-cio:2.3.0")
    testImplementation(kotlin("test"))
}

tasks.test {
    useJUnitPlatform()
}

kotlin {
    jvmToolchain(11)
}

application {
    mainClass.set("MainKt")
}
```

### 2. settings.gradle.kts
```kotlin
rootProject.name = "kotlin-coroutine-network-request"
```

### 3. gradle.properties
```
kotlin.code.style=official
```

### 4. src/main/kotlin/Main.kt
```kotlin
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
```

## 运行说明

1. 确保已安装JDK 11+
2. 确保已安装Gradle
3. 在项目根目录执行：
   ```bash
   ./gradlew run
   ```

## 简化版本（使用Java内置HttpClient）

如果不想使用ktor库，也可以使用Java内置的HttpClient：

```kotlin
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
        "网络请求失败: ${'$'}{e.message}"
    }
}

fun main() = runBlocking {
    println("开始发起网络请求...")
    
    // 使用协程发起网络请求
    val response = async { makeNetworkRequest() }
    val responseData = response.await()
    
    println("请求完成，响应数据长度: ${'$'}{responseData.length}")
    
    // 生成随机文件名
    val randomFileName = "NetworkResponse_${'$'}{UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    
    // 将响应数据保存到随机命名的.kt文件中
    file.writeText("""
        // 网络请求响应数据
        // 请求时间: ${'$'}{java.time.LocalDateTime.now()}
        // 响应长度: ${'$'}{responseData.length}
        
        fun getNetworkResponse(): String {
            return ${'$'}{responseData.replace("\"", "\\\"").lines().joinToString("\\n\" +\n    \"") { "\"$it\"" }}
        }
    """.trimIndent())
    
    println("响应数据已保存到文件: $randomFileName")
    println("文件路径: ${'$'}{file.absolutePath}")
}
```

这个实现：
1. 使用Kotlin协程发起网络请求
2. 生成一个包含UUID的随机文件名
3. 将网络响应数据保存到以.kt为扩展名的文件中
4. 包含了完整的错误处理和资源清理