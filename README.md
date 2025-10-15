# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 包含的文件

- `compiler_info_macro.ex` - 包含宏定义的模块
- `test_macro.ex` - 简单的测试用例
- `example_usage.ex` - 实际使用示例
- `compile_info_*.ex` - 随机生成的文件（每次运行都会生成新的）

## 宏功能

`CompilerInfoMacro.print_and_save_compile_info/1` 宏具有以下功能：

1. 在编译时打印传入的信息
2. 生成一个随机命名的.ex文件（使用时间戳和随机数）
3. 将编译时信息保存到该文件中
4. 文件包含生成时间戳和传入的信息内容

## 使用方法

```elixir
defmodule ExampleModule do
  require CompilerInfoMacro

  # 使用宏来记录模块的编译信息
  CompilerInfoMacro.print_and_save_compile_info(%{
    module: __MODULE__,
    file: Path.relative_to_cwd(__ENV__.file),
    line: __ENV__.line,
    function: __ENV__.function,
    compile_time: DateTime.utc_now(),
    elixir_version: System.version(),
    node_info: Node.self()
  })

  def hello do
    "Hello from ExampleModule!"
  end
end
```

## 运行示例

```bash
elixirc compiler_info_macro.ex && elixir example_usage.ex
```

这将：
1. 编译宏模块
2. 运行示例模块
3. 在控制台打印编译时信息
4. 创建一个随机命名的.ex文件包含编译信息