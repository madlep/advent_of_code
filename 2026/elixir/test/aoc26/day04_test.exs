defmodule Aoc26.Day04Test do
  use ExUnit.Case, async: true

  alias Aoc26.Day04
  doctest Day04

  describe "part 1" do
    test "part1/1" do
      barcode =
        """
        rgbrgbrgbr
        ?rv
        o??v???y
        ??bg?v??
        ??b?????
        ???
        """

      assert Day04.part1(barcode) == 16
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
    test "part2/1" do
      barcode = """
      rro??
      ?g
      ?g???
      ??r?????
      ??g?
      ??
      yy?v?o
      ???v
      b?g??
      ?y??v?or
      ????r?o
      ??
      ?????
      ?r??v?r
      """

      assert Day04.part2(barcode) == 16
    end
  end
end
