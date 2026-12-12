# Game object that will hold information about the current game
class Game
  def initialize()
    # Initialize game object to hold information about current game
    @game_over = false
    @draw = false
  end

  # Method to check if the game has been won
  def won?(board)
    # Check if any of the rows have 3 in a row
    row = check_row(board)
    col = check_col(board)
    diagonal = check_diagonal(board)

    if row != 0 || col != 0 || diagonal != 0
      @game_over = true

      if row + col + diagonal == 1
        puts "O wins!"
      else
        puts "X wins!"
      end
    end

    # Check for draw
    if board.board.all? { |cell| cell == "O" or cell == "X"}
      @game_over = true
      @draw = true
      puts "It's a tie!"
    end

    return @game_over
  end

  # Helper method to check if there are 3 of the same piece in a row
  # Return 1 if O wins, and -1 if X wins
  def check_row(board)
    board.board.each do |row|
      if row.all? { |cell| cell == "O"}
        return 1
      elsif row.all? { |cell| cell == "X" }
        return -1
      end
    end

    return 0
  end

  # Helper method to check for 3 of the same piece in a column
  # Return 1 if O wins, else -1 if X wins
  def check_col(board)
    board.board[0].each_with_index do |cell, index|
      if cell == board.board[1][index] && cell == board.board[2][index]
        if cell == "O"
          return 1
        elsif cell == "X"
          return -1
        end
      end
    end

    return 0
  end

  # Helper method to check for 3 of the same piece in a diagonal
  # Return 1 if O wins, else -1 if X wins
  def check_diagonal(board)
    center = board.board[1][1]
    if center != "O" && center != "X"
      return 0
    end

    # Left diagonal
    if board.board[0][0] == center && board.board[2][2] == center
      if center == "O"
        return 1
      elsif center == "X"
        return -1
      end
    end

    # Right diagonal
    if board.board[0][2] == center && board.board[2][0] == center
      if center == "O"
        return 1
      elsif center == "X"
        return -1
      end
    end

    return 0
  end
end