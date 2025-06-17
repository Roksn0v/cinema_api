json.array! @movies do |movie|
  json.id movie.id
  json.title movie.title
  json.description movie.description
  json.genre movie.genre
  json.duration movie.duration
 end
