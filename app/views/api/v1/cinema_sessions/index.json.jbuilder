json.array! @cinema_sessions do |cinema_session|
  json.id cinema_session.id
  json.date cinema_session.date
  json.time cinema_session.time
  json.hall cinema_session.hall
  json.price cinema_session.price
  json.movie do
    json.partial! "api/v1/movies/movie", movie: cinema_session.movie
  end
end
