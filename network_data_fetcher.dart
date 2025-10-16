import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
/// 
/// 这个函数接收一个URL作为参数，获取网络数据，
/// 然后将其保存到一个随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用HttpClient获取网络数据
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    if (response.statusCode == 200) {
      // 读取响应内容
      final responseBody = await response.transform(utf8.decoder).join();
      
      // 生成随机文件名
      final randomFileName = _generateRandomFileName();
      
      // 创建文件并写入数据
      final file = File(randomFileName);
      await file.writeAsString(responseBody);
      
      print('数据已成功保存到: $randomFileName');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时出错: $e');
    rethrow;
  }
}

/// 使用 http 包的版本 (需要添加 http 依赖)
/// 
/// 要使用此版本，需要在 pubspec.yaml 中添加:
/// dependencies:
///   http: ^0.13.5
Future<String> fetchAndSaveNetworkDataWithHttp(String url) async {
  // 注意：此版本需要在项目中添加 http 依赖
  // import 'package:http/http.dart' as http;
  
  try {
    // final response = await http.get(Uri.parse(url));
    // 
    // if (response.statusCode == 200) {
    //   final randomFileName = _generateRandomFileName();
    //   final file = File(randomFileName);
    //   await file.writeAsString(response.body);
    //   
    //   print('数据已成功保存到: $randomFileName');
    //   return randomFileName;
    // } else {
    //   throw Exception('请求失败，状态码: ${response.statusCode}');
    // }
    
    // 由于无法在此环境中导入外部包，我们使用HttpClient
    return await fetchAndSaveNetworkData(url);
  } catch (e) {
    print('获取网络数据时出错: $e');
    rethrow;
  }
}

/// 生成随机的.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  final random = Random();
  
  // 生成10个字符的随机文件名
  String randomString = '';
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  // 添加.dart扩展名
  return '${randomString}.dart';
}

/// 示例使用方法
void main() async {
  // 示例URL - 这里使用一个JSON占位符服务
  String exampleUrl = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String fileName = await fetchAndSaveNetworkData(exampleUrl);
    print('文件创建成功: $fileName');
    
    // 验证文件是否创建成功
    File file = File(fileName);
    if (await file.exists()) {
      print('验证: 文件确实存在');
      print('文件大小: ${await file.length()} 字节');
    }
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}