defmodule TestModule do
  require CompilerInfoMacro

  # 使用宏来打印和保存编译时信息
  CompilerInfoMacro.print_and_save_compile_info(%{
    module: __MODULE__,
    file: __ENV__.file,
    line: __ENV__.line,
    function: __ENV__.function,
    compile_time: DateTime.utc_now()
  })

  def test_function do
    :compile_time_info_saved
  end
end