import 'dart:io';
import 'dart:convert';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 创建HttpClient实例
    HttpClient client = HttpClient();
    
    // 发起网络请求
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();
    
    // 检查响应状态
    if (response.statusCode != 200) {
      client.close();
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    
    // 关闭客户端
    client.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据写入随机命名的.dart文件
    File file = File('/workspace/$randomFileName');
    await file.writeAsString(responseBody);
    
    print('网络数据已成功保存到: $randomFileName');
    
    return randomFileName;
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名的辅助函数
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成10-20个字符的随机字符串
  int length = random.nextInt(11) + 10; // 10到20之间的随机长度
  String randomString = '';
  
  for (int i = 0; i < length; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return '${randomString}.dart';
}

/// 示例使用
void main() async {
  try {
    // 示例：获取一个公共API的数据并保存
    // 注意：这里使用一个示例URL，您可以用任何有效的URL替换
    String fileName = await fetchAndSaveNetworkData('https://httpbin.org/json');
    print('数据已保存到文件: $fileName');
  } catch (e) {
    print('主函数执行出错: $e');
  }
}