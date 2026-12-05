defmodule Aoc26.Day02Test do
  use ExUnit.Case, async: true

  alias Aoc26.Day02
  doctest Day02

  describe "part 1" do
    test "part 1" do
      assert Day02.part1("obbvb") == 16
      assert Day02.part1("roygbv") == 11
      assert Day02.part1("vbgyor") == 30
      assert Day02.part1("vvvvvv") == 35
    end
  end

  describe "part 2" do
    test "part 2" do
      assert Day02.part2("rybryb") == 32
      assert Day02.part2("vrvbvg") == 33
      assert Day02.part2("groovyyoyo") == 55
      assert Day02.part2("roygbvroygbvroygbv") == 103
    end
  end
end
