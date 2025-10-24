#!/usr/bin/env kotlin

// 添加依赖（在Kotlin脚本中使用）
@file:DependsOn("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.6.4")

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

println("发起网络请求...")

// 使用协程发起网络请求
runBlocking {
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