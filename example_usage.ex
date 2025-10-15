# 引入宏定义
defmodule Example do
  require CompileTimeLogger

  # 使用宏记录编译时信息
  CompileTimeLogger.log_compile_time_info("This is a compile time message")

  # 创建一个带有编译时信息的模块
  CompileTimeLogger.create_module_with_compile_info(MySubModule, "Creating a submodule at compile time")

  def test_function do
    "This is a test function"
  end
end