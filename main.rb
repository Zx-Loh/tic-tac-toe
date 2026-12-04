require_relative "lib/board"

EMPTY_BOARD = Array.new(3) { Array.new(3, 0) }

# Initialize new board
board = Board.new(EMPTY_BOARD)

board.print_board