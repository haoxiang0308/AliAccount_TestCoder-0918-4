import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用http包获取网络数据
    http.Response response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    String responseBody = response.body;
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据保存到随机命名的.dart文件中
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return 'data_${randomString}.dart';
}

/// 使用示例
Future<void> main() async {
  try {
    // 示例URL - 您可以替换为任何有效的URL
    String url = 'https://httpbin.org/json';  // 这是一个返回JSON数据的测试API
    
    String fileName = await fetchAndSaveNetworkData(url);
    print('成功获取并保存数据到文件: $fileName');
  } catch (e) {
    print('执行失败: $e');
  }
}