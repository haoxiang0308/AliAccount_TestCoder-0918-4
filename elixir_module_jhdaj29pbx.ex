defmodule Greeting do
  @doc """
  A simple greeting function that takes a name and returns a greeting message.
  """
  def hello(name) do
    "Hello, #{name}! Welcome to Elixir!"
  end

  @doc """
  A general greeting function with a default message.
  """
  def hello do
    "Hello! Welcome to the wonderful world of Elixir!"
  end
end