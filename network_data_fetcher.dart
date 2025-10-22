import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
/// [url] - 要获取数据的网络URL
/// 返回生成的文件路径
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 创建HttpClient实例
    final client = HttpClient();
    
    // 发起网络请求
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    // 检查响应状态
    if (response.statusCode != 200) {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    // 读取响应数据
    final responseBody = await response.transform(utf8.decoder).join();
    
    // 关闭HttpClient
    client.close();
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    
    // 创建文件并写入数据
    final file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

// 使用示例
void main() async {
  try {
    // 示例：获取一个公开API的数据
    final filePath = await fetchAndSaveNetworkData('https://httpbin.org/json');
    print('文件路径: $filePath');
  } catch (e) {
    print('执行失败: $e');
  }
}