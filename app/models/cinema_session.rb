class CinemaSession < ApplicationRecord
  belongs_to :movie

  validates :date, presence: true
  validates :time, presence: true
  validates :hall, presence: true
  validates :price, presence: true, numericality: { greater_than: 0 }
end
