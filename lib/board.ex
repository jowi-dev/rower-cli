defmodule App.Board do
  @moduledoc """
  Represents a grid board that can be rendered to the terminal.
  """


  @type t :: %__MODULE__{}

  defstruct size: 8, player_x: 0, player_y: 0, direction: :right

  @doc """
  Creates a new board with default size of 8x8.
  Player starts at position (0, 0).
  """
  def new(size \\ 8) do
    %__MODULE__{size: size, player_x: 0, player_y: 0, direction: :right}
  end

  @doc """
  Renders the board to the terminal.
  Player is represented by 'P'.
  Coordinates: (0,0) is top-left.
  """
  def render(%__MODULE__{size: size, player_x: px, player_y: py} = board) do
    IO.puts("\n")

    # Print column numbers
    IO.write("   ")
    for col <- 0..(size - 1) do
      IO.write(" #{col} ")
    end
    IO.puts("\n")

    # Print each row
    for row <- 0..(size - 1) do
      IO.write(" #{row} ")

      for col <- 0..(size - 1) do
        if {col, row} == {px, py} do
          IO.write(" #{direction_symbol(board.direction)} ")
        else
          IO.write(" · ")
        end
      end

      IO.puts("")
    end

    IO.puts("\n")

    board
  end

  defp direction_symbol(:right), do: ">"
  defp direction_symbol(:down), do: "v"
  defp direction_symbol(:left), do: "<"
  defp direction_symbol(:up), do: "^"

  def move_forward(board, amt \\ 1) do
    {dir, amt} = increment_direction(board, amt)

    player_dir = String.to_existing_atom("player_#{dir}")

    pos = Map.get(board, player_dir)

    new_pos = move_player(board.size - 1, pos, amt)

    Map.put(board, player_dir, new_pos)
  end

  @spec turn_right(__MODULE__.t()) :: __MODULE__.t()
  def turn_right(board) do
    direction = turn(board.direction, :right)

    Map.put(board, :direction, direction)
  end

  def turn_left(board) do
    direction = turn(board.direction, :left)

    Map.put(board, :direction, direction)
  end

  defp turn(:right, :right), do: :down
  defp turn(:down, :right), do: :left
  defp turn(:left, :right), do: :up
  defp turn(:up, :right), do: :right

  defp turn(:right, :left), do: :up
  defp turn(:down, :left), do: :right
  defp turn(:left, :left), do: :down
  defp turn(:up, :left), do: :left

  defp increment_direction(%{direction: :right}, amt), do: {:x, amt}
  defp increment_direction(%{direction: :left}, amt), do: {:x, -amt}
  defp increment_direction(%{direction: :up}, amt), do: {:y, -amt}
  defp increment_direction(%{direction: :down}, amt), do: {:y, amt}

  defp move_player(_size, pos, amt) when pos + amt < 0, do: 0
  defp move_player(size, pos, amt) when size < (pos + amt), do: size
  defp move_player(_, pos, amt), do: pos + amt
end
