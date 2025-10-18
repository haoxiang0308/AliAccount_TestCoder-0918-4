# 网络数据获取和保存程序

这个Dart程序演示了如何使用异步函数获取网络数据并将其保存到随机命名的.dart文件中。

## 项目结构

- `pubspec.yaml`: 项目依赖配置文件
- `bin/network_data_saver.dart`: 主程序文件，包含异步网络请求和文件保存功能
- `output/`: 生成的随机命名.dart文件将保存在此目录中

## 功能特点

1. **异步网络请求**: 使用`http`包发送GET请求获取网络数据
2. **随机文件命名**: 生成随机的.dart文件名以避免冲突
3. **错误处理**: 包含完整的错误处理机制
4. **目录管理**: 自动创建输出目录

## 安装和运行

### 安装Dart SDK

在运行此程序之前，您需要安装Dart SDK:

```bash
# 使用包管理器安装 (例如 Ubuntu/Debian)
sudo apt-get install dart

# 或者使用 Homebrew (macOS)
brew install dart

# 或者从官方网站下载
# https://dart.dev/get-dart
```

### 获取依赖并运行

```bash
# 进入项目目录
cd /workspace

# 获取项目依赖
dart pub get

# 运行程序
dart run bin/network_data_saver.dart
```

## 代码说明

`bin/network_data_saver.dart` 文件包含以下主要功能：

- `fetchAndSaveNetworkData(url, [directory])`: 主要的异步函数，用于获取网络数据并保存到文件
- `_generateRandomFileName()`: 生成随机的.dart文件名
- `main()`: 示例主函数，演示如何使用异步函数

## 依赖

此项目依赖于 `http` 包来处理HTTP请求。所有依赖都在 `pubspec.yaml` 中定义。

## 使用示例

程序会从 `https://jsonplaceholder.typicode.com/users` 获取示例数据并保存到随机命名的.dart文件中。