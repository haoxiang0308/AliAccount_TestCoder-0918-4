import 'dart:convert';
import 'dart:io';
import 'dart:math';

// 如果使用http包，取消下面这行的注释
// import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    // 导入http库（需要在pubspec.yaml中添加http依赖）
    // 这里使用HttpClient作为内置方法
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    final responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(100000)}.dart';
    final targetDirectory = directory ?? Directory.current.path;
    final filePath = '$targetDirectory/$randomFileName';
    
    // 将数据写入文件
    final file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $filePath');
    return filePath;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 使用http包的版本（需要在pubspec.yaml中添加依赖）
/// 这个版本更简洁，但需要外部依赖
Future<String> fetchAndSaveNetworkDataWithHttp(String url, {String? directory}) async {
  try {
    // 注意：要使用这个函数，需要先运行 'dart pub get' 安装依赖
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(100000)}.dart';
    final targetDirectory = directory ?? Directory.current.path;
    final filePath = '$targetDirectory/$randomFileName';
    
    // 将数据写入文件
    final file = File(filePath);
    await file.writeAsString(response.body);
    
    print('数据已成功保存到: $filePath');
    return filePath;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

void main() async {
  // 示例用法
  try {
    // 示例：获取JSONPlaceholder的用户数据
    final filePath = await fetchAndSaveNetworkData(
      'https://jsonplaceholder.typicode.com/users',
      directory: '/workspace'
    );
    print('文件保存路径: $filePath');
    
    // 如果要使用http包的版本，请先运行 'dart pub get' 并取消注释下面的导入
    // final filePath2 = await fetchAndSaveNetworkDataWithHttp(
    //   'https://jsonplaceholder.typicode.com/posts',
    //   directory: '/workspace'
    // );
    // print('文件保存路径 (http包版本): $filePath2');
  } catch (e) {
    print('主函数执行出错: $e');
  }
}