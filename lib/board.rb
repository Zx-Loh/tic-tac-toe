# Board object that represents the current game state
class Board
  attr_accessor :board

  def initialize(board)
    # Board is an array that represents the current board state in tic-tac-toe
    # Win_state is an int that represents whether player 1 or 2 have won, or if it is a draw
    @board = board
    @win_state = 0
  end

  # Method that prints the current state of the board in the tic-tac-toe format
  def print_board
    # Loop through nested array and print out value of each cell
    # Display the cell number if empty, otherwise show value
    
    counter = 1
    
    self.board.each_with_index() do |row, i|
      row.each_with_index() do |cell, j|
        unless cell == "X" || cell == "O"
          cell_value = counter
          counter += 1
        else
          cell_value = cell
          counter += 1
        end

        # Print cell value
        print " #{cell_value} "
      end

      # Print newline
      print "\n"
    end

    print "\n"
  end

  # Checks if given cell is a valid move
  def valid?(col, row)
    if (col > 2 || row > 2)
      return false
    elsif (board[row][col] == "O" || board[row][col] == "X")
      return false  
    end

    return true
  end

  # Takes in col, row and piece and replaces the cell in that row and col with the specified piece
  def make_move(col, row, piece)
    if (valid?(col, row))
      self.board[row][col] = piece
    else
      puts "Sorry! Invalid move.\n\n"
    end
  end
end