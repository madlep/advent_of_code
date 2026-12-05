defmodule Aoc26.Day03 do
  alias Aoc26.Grid
  @spec part1(String.t()) :: integer()
  def part1(input) do
    grid = Grid.parse(input)
    Enum.sum_by(grid, &squares(&1, grid))
  end

  @spec part2(String.t()) :: integer()
  def part2(input) do
    grid = Grid.parse(input)
    Enum.sum_by(grid, &squares_rotated(&1, grid))
  end

  defp squares({{x, y}, "#"}, %Grid{} = grid) do
    max_size = min(grid.width - 1 - x, grid.height - 1 - y)

    Enum.count(1..max_size//1, fn n ->
      grid[{x + n, y}] == "#" &&
        grid[{x, y + n}] == "#" &&
        grid[{x + n, y + n}] == "#"
    end)
  end

  defp squares_rotated({{x, y}, "#"}, %Grid{} = grid) do
    max_x = grid.width - 1 - x
    max_y = grid.height - 1 - y

    Enum.sum_by(1..max_x//1, fn dx ->
      Enum.count(0..max_y//1, fn dy ->
        x2 = x + dx
        y2 = y + dy

        x3 = x2 - dy
        y3 = y2 + dx

        x4 = x3 - dx
        y4 = y3 - dy

        Enum.member?(grid, {x2, y2}) &&
          Enum.member?(grid, {x3, y3}) &&
          Enum.member?(grid, {x4, y4})
      end)
    end)
  end
end
