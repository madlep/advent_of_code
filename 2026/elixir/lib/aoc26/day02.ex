defmodule Aoc26.Day02 do
  @spec part1(String.t()) :: integer()
  def part1(input), do: input |> String.trim() |> run(?r, 0)

  @spec part2(String.t()) :: integer()
  def part2(_input) do
    -1
  end

  @offsets [?r, ?o, ?y, ?g, ?b, ?v] |> Enum.with_index(1) |> Enum.into(%{})
  defp run(<<>>, _wp, total), do: total
  defp run(<<c::utf8, rest::binary>>, wp, total), do: run(rest, c, total + dist(wp, c))
  defp dist(wp, wp), do: 6
  defp dist(wp, c), do: rem(6 - Map.fetch!(@offsets, wp) + Map.fetch!(@offsets, c), 6)
end
