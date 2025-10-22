defmodule Greeting do
  @moduledoc """
  A simple greeting module.
  """

  @doc """
  Greets a person by name.
  """
  def hello(name) do
    "Hello, #{name}!"
  end

  @doc """
  Returns a generic greeting.
  """
  def hello do
    "Hello, World!"
  end
end