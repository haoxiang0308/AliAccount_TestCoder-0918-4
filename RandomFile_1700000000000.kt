// 网络请求结果 - 生成于 Fri Nov 15 01:46:40 UTC 2024
package com.example

object NetworkResult {
    const val RESULT = {
        "status": "success",
        "data": {
            "message": "Hello from network request!",
            "timestamp": "1700000000000",
            "random_number": 42
        }
    }
    
    fun printResult() {
        println("网络请求结果:")
        println(RESULT)
    }
}