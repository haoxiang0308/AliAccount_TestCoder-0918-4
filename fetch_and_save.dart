import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveData(String url, {String? directory}) async {
  try {
    print('Fetching data from: $url');
    
    // 使用http包发起网络请求，添加User-Agent头部以避免某些API的限制
    final response = await http.get(
      Uri.parse(url),
      headers: {
        'User-Agent': 'Dart Network Data Fetcher 1.0',
        'Accept': 'application/json, text/plain, */*',
      },
    );
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String fileName = '${directory != null ? '$directory/' : ''}$randomFileName.dart';
      
      // 根据响应内容类型处理数据
      String content;
      if (_isJsonResponse(response)) {
        // 如果是JSON响应，格式化为Dart常量
        content = _formatJsonAsDartConstant(response.body, url);
      } else {
        // 否则直接保存响应内容
        content = _formatDataAsDartFile(response.body, url);
      }
      
      // 写入文件
      File file = File(fileName);
      await file.writeAsString(content);
      
      print('Data saved to: $fileName');
      return fileName;
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  } catch (e) {
    print('Error occurred: $e');
    rethrow;
  }
}

/// 检查响应是否为JSON
bool _isJsonResponse(http.Response response) {
  String contentType = response.headers['content-type'] ?? '';
  return contentType.contains('application/json');
}

/// 将JSON格式化为Dart常量
String _formatJsonAsDartConstant(String jsonString, String url) {
  try {
    final jsonData = json.decode(jsonString);
    return '''
// Generated file: ${DateTime.now()}
// Source URL: $url
// Content-Type: application/json

/// Network data retrieved at ${DateTime.now()}
const jsonData = r"""$jsonString""";

/// Parsed data structure
const Map<String, dynamic> networkData = ${json.encode(jsonData, toEncodable: (obj) => obj.toString())};

/// Status: success

// End of file
''';
  } catch (e) {
    // 如果JSON解析失败，按普通文本处理
    return _formatDataAsDartFile(jsonString, url);
  }
}

/// 将数据格式化为Dart文件
String _formatDataAsDartFile(String data, String url) {
  return '''
// Generated file: ${DateTime.now()}
// Source URL: $url

/// Network data retrieved at ${DateTime.now()}
const networkData = r"""$data""";

/// Status: success

// End of file
''';
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  return 'data_$randomString';
}

/// 格式化数据以便保存
String _formatData(Map<String, dynamic> data) {
  return '''
// Generated file: ${DateTime.now()}
// Source URL: ${data['url']}

/// Network data retrieved at ${data['timestamp']}
const networkData = r"""${data['data']}""";

/// Status: ${data['status']}

// End of file
''';
}

/// 主函数示例
void main() async {
  try {
    // 示例：获取网络数据并保存
    // 使用一个更简单的API端点
    String savedFile = await fetchAndSaveData('https://httpbin.org/get?test=data');
    print('Successfully saved data to: $savedFile');
    
    // 您也可以指定保存目录
    // String savedFile2 = await fetchAndSaveData('https://api.example.com/data', directory: './output');
    // print('Successfully saved data to: $savedFile2');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}