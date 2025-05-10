class Word < ApplicationRecord
  has_many :games, dependent: :destroy

  validates :word, presence: true, length: { is: 5 }, uniqueness: true
  validates :game_no, presence: true, uniqueness: true, allow_nil: true
  validates :game_date, presence: true, uniqueness: true, allow_nil: true

    def self.current_word
      order(game_date: :desc).first
    end

    def self.current_game_number
      current_word&.game_no
    end

    def self.current_game_date
      current_word&.game_date
    end
end
