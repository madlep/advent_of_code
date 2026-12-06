defmodule Aoc26.Day04 do
  @spec part1(String.t()) :: integer()
  def part1(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.graphemes/1)
    |> Enum.sum_by(&cycle_length/1)
  end

  @spec part2(String.t()) :: integer()
  def part2(input) do
    input
    |> String.replace("\n", "")
    |> String.graphemes()
    |> cycle_length()
  end

  def cycle_length(barcode) do
    1..length(barcode)
    |> Enum.find(fn len ->
      barcode
      |> Enum.take(len)
      |> cycle?(barcode, len, [])
    end)
  end

  @cs ~w(r o y g b v)

  defp cycle?([c | rest], barcode, cycle_len, path) when c in @cs do
    if candidate?(barcode, path, cycle_len) do
      cycle?(rest, barcode, cycle_len, path ++ [c])
    else
      false
    end
  end

  defp cycle?(["?" | rest], barcode, cycle_len, path) do
    if candidate?(barcode, path, cycle_len) do
      Enum.any?(@cs, &cycle?(rest, barcode, cycle_len, path ++ [&1]))
    else
      false
    end
  end

  defp cycle?([], barcode, _cycle_len, path) do
    barcode
    |> Stream.zip_with(path |> Stream.cycle(), &(&1 == "?" || &1 == &2))
    |> Enum.all?()
  end

  defp candidate?(barcode, path, cycle_len) do
    cycle = path ++ List.duplicate("?", cycle_len - length(path))

    barcode
    |> Stream.zip_with(cycle |> Stream.cycle(), &(&1 == "?" || &2 == "?" || &1 == &2))
    |> Enum.all?()
  end
end
