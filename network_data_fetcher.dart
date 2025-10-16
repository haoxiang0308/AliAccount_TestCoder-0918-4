import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
/// [url] 要获取数据的URL
/// [directory] 保存文件的目录路径，默认为当前目录
/// 返回生成的文件路径
Future<String> fetchAndSaveNetworkData(String url, {String directory = '.'}) async {
  try {
    print('正在获取网络数据: $url');
    
    // 发起HTTP GET请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = generateRandomFileName();
      String filePath = '$directory/$randomFileName';
      
      print('正在保存数据到文件: $filePath');
      
      // 将数据写入文件
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已成功保存到: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  
  // 生成8位随机字符
  String randomString = List.generate(8, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}.dart';
}

/// 主函数示例
void main() async {
  // 示例：获取一个公开API的数据并保存
  try {
    // 使用JSONPlaceholder API作为示例
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('文件已保存至: $savedFilePath');
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
  
  // 您也可以尝试获取其他类型的数据
  try {
    String url = 'https://httpbin.org/json';
    String savedFilePath = await fetchAndSaveNetworkData(url, directory: '.');
    print('文件已保存至: $savedFilePath');
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}