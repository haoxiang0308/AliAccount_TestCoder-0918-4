defmodule CompileTimeInfo do
  defmacro print_and_save_info do
    # 获取编译时信息
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line
    function = __CALLER__.function

    # 创建编译时信息字符串
    info = """
    Compile Time Information:
    - Module: #{inspect(module)}
    - File: #{file}
    - Line: #{line}
    - Function: #{inspect(function)}
    - Timestamp: #{DateTime.utc_now()}
    - Node: #{inspect(node())}
    """

    # 打印信息到控制台
    IO.puts(info)

    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16(case: :lower)
    file_name = "/workspace/#{random_name}.ex"

    # 将信息保存到随机命名的文件中
    File.write!(file_name, info)

    # 打印保存信息
    IO.puts("Compile time info saved to: #{file_name}")

    # 返回一个简单的值，因为宏需要返回有效的Elixir代码
    quote do
      unquote(file_name)
    end
  end
  
  # 一个更高级的宏，可以接受参数
  defmacro print_and_save_info_with_message(message) do
    # 获取编译时信息
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line
    function = __CALLER__.function

    # 创建编译时信息字符串
    info = """
    Compile Time Information:
    - Module: #{inspect(module)}
    - File: #{file}
    - Line: #{line}
    - Function: #{inspect(function)}
    - Message: #{message}
    - Timestamp: #{DateTime.utc_now()}
    - Node: #{inspect(node())}
    """

    # 打印信息到控制台
    IO.puts(info)

    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(12) |> Base.encode16(case: :lower)
    file_name = "/workspace/#{random_name}.ex"

    # 将信息保存到随机命名的文件中
    File.write!(file_name, info)

    # 打印保存信息
    IO.puts("Compile time info with message saved to: #{file_name}")

    # 返回一个简单的值，因为宏需要返回有效的Elixir代码
    quote do
      unquote(file_name)
    end
  end
end

# 使用宏的示例
defmodule TestModule do
  import CompileTimeInfo

  def test_function do
    print_and_save_info()
  end
  
  def test_function_with_message do
    print_and_save_info_with_message("This is a custom message from the macro!")
  end
end

IO.puts("=== Testing basic macro ===")
TestModule.test_function()

IO.puts("\n=== Testing macro with message ===")
TestModule.test_function_with_message()