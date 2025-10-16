defmodule Example do
  require CompileInfoMacro

  # Using the macro to print and save compile-time information
  CompileInfoMacro.print_and_save_compile_info("This is some compile-time data")

  def hello do
    "Hello from Example module"
  end

  # Using the macro with different data
  CompileInfoMacro.print_and_save_compile_info(%{name: "Example", version: 1.0, features: [:macro, :compile_time]})
end

# Using the macro outside a module
CompileInfoMacro.print_and_save_compile_info([1, 2, 3, 4, 5])