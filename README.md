# Dart 网络数据获取程序

这个程序演示了如何使用Dart编写异步函数来获取网络数据并保存到随机命名的.dart文件中。

## 文件说明

- `network_data_fetcher.dart`: 主程序文件，包含异步网络请求和文件保存功能
- `pubspec.yaml`: 项目配置文件，定义了依赖和元数据

## 功能特点

1. **异步网络请求**: 使用Dart内置的HttpClient或可选的http包进行网络请求
2. **随机文件命名**: 使用随机数生成器创建唯一的文件名
3. **错误处理**: 包含完整的错误处理机制
4. **灵活目录**: 可以指定保存文件的目录

## 使用方法

1. 确保已安装Dart SDK
2. 运行以下命令获取依赖:
   ```bash
   dart pub get
   ```
3. 运行程序:
   ```bash
   dart network_data_fetcher.dart
   ```

## 代码说明

程序提供了两个版本的网络请求函数：

1. `fetchAndSaveNetworkData`: 使用Dart内置的HttpClient
2. `fetchAndSaveNetworkDataWithHttp`: 使用第三方http包（需要先安装依赖）

主函数演示了如何使用这些函数从网络获取数据并保存到随机命名的.dart文件中。