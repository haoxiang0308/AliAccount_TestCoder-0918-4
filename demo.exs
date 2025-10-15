defmodule CompileTimeInfo do
  defmacro print_and_save_info do
    # 获取编译时信息
    module = __CALLER__.module
    file = __ENV__.file
    line = __ENV__.line
    function = __ENV__.function
    node = Node.self()

    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16(case: :lower)
    filename = "#{random_name}.ex"

    # 编译时信息
    info = %{
      module: module,
      file: file,
      line: line,
      function: function,
      node: node,
      timestamp: DateTime.utc_now()
    }

    # 打印信息到控制台
    IO.puts("=== 编译时信息 ===")
    IO.puts("模块: #{inspect(info.module)}")
    IO.puts("文件: #{info.file}")
    IO.puts("行号: #{info.line}")
    IO.puts("函数: #{inspect(info.function)}")
    IO.puts("节点: #{info.node}")
    IO.puts("时间戳: #{info.timestamp}")
    IO.puts("==================")

    # 将信息保存到随机命名的.ex文件
    file_content = """
    # 编译时信息 - 生成于 #{DateTime.to_iso8601(info.timestamp)}
    # 文件: #{info.file}:#{info.line}
    
    %{
      module: #{inspect(info.module)},
      file: #{inspect(info.file)},
      line: #{info.line},
      function: #{inspect(info.function)},
      node: #{inspect(info.node)},
      timestamp: ~U[#{DateTime.to_iso8601(info.timestamp)}]
    }
    """

    File.write(filename, file_content)
    IO.puts("编译时信息已保存到: #{filename}")

    # 返回一个简单的值，因为宏需要返回有效的Elixir语法
    quote do
      unquote("Info saved to #{filename}")
    end
  end
end

# 演示宏的使用
defmodule DemoModule do
  require CompileTimeInfo

  def demo_function do
    IO.puts("在函数中调用宏:")
    CompileTimeInfo.print_and_save_info()
  end

  defmacro demo_macro do
    IO.puts("在宏中调用宏:")
    CompileTimeInfo.print_and_save_info()
    quote do
      "Macro executed"
    end
  end

  def another_function do
    IO.puts("在另一个函数中调用宏:")
    CompileTimeInfo.print_and_save_info()
  end
end

# 调用函数以触发宏的执行
IO.puts("开始演示...")
DemoModule.demo_function()
DemoModule.another_function()

# 使用宏（这将在编译时展开）
defmodule TestMacroModule do
  require DemoModule
  DemoModule.demo_macro()
end