defmodule Aoc26.Day04Test do
  use ExUnit.Case, async: true

  alias Aoc26.Day04
  doctest Day04

  setup do
    example =
      """
      rgbrgbrgbr
      ?rv
      o??v???y
      ??bg?v??
      ??b?????
      ???
      """

    {:ok, example: example}
  end

  describe "part 1" do
    test "part 1", ctx do
      assert Day04.part1(ctx.example) == 16
    end
  end

  describe "cycle_length/1" do
    test "finds repeated cycle" do
      assert "rgbrgbrgbr" |> String.graphemes() |> Day04.cycle_length() == 3
    end

    test "find repeated cycle with offset" do
      assert "?rv" |> String.graphemes() |> Day04.cycle_length() == 2
    end

    test "find repeated cycle looping around end" do
      assert "o??v???y" |> String.graphemes() |> Day04.cycle_length() == 5
    end
  end

  describe "part 2" do
    @tag skip: "pending"
    test "part 2", ctx do
      assert Day04.part2(ctx.example) == -67
    end
  end
end
