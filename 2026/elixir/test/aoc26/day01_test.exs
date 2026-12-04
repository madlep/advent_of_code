defmodule Aoc26.Day01Test do
  use ExUnit.Case, async: true

  alias Aoc26.Day01
  doctest Day01

  setup do
    example =
      """
      57
      57
      55
      57
      76
      78
      57
      45
      43
      78
      43
      76
      43
      78
      57
      45
      57
      76
      43
      43
      76
      """

    {:ok, example: example}
  end

  describe "part 1" do
    test "part 1", ctx do
      assert Day01.part1(ctx.example) == 186_276
    end
  end

  describe "part 2" do
    test "part 2", ctx do
      assert Day01.part2(ctx.example) == 193_050
    end
  end
end
