defmodule Aoc26.Day05 do
  @spec part1(String.t()) :: integer()
  def part1(input) do
    input
    |> parse()
    |> generate(3)
    |> Stream.map(&run(&1, 0))
    |> Stream.uniq()
    |> Enum.sum()
  end

  @spec part2(String.t()) :: integer()
  def part2(_input) do
    -1
  end

  defp generate(buttons, n) do
    1..n
    |> Enum.reduce([[]], fn _n, acc ->
      Stream.flat_map(buttons, fn b ->
        Stream.map(acc, fn bs -> [b | bs] end)
      end)
    end)
  end

  defp run(buttons, state) do
    Enum.reduce(buttons, state, &run_op/2)
  end

  defp run_op({:input, n}, 0), do: n
  defp run_op({:input, n}, state), do: state * 10 + n
  defp run_op({:mult, n}, state), do: state * n
  defp run_op({:div, n}, state), do: div(state, n)

  defp run_op({:replace, from, to}, state) do
    state
    |> Integer.digits()
    |> Enum.map(fn
      ^from -> to
      digit -> digit
    end)
    |> Integer.undigits()
  end

  defp run_op({:to_oct}, state), do: state |> Integer.to_string(8) |> String.to_integer()
  defp run_op({:bksp}, state), do: div(state, 10)

  defp parse(input) do
    input
    |> String.trim()
    |> String.split(" ")
    |> Enum.map(&parse_button/1)
  end

  defp parse_button(<<"[", n::8, "]">>), do: {:input, n - ?0}
  defp parse_button(<<"[*", n::8, "]">>), do: {:mult, n - ?0}
  defp parse_button(<<"[/", n::8, "]">>), do: {:div, n - ?0}
  defp parse_button(<<"[", n1::8, "->", n2::8, "]">>), do: {:replace, n1 - ?0, n2 - ?0}
  defp parse_button(<<"[oct]">>), do: {:to_oct}
  defp parse_button(<<"[bksp]">>), do: {:bksp}
end
