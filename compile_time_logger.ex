defmodule CompileTimeLogger do
  @moduledoc """
  模块定义了一个宏用于在编译时记录信息并保存到随机命名的.ex文件中
  """

  defmacro log_compile_time_info(message) do
    # 获取当前时间戳
    timestamp = DateTime.utc_now() |> DateTime.to_iso8601()
    
    # 生成随机文件名
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
    filename = "compile_info_#{random_suffix}.ex"
    
    # 编译时信息
    compile_info = %{
      message: message,
      timestamp: timestamp,
      file: __CALLER__.file,
      line: __CALLER__.line,
      module: __CALLER__.module
    }
    
    # 将信息写入随机命名的文件
    File.write(filename, """
    # 编译时信息记录
    # 文件生成时间: #{timestamp}
    
    %{
      message: #{inspect(compile_info.message)},
      timestamp: #{inspect(compile_info.timestamp)},
      file: #{inspect(compile_info.file)},
      line: #{inspect(compile_info.line)},
      module: #{inspect(compile_info.module)}
    }
    """)
    
    # 在编译时输出信息到控制台
    IO.puts("Compile Time Info: #{message}")
    IO.puts("Timestamp: #{timestamp}")
    IO.puts("Saved to file: #{filename}")
    
    # 返回一个简单的值，确保宏在编译后正常工作
    quote do
      unquote(message)
    end
  end
  
  @doc """
  辅助函数：生成带有编译时信息的模块
  """
  defmacro create_module_with_compile_info(name, message) do
    timestamp = DateTime.utc_now() |> DateTime.to_iso8601()
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
    filename = "compile_info_#{random_suffix}.ex"
    
    compile_info = %{
      message: message,
      timestamp: timestamp,
      file: __CALLER__.file,
      line: __CALLER__.line,
      module: __CALLER__.module
    }
    
    File.write(filename, """
    # 编译时信息记录
    # 文件生成时间: #{timestamp}
    
    %{
      message: #{inspect(compile_info.message)},
      timestamp: #{inspect(compile_info.timestamp)},
      file: #{inspect(compile_info.file)},
      line: #{inspect(compile_info.line)},
      module: #{inspect(compile_info.module)},
      module_name: #{inspect(name)}
    }
    """)
    
    IO.puts("Creating module #{inspect(name)} with compile time info")
    IO.puts("Compile Time Info: #{message}")
    IO.puts("Timestamp: #{timestamp}")
    IO.puts("Saved to file: #{filename}")
    
    quote do
      defmodule unquote(name) do
        @compile_info_file unquote(filename)
        def get_compile_info, do: unquote(Macro.escape(compile_info))
        def compile_info_file, do: @compile_info_file
      end
    end
  end
end