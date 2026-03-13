require_relative 'board_case'

class Board

  attr_accessor :cases

  def initialize

    @cases = {

      "A1" => BoardCase.new("A1"),
      "A2" => BoardCase.new("A2"),
      "A3" => BoardCase.new("A3"),

      "B1" => BoardCase.new("B1"),
      "B2" => BoardCase.new("B2"),
      "B3" => BoardCase.new("B3"),

      "C1" => BoardCase.new("C1"),
      "C2" => BoardCase.new("C2"),
      "C3" => BoardCase.new("C3")

    }

  end

  def play_turn(position, symbol)

    if @cases[position] && @cases[position].value == " "

      @cases[position].value = symbol
      true

    else

      false

    end

  end

  def victory?

    combos = [

      ["A1","A2","A3"],
      ["B1","B2","B3"],
      ["C1","C2","C3"],

      ["A1","B1","C1"],
      ["A2","B2","C2"],
      ["A3","B3","C3"],

      ["A1","B2","C3"],
      ["A3","B2","C1"]

    ]

    combos.each do |combo|

      values = combo.map { |pos| @cases[pos].value }

      return true if values.uniq.length == 1 && values[0] != " "

    end

    false

  end

  def full?

    @cases.all? { |pos, c| c.value != " " }

  end

end
