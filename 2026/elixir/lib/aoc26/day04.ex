defmodule Aoc26.Day04 do
  @spec part1(String.t()) :: integer()
  def part1(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.graphemes/1)
    |> Enum.sum_by(&cycle_length/1)
  end

  @spec part2(String.t()) :: integer()
  def part2(_input) do
    -1
  end

  def cycle_length(barcode) do
    1..length(barcode)
    |> Enum.find(fn len ->
      barcode
      |> Enum.take(len)
      |> expand([], [])
      |> Enum.any?(fn cycle ->
        barcode
        |> Enum.zip_with(Stream.cycle(cycle), &(&1 == "?" || &1 == &2))
        |> Enum.all?()
      end)
    end)
  end

  @cs ~w(r o y g b v)

  defp expand([], path, acc), do: [Enum.reverse(path) | acc]
  defp expand([c | rest], path, acc) when c in @cs, do: expand(rest, [c | path], acc)
  defp expand(["?" | rest], path, acc), do: Enum.reduce(@cs, acc, &expand(rest, [&1 | path], &2))
end
