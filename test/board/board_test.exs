defmodule App.BoardTest do

  use ExUnit.Case
  alias App.Board

  describe "move_forward/1" do
    setup do
      board = Board.new()
      
      {:ok, %{board: board}}
    end

    test "can't move out of bounds min size", %{board: board} do
      assert %{direction: :up, player_y: 0} = board = Board.turn_left(board)

      assert %{direction: :up, player_y: 0} = Board.move_forward(board)
    end
    test "can't move out of bounds max size", %{board: board} do
      assert %{player_x: 7} = Board.move_forward(board, 10)
    end
    test "player moves in direction", %{board: board} do
      %{player_x: x} = _board = Board.move_forward(board)

      assert x == 1
    end
  end

  describe "turn_right/1" do
    setup do
      board = Board.new()
      
      {:ok, %{board: board}}
    end

    test "turns the player 90 degrees", %{board: board} do
      assert %{direction: :down} = Board.turn_right(board)
    end
  end

  describe "turn_left/1" do
    setup do
      board = Board.new()
      
      {:ok, %{board: board}}
    end

    test "turns the player -90 degrees", %{board: board} do
      assert %{direction: :up} = Board.turn_left(board)
    end
  end
end
