require 'rails_helper'

def create_movies(count)
  count.times do |i|
    Movie.create!(
    title: Faker::Movie.title,
    description: Faker::Movie.quote,
    genre: Faker::Game.genre,
    duration: rand(60..180)    # Random duration between 60 and 180 minutes
  )
  end
end

RSpec.describe Api::V1::MoviesController, type: :request do
  def json_response
    JSON.parse(response.body)
  end

  describe "GET /index" do
  it "returns a successful response" do
    get api_v1_movies_path
    expect(response).to have_http_status(:success)
  end

  it "returns a list of movies" do
    create_movies(3)
    get api_v1_movies_path
    expect(json_response.size).to eq(3)
  end
end
end
