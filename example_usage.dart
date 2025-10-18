import 'dart:io';
import 'bin/network_data_saver.dart' as saver;

/// 演示如何使用网络数据保存函数的示例
void main() async {
  print('=== Dart异步网络数据获取示例 ===\n');
  
  // 示例1: 获取用户数据
  try {
    print('示例1: 获取用户数据');
    String filePath1 = await saver.fetchAndSaveNetworkData(
      'https://jsonplaceholder.typicode.com/users'
    );
    print('✓ 成功保存到: $filePath1\n');
  } catch (e) {
    print('✗ 示例1失败: $e\n');
  }
  
  // 示例2: 获取帖子数据
  try {
    print('示例2: 获取帖子数据');
    String filePath2 = await saver.fetchAndSaveNetworkData(
      'https://jsonplaceholder.typicode.com/posts'
    );
    print('✓ 成功保存到: $filePath2\n');
  } catch (e) {
    print('✗ 示例2失败: $e\n');
  }
  
  // 示例3: 获取特定用户信息
  try {
    print('示例3: 获取特定用户信息');
    String filePath3 = await saver.fetchAndSaveNetworkData(
      'https://jsonplaceholder.typicode.com/users/1'
    );
    print('✓ 成功保存到: $filePath3\n');
  } catch (e) {
    print('✗ 示例3失败: $e\n');
  }
  
  // 列出输出目录中的所有文件
  print('输出目录中的文件:');
  Directory outputDir = Directory('output');
  if (await outputDir.exists()) {
    List<FileSystemEntity> files = outputDir.listSync();
    for (FileSystemEntity file in files) {
      if (file.path.endsWith('.dart')) {
        File dartFile = File(file.path);
        int size = await dartFile.length();
        print('- ${file.path.split('/').last} (${size} 字节)');
      }
    }
  }
  
  print('\n程序执行完成！');
}