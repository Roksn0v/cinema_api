class Movie < ApplicationRecord
  has_many :cinema_sessions, dependent: :destroy

  validates :title, presence: true, length: { maximum: 255 }
  validates :description, presence: true
  validates :genre, presence: true
  validates :duration, presence: true, numericality: { greater_than: 0 }
end
