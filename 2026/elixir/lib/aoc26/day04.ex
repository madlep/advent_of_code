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

  @cs ~w(r o y g b v)

  def cycle_length(barcode) do
    1..length(barcode)
    |> Enum.find(fn len ->
      barcode
      |> Enum.take(len)
      |> expand_illegible()
      |> Enum.any?(fn cycle ->
        barcode
        |> Enum.zip_with(Stream.cycle(cycle), &(&1 == "?" || &1 == &2))
        |> Enum.all?()
      end)
    end)
  end

  defp expand_illegible(barcode) do
    barcode
    |> expand()
    |> collapse([], [])
  end

  defp expand([]), do: %{}
  defp expand([c | rest]) when c in @cs, do: %{c => expand(rest)}

  defp expand(["?" | rest]) do
    children = expand(rest)
    Map.new(@cs, &{&1, children})
  end

  defp collapse(expanded, path, acc) when map_size(expanded) == 0, do: [Enum.reverse(path) | acc]

  defp collapse(expanded, path, acc) do
    Enum.reduce(expanded, acc, fn {c, children}, acc ->
      collapse(children, [c | path], acc)
    end)
  end
end
