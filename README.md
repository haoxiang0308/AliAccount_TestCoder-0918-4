# Elixir 编译时信息宏

这个项目展示了如何定义一个Elixir宏来打印编译时信息，并将其保存到随机命名的.ex文件中。

## 宏的功能

`CompileTimeInfo` 模块包含两个宏：

1. `print_and_save_info/0` - 打印基本的编译时信息
2. `print_and_save_info_with_message/1` - 打印带有自定义消息的编译时信息

## 使用的技术

- `__CALLER__` - 获取调用宏的上下文信息
- `quote` 和 `unquote` - Elixir元编程的核心
- `:crypto.strong_rand_bytes/1` - 生成加密安全的随机字节
- `Base.encode16/1` - 将随机字节转换为十六进制字符串
- `File.write!/2` - 将信息保存到文件

## 编译时信息包括

- 模块名称
- 文件路径
- 行号
- 函数信息
- 时间戳
- 节点信息（可选）
- 自定义消息（对于带参数的宏）

## 示例输出

当宏运行时，它会：
1. 在控制台打印编译时信息
2. 将相同信息保存到一个随机命名的.ex文件中
3. 打印文件保存位置

## 文件结构

- `macro_example.ex` - 基本宏示例
- `advanced_macro_example.ex` - 带参数的高级宏示例
- 随机命名的.ex文件 - 保存的编译时信息

## 运行示例

```bash
elixir macro_example.ex
elixir advanced_macro_example.ex
```

## 注意事项

- 宏在编译时执行，这意味着信息是在编译期间捕获的，而不是运行时
- 生成的文件名是随机的，使用加密安全的随机数生成器
- 所有文件都保存在/workspace目录中