defmodule CompileInfo do
  @moduledoc """
  一个包含宏的模块，用于在编译时打印信息并保存到随机命名的.ex文件中。
  """

  defmacro print_compile_info(message) do
    # 获取编译时的文件、行号和模块信息
    file = __CALLER__.file
    line = __CALLER__.line
    module = __CALLER__.module
    timestamp = DateTime.utc_now() |> DateTime.to_iso8601()

    # 生成随机文件名
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)
    filename = "compile_info_#{random_suffix}.ex"
    filepath = Path.join(System.cwd(), filename)

    # 准备要保存的内容
    content = """
    # 编译时信息
    # 生成时间: #{timestamp}

    %{
      message: "#{message}",
      file: "#{file}",
      line: #{line},
      module: #{inspect(module)},
      timestamp: "#{timestamp}",
      random_filename: "#{filename}"
    }
    """

    # 在编译时执行：打印信息并写入文件
    quote do
      # 编译时打印信息
      IO.puts("[CompileInfo] 编译时消息: #{unquote(message)}")
      IO.puts("[CompileInfo] 文件: #{unquote(file)}")
      IO.puts("[CompileInfo] 行号: #{unquote(line)}")
      IO.puts("[CompileInfo] 模块: #{inspect(unquote(module))}")
      IO.puts("[CompileInfo] 时间: #{unquote(timestamp)}")
      IO.puts("[CompileInfo] 保存到: #{unquote(filepath)}")

      # 编译时写入文件
      File.write!(unquote(filepath), unquote(content))

      # 返回编译信息地图供运行时使用
      %{
        message: unquote(message),
        file: unquote(file),
        line: unquote(line),
        module: unquote(module),
        timestamp: unquote(timestamp),
        filename: unquote(filename)
      }
    end
  end
end
