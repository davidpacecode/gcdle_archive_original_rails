class PagesController < ApplicationController
  def home
    @current_game_number = Word.current_game_number
    @current_game_date = Word.current_game_date
  end
end
