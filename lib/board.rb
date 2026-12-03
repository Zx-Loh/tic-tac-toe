# Board object that represents the current game state
class Board
  def initialize(board)
    # Board is an array that represents the current board state in tic-tac-toe
    # Win_state is an int that represents whether player 1 or 2 have won, or if it is a draw
    @board = board
    @win_state = 0
  end
end