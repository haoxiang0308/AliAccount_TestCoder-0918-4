# Elixir 宏：编译时信息打印和保存

## 代码实现

```elixir
defmodule CompileTimeMacro do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_and_save_compile_info(message) do
    # 获取编译时信息
    file = __CALLER__.file
    line = __CALLER__.line
    module = __CALLER__.module
    function = elem(__CALLER__.function || {:unknown, 0}, 0)
    
    # 生成随机文件名
    random_name = generate_random_filename()
    file_path = Path.join(File.cwd!(), random_name)
    
    # 编译时信息
    compile_info = %{
      message: message,
      file: file,
      line: line,
      module: module,
      function: function,
      timestamp: DateTime.utc_now()
    }
    
    # 将信息保存到文件
    File.write!(file_path, inspect(compile_info, pretty: true))
    
    # 在编译时打印信息
    IO.puts("Compile-time info saved to: #{file_path}")
    IO.puts("Message: #{message}")
    IO.puts("File: #{file}")
    IO.puts("Line: #{line}")
    IO.puts("Module: #{module}")
    IO.puts("Function: #{function}")
    IO.puts("---")
    
    # 返回一个简单的值
    quote do
      unquote(message)
    end
  end
  
  defp generate_random_filename do
    timestamp = System.system_time(:second)
    random_part = :rand.uniform(1000000)
    "compile_info_#{timestamp}_#{random_part}.ex"
  end
end

# 示例用法
defmodule Example do
  require CompileTimeMacro
  
  CompileTimeMacro.print_and_save_compile_info("This is a compile-time message")
  
  def test_function do
    CompileTimeMacro.print_and_save_compile_info("Inside test function")
    :ok
  end
end
```

## 功能说明

1. **宏定义**：`print_and_save_compile_info/1` 宏接收一个消息参数
2. **编译时信息收集**：
   - 文件路径
   - 行号
   - 模块名
   - 函数名
   - 时间戳
3. **随机文件名生成**：使用时间戳和随机数生成唯一文件名
4. **信息保存**：将编译时信息保存到随机命名的.ex文件中
5. **编译时打印**：在编译过程中打印相关信息

## 预期行为

当编译包含此宏的代码时：
- 会在控制台打印编译时信息
- 会创建一个随机命名的.ex文件（如：compile_info_1687452300_234567.ex）
- 文件中包含收集到的编译时信息

## 使用方法

1. 保存代码到 .ex 文件
2. 运行 `elixir filename.ex` 编译执行
3. 检查输出的随机命名.ex文件

## 注意事项

- 需要安装Elixir环境才能运行
- 宏在编译时执行，因此信息收集发生在编译阶段而非运行时
- 生成的文件名确保唯一性，避免冲突