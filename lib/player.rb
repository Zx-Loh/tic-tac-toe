# Player object that represents each player in the game
class Player
  attr_accessor :piece

  # Initializes player with their chosen piece to represent them on the board
  def initialize(piece)
    @piece = piece
  end

  # Calculates the row and col of the cell and calls make_move at the square's row and column
  def player_move(cell, board)
    cell_col = (cell - 1) % 3
    cell_row = (cell - 1) / 3

    board.make_move(cell_col, cell_row, piece)
  end

  # Takes in the current state of the board and plays through one turn with the current player
  # Handles everything in one turn's game loop, which includes getting a move and playing it
  def take_turn(board)
    # Get player move
    print "Key in a cell number (1-9) to make your move: "
    cell = gets.chomp.to_i

    # Make player move
    self.player_move(cell, board)

    # Display board
    board.print_board()
  end
end