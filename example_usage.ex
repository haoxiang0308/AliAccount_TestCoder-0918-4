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

# 测试模块功能
IO.puts("ExampleModule compiled successfully")
IO.puts(ExampleModule.hello())