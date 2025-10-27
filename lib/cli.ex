defmodule MyApp.CLI do
  alias App.Board

  def main(_args) do
    IO.puts("\nWelcome to the Rower Navigation System!")
    IO.puts("Commands: forward, left, right, exit")

    board = Board.new(12)
    Board.render(board)

    run_loop(board)
  end

  defp run_loop(board) do
    command = IO.gets("\nEnter command: ") |> String.trim() |> String.downcase()

    case command do
      "f" ->
        board
        |> Board.move_forward()
        |> Board.render()
        |> run_loop()

      "l" ->
        board
        |> Board.turn_left()
        |> Board.render()
        |> run_loop()

      "r" ->
        board
        |> Board.turn_right()
        |> Board.render()
        |> run_loop()

      "exit" ->
        IO.puts("\nGoodbye!")
        :ok

      _ ->
        IO.puts("\nInvalid command. Use: forward, left, right, or exit")
        run_loop(board)
    end
  end
end
