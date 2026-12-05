defmodule Aoc26.Grid do
  @type t(v) :: %__MODULE__{
          data: %{{x :: non_neg_integer(), y :: non_neg_integer()} => v},
          width: non_neg_integer(),
          height: non_neg_integer()
        }
  @enforce_keys [:data, :width, :height]
  defstruct [:data, :width, :height]

  defguardp is_x(grid, x) when is_struct(grid, __MODULE__) and x in 0..(grid.width - 1)//1
  defguardp is_y(grid, y) when is_struct(grid, __MODULE__) and y in 0..(grid.height - 1)//1
  defguardp is_coord(grid, coord) when is_x(grid, elem(coord, 0)) and is_y(grid, elem(coord, 1))

  @default_empty "."

  def default_empty(), do: @default_empty

  @spec parse(String.t(), (v -> v)) :: t(v) when v: var
  def parse(input, empty_value \\ @default_empty, mapper_fn \\ &Function.identity/1) do
    lines = String.split(input, "\n", trim: true)

    data =
      for {line, y} <- Enum.with_index(lines),
          {value, x} <- line |> String.graphemes() |> Enum.with_index(),
          value != empty_value,
          into: %{} do
        {{x, y}, mapper_fn.(value)}
      end

    width = (Enum.at(lines, 0) || "") |> String.length()
    height = length(lines)

    %__MODULE__{data: data, width: width, height: height}
  end

  @behaviour Access

  @impl Access
  def fetch(%__MODULE__{} = grid, coord) when is_coord(grid, coord),
    do: Map.fetch(grid.data, coord)

  def fetch(grid, coord), do: handle_bad_coord(grid, coord)

  @impl Access
  def get_and_update(%__MODULE__{} = grid, coord, f) when is_coord(grid, coord) do
    case f.(grid.data[coord]) do
      {current_value, new_value} ->
        {current_value, %__MODULE__{grid | data: Map.put(grid.data, coord, new_value)}}

      :pop ->
        {grid.data[coord], %__MODULE__{grid | data: Map.delete(grid.data, coord)}}
    end
  end

  def get_and_update(grid, coord, _f), do: handle_bad_coord(grid, coord)

  @impl Access
  def pop(%__MODULE__{} = grid, coord) when is_coord(grid, coord) do
    {value, data} = Map.pop(grid.data, coord)
    {value, %__MODULE__{grid | data: data}}
  end

  def pop(grid, coord), do: handle_bad_coord(grid, coord)

  def handle_bad_coord(%__MODULE__{} = grid, {x, y}) do
    raise ArgumentError,
          "x=#{inspect(x)}, y=#{inspect(y)} is outside range of grid (width=#{grid.width}, height=#{grid.height}"
  end

  def handle_bad_coord(%__MODULE__{}, coord),
    do: raise(ArgumentError, "bad coord #{inspect(coord)}")

  defimpl Inspect do
    import Inspect.Algebra

    def inspect(%@for{} = grid, opts) do
      doc =
        0..(grid.height - 1)
        |> Enum.map(fn y ->
          0..(grid.width - 1)
          |> Enum.map(fn x ->
            case Map.fetch(grid.data, {x, y}) do
              {:ok, value} -> value
              :error -> @for.default_empty
            end
          end)
          |> concat()
          |> then(&concat("  ", &1))
        end)
        |> fold(fn line, acc -> concat([line, line(), acc]) end)

      {concat([
         "#{inspect(@for)}.parse(",
         line(),
         "  \"\"\"",
         line(),
         doc,
         line(),
         "  \"\"\"",
         line(),
         ")"
       ]), opts}
    end
  end

  defimpl Enumerable do
    defguardp is_x(grid, x) when is_struct(grid, @for) and x in 0..(grid.width - 1)//1
    defguardp is_y(grid, y) when is_struct(grid, @for) and y in 0..(grid.height - 1)//1
    defguardp is_coord(grid, coord) when is_x(grid, elem(coord, 0)) and is_y(grid, elem(coord, 1))

    def count(%@for{} = grid), do: map_size(grid.data)

    def member?(%@for{} = grid, coord) when is_coord(grid, coord),
      do: is_map_key(grid.data, coord)

    def member?(grid, coord), do: @for.handle_bad_coord(grid, coord)

    def reduce(%@for{} = grid, acc, reducer), do: Enumerable.reduce(grid.data, acc, reducer)

    def slice(%@for{} = grid), do: Enumerable.slice(grid.data)
  end
end
