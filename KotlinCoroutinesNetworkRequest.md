# 使用Kotlin协程发起网络请求

## 代码说明

以下代码演示了如何使用Kotlin协程发起网络请求，并将结果保存到随机命名的.kt文件中：

```kotlin
import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchNetworkData(): String {
    delay(1000) // 模拟网络延迟
    return """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "${'$'}{System.currentTimeMillis()}",
                "random_number": ${'$'}{Random().nextInt(1000)}
            }
        }
    """.trimIndent()
}

// 保存内容到随机命名的.kt文件
fun saveToRandomFile(content: String) {
    val randomFileName = "RandomFile_${'$'}{System.currentTimeMillis()}.kt"
    val file = File(randomFileName)
    
    file.writeText(content)
    println("Content saved to: $randomFileName")
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    // 使用协程发起网络请求
    val result = withContext(Dispatchers.IO) {
        fetchNetworkData()
    }
    
    // 创建包含网络请求结果的Kotlin代码
    val ktContent = """
        // 网络请求结果 - 生成于 ${'$'}{Date()}
        package com.example
        
        object NetworkResult {
            const val RESULT = ${'$'}{result.replace("\n", "\\n")}
            
            fun printResult() {
                println("网络请求结果:")
                println(RESULT)
            }
        }
    """.trimIndent()
    
    // 保存到随机命名的.kt文件
    saveToRandomFile(ktContent)
    
    println("完成!")
}
```

## 依赖配置 (build.gradle.kts)

```kotlin
plugins {
    kotlin("jvm") version "1.8.0"
    application
}

group = "com.example"
version = "1.0-SNAPSHOT"

repositories {
    mavenCentral()
}

dependencies {
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.6.4")
    testImplementation(kotlin("test"))
}

tasks.test {
    useJUnitPlatform()
}

kotlin {
    jvmToolchain(11)
}

application {
    mainClass.set("NetworkRequestKt")
}
```

## 实际执行结果

在运行此代码后，会生成一个类似 `RandomFile_1678886400000.kt` 的文件，其中包含网络请求的结果。

## 真实网络请求示例

对于真实的网络请求，你可以使用如下代码：

```kotlin
import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import java.io.File
import java.util.*

val client = HttpClient()

suspend fun fetchRealNetworkData(): String {
    return try {
        client.get("https://httpbin.org/json").bodyAsText()
    } catch (e: Exception) {
        """{"error": "${'$'}{e.message}"}"""
    }
}

fun main() = runBlocking {
    val result = fetchRealNetworkData()
    
    val randomFileName = "NetworkResult_${'$'}{System.currentTimeMillis()}.kt"
    val file = File(randomFileName)
    
    file.writeText("""
        object NetworkResult {
            const val DATA = "${'$'}{result.replace("\"", "\\\"").replace("\n", "\\n")}"
        }
    """.trimIndent())
    
    println("结果已保存到: $randomFileName")
    
    client.close()
}
```

要运行此代码，你需要添加Ktor依赖：
`implementation("io.ktor:ktor-client-core:2.0.0")`
`implementation("io.ktor:ktor-client-cio:2.0.0")`