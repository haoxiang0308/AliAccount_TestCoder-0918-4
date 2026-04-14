# 测试宏的示例模块

defmodule TestModule do
  @moduledoc """
  用于测试 CompileInfo.print_compile_info 宏的示例模块。
  """

  # 使用宏打印编译时信息并保存到随机命名的文件
  @compile_info CompileInfo.print_compile_info("这是一个测试消息")

  def get_compile_info do
    @compile_info
  end
end

# 运行测试
IO.puts("\n=== 运行时获取编译信息 ===")
info = TestModule.get_compile_info()
IO.inspect(info, label: "编译信息")
