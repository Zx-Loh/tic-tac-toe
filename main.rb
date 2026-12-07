require_relative "lib/board"

# Empty board, which is represent by a 2 dimensional 3x3 array
EMPTY_BOARD = Array.new(3) { Array.new(3, 0) }

# Initialize new board
board = Board.new(EMPTY_BOARD)

board.print_board