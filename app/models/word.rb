class Word < ApplicationRecord
  has_many :games, dependent: :destroy

  validates :word, presence: true, length: { is: 5 }, uniqueness: true
  validates :game_no, presence: true, uniqueness: true, allow_nil: true
  validates :game_date, presence: true, uniqueness: true, allow_nil: true
end
