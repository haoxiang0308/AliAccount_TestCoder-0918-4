defmodule CompileInfoMacro do
  @moduledoc """
  Defines a macro to print compile-time information and save it to a randomly named .ex file.
  """

  defmacro print_and_save_compile_info(info) do
    # Get compile-time information
    caller_module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line
    timestamp = DateTime.utc_now() |> DateTime.to_string()

    # Generate a random filename
    random_name = :crypto.strong_rand_bytes(16) |> Base.encode16() |> String.downcase()
    filename = "/workspace/#{random_name}.ex"

    # Prepare the information to save
    content = """
    # Compile-time Information
    # Module: #{inspect(caller_module)}
    # File: #{file}
    # Line: #{line}
    # Timestamp: #{timestamp}
    # Info: #{inspect(info)}

    # Generated content:
    #{inspect(info)}
    """

    # Save the information to the file
    File.write!(filename, content)

    # Print the information at compile time
    IO.puts("Compile-time Info - Module: #{inspect(caller_module)}")
    IO.puts("File: #{file}")
    IO.puts("Line: #{line}")
    IO.puts("Timestamp: #{timestamp}")
    IO.puts("Info: #{inspect(info)}")
    IO.puts("Saved to: #{filename}")

    # Return the original expression so it can be used in code
    quote do
      unquote(info)
    end
  end
end