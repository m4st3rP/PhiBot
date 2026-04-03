defmodule PhibotTest do
  use ExUnit.Case
  doctest Phibot

  test "greets the world" do
    assert Phibot.hello() == :world
  end
end
