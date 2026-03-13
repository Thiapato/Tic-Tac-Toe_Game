require 'colorize'

class Show

  def self.display(board)

    system "clear"

    puts ""
    puts "🎮 MORPION 🎮".colorize(:cyan)
    puts ""

    puts "      1   2   3"
    puts "    -----------"

    puts "A | #{color(board.cases["A1"].value)} | #{color(board.cases["A2"].value)} | #{color(board.cases["A3"].value)} |"
    puts "    -----------"

    puts "B | #{color(board.cases["B1"].value)} | #{color(board.cases["B2"].value)} | #{color(board.cases["B3"].value)} |"
    puts "    -----------"

    puts "C | #{color(board.cases["C1"].value)} | #{color(board.cases["C2"].value)} | #{color(board.cases["C3"].value)} |"
    puts "    -----------"

    puts ""

  end


  def self.color(value)

    if value == "❌"

      value.colorize(:red)

    elsif value == "⭕"

      value.colorize(:blue)

    else

      value

    end

  end

end
