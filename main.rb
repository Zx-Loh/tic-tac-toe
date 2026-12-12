require_relative "lib/board"
require_relative "lib/game"
require_relative "lib/player"

# Empty board, which is represent by a 2 dimensional 3x3 array
EMPTY_BOARD = Array.new(3) { Array.new(3, 0) }

# Initialize new board and game
board = Board.new(EMPTY_BOARD)
game = Game.new()

board.print_board

# Create players
player1 = Player.new("O")
player2 = Player.new("X")

while game.won?(board) == false
    player1.take_turn(board)

    if game.won?(board)
      break
    end

    player2.take_turn(board)
end

puts "Game Over!"
