import 'dart:io';
import 'dart:convert';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 创建HTTP客户端
    final client = HttpClient();
    
    // 发起网络请求
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    // 读取响应数据
    final responseBody = await response.transform(utf8.decoder).join();
    
    // 生成随机文件名
    final randomFileName = _generateRandomFileName();
    
    // 将数据写入随机命名的.dart文件
    final file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    // 关闭HTTP客户端
    client.close();
    
    print('数据已成功保存到文件: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('获取或保存数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  final random = Random();
  final buffer = StringBuffer();
  
  // 生成8位随机字符
  for (int i = 0; i < 8; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return '${buffer.toString()}.dart';
}

/// 示例使用
void main() async {
  // 示例：获取一个公开API的数据并保存
  // 注意：在实际使用时，您需要替换为有效的URL
  try {
    // 这里使用一个示例API，实际使用时请替换为实际的URL
    final fileName = await fetchAndSaveNetworkData('https://httpbin.org/json');
    print('完成！文件已保存为: $fileName');
  } catch (e) {
    print('执行失败: $e');
  }
  
  // 另一个示例：获取GitHub API数据
  try {
    final fileName = await fetchAndSaveNetworkData('https://api.github.com/users/octocat');
    print('完成！文件已保存为: $fileName');
  } catch (e) {
    print('执行失败: $e');
  }
}