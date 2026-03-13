require_relative 'player'
require_relative 'board'
require_relative 'show'

class Game

  def initialize

    print "Joueur 1, veuillez entrer votre nom : "
    name1 = gets.chomp

    print "Joueur 2, veuillez entrer votre nom : "
    name2 = gets.chomp

    @players = [

      Player.new(name1, "❌"),
      Player.new(name2, "⭕")

    ]

    @board = Board.new
    @current_player = @players[0]

  end


  def play

    loop do

      Show.display(@board)

      puts "👉 #{@current_player.name}, choisis une case (A1 - C3)"
      choice = gets.chomp.upcase

      if @board.play_turn(choice, @current_player.symbol)

        if @board.victory?

          Show.display(@board)

          puts ""
          puts "🏆 #{@current_player.name} a gagné !".colorize(:green)
          puts ""

          break

        elsif @board.full?

          Show.display(@board)

          puts ""
          puts "🤝 Match nul !".colorize(:yellow)
          puts ""

          break

        end

        switch_player

      else

        puts "⚠️ Case invalide ou déjà prise"
        sleep(1)

      end

    end

  end


  def switch_player

    if @current_player == @players[0]

      @current_player = @players[1]

    else

      @current_player = @players[0]

    end

  end

end
