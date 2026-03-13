require_relative 'game'

class Application

  def perform

    puts "🎮 Bienvenue dans le MORPION 🎮"

    loop do

      game = Game.new
      game.play

      puts ""
      puts "Voulez-vous rejouer ? (y/n)"
      answer = gets.chomp

      break if answer != "y"

    end

    puts "Merci d'avoir joué 👋"

  end

end
