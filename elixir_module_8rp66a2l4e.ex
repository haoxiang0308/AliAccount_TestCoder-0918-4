defmodule Greeting do
  @moduledoc """
  A simple greeting module.
  """

  @doc """
  Returns a greeting message.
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