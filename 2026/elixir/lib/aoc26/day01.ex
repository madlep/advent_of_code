defmodule Aoc26.Day01 do
  @spec part1(String.t()) :: integer()
  def part1(input), do: result(input, :desc)

  @spec part2(String.t()) :: integer()
  def part2(input), do: result(input, :asc)

  defp result(input, sort) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1), sort)
    |> Enum.take(3)
    |> Enum.product_by(&elem(&1, 0))
  end
end
