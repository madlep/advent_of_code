defmodule Aoc26.Day03Test do
  use ExUnit.Case, async: true

  alias Aoc26.Day03
  doctest Day03

  describe "part 1" do
    test "part 1 with one square" do
      grids = [
        """
        #...#
        .....
        .....
        .....
        #...#
        """,
        """
        .#..#
        .....
        .....
        .#..#
        .....
        """,
        """
        .....
        .....
        .##..
        .##..
        .....
        """,
        """
        #.###
        .##.#
        ##.##
        .#.#.
        .##.#
        """
      ]

      for grid <- grids do
        assert Day03.part1(grid) == 1
      end
    end

    test "part 1 with two squares" do
      grids = [
        """
        #..#
        .##.
        .##.
        #..#
        """,
        """
        #...#
        .....
        ..#.#
        .....
        #.#.#
        """,
        """
        #...#..
        .......
        ..#...#
        .......
        #...#..
        .......
        ..#...#
        """,
        """
        .##..
        .##.#
        .....
        #.##.
        ..##.
        """
      ]

      for grid <- grids do
        assert Day03.part1(grid) == 2
      end
    end

    test "part 1 with five squares" do
      grid = """
      #.#.#
      .....
      #.#.#
      .....
      #.#.#
      """

      assert Day03.part1(grid) == 5
    end

    test "part 1 with thirty squares" do
      grid = """
      #####
      #####
      #####
      #####
      #####
      """

      assert Day03.part1(grid) == 30
    end
  end

  describe "part 2" do
    test "part 2 with 1 square" do
      grids = [
        """
        #...#
        .....
        .....
        .....
        #...#
        """,
        """
        .#...
        ....#
        .....
        #....
        ...#.
        """,
        """
        ..#..
        .....
        #...#
        .....
        ..#..
        """,
        """
        ....#..
        .......
        #......
        .......
        ......#
        .......
        ..#....
        """
      ]

      for grid <- grids do
        assert Day03.part2(grid) == 1
      end
    end

    test "part 2 with 6 squares" do
      grids = [
        """
        #..#..#
        .......
        .......
        #..#..#
        .......
        .......
        #..#..#
        """,
        """
        ..#....
        ....#..
        .#....#
        ...#...
        #....#.
        ..#....
        ....#..
        """
      ]

      for grid <- grids do
        assert Day03.part2(grid) == 6
      end
    end

    test "part 2 with 5 squares" do
      grid = """
      #.###
      .##.#
      ##.##
      .#.#.
      .##.#
      """

      assert Day03.part2(grid) == 5
    end

    test "part 2 with 196 squares" do
      grid = """
      #######
      #######
      #######
      #######
      #######
      #######
      #######
      """

      assert Day03.part2(grid) == 196
    end
  end
end
