defmodule Aoc26.Day02 do
  @spec part1(String.t()) :: integer()
  def part1(input) do
    input
    |> String.trim()
    |> String.to_charlist()
    |> run(?r, 0)
  end

  @spec part2(String.t()) :: integer()
  def part2(input) do
    input
    |> String.trim()
    |> String.to_charlist()
    |> Enum.frequencies()
    |> run_groups(?r, 0)
  end

  @wps [?r, ?o, ?y, ?g, ?b, ?v]
  @wp_size length(@wps)
  @offsets @wps |> Enum.with_index(1) |> Enum.into(%{})

  defp run([], _wp, total), do: total
  defp run([c | rest], wp, total), do: run(rest, c, total + dist(wp, c))

  defp dist(wp, wp), do: @wp_size
  defp dist(wp, c), do: (@wp_size - @offsets[wp] + @offsets[c]) |> rem(@wp_size)

  defp run_groups(gs, _wp, total) when map_size(gs) == 0, do: total

  defp run_groups(gs, wp, total) do
    {g_to, g_size} = Enum.max_by(gs, fn {g, _g_size} -> dist(wp, g) end)
    new_total = total + dist(wp, g_to) + @wp_size * (g_size - 1)
    gs |> Map.delete(g_to) |> run_groups(g_to, new_total)
  end
end
