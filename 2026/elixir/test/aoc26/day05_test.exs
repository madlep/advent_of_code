defmodule Aoc26.Day05Test do
  use ExUnit.Case, async: true

  alias Aoc26.Day05
  doctest Day05

  setup do
    example =
      """
      EXAMPLE DATA HERE...
      """

    {:ok, example: example}
  end

  describe "part 1" do
    test "part1/1" do
      assert Day05.part1("[9] [*9] [/2] [1->9] [oct] [bksp]") == 4268
    end
  end

  describe "part 2" do
    @tag skip: "pending"
    test "part2/1", ctx do
      assert Day05.part2("[9] [*9] [/2] [1->9] [oct] [bksp]") == 35_332_647
    end
  end
end
