# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
5.times do
  User.create!(
    name: Faker::Name.name,
    email: Faker::Internet.email,
    password: Faker::Internet.password(min_length: 6)
  )
  Movie.create!(
    title: Faker::Movie.title,
    description: Faker::Movie.quote,
    genre: Faker::Game.genre,
    duration: rand(60..180)    # Random duration between 60 and 180 minutes
  )
  CinemaSession.create!(
    date: Faker::Date.forward(days: 30),
    time: Faker::Time.forward(days: 30, period: :evening).strftime("%H:%M"),
    hall: Faker::Number.between(from: 1, to: 10),  # Random hall number between 1 and 10
    price: Faker::Commerce.price(range: 5.0..15.0),  # Random price between $5 and $15
    movie_id: Movie.pluck(:id).sample  # Randomly assign a movie from the existing movies
  )
end
