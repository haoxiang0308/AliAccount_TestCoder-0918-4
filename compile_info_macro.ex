defmodule CompileInfoMacro do
  @moduledoc """
  A module that defines a macro to print compile-time information
  and save it to a randomly named .ex file.
  """

  defmacro print_and_save_compile_info do
    # Get compile-time information
    file = __CALLER__.file
    module = __CALLER__.module
    function = __CALLER__.function
    line = __CALLER__.line

    # Generate compile time
    compile_time = DateTime.utc_now()

    # Create compile info map
    compile_info = %{
      file: file,
      module: module,
      function: function,
      line: line,
      compile_time: compile_time,
      node: Node.self(),
      elixir_version: System.version(),
      otp_version: System.otp_release()
    }

    # Print compile-time information
    IO.puts("Compile-time information:")
    IO.puts("File: #{inspect(compile_info.file)}")
    IO.puts("Module: #{inspect(compile_info.module)}")
    IO.puts("Function: #{inspect(compile_info.function)}")
    IO.puts("Line: #{inspect(compile_info.line)}")
    IO.puts("Compile time: #{inspect(compile_info.compile_time)}")
    IO.puts("Node: #{inspect(compile_info.node)}")
    IO.puts("Elixir version: #{inspect(compile_info.elixir_version)}")
    IO.puts("OTP version: #{inspect(compile_info.otp_version)}")

    # Generate random filename
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)
    filename = "compile_info_#{random_suffix}.ex"

    # Save compile info to the randomly named file
    File.write!(filename, """
    # Compile-time information generated at #{inspect(compile_info.compile_time)}
    %{
      file: #{inspect(compile_info.file)},
      module: #{inspect(compile_info.module)},
      function: #{inspect(compile_info.function)},
      line: #{inspect(compile_info.line)},
      compile_time: #{inspect(compile_info.compile_time)},
      node: #{inspect(compile_info.node)},
      elixir_version: #{inspect(compile_info.elixir_version)},
      otp_version: #{inspect(compile_info.otp_version)}
    }
    """)

    IO.puts("Compile-time information saved to: #{filename}")

    # Return a simple expression since macros must return quoted expressions
    quote do
      :compile_info_saved
    end
  end
end

# Example usage of the macro
defmodule ExampleModule do
  require CompileInfoMacro

  def example_function do
    CompileInfoMacro.print_and_save_compile_info()
    :done
  end
end

# Call the macro to demonstrate its functionality
IO.puts("Using the macro in #{__ENV__.module}:")
ExampleModule.example_function()