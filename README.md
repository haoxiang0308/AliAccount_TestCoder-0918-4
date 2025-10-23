# Elixir 编译时信息记录宏

这个项目演示了如何使用Elixir宏在编译时收集和记录信息，并将这些信息保存到随机命名的.ex文件中。

## 文件说明

- `compile_time_logger.ex`: 包含 `log_compilation_info/0` 宏定义
- `example_usage.ex`: 演示如何使用宏的示例模块
- 随机命名的 `.ex` 文件: 由宏生成，包含编译时信息

## 宏功能

`CompileTimeLogger.log_compilation_info/0` 宏收集以下编译时信息：

1. 编译时间戳
2. 当前文件路径
3. 代码行号
4. 当前模块名
5. 节点信息

宏会在编译时打印这些信息到控制台，并将信息保存到一个随机命名的.ex文件中。

## 运行示例

```bash
# 编译宏定义
elixirc compile_time_logger.ex

# 运行使用宏的示例
elixir example_usage.ex
```

每次运行时，都会生成一个新的随机命名文件，其中包含编译时捕获的信息。

## 实现细节

宏使用了 Elixir 的元编程功能，特别是 `__CALLER__` 用于获取编译时上下文信息。随机文件名使用 `:crypto.strong_rand_bytes/1` 生成，以确保唯一性。