require 'rails_helper'

RSpec.describe Movie, type: :model do
  describe 'validations' do
    let(:title) { 'Inception' }
    let(:description) { 'A mind-bending thriller' }
    let(:genre) { 'Sci-Fi' }
    let(:duration) { 148 }
    let(:movie) { Movie.new(title: title, description: description, genre: genre, duration: duration) }

    context 'with valid attributes' do
      it 'is valid' do
        expect(movie).to be_valid
      end
    end

    context 'without a title' do
      let(:title) { nil }
      it 'is not valid' do
        expect(movie).not_to be_valid
      end
    end

    context 'with a title longer than 255 characters' do
      let(:title) { 'a' * 256 }
      it 'is not valid' do
        expect(movie).not_to be_valid
      end
    end

    context 'without a description' do
      let(:description) { nil }
      it 'is not valid' do
        expect(movie).not_to be_valid
      end
    end

    context 'without a genre' do
      let(:genre) { nil }
      it 'is not valid' do
        expect(movie).not_to be_valid
      end
    end

    context 'without a duration' do
      let(:duration) { nil }
      it 'is not valid' do
        expect(movie).not_to be_valid
      end
    end

    context 'with a negative duration' do
      let(:duration) { -1 }
      it 'is not valid' do
        expect(movie).not_to be_valid
      end
    end
  end
end
