import kotlinx.coroutines.*
import java.io.File
import java.util.UUID
import java.net.URL

fun main() = runBlocking {
    // 生成随机文件名
    val randomFileName = "${UUID.randomUUID()}.kt"
    
    println("开始发起网络请求...")
    
    try {
        // 使用协程发起网络请求
        val response = withContext(Dispatchers.IO) {
            URL("https://api.github.com").readText()
        }
        
        println("请求成功！")
        println("响应内容长度: ${response.length} 字符")
        
        // 保存到文件
        val file = File(randomFileName)
        file.writeText(response)
        
        println("响应已保存到文件: $randomFileName")
        println("文件路径: ${file.absolutePath}")
        println("文件大小: ${file.length()} 字节")
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}