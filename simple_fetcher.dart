import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 使用更高层次的HTTP库进行网络请求
/// 需要在pubspec.yaml中添加 http: ^0.14.0 依赖
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 创建HttpClient实例
    final client = HttpClient();
    
    // 发起网络请求
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    // 检查响应状态
    if (response.statusCode != 200) {
      client.close();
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
    final file = File('$randomFileName');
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
    // 测试URL - 使用一个简单的HTTP测试端点
    final filePath = await fetchAndSaveNetworkData('https://httpbin.org/json');
    print('文件路径: $filePath');
    
    // 验证文件是否创建
    print('验证生成的文件...');
    final files = Directory.current.listSync();
    for (final entity in files) {
      if (entity.path.endsWith('.dart') && entity.path.startsWith('./data_')) {
        print('找到生成的文件: ${entity.path}');
        final content = await File(entity.path).readAsString();
        print('文件大小: ${content.length} 字符');
        print('内容预览: ${content.length > 100 ? content.substring(0, 100) + '...' : content}');
        break;
      }
    }
  } catch (e) {
    print('执行失败: $e');
  }
}