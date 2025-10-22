# Dart 网络数据获取器

这是一个用Dart编写的程序，用于从网络获取数据并将其保存到随机命名的.dart文件中。

## 功能

- 异步获取网络数据
- 随机生成文件名（格式：data_XXXXXX.dart）
- 将获取的数据保存到生成的.dart文件中
- 错误处理和状态码检查

## 代码说明

`simple_fetcher.dart` 文件包含以下主要组件：

1. `fetchAndSaveNetworkData(String url)` - 异步函数，获取指定URL的数据并保存到随机命名的.dart文件中
2. `main()` - 程序入口点，演示如何使用该函数

## 运行方法

```bash
dart run simple_fetcher.dart
```

## 依赖

此程序仅使用Dart标准库（dart:io, dart:convert, dart:math），无需外部依赖。

## 输出

程序运行后会：
1. 从指定的URL获取数据
2. 生成一个随机命名的.dart文件（例如：data_466816.dart）
3. 将网络数据保存到该文件中
4. 输出生成的文件路径

每次运行都会生成一个新的随机命名文件，确保文件名唯一。