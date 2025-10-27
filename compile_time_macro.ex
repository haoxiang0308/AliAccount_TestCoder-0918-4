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