# Dart 网络数据获取与保存工具

这个项目包含一个Dart程序，可以异步获取网络数据并将其保存到随机命名的.dart文件中。

## 文件说明

- `network_data_fetcher.dart`: 主要的Dart程序文件，包含异步网络请求和文件保存功能

## 功能特点

1. 异步获取网络数据
2. 生成随机命名的.dart文件
3. 将网络数据保存到随机命名的文件中
4. 包含错误处理机制

## 使用方法

要使用此程序，您需要：

1. 安装Dart SDK
2. 在项目中添加http依赖（如果要使用http包版本）：

```yaml
dependencies:
  http: ^0.13.5
```

3. 运行程序：

```bash
dart run network_data_fetcher.dart
```

## 代码结构

- `fetchAndSaveNetworkData(String url)`: 主要的异步函数，使用HttpClient获取网络数据
- `fetchAndSaveNetworkDataWithHttp(String url)`: 使用http包的版本（需要额外依赖）
- `_generateRandomFileName()`: 生成随机.dart文件名的辅助函数
- `main()`: 示例用法

## 注意事项

- 程序会生成随机命名的.dart文件在当前目录下
- 包含完整的错误处理机制
- 使用HttpClient避免外部依赖（基本版本）
- 提供了使用http包的替代实现（需要添加依赖）