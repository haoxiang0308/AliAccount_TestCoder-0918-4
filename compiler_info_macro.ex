defmodule CompilerInfoMacro do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_and_save_compile_info(info) do
    # 获取当前时间戳作为随机部分
    timestamp = System.system_time(:second)
    random_part = :rand.uniform(1000000)
    filename = "compile_info_#{timestamp}_#{random_part}.ex"

    # 编译时打印信息
    IO.puts("编译时信息: #{inspect(info)}")
    IO.puts("信息将被保存到: #{filename}")

    # 准备要写入文件的内容
    file_content = """
    # 编译时生成的文件
    # 生成时间: #{DateTime.utc_now()}
    # 编译时信息: #{inspect(info)}

    defmodule CompileInfo do
      def get_info, do: #{inspect(info)}
    end
    """

    # 将信息写入随机命名的文件
    File.write!(filename, file_content)
    IO.puts("文件已保存到: #{filename}")

    # 宏返回的AST，这里只是返回传入的信息
    quote do
      unquote(info)
    end
  end
end