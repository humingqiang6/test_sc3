package com.example

import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 导入Ktor客户端相关类
import io.ktor.client.*
import io.ktor.client.engine.cio.*
import io.ktor.client.request.*
import io.ktor.client.statement.*

// 创建HTTP客户端
val client = HttpClient(CIO) {
    engine {
        requestTimeout = 50000
    }
}

// 执行网络请求的协程函数
suspend fun performNetworkRequest(): String {
    return try {
        val response: HttpResponse = client.get("https://httpbin.org/get") {
            headers.append("User-Agent", "Kotlin Network Request")
        }
        response.bodyAsText()
    } catch (e: Exception) {
        // 如果网络请求失败，返回错误信息
        """{"error": "${e.message}", "status": "failed"}"""
    }
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val random = Random()
    val fileName = StringBuilder("network_response_${random.nextInt(100000)}.kt")
    return fileName.toString()
}

// 将网络响应保存到随机命名的.kt文件
suspend fun saveNetworkResponseToFile() {
    println("正在发起网络请求...")
    val response = performNetworkRequest()
    
    val fileName = generateRandomFileName()
    val file = File(fileName)
    
    // 将网络响应数据保存到随机命名的.kt文件中
    file.writeText("""
        // Generated at: ${Date()}
        // Network Response Data
        
        fun getNetworkResponse(): String {
            return \"\"\"$response\"\"\"
        }
        
        fun main() {
            println("网络请求响应:")
            println(getNetworkResponse())
        }
    """.trimIndent())
    
    println("网络请求结果已保存到文件: $fileName")
    println("文件内容预览:")
    println(file.readText())
}

fun main() = runBlocking {
    try {
        saveNetworkResponseToFile()
    } finally {
        client.close()
    }
}