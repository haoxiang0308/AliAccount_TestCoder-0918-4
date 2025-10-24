# Kotlin协程网络请求示例

本项目演示了如何使用Kotlin协程发起网络请求，并将结果保存到随机命名的.kt文件中。

## 项目文件说明

- `NetworkRequest.kt`: 主要的Kotlin源代码文件，包含使用协程发起网络请求的示例代码
- `build.gradle.kts`: Gradle构建配置文件，包含协程库依赖
- `KotlinCoroutinesNetworkRequest.md`: 详细的实现说明文档
- `libs/`: 包含必要的JAR库文件
- `RandomFile_*.kt`: 运行程序后生成的随机命名的.kt文件示例

## 如何运行

要运行此项目，请执行以下步骤：

1. 确保已安装JDK和Kotlin
2. 在项目根目录运行：
   ```bash
   kotlinc -cp "libs/*" NetworkRequest.kt -include-runtime -d NetworkRequest.jar
   java -jar NetworkRequest.jar
   ```

## 代码功能

- 使用Kotlin协程发起网络请求（模拟）
- 将网络请求结果保存到随机命名的.kt文件中
- 随机文件名格式为 `RandomFile_[timestamp].kt`

## 依赖

- Kotlin标准库 (1.8.0)
- Kotlin协程库 (1.6.4)

## 示例输出

运行程序后，会生成类似以下名称的文件：
- `RandomFile_1678886400000.kt`

该文件将包含网络请求的结果数据。

## 真实网络请求

对于真实的网络请求，可以使用Ktor或OkHttp等库，例如：

```kotlin
val client = HttpClient(CIO)
val response = client.get("https://api.example.com/data")
```